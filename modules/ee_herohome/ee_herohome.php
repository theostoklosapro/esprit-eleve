<?php
/**
 * Module Ee_Herohome
 * Bloc hero sur la page d'accueil : une image + un texte (WYSIWYG).
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

class Ee_Herohome extends Module
{
    const CONFIG_IMAGE = 'EE_HEROHOME_IMAGE';
    const CONFIG_TEXT = 'EE_HEROHOME_TEXT';

    const IMAGE_BASENAME = 'ee_herohome';

    public function __construct()
    {
        $this->name = 'ee_herohome';
        $this->tab = 'front_office_features';
        $this->version = '1.0.0';
        $this->author = 'Esprit Eleve';
        $this->need_instance = 0;
        $this->ps_versions_compliancy = ['min' => '1.7.0.0', 'max' => _PS_VERSION_];
        $this->bootstrap = true;

        parent::__construct();

        $this->displayName = $this->l('Esprit Eleve - Hero Home');
        $this->description = $this->l('Affiche une image et un texte personnalisable sur la page d\'accueil.');
        $this->confirmUninstall = $this->l('Êtes-vous sûr de vouloir désinstaller ce module ?');
    }

    public function install()
    {
        return parent::install()
            && $this->registerHook('displayHome')
            && Configuration::updateValue(self::CONFIG_TEXT, '', true);
    }

    public function uninstall()
    {
        foreach (glob($this->getImageDir() . self::IMAGE_BASENAME . '*') as $old) {
            @unlink($old);
        }

        return parent::uninstall()
            && Configuration::deleteByName(self::CONFIG_IMAGE)
            && Configuration::deleteByName(self::CONFIG_TEXT);
    }

    /**
     * Chemin absolu du dossier de stockage de l'image.
     */
    protected function getImageDir()
    {
        $dir = _PS_IMG_DIR_ . 'modules/' . $this->name . '/';
        if (!is_dir($dir)) {
            @mkdir($dir, 0755, true);
        }
        return $dir;
    }

    /**
     * URL publique du dossier de stockage de l'image.
     */
    protected function getImageBaseUrl()
    {
        return Tools::getShopDomainSsl(true)
            . __PS_BASE_URI__
            . 'img/modules/'
            . $this->name
            . '/';
    }

    public function getContent()
    {
        $output = '';

        if (Tools::isSubmit('submit' . $this->name)) {
            $output .= $this->postProcess();
        }

        return $output . $this->renderForm();
    }

    protected function postProcess()
    {
        $messages = '';

        // Texte WYSIWYG
        $text = Tools::getValue(self::CONFIG_TEXT, '');
        Configuration::updateValue(self::CONFIG_TEXT, $text, true);

        // Image upload
        if (isset($_FILES['EE_HEROHOME_IMAGE']) && !empty($_FILES['EE_HEROHOME_IMAGE']['name'])) {
            $file = $_FILES['EE_HEROHOME_IMAGE'];

            if ($file['error'] !== UPLOAD_ERR_OK) {
                return $this->displayError($this->l('Erreur lors de l\'upload de l\'image.'));
            }

            $allowedMimes = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
            $mime = function_exists('mime_content_type') ? mime_content_type($file['tmp_name']) : $file['type'];
            if (!in_array($mime, $allowedMimes, true)) {
                return $this->displayError($this->l('Format d\'image non supporté (JPG, PNG, WEBP, GIF).'));
            }

            $ext = pathinfo($file['name'], PATHINFO_EXTENSION);
            $ext = $ext ? strtolower($ext) : 'jpg';
            if ($ext === 'jpeg') {
                $ext = 'jpg';
            }

            $filenameX2 = self::IMAGE_BASENAME . '@2x.' . $ext;
            $filenameX1 = self::IMAGE_BASENAME . '.' . $ext;

            // Supprime d'éventuelles anciennes images (toutes extensions)
            foreach (glob($this->getImageDir() . self::IMAGE_BASENAME . '*') as $old) {
                @unlink($old);
            }

            $destX2 = $this->getImageDir() . $filenameX2;
            if (!move_uploaded_file($file['tmp_name'], $destX2)) {
                return $this->displayError($this->l('Impossible de déplacer le fichier uploadé.'));
            }

            // Génère la version x1 (moitié de la taille uploadée)
            $infos = getimagesize($destX2);
            if ($infos === false) {
                return $this->displayError($this->l('Impossible de lire les dimensions de l\'image.'));
            }
            $widthX1 = (int) floor($infos[0] / 2);
            $heightX1 = (int) floor($infos[1] / 2);
            $fileType = ($ext === 'jpg') ? 'jpeg' : $ext;

            if (!ImageManager::resize($destX2, $this->getImageDir() . $filenameX1, $widthX1, $heightX1, $fileType)) {
                return $this->displayError($this->l('Impossible de générer la version x1 de l\'image.'));
            }

            Configuration::updateValue(self::CONFIG_IMAGE, $filenameX1);
            $messages .= $this->displayConfirmation($this->l('Image mise à jour (x1 et x2 générées).'));
        }

        $messages .= $this->displayConfirmation($this->l('Configuration enregistrée.'));

        return $messages;
    }

    protected function renderForm()
    {
        $imageDesc = $this->l('Taille idéale minimum : 2880 × 800 px. Poids maximum recommandé : 500 ko.');
        $currentImage = Configuration::get(self::CONFIG_IMAGE);
        if ($currentImage && file_exists($this->getImageDir() . $currentImage)) {
            $imageDesc .= '<br><br><img src="' . $this->getImageBaseUrl() . $currentImage
                . '?t=' . time() . '" style="max-width:300px;height:auto;display:block;margin-top:8px;" alt="" />';
        }

        $fields_form = [
            'form' => [
                'legend' => [
                    'title' => $this->l('Configuration du bloc Hero Home'),
                    'icon' => 'icon-picture',
                ],
                'input' => [
                    [
                        'type' => 'file',
                        'label' => $this->l('Image'),
                        'name' => 'EE_HEROHOME_IMAGE',
                        'desc' => $imageDesc,
                    ],
                    [
                        'type' => 'textarea',
                        'label' => $this->l('Texte'),
                        'name' => self::CONFIG_TEXT,
                        'autoload_rte' => true,
                        'cols' => 60,
                        'rows' => 15,
                        'lang' => false,
                    ],
                ],
                'submit' => [
                    'title' => $this->l('Enregistrer'),
                    'class' => 'btn btn-default pull-right',
                ],
            ],
        ];

        $helper = new HelperForm();
        $helper->show_toolbar = false;
        $helper->table = $this->table;
        $helper->module = $this;
        $helper->default_form_language = (int) Configuration::get('PS_LANG_DEFAULT');
        $helper->identifier = $this->identifier;
        $helper->submit_action = 'submit' . $this->name;
        $helper->currentIndex = $this->context->link->getAdminLink('AdminModules', false)
            . '&configure=' . $this->name . '&tab_module=' . $this->tab . '&module_name=' . $this->name;
        $helper->token = Tools::getAdminTokenLite('AdminModules');
        $helper->tpl_vars = [
            'fields_value' => $this->getConfigFieldsValues(),
            'languages' => $this->context->controller->getLanguages(),
            'id_language' => $this->context->language->id,
        ];

        return $helper->generateForm([$fields_form]);
    }

    protected function getConfigFieldsValues()
    {
        return [
            self::CONFIG_TEXT => Configuration::get(self::CONFIG_TEXT),
            'EE_HEROHOME_IMAGE' => Configuration::get(self::CONFIG_IMAGE),
        ];
    }

    public function hookDisplayHome($params)
    {
        $imageX1Url = '';
        $imageX2Url = '';

        $imageX1 = Configuration::get(self::CONFIG_IMAGE);
        if ($imageX1 && file_exists($this->getImageDir() . $imageX1)) {
            $imageX1Url = $this->getImageBaseUrl() . $imageX1;

            $ext = pathinfo($imageX1, PATHINFO_EXTENSION);
            $imageX2 = self::IMAGE_BASENAME . '@2x.' . $ext;
            if (file_exists($this->getImageDir() . $imageX2)) {
                $imageX2Url = $this->getImageBaseUrl() . $imageX2;
            }
        }

        $this->context->smarty->assign([
            'ee_herohome_image' => $imageX1Url,
            'ee_herohome_image_2x' => $imageX2Url,
            'ee_herohome_text' => Configuration::get(self::CONFIG_TEXT),
        ]);

        return $this->display(__FILE__, 'views/templates/hook/displayHome.tpl');
    }
}
