<?php require 'config.php';
$slug = $_GET['page'] ?? 'home';
if ($slug === 'contact' && $_SERVER['REQUEST_METHOD']==='POST') {
$name=trim($_POST['name']??''); $email=trim($_POST['email']??''); $comments=trim($_POST['comments']??'');
if ($name!=='' && filter_var($email,FILTER_VALIDATE_EMAIL)) {
$stmt=$conn->prepare("INSERT INTO messages (name,email,comments) VALUES (?,?,?)"); $stmt->bind_param('sss',$name,$email,$comments); $stmt->execute(); $sent=true;
} else { $error='Please enter a valid name and email.'; }
}
$stmt=$conn->prepare("SELECT * FROM pages WHERE slug=?"); $stmt->bind_param('s',$slug); $stmt->execute(); $page=$stmt->get_result()->fetch_assoc();
$pageTitle=$page['title'] ?? 'Page Not Found'; require 'header.php';
if ($page) { echo $page['content']; }
else if ($slug==='events' || $slug==='opportunities' || $slug==='gallery') {
$type=$slug==='gallery'?'gallery':$slug; $stmt=$conn->prepare("SELECT * FROM content_items WHERE type=? ORDER BY id DESC"); $stmt->bind_param('s',$type); $stmt->execute(); $items=$stmt->get_result();
echo '<h2>'.ucfirst($slug).'</h2><p>Explore the information below.</p><div class="items">';
while($item=$items->fetch_assoc()){ echo '<section class="item">'; if($item['image']) echo '<img src="'.clean($item['image']).'" alt="'.clean($item['title']).'">'; echo '<h3>'.clean($item['title']).'</h3><p>'.nl2br(clean($item['description'])).'</p></section>'; } echo '</div>';
} else if ($slug==='contact') { if(!empty($sent)) echo '<p class="success">Thank you! Your message has been saved.</p>'; if(!empty($error)) echo '<p class="error">'.clean($error).'</p>'; ?>
<h2>Contact Us / Review</h2><p>Send us your feedback using this form.</p><form method="post" onsubmit="return checkContactForm()"><p><label>Full name:</label><br><input type="text" name="name" id="name" required></p><p><label>Email:</label><br><input type="email" name="email" id="email" required></p><p><label>Comments or review:</label><br><textarea name="comments" rows="5"></textarea></p><button type="submit">Submit</button></form>
<?php } else { echo '<h2>Page Not Found</h2><p>Please use the menu to visit a page.</p>'; }
require 'footer.php'; ?>
