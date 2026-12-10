<?php
/**
 * Contrôleur CRUD des éléments de la FAQ d'accueil.
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

require_once _PS_MODULE_DIR_ . 'ee_homefaq/classes/EeHomefaqItem.php';

class AdminEeHomefaqItemsController extends ModuleAdminController
{
    public function __construct()
    {
        $this->bootstrap = true;
        $this->table = 'ee_homefaq_item';
        $this->identifier = 'id_ee_homefaq_item';
        $this->className = 'EeHomefaqItem';
        $this->lang = true;
        $this->allow_export = false;

        $this->_defaultOrderBy = 'position';
        $this->_defaultOrderWay = 'ASC';
        $this->position_identifier = 'id_ee_homefaq_item';

        parent::__construct();

        $this->fields_list = [
            'id_ee_homefaq_item' => [
                'title' => $this->trans('ID', [], 'Admin.Global'),
                'align' => 'center',
                'class' => 'fixed-width-xs',
            ],
            'title' => [
                'title' => $this->l('Titre'),
            ],
            'position' => [
                'title' => $this->l('Position'),
                'filter_key' => 'a!position',
                'position' => 'position',
                'align' => 'center',
                'class' => 'fixed-width-md',
            ],
            'active' => [
                'title' => $this->l('Actif'),
                'active' => 'status',
                'type' => 'bool',
                'align' => 'center',
                'class' => 'fixed-width-sm',
                'orderby' => false,
            ],
        ];

        $this->bulk_actions = [
            'delete' => [
                'text' => $this->trans('Delete selected', [], 'Admin.Actions'),
                'confirm' => $this->trans('Delete selected items?', [], 'Admin.Notifications.Warning'),
                'icon' => 'icon-trash',
            ],
        ];
    }

    public function initPageHeaderToolbar()
    {
        parent::initPageHeaderToolbar();

        $this->page_header_toolbar_btn['new'] = [
            'href' => self::$currentIndex . '&add' . $this->table . '&token=' . $this->token,
            'desc' => $this->l('Ajouter un élément'),
            'icon' => 'process-icon-new',
        ];
    }

    public function renderForm()
    {
        $this->fields_form = [
            'legend' => [
                'title' => $this->l('Élément de FAQ'),
                'icon' => 'icon-question-circle',
            ],
            'input' => [
                [
                    'type' => 'text',
                    'label' => $this->l('Titre'),
                    'name' => 'title',
                    'lang' => true,
                    'required' => true,
                    'col' => 8,
                ],
                [
                    'type' => 'textarea',
                    'label' => $this->l('Contenu'),
                    'name' => 'content',
                    'lang' => true,
                    'autoload_rte' => true,
                    'cols' => 60,
                    'rows' => 10,
                ],
                [
                    'type' => 'switch',
                    'label' => $this->l('Actif'),
                    'name' => 'active',
                    'is_bool' => true,
                    'values' => [
                        ['id' => 'active_on', 'value' => 1, 'label' => $this->trans('Yes', [], 'Admin.Global')],
                        ['id' => 'active_off', 'value' => 0, 'label' => $this->trans('No', [], 'Admin.Global')],
                    ],
                ],
            ],
            'submit' => [
                'title' => $this->trans('Save', [], 'Admin.Actions'),
            ],
        ];

        if (!($obj = $this->loadObject(true))) {
            return;
        }

        $this->fields_value = [
            'active' => (isset($obj->id) && $obj->id) ? (int) $obj->active : 1,
        ];

        return parent::renderForm();
    }

    public function ajaxProcessUpdatePositions()
    {
        $idItem = (int) Tools::getValue('id');
        $positions = Tools::getValue($this->table);

        if (!is_array($positions)) {
            return;
        }

        foreach ($positions as $position => $value) {
            $pos = explode('_', $value);
            if (isset($pos[2]) && (int) $pos[2] === $idItem) {
                Db::getInstance()->update(
                    'ee_homefaq_item',
                    ['position' => (int) $position],
                    '`id_ee_homefaq_item` = ' . (int) $idItem
                );
            }
        }
    }
}
