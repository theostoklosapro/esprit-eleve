<?php
if (!defined('_PS_VERSION_')) {
    exit;
}

$sql = [
    'DROP TABLE IF EXISTS `' . _DB_PREFIX_ . 'ee_homefaq_item`',
    'DROP TABLE IF EXISTS `' . _DB_PREFIX_ . 'ee_homefaq_item_lang`',
];

foreach ($sql as $query) {
    if (!Db::getInstance()->execute($query)) {
        return false;
    }
}
