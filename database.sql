CREATE DATABASE IF NOT EXISTS volunteer_connect CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE volunteer_connect;
DROP TABLE IF EXISTS messages;
DROP TABLE IF EXISTS content_items;
DROP TABLE IF EXISTS pages;
DROP TABLE IF EXISTS admins;
CREATE TABLE admins (id INT AUTO_INCREMENT PRIMARY KEY,email VARCHAR(120) NOT NULL UNIQUE,password VARCHAR(255) NOT NULL);
INSERT INTO admins(email,password) VALUES('admin@volunteerconnect.com','$2y$12$FMUSOlSKpYzeHr6dKLoa..jZCvW6X48cudLzq3MMiYLCw3aI2Jrz.');
CREATE TABLE pages (id INT AUTO_INCREMENT PRIMARY KEY,slug VARCHAR(80) NOT NULL UNIQUE,title VARCHAR(150) NOT NULL,content MEDIUMTEXT NOT NULL,sort_order INT DEFAULT 0);
INSERT INTO pages(slug,title,content,sort_order) VALUES
('home','Home','<h2>Welcome to Volunteer Connect</h2><p>Volunteer Connect brings people together to support local communities through meaningful service and action.</p><figure><img src="images/volunteer-hero.png" alt="Volunteers working together"><figcaption>People working together to make a positive difference.</figcaption></figure><h2>How You Can Help</h2><ul><li>Community Cleanups — help keep neighbourhoods clean.</li><li>Food Donation — support families in need.</li><li>Education Support — help learners through tutoring and mentoring.</li></ul><p>Explore our website to learn about volunteering opportunities, events, and ways to get involved.</p>',1),
('about','About','<h2>About Volunteer Connect</h2><p>Volunteer Connect is a student-designed website concept that encourages people to take part in community service.</p><h3>Our Mission</h3><p>Our mission is to make it easier for people to discover helpful activities and contribute their time and skills.</p><h3>Our Vision</h3><p>We imagine caring communities where people work together and everyone has the opportunity to help.</p><h3>Our Values</h3><ul><li>Kindness</li><li>Teamwork</li><li>Respect</li><li>Responsibility</li></ul>',2),
('cleanup','Community Cleanups','<h2>Community Cleanups</h2><p>Help keep neighbourhoods clean by taking part in approved community activities.</p><img src="images/cleanup.png" alt="Community cleanup">',3),
('food-donation','Food Donation','<h2>Food Donation</h2><p>Support families by contributing suitable food items through trusted local organisations.</p><img src="images/food-donation.png" alt="Food donation">',4),
('education','Education Support','<h2>Education Support</h2><p>Help learners through tutoring, mentoring and sharing educational resources.</p><img src="images/education-support.png" alt="Education support">',5),
('sitemap','Sitemap','<h2>Website Sitemap</h2><ul><li>Home</li><li>About</li><li>Opportunities</li><li>Events</li><li>Photo Gallery</li><li>Contact / Review</li></ul>',6);
CREATE TABLE content_items (id INT AUTO_INCREMENT PRIMARY KEY,type ENUM('opportunities','events','gallery') NOT NULL,title VARCHAR(180) NOT NULL,description TEXT,image VARCHAR(255) DEFAULT NULL);
INSERT INTO content_items(type,title,description,image) VALUES
('opportunities','Community Cleanups','Help keep neighbourhoods clean and safe.','images/cleanup.png'),
('opportunities','Food Donation','Support families in need through trusted food donation activities.','images/food-donation.png'),
('opportunities','Education Support','Help learners through tutoring and mentoring.','images/education-support.png'),
('events','Neighbourhood Cleanup','Care for shared outdoor spaces. Example event, not a confirmed real event.','images/cleanup.png'),
('events','Community Food Drive','Collect approved food donations. Example event, not a confirmed real event.','images/food-donation.png'),
('events','Learning Support Day','Share educational resources. Example event, not a confirmed real event.','images/education-support.png'),
('gallery','Volunteers Together','People working together to make a positive difference.','images/volunteer-hero.png'),
('gallery','Community Cleanup','Community members helping to keep places clean.','images/cleanup.png');
CREATE TABLE messages (id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL,email VARCHAR(150) NOT NULL,comments TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
