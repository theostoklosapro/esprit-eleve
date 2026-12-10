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
<section id="order-summary-content" class="page-order-confirmation">
  <h3 class="text-center">{l s='Please check your order before payment' d='Shop.Theme.Checkout'}</h3>
  
  <h4>
    {l s='Addresses' d='Shop.Theme.Checkout'}
    {* <button class="step-edit btn btn-sm btn-link py-0" data-toggle="collapse" data-target="#checkout-addresses-step" aria-expanded="false" aria-controls="content-checkout-addresses-step">
      <i class="material-icons edit small">mode_edit</i> {l s='Edit' d='Shop.Theme.Actions'}
    </button> *}
  </h4>

  <div class="row mb-5">
    <div class="col-md-6">
      <div class="card-address">
        <div class="card-address-header">
          <p class="card-address-title">{l s='Your Delivery Address' d='Shop.Theme.Checkout'}</p>
          <div class="card-address-infos">
            {$customer.addresses[$cart.id_address_delivery]['formatted'] nofilter}
          </div>
        </div>
      </div>
    </div>
    <div class="col-md-6 mt-3 mt-md-0">
      <div class="card-address">
        <div class="card-address-header">
          <p class="card-address-title">{l s='Your Invoice Address' d='Shop.Theme.Checkout'}</p>
          <div class="card-address-infos">
            {$customer.addresses[$cart.id_address_invoice]['formatted'] nofilter}
          </div>
        </div>
      </div>
    </div>
  </div>

  <h4>
    {l s='Shipping Method' d='Shop.Theme.Checkout'}
    {* <button class="step-edit btn btn-sm btn-link py-0" data-toggle="collapse" data-target="#content-checkout-delivery-step" aria-expanded="false" aria-controls="content-checkout-delivery-step">
      <i class="material-icons edit small">mode_edit</i> {l s='Edit' d='Shop.Theme.Actions'}
    </button> *}
  </h4>

  <div class="checkout-option">
    <div class="row align-items-center">
      <div class="col-sm-5 col-12">
        {if $selected_delivery_option.logo}
          <img class="carrier-logo" src="{$selected_delivery_option.logo}" alt="{$selected_delivery_option.name}" />
        {/if}
        <span class="checkout-option-content-name">{$selected_delivery_option.name}</span>
      </div>
      <div class="col-sm-4 col-12">
        <span class="carrier-delay">{$selected_delivery_option.delay}</span>
      </div>
      <div class="col-sm-3 col-12 checkout-option-content-right">
        <span class="carrier-price fw-700">{$selected_delivery_option.price}</span>
      </div>
    </div>
  </div>

  {block name='order_confirmation_table'}
    {include file='checkout/_partials/order-final-summary-table.tpl'
      products=$cart.products
      products_count=$cart.products_count
      subtotals=$cart.subtotals
      totals=$cart.totals
      labels=$cart.labels
      add_product_link=true
    }
  {/block}
</section>
