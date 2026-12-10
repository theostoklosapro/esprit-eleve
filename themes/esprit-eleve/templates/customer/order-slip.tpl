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
  {l s='Credit slips' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  <p class="small text-center opacity-05">{l s='Credit slips you have received after canceled orders.' d='Shop.Theme.Customeraccount'}</p>
  {if $credit_slips}
    <table class="table table-order-slip d-none d-lg-table">
      <thead>
        <tr>
          <th>{l s='Order' d='Shop.Theme.Customeraccount'}</th>
          <th>{l s='Credit slip' d='Shop.Theme.Customeraccount'}</th>
          <th>{l s='Date issued' d='Shop.Theme.Customeraccount'}</th>
          <th class="text-right">{l s='View credit slip' d='Shop.Theme.Customeraccount'}</th>
        </tr>
      </thead>
      <tbody>
        {foreach from=$credit_slips item=slip}
          <tr>
            <td><a class="link-border" href="{$slip.order_url_details}" data-link-action="view-order-details">{$slip.order_reference}</a></td>
            <td scope="row">{$slip.credit_slip_number}</td>
            <td>{$slip.credit_slip_date}</td>
            <td class="text-right">
              <a class="link-border" href="{$slip.url}">
                {l s='View credit slip' d='Shop.Theme.Customeraccount'}
              </a>
            </td>
          </tr>
        {/foreach}
      </tbody>
    </table>
    <div class="credit-slips table-resp d-lg-none">
      {foreach from=$credit_slips item=slip}
        <div class="credit-slip table-resp-item">
          <p>
            <strong>{l s='Order' d='Shop.Theme.Customeraccount'} : </strong>
            <a class="link-border" href="{$slip.order_url_details}" data-link-action="view-order-details">{$slip.order_reference}</a>
          </p>
          <p>
            <strong>{l s='Credit slip' d='Shop.Theme.Customeraccount'} : </strong>
            {$slip.credit_slip_number}
          </p>
          <p>
            <strong>{l s='Date issued' d='Shop.Theme.Customeraccount'} : </strong>
            {$slip.credit_slip_date}
          </p>
          <p>
            <a class="link-border" href="{$slip.url}">{l s='View credit slip' d='Shop.Theme.Customeraccount'}</a>
          </p>
        </div>
      {/foreach}
    </div>
  {/if}
{/block}
