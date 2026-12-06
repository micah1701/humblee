SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

--
-- Table structure for table `humblee_content`
--

CREATE TABLE IF NOT EXISTS `humblee_content` (
  `id` int(11) NOT NULL,
  `type_id` int(11) NOT NULL DEFAULT 0,
  `p13n_id` int(11) NOT NULL DEFAULT 0,
  `page_id` int(11) NOT NULL DEFAULT 0,
  `template_block_id` int(11) NOT NULL DEFAULT 0,
  `content` text NOT NULL,
  `revision_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `publish_date` datetime DEFAULT NULL,
  `updated_by` int(11) NOT NULL DEFAULT 0,
  `live` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;


INSERT INTO `humblee_content` (`id`,`type_id`,`p13n_id`,`page_id`,`template_block_id`,`content`,`publish_date`,`updated_by`,`live`) VALUES
(1,1,0,1,4,'<h1>Welcome to your Humblee powered website</h1>','1970-01-01 00:00:00',1,1),
(2,2,0,1,5,'{"page_title":"Welcome to Humblee!","meta_description":"","og_title":"","og_description":"","og_image":""}','1970-01-01 00:00:00',1,1);

-- --------------------------------------------------------

--
-- Table structure for table `humblee_content_p13n`
--

CREATE TABLE `humblee_content_p13n` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL DEFAULT '',
  `description` varchar(255) NOT NULL DEFAULT '',
  `criteria` text NOT NULL,
  `priority` tinyint(4) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `humblee_content_types`
--

CREATE TABLE IF NOT EXISTS `humblee_content_types` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL DEFAULT '',
  `description` varchar(255) NOT NULL DEFAULT '',
  `output_type` enum('meta','content') NOT NULL DEFAULT 'meta',
  `input_type` enum('wysiwyg','markdown','textfield','filemanager','textarea','multifield','customform') NOT NULL DEFAULT 'wysiwyg',
  `input_parameters` text NOT NULL,
  `required_role_id` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `humblee_content_types`
--

INSERT INTO `humblee_content_types` (`id`, `name`, `description`, `output_type`, `input_type`, `input_parameters`, `required_role_id`) VALUES
(1, 'Page Body', 'Main content area of page', 'content', 'wysiwyg', '<textarea name="content" id="edit_content">{content}</textarea>', 1),
(2, 'SEO & Meta Tags', 'SEO and Meta tags read by search engines and social media sites', 'meta', 'customform', 'seo', 0),
(3, 'Extra Header Code', 'Additional hidden HTML code to be place in the header', 'meta', 'textarea', '<textarea name="content" class="textarea" id="edit_content">{content}</textarea>', 0);

-- --------------------------------------------------------

--
-- Table structure for table `humblee_pages`
--

CREATE TABLE IF NOT EXISTS `humblee_pages` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `slug` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) NOT NULL DEFAULT '',
  `display_order` int(11) NOT NULL DEFAULT 0,
  `template_id` int(11) NOT NULL DEFAULT 0,
  `required_role` int(11) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `searchable` tinyint(1) NOT NULL DEFAULT 0,
  `display_in_sitemap` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `humblee_pages`
--

INSERT INTO `humblee_pages` (`id`, `parent_id`, `slug`, `label`, `display_order`, `template_id`, `required_role`, `active`, `start_date`, `end_date`, `searchable`, `display_in_sitemap`) VALUES
(1, 0, '', 'Homepage', 0, 2, 0, 1, NULL, NULL, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `humblee_roles`
--

CREATE TABLE IF NOT EXISTS `humblee_roles` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL DEFAULT '',
  `description` varchar(255) NOT NULL DEFAULT '',
  `role_type` enum('access','task') NOT NULL DEFAULT 'access'
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `humblee_roles`
--

INSERT INTO `humblee_roles` (`id`, `name`, `description`, `role_type`) VALUES
(1, 'login', 'Log into website', 'access'),
(2, 'admin', 'Log into admin area', 'access'),
(3, 'content', 'Create and edit content drafts', 'task'),
(4, 'publish', 'Publish content live to the site','task'),
(5, 'media', 'Upload, edit and delete media files','task'),
(6, 'pages', 'Add, remove, reorder and label pages', 'task'),
(7, 'users', 'Set access roles for all website users', 'task'),
(8, 'designer', 'Create and edit content block types and templates', 'task'),
(9, 'developer', 'Super user access', 'task');

-- --------------------------------------------------------

--
-- Table structure for table `humblee_templates`
--

CREATE TABLE IF NOT EXISTS `humblee_templates` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `description` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `page_type` enum('default','controller','view','link') COLLATE utf8_unicode_ci NOT NULL DEFAULT 'default',
  `page_meta` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `dynamic_uri` tinyint(1) NOT NULL DEFAULT 0,
  `blocks` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT '',
  `available` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `humblee_templates`
--

INSERT INTO `humblee_templates` (`id`, `name`, `description`, `page_type`, `page_meta`, `dynamic_uri`, `blocks`, `available`) VALUES
(1, 'Default', 'Standard content page', 'view', 'default', 0, '1,2,3', 1),
(2, 'Homepage', 'Site Homepage', 'view', 'homepage', 0, '1,2,3', 0);

-- --------------------------------------------------------

--
-- Table structure for table `humblee_template_blocks`
--

CREATE TABLE IF NOT EXISTS `humblee_template_blocks` (
  `id`              int(11)      NOT NULL AUTO_INCREMENT,
  `template_id`     int(11)      NOT NULL DEFAULT 0,
  `content_type_id` int(11)      NOT NULL DEFAULT 0,
  `label`           varchar(255) NOT NULL DEFAULT '',
  `slot_key`        varchar(100) NOT NULL DEFAULT '',
  `sort_order`      int(11)      NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=MyISAM AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `humblee_template_blocks`
--

INSERT INTO `humblee_template_blocks` (`id`, `template_id`, `content_type_id`, `label`, `slot_key`, `sort_order`) VALUES
(1, 1, 1, 'Page Body', 'pagebody', 0),
(2, 1, 2, 'SEO & Meta Tags', 'meta_tags', 1),
(3, 1, 3, 'Extra Header Code', 'extra_header_code', 2),
(4, 2, 1, 'Page Body', 'pagebody', 0),
(5, 2, 2, 'SEO & Meta Tags', 'meta_tags', 1),
(6, 2, 3, 'Extra Header Code', 'extra_header_code', 2);

-- --------------------------------------------------------

--
-- Table structure for table `humblee_users`
--

CREATE TABLE IF NOT EXISTS `humblee_users` (
  `id` int(11) unsigned NOT NULL,
  `email` varchar(127) NOT NULL DEFAULT '',
  `email_validated` tinyint(1) NOT NULL DEFAULT '0',
  `cellphone` varchar(20) NOT NULL DEFAULT '',
  `cellphone_validated` tinyint(1) NOT NULL DEFAULT '0',
  `use_twofactor_auth` tinyint(1) NOT NULL DEFAULT '0',
  `password` varchar(128) NOT NULL DEFAULT '',
  `name` varchar(100) NOT NULL DEFAULT '',
  `username` varchar(127) NOT NULL DEFAULT '',
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `logins` int(10) unsigned NOT NULL DEFAULT '0',
  `last_login` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `theme_preference` varchar(20) NOT NULL DEFAULT 'light'
) ENGINE=MyISAM AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `humblee_user_roles`
--

CREATE TABLE IF NOT EXISTS `humblee_user_roles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `role_id` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM AUTO_INCREMENT=1 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Table structure for table `humblee_validation`
--

CREATE TABLE IF NOT EXISTS `humblee_validation` (
  `id` INT(11) NOT NULL AUTO_INCREMENT ,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `type` ENUM('email','phone','sms') NOT NULL DEFAULT 'email' ,
  `old_value` VARCHAR(255) NOT NULL DEFAULT '' ,
  `new_value` VARCHAR(255) NOT NULL DEFAULT '' ,
  `token` VARCHAR(128) NOT NULL DEFAULT '' ,
  `token_created` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ,
  `message_id` VARCHAR(255) NOT NULL DEFAULT '' ,
  `token_accepted` DATETIME NOT NULL DEFAULT '1970-01-01 00:00:00' ,
  PRIMARY KEY (`id`) ) ENGINE = MyISAM;

--
-- Table structure for table `humblee_accesslog`
--

CREATE TABLE IF NOT EXISTS `humblee_accesslog` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `session_id` VARCHAR(40) NOT NULL DEFAULT '',
  `user_id` INT NOT NULL DEFAULT 0,
  `ip_address` VARCHAR(45) NOT NULL DEFAULT '',
  `ip_geolocation` VARCHAR(255) NOT NULL DEFAULT '',
  `user_agent` VARCHAR(255) NOT NULL DEFAULT '',
  `timestamp` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` VARCHAR(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) ) ENGINE = MyISAM;

--
-- Table structure for table `humblee_media`
--

CREATE TABLE `humblee_media` (
  `id` int(11) NOT NULL,
  `folder` int(11) NOT NULL DEFAULT 0,
  `filepath` varchar(255) NOT NULL DEFAULT '',
  `name` varchar(255) NOT NULL DEFAULT '',
  `type` varchar(255) NOT NULL DEFAULT '',
  `size` int(11) NOT NULL DEFAULT 0,
  `required_role` int(11) NOT NULL DEFAULT 0,
  `encrypted` tinyint(1) NOT NULL DEFAULT 0,
  `crypto_nonce` varchar(255) NOT NULL DEFAULT '',
  `upload_by` int(11) NOT NULL DEFAULT 0,
  `upload_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Table structure for table `humblee_media_folders`
--

CREATE TABLE `humblee_media_folders` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `humblee_media_folders`
--

INSERT INTO `humblee_media_folders` (`id`, `parent_id`, `name`) VALUES
(1, 0, 'Images'),
(2, 0, 'Other Files');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `humblee_content`
--
ALTER TABLE `humblee_content`
  ADD PRIMARY KEY (`id`), ADD KEY `page_id` (`page_id`), ADD KEY `template_block_id` (`template_block_id`);

--
-- Indexes for table `humblee_content_types`
--
ALTER TABLE `humblee_content_types`
  ADD PRIMARY KEY (`id`), ADD KEY `name` (`name`);

--
-- Indexes for table `humblee_content_p13n`
--
ALTER TABLE `humblee_content_p13n`
  ADD PRIMARY KEY (`id`);


--
-- Indexes for table `humblee_pages`
--
ALTER TABLE `humblee_pages`
  ADD PRIMARY KEY (`id`), ADD KEY `slug` (`slug`);

--
-- Indexes for table `humblee_roles`
--
ALTER TABLE `humblee_roles`
  ADD PRIMARY KEY (`id`), ADD KEY `name` (`name`), ADD KEY `role_type` (`role_type`);

--
-- Indexes for table `humblee_templates`
--
ALTER TABLE `humblee_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `humblee_users`
--
ALTER TABLE `humblee_users`
  ADD PRIMARY KEY (`id`), ADD UNIQUE KEY `uniq_email` (`email`), ADD KEY `facebook_id` (`cellphone`);

--
-- Indexes for table `humblee_user_roles`
--
ALTER TABLE `humblee_user_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `humblee_media`
--
ALTER TABLE `humblee_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `folder` (`folder`);

--
-- Indexes for table `humblee_media_folders`
--
ALTER TABLE `humblee_media_folders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parent_id` (`parent_id`);


--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `humblee_content`
--
ALTER TABLE `humblee_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=1;
--
-- AUTO_INCREMENT for table `humblee_content_types`
--
ALTER TABLE `humblee_content_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `humblee_content_p13n`
--
ALTER TABLE `humblee_content_p13n`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;
--
-- AUTO_INCREMENT for table `humblee_pages`
--
ALTER TABLE `humblee_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `humblee_roles`
--
ALTER TABLE `humblee_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT for table `humblee_template_blocks`
--
ALTER TABLE `humblee_template_blocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT for table `humblee_templates`
--
ALTER TABLE `humblee_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `humblee_users`
--
ALTER TABLE `humblee_users`
  MODIFY `id` int(11) unsigned NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=1;
--
-- AUTO_INCREMENT for table `humblee_user_roles`
--
ALTER TABLE `humblee_user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `humblee_media`
--
ALTER TABLE `humblee_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

--
-- AUTO_INCREMENT for table `humblee_media_folders`
--
ALTER TABLE `humblee_media_folders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;