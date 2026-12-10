<?php
/**
 * ObjectModel représentant un élément de la FAQ d'accueil.
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

class EeHomefaqItem extends ObjectModel
{
    public $id_ee_homefaq_item;
    public $position;
    public $active;
    public $date_add;
    public $date_upd;

    /** @var string|string[] */
    public $title;
    /** @var string|string[] */
    public $content;

    public static $definition = [
        'table' => 'ee_homefaq_item',
        'primary' => 'id_ee_homefaq_item',
        'multilang' => true,
        'fields' => [
            'position' => ['type' => self::TYPE_INT, 'validate' => 'isUnsignedInt'],
            'active' => ['type' => self::TYPE_BOOL, 'validate' => 'isBool'],
            'date_add' => ['type' => self::TYPE_DATE, 'validate' => 'isDate'],
            'date_upd' => ['type' => self::TYPE_DATE, 'validate' => 'isDate'],
            // Lang fields
            'title' => ['type' => self::TYPE_STRING, 'lang' => true, 'validate' => 'isGenericName', 'required' => true, 'size' => 255],
            'content' => ['type' => self::TYPE_HTML, 'lang' => true, 'validate' => 'isCleanHtml'],
        ],
    ];

    public function add($autodate = true, $null_values = false)
    {
        $this->position = (int) Db::getInstance()->getValue(
            'SELECT COALESCE(MAX(position), 0) + 1 FROM `' . _DB_PREFIX_ . 'ee_homefaq_item`'
        );

        return parent::add($autodate, $null_values);
    }

    /**
     * Retourne les éléments actifs dans la langue demandée, triés par position.
     *
     * @param int $idLang
     * @return array
     */
    public static function getActiveItems($idLang)
    {
        return Db::getInstance()->executeS(
            'SELECT i.`id_ee_homefaq_item`, i.`position`, il.`title`, il.`content`
             FROM `' . _DB_PREFIX_ . 'ee_homefaq_item` i
             INNER JOIN `' . _DB_PREFIX_ . 'ee_homefaq_item_lang` il
                ON il.`id_ee_homefaq_item` = i.`id_ee_homefaq_item`
               AND il.`id_lang` = ' . (int) $idLang . '
             WHERE i.`active` = 1
             ORDER BY i.`position` ASC'
        );
    }
}
