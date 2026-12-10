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
{block name='header_banner'}
    <div class="header-banner">
        {hook h='displayBanner'}
    </div>
{/block}

{* {block name='header_top'}
    <nav class="header-top">
      <div class="container">
        <div class="row">
            <div class="col-md-4 col-xs-12" id="_desktop_contact_link">
                {hook h='displayNav1'}
                <a href="{$urls.pages.contact}">{l s='Nous contacter' d='Shop.Theme.Global'}</a>
            </div>
            <div class="col-md-8 header-top-right">
                {hook h='displayNav2'}
                {hook h='displayTop'}
            </div>
        </div>
      </div>
    </nav>
{/block} *}

{block name='header_nav'}
  <div class="header-nav">
    <div class="container">
        <div class="row align-items-center">
        <div class="col-md-3 col-6">
          {if $shop.logo}
            <a href="{$urls.pages.index}" class="logo-link">
              <img
              class="logo"
              src="{$shop.logo}"
              alt="{$shop.name}">
              <p class="h3 mb-0">ESPRIT ÉLEVÉ</p>
            </a>
          {/if}
        </div>
        <div class="header-nav-right col-md-9 col-6">
          {hook h='displayNavFullWidth'}
          {* <button class="btn btn-small btn-icon-only btn-secondary-dark open-search d-none d-lg-block animation-rise-and-fall">
              <i class="icon-search animated-icon"></i>
              <span class="sr-only">{l s='Recherche' d='Shop.Theme.Catalog'}</span>
          </button> *}
        </div>
      </div>
    </div>
  </div>
  <div class="header-search">
      <div class="container" id="_desktop_header_search">
          {hook h='displaySearch'}
      </div>
  </div>
{/block}