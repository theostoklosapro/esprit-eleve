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

{block name='page_title'}
  {l s='Order details' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  {block name='order_infos'}
    <section class="order-detail-infos">
      <p>
        {l
          s='Order Reference %reference% - placed on %date%'
          d='Shop.Theme.Customeraccount'
          sprintf=['%reference%' => $order.details.reference, '%date%' => $order.details.order_date]
        }
      </p>
      <p>{l s='Carrier' d='Shop.Theme.Checkout'} : {$order.carrier.name}</p>
      <p>{l s='Payment method' d='Shop.Theme.Checkout'} : {$order.details.payment}</p>

      {if $order.details.recyclable}
        <p>{l s='You have given permission to receive your order in recycled packaging.' d='Shop.Theme.Customeraccount'}</p>
      {/if}

      {if $order.details.gift_message}
        <p>{l s='You have requested gift wrapping for this order.' d='Shop.Theme.Customeraccount'}</p>
        <p>{l s='Message' d='Shop.Theme.Customeraccount'} : {$order.details.gift_message nofilter}</p>
      {/if}

      <div class="order-detail-infos-btn">
        {if $order.details.invoice_url}
          <a href="{$order.details.invoice_url}" class="btn btn-dotted">
            {l s='Download your invoice as a PDF file.' d='Shop.Theme.Customeraccount'}
            <i class="icon-download"></i>
          </a>
        {/if}
        {if $order.details.reorder_url}
            <a href="{$order.details.reorder_url}" class="btn btn-primary">
              {l s='Reorder' d='Shop.Theme.Actions'}
              <i class="icon-chevron-right"></i>
            </a>
        {/if}
      </div>
    </section>
  {/block}

  {block name='order_history'}
    <section>
      <h2>{l s='Follow your order\'s status step-by-step' d='Shop.Theme.Customeraccount'}</h2>
      <table class="table">
        <thead>
          <tr>
            <th>{l s='Date' d='Shop.Theme.Global'}</th>
            <th>{l s='Status' d='Shop.Theme.Global'}</th>
          </tr>
        </thead>
        <tbody>
          {foreach from=$order.history item=state}
            <tr>
              <td>{$state.history_date}</td>
              <td>
                <span class="badge badge-pill {$state.contrast}" style="background-color:{$state.color}">
                  {$state.ostate_name}
                </span>
              </td>
            </tr>
          {/foreach}
        </tbody>
      </table>
    </section>
  {/block}

  {block name='order_detail'}
    <section>
      <h2>{l s='Détails de la commande' d='Shop.Theme.Customeraccount'}</h2>
      {if $order.details.is_returnable}
        {include file='customer/_partials/order-detail-return.tpl'}
      {else}
        {include file='customer/_partials/order-detail-no-return.tpl'}
      {/if}
    </section>
  {/block}

  {$HOOK_DISPLAYORDERDETAIL nofilter}

  {block name='addresses'}
    <div class="order-detail-addresses row">
      {if $order.addresses.delivery}
        <div class="col-lg-6 col-xl-4">
          <article id="delivery-address" class="card h-100">
            <p>
              <span class="font-title fw-500">{l s='Adresse de livraison' d='Shop.Theme.Checkout'}</span><br>
              {$order.addresses.delivery.alias}
            </p>
            <address class="mb-0">
              {$order.addresses.delivery.formatted nofilter}
            </address>
          </article>
        </div>
      {/if}

      <div class="col-lg-6 col-xl-4">
        <article id="invoice-address" class="card h-100">
          <p>
            <span class="font-title fw-500">{l s='Adresse de facturation' d='Shop.Theme.Checkout'}</span><br>
            {$order.addresses.invoice.alias}
          </p>
          <address class="mb-0">
            {$order.addresses.invoice.formatted nofilter}
          </address>
        </article>
      </div>
    </div>
  {/block}

  {block name='order_carriers'}
    {if $order.shipping}
      <div>
        <h2>{l s='Informations de livraison' d='Shop.Theme.Customeraccount'}</h2>
        {if $order.follow_up}
          <div>
            <p>{l s='Click the following link to track the delivery of your order' d='Shop.Theme.Customeraccount'}</p>
            <a class="link-border" href="{$order.follow_up}">{$order.follow_up}</a>
          </div>
        {/if}
        <table class="table d-none d-lg-table">
          <thead>
            <tr>
              <th>{l s='Date' d='Shop.Theme.Global'}</th>
              <th>{l s='Carrier' d='Shop.Theme.Checkout'}</th>
              <th>{l s='Weight' d='Shop.Theme.Checkout'}</th>
              <th>{l s='Shipping cost' d='Shop.Theme.Checkout'}</th>
              <th>{l s='Tracking number' d='Shop.Theme.Checkout'}</th>
            </tr>
          </thead>
          <tbody>
            {foreach from=$order.shipping item=line}
              <tr>
                <td>{$line.shipping_date}</td>
                <td>{$line.carrier_name}</td>
                <td>{$line.shipping_weight}</td>
                <td>{$line.shipping_cost}</td>
                <td>{$line.tracking nofilter}</td>
              </tr>
            {/foreach}
          </tbody>
        </table>
        <div class="shipping-lines table-resp d-lg-none">
          {foreach from=$order.shipping item=line}
            <div class="shipping-line table-resp-item">
              <p><strong>{l s='Date' d='Shop.Theme.Global'} : </strong>{$line.shipping_date}</p>
              <p><strong>{l s='Carrier' d='Shop.Theme.Checkout'} : </strong>{$line.carrier_name}</p>
              <p><strong>{l s='Weight' d='Shop.Theme.Checkout'} : </strong>{$line.shipping_weight}</p>
              <p><strong>{l s='Shipping cost' d='Shop.Theme.Checkout'} : </strong>{$line.shipping_cost}</p>
              <p><strong>{l s='Tracking number' d='Shop.Theme.Checkout'} : </strong>{$line.tracking nofilter}</p>
            </div>
          {/foreach}
        </div>
      </div>
    {/if}
  {/block}

  {block name='order_messages'}
    {include file='customer/_partials/order-messages.tpl'}
  {/block}
{/block}
