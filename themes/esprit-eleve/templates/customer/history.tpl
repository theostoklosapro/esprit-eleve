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
  {l s='Order history' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  <p class="small text-center opacity-05 mb-0">{l s='Here are the orders you\'ve placed since your account was created.' d='Shop.Theme.Customeraccount'}</p>

  {if $orders}
    <table class="table d-none d-lg-table">
      <thead>
        <tr>
          <th>{l s='Numéro de commande' d='Shop.Theme.Checkout'}</th>
          <th>{l s='Date' d='Shop.Theme.Checkout'}</th>
          <th>{l s='Total price' d='Shop.Theme.Checkout'}</th>
          <th>{l s='Payment' d='Shop.Theme.Checkout'}</th>
          <th>{l s='Statut' d='Shop.Theme.Checkout'}</th>
          <th>{l s='Invoice' d='Shop.Theme.Checkout'}</th>
          <th>&nbsp;</th>
        </tr>
      </thead>
      <tbody>
        {foreach from=$orders item=order}
          <tr>
            <th scope="row">{$order.details.reference}</th>
            <td>{$order.details.order_date}</td>
            <td>{$order.totals.total.value}</td>
            <td>{$order.details.payment}</td>
            <td>
              <span
                class="badge badge-pill {$order.history.current.contrast}"
                style="background-color:{$order.history.current.color}"
              >
                {$order.history.current.ostate_name}
              </span>
            </td>
            <td class="text-sm-center">
              {if $order.details.invoice_url}
                <a href="{$order.details.invoice_url}">
                  <i class="icon-download"></i>
                </a>
              {else}
                -
              {/if}
            </td>
            <td class="order-actions">
              <a class="link-border" href="{$order.details.details_url}" data-link-action="view-order-details">{l s='Details' d='Shop.Theme.Customeraccount'}</a>
              {if $order.details.reorder_url}
                <a class="link-border" href="{$order.details.reorder_url}">{l s='Recommander' d='Shop.Theme.Actions'}</a>
              {/if}
            </td>
          </tr>
        {/foreach}
      </tbody>
    </table>

    <div class="orders table-resp d-lg-none">
      {foreach from=$orders item=order}
        <div class="order table-resp-item">
          <p><strong>{l s='Commande' d='Shop.Theme.Checkout'} :</strong> {$order.details.reference}</p>
          <p class="date"><strong>{l s='Date' d='Shop.Theme.Customeraccount'} :</strong> {$order.details.order_date}</p>
          <p class="total"><strong>{l s='Total' d='Shop.Theme.Customeraccount'} :</strong> {$order.totals.total.value}</p>
          <p class="status">
            <span
              class="badge label-badge {$order.history.current.contrast}"
              style="background-color:{$order.history.current.color}"
            >
              {$order.history.current.ostate_name}
            </span>
          </p>
          <p class="table-resp-item-links">
            <a class="link-border" href="{$order.details.details_url}" data-link-action="view-order-details">
              {l s='Details' d='Shop.Theme.Customeraccount'}
            </a>
            {if $order.details.reorder_url}
              <a class="link-border" href="{$order.details.reorder_url}">
                {l s='Recommander' d='Shop.Theme.Actions'}
              </a>
            {/if}
          </p>
        </div>
      {/foreach}
    </div>
  {/if}
{/block}
