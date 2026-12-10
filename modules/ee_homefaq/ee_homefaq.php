<?php
/**
 * Module Ee_Homefaq
 * Affiche une FAQ (accordéons) configurable en BO sur la page d'accueil.
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

require_once _PS_MODULE_DIR_ . 'ee_homefaq/classes/EeHomefaqItem.php';

class Ee_Homefaq extends Module
{
    public function __construct()
    {
        $this->name = 'ee_homefaq';
        $this->tab = 'front_office_features';
        $this->version = '1.0.0';
        $this->author = 'Esprit Eleve';
        $this->need_instance = 0;
        $this->ps_versions_compliancy = ['min' => '1.7.0.0', 'max' => _PS_VERSION_];
        $this->bootstrap = true;

        parent::__construct();

        $this->displayName = $this->l('Esprit Eleve - FAQ Home');
        $this->description = $this->l('Affiche une FAQ en accordéons sur la page d\'accueil.');
        $this->confirmUninstall = $this->l('Êtes-vous sûr de vouloir désinstaller ce module ?');
    }

    public function install()
    {
        include dirname(__FILE__) . '/sql/install.php';

        return parent::install()
            && $this->registerHook('displayHome')
            && $this->installTab();
    }

    public function uninstall()
    {
        include dirname(__FILE__) . '/sql/uninstall.php';

        return parent::uninstall()
            && $this->uninstallTab();
    }

    protected function installTab()
    {
        $tab = new Tab();
        $tab->active = 1;
        $tab->class_name = 'AdminEeHomefaqItems';
        $tab->name = [];
        foreach (Language::getLanguages(false) as $lang) {
            $tab->name[(int) $lang['id_lang']] = $this->displayName;
        }
        $tab->id_parent = -1;
        $tab->module = $this->name;

        return $tab->add();
    }

    protected function uninstallTab()
    {
        $idTab = (int) Tab::getIdFromClassName('AdminEeHomefaqItems');
        if ($idTab) {
            $tab = new Tab($idTab);

            return $tab->delete();
        }

        return true;
    }

    public function getContent()
    {
        Tools::redirectAdmin($this->context->link->getAdminLink('AdminEeHomefaqItems'));
    }

    public function hookDisplayHome($params)
    {
        $items = EeHomefaqItem::getActiveItems((int) $this->context->language->id);

        if (empty($items)) {
            return '';
        }

        $this->smarty->assign([
            'ee_homefaq_items' => $items,
        ]);

        return $this->display(__FILE__, 'views/templates/hook/displayHome.tpl');
    }
}
