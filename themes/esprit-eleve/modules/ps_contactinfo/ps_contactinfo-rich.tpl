{**
 * 2007-2017 PrestaShop
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.txt.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to http://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2017 PrestaShop SA
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}

<div class="contact-rich">
  <p class="h2">{l s='Informations de la boutique' d='Shop.Theme.Global'}</p>
  <div class="row">
    <div class="contact-rich-item col-lg-12 col-md-6">
      <i class="icon-pinmap"></i>
      <p>{$contact_infos.address.formatted nofilter}</p>
    </div>
    {if $contact_infos.phone}
      <div class="contact-rich-item col-lg-12 col-md-6">
        <i class="material-icons">&#xE0CD;</i>
        <p>
          {l s='Call us:' d='Shop.Theme.Global'}<br/>
          <a href="tel:{$contact_infos.phone|replace:' ':''}">{$contact_infos.phone}</a>
        </p>
      </div>
    {/if}
    {if $contact_infos.email}
      <div class="contact-rich-item col-lg-12 col-md-6">
        <i class="icon-mail"></i>
        <p>
          {l s='Envoyez-nous un email à l\'adresse suivante' d='Shop.Theme.Global'} : <br/>
          {mailto address=$contact_infos.email encode="javascript"}
        </p>
      </div>
    {/if}
    {if $contact_infos.fax}
      <div class="contact-rich-item col-lg-12 col-md-6">
        <i class="material-icons">&#xE0DF;</i>
        <p>
          {l s='Fax:' d='Shop.Theme.Global'}<br/>
          {$contact_infos.fax}
        </p>
      </div>
    {/if}
  </div>
</div>
