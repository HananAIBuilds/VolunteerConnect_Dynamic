<?php
$nav = $conn->query("SELECT slug, title FROM pages ORDER BY sort_order");
?>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title><?= clean($pageTitle ?? 'Volunteer Connect') ?></title><link rel="stylesheet" href="style.css"></head><body>
<header><h1>Volunteer Connect</h1><p><strong>Small Acts. Big Impact.</strong></p><nav>
<?php if ($nav): while($item=$nav->fetch_assoc()): ?><a href="index.php?page=<?= urlencode($item['slug']) ?>"><?= clean($item['title']) ?></a><?php endwhile; endif; ?>
<a href="index.php?page=opportunities">Opportunities</a><a href="index.php?page=events">Events</a><a href="index.php?page=gallery">Photo Gallery</a><a href="index.php?page=contact">Contact / Review</a>
</nav></header><hr><main>
