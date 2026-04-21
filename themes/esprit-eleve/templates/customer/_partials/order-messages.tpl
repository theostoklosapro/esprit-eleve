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
{block name='order_messages_table'}
  {if $order.messages}
    <h2>{l s='Messages' d='Shop.Theme.Customeraccount'}</h2>
    <div class="table-resp">
      {foreach from=$order.messages item=message}
        <div class="table-resp-item">
          <div class="row">
            <div class="col-lg-3 col-md-4">
              {$message.name}<br/>
              {$message.message_date}
            </div>
            <div class="col-lg-9 col-md-8 mt-3 mt-md-0">
              {$message.message nofilter}
            </div>
          </div>
        </div>
      {/foreach}
    </div>
  {/if}
{/block}

{block name='order_message_form'}
  <section class="order-message-form">
    <form class="needs-validation" action="{$urls.pages.order_detail}" method="post" novalidate autocomplete="off">
      <h2>{l s='Add a message' d='Shop.Theme.Customeraccount'}</h2>
      <p class="small opacity-05">{l s='If you would like to add a comment about your order, please write it in the field below.' d='Shop.Theme.Customeraccount'}</p>

      <div class="form-fields">
        <div class="form-group">
          <label for="id_product_msg">{l s='Product' d='Shop.Forms.Labels'}</label>
          <div class="select-replace">
            <select id="id_product_msg" name="id_product">
              <option value="0">-</option>
              {foreach from=$order.products item=product}
                <option value="{$product.id_product}">{$product.name}</option>
              {/foreach}
            </select>
            <span class="select-replace-value">
              -
            </span>
            <div class="select-replace-drop">
              <span data-value="0" data-label="-">-</span>
              {foreach from=$order.products item=product}
                <span data-value="{$product.id_product}" data-label="{$product.name}">{$product.name}</span>
              {/foreach}
            </div>
          </div>
        </div>

        <div class="form-group">
          <label for="msgText">{l s='Message' d='Shop.Forms.Labels'}</label>
          <textarea rows="3" name="msgText" class="form-control" id="msgText" required></textarea>
          <div class="invalid-feedback js-invalid-feedback-browser"></div>
        </div>
        <input type="hidden" name="id_order" value="{$order.details.id}">
        <button type="submit" name="submitMessage" class="btn btn-primary form-control-submit">
          {l s='Envoyer le message' d='Shop.Theme.Actions'}
          <i class="icon-chevron-right"></i>
        </button>
      </div>
    </form>
  </section>
{/block}
