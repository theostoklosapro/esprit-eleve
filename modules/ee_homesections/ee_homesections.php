<?php
/**
 * Module Ee_Homesections
 * Affiche plusieurs sections de contenu statique sur la page d'accueil.
 * Textes gérés via traductions Smarty (domaine Modules.Eehomesections.Shop).
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

class Ee_Homesections extends Module
{
    public function __construct()
    {
        $this->name = 'ee_homesections';
        $this->tab = 'front_office_features';
        $this->version = '1.0.0';
        $this->author = 'Esprit Eleve';
        $this->need_instance = 0;
        $this->ps_versions_compliancy = ['min' => '1.7.0.0', 'max' => _PS_VERSION_];
        $this->bootstrap = true;

        parent::__construct();

        $this->displayName = $this->l('Esprit Eleve - Home sections');
        $this->description = $this->l('Affiche les sections de contenu éditorial sur la page d\'accueil.');
        $this->confirmUninstall = $this->l('Êtes-vous sûr de vouloir désinstaller ce module ?');
    }

    public function install()
    {
        return parent::install()
            && $this->registerHook('displayHome');
    }

    public function hookDisplayHome($params)
    {
        return $this->display(__FILE__, 'views/templates/hook/displayHome.tpl');
    }
}
