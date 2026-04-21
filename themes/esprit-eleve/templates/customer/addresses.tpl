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
{extends file='customer/page.tpl'}

{block name='contentWrapperClass'}offset-xl-2 offset-lg-1 col-xl-8 col-lg-10 col-12{/block}

{block name='page_title'}
  {l s='Your addresses' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  <div class="row addresses-list card-list">
  {foreach $customer.addresses as $address}
    <div class="col-12 col-md-6">
      {block name='customer_address'}
        {include file='customer/_partials/block-address.tpl' address=$address}
      {/block}
    </div>
  {/foreach}
  </div>
{/block}

{block name='my_account_links'}
  {include file='customer/_partials/my-account-links.tpl'}
  <a class="btn btn-primary" href="{$urls.pages.address}" data-link-action="add-address">
    <span>{l s='Ajouter une nouvelle adresse' d='Shop.Theme.Actions'}</span>
    <i class="icon-chevron-right"></i>
  </a>
{/block}
