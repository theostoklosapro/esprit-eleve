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
{block name='order_products_table'}
  <form class="order-return-form" id="order-return-form" action="{$urls.pages.order_follow}" method="post" novalidate autocomplete="off">
    <div class="d-none d-lg-block">
      <table class="table table-products return">
        <thead>
          <tr>
            <th class="head-checkbox">
              <span class="custom-checkbox">
                <label for="cb_check_all">
                  <input type="checkbox" id="cb_check_all">
                  <span class="checkbox-checked"></span>
                </label>
              </span>
            </th>
          </tr>
        </thead>
        {foreach from=$order.products item=product name=products}
          <tr>
            <td>
              {if !$product.customizations}
                <span id="_desktop_product_line_{$product.id_order_detail}">
                  <span class="custom-checkbox">
                    <label for="cb_{$product.id_order_detail}">
                      <input type="checkbox" id="cb_{$product.id_order_detail}" name="ids_order_detail[{$product.id_order_detail}]" value="{$product.id_order_detail}">
                      <span class="checkbox-checked"></span>
                    </label>
                  </span>
                </span>
              {else}
                {foreach $product.customizations  as $customization}
                  <span id="_desktop_product_customization_line_{$product.id_order_detail}_{$customization.id_customization}">
                    <span class="custom-checkbox">
                      <label for="cb_{$product.id_order_detail}">
                        <input type="checkbox" id="cb_{$product.id_order_detail}" name="customization_ids[{$product.id_order_detail}][]" value="{$customization.id_customization}">
                        <span class="checkbox-checked"></span>
                      </label>
                    </span>
                  </span>
                {/foreach}
              {/if}
            </td>

            <td class="table-products-img">
              {if isset($product.cover) && !empty($product.cover)}
                <img src="{$product.cover.medium.url}" alt="{$product.name}">
              {elseif isset($urls.no_picture_image)}
                <img src="{$urls.no_picture_image.medium.url}">
              {/if}
            </td>
            <td class="table-products-text">
              {if isset($product.download_link)}
                <p>
                  <a href="{$product.download_link}">
                    {$product.name}
                    (<i class="icon-download"></i>)
                  </a>
                </p>
              {else}
                <p>
                  {$product.name}
                </p>
              {/if}
                
              {if $product.reference}
                <p class="xsmall fw-600">
                  {l s='Reference' d='Shop.Theme.Catalog'}: {$product.reference}
                <p>
              {/if}
              
              {if $product.customizations}
                {foreach $product.customizations as $customization}
                  <div class="customization">
                    <a class="link-border" href="#" data-toggle="modal" data-target="#product-customizations-mobile-modal-{$customization.id_customization}">{l s='Product customization' d='Shop.Theme.Catalog'}</a>
                  </div>
                  <div class="modal fade customization-modal" id="product-customizations-mobile-modal-{$customization.id_customization}" tabindex="-1" role="dialog" aria-hidden="true">
                      <div class="modal-dialog" role="document">
                        <div class="modal-content">
                          <div class="modal-header">
                            <span class="modal-title">{l s='Product customization' d='Shop.Theme.Catalog'}</span>
                            <button type="button" class="close" data-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
                              <i class="icon-close"></i>
                            </button>
                          </div>
                          <div class="modal-body">
                            {foreach from=$customization.fields item="field"}
                              <div class="row">
                                <div class="col-sm-3 col-4">
                                  {$field.label}
                                </div>
                                <div class="col-sm-9 col-8">
                                  {if $field.type == 'text'}
                                    {if (int)$field.id_module}
                                      {$field.text nofilter}
                                    {else}
                                      {$field.text}
                                    {/if}
                                  {elseif $field.type == 'image'}
                                    <img src="{$field.image.small.url}">
                                  {/if}
                                </div>
                              </div>
                            {/foreach}
                          </div>
                        </div>
                      </div>
                    </div>
                {/foreach}
              {/if}
              
              <p>
                {$product.price}
              </p>
            </td>
            <td class="table-products-qty">
              <span class="xsmall">
                {if $product.customizations}
                  {foreach $product.customizations as $customization}
                    {$customization.quantity}
                  {/foreach}
                {else}
                  {$product.quantity}
                {/if}
              </span>
            </td>
            <td class="qty">
              {if !$product.customizations}
                {if $product.qty_returned > 0}
                  <p>
                    {l s='Produits retournés' d='Shop.Theme.Customeraccount'} : {$product.qty_returned}
                  </p>
                {/if}
                {if $product.quantity > $product.qty_returned}
                  <div id="_desktop_return_qty_{$product.id_order_detail}">
                    <div class="select-replace">
                      <select name="order_qte_input[{$product.id_order_detail}]">
                        {section name=quantity start=1 loop=$product.quantity+1-$product.qty_returned}
                          <option value="{$smarty.section.quantity.index}">{$smarty.section.quantity.index}</option>
                        {/section}
                      </select>
                      <span class="select-replace-value">
                        -
                      </span>
                      <div class="select-replace-drop">
                        {section name=quantity start=1 loop=$product.quantity+1-$product.qty_returned}
                          <span data-value="{$smarty.section.quantity.index}" data-label="{$smarty.section.quantity.index}">{$smarty.section.quantity.index}</span>
                        {/section}
                      </div>
                    </div>
                  </div>
                {/if}
              {else}
                {foreach $product.customizations as $customization}
                  <p>
                    {l s='Returned' d='Shop.Theme.Customeraccount'} : {$product.qty_returned}
                  </p>
                  <div id="_desktop_return_qty_{$product.id_order_detail}_{$customization.id_customization}">
                    <div class="select-replace">
                      <select name="customization_qty_input[{$customization.id_customization}]">
                        {section name=quantity start=1 loop=$customization.quantity+1}
                          <option value="{$smarty.section.quantity.index}">{$smarty.section.quantity.index}</option>
                        {/section}
                      </select>
                      <span class="select-replace-value">
                        -
                      </span>
                      <div class="select-replace-drop">
                        {section name=quantity start=1 loop=$customization.quantity+1}
                          <option data-value="{$smarty.section.quantity.index}" data-label="{$smarty.section.quantity.index}">{$smarty.section.quantity.index}</option>
                        {/section}
                      </div>
                    </div>
                  </div>
                {/foreach}
              {/if}
            </td>
            <td class="table-products-total text-right">{$product.total}</td>
          </tr>
        {/foreach}
        <tfoot>
          {foreach $order.subtotals as $line}
            {if $line.value}
              <tr class="table-products-subtotal-line line-{$line.type}">
                <td colspan="4">{$line.label}</td>
                <td colspan="2" class="text-right value">{$line.value}</td>
              </tr>
            {/if}
          {/foreach}
          <tr class="line-{$order.totals.total.type}">
            <td colspan="4" class="font-title">{$order.totals.total.label}</td>
            <td colspan="2" class="text-right value">{$order.totals.total.value}</td>
          </tr>
        </tfoot>
      </table>
    </div>

    <div class="order-items table-resp d-lg-none">
      {foreach from=$order.products item=product}
        <div class="order-item table-resp-item">
          <div class="row align-items-center">
            <div class="col-sm-1 col-2">
              <div class="checkbox">
                {if !$product.customizations}
                  <span id="_mobile_product_line_{$product.id_order_detail}"></span>
                {else}
                  {foreach $product.customizations  as $customization}
                    <span id="_mobile_product_customization_line_{$product.id_order_detail}_{$customization.id_customization}"></span>
                  {/foreach}
                {/if}
              </div>
            </div>
            <div class="col-sm-2 col-4 table-products-img">
              {if isset($product.cover) && !empty($product.cover)}
                <img src="{$product.cover.medium.url}" alt="{$product.name}">
              {elseif isset($urls.no_picture_image)}
                <img src="{$urls.no_picture_image.medium.url}">
              {/if}
            </div>
            <div class="col-sm-4 col-6 table-products-text">
              <div><label for="cb_{$product.id_order_detail}">{$product.name}</label></div>
              {if $product.customizations}
                {foreach $product.customizations as $customization}
                  <div class="customization">
                    <a class="link-border" href="#" data-toggle="modal" data-target="#product-customizations-mobile-modal-{$customization.id_customization}">{l s='Product customization' d='Shop.Theme.Catalog'}</a>
                  </div>
                  <div class="modal fade customization-modal" id="product-customizations-mobile-modal-{$customization.id_customization}" tabindex="-1" role="dialog" aria-hidden="true">
                      <div class="modal-dialog" role="document">
                        <div class="modal-content">
                          <div class="modal-header">
                            <span class="modal-title">{l s='Product customization' d='Shop.Theme.Catalog'}</span>
                            <button type="button" class="close" data-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
                              <i class="icon-close"></i>
                            </button>
                          </div>
                          <div class="modal-body">
                            {foreach from=$customization.fields item="field"}
                              <div class="row">
                                <div class="col-sm-3 col-4">
                                  {$field.label}
                                </div>
                                <div class="col-sm-9 col-8">
                                  {if $field.type == 'text'}
                                    {if (int)$field.id_module}
                                      {$field.text nofilter}
                                    {else}
                                      {$field.text}
                                    {/if}
                                  {elseif $field.type == 'image'}
                                    <img src="{$field.image.small.url}">
                                  {/if}
                                </div>
                              </div>
                            {/foreach}
                          </div>
                        </div>
                      </div>
                    </div>
                {/foreach}
              {/if}
              <p>{$product.price}</p>
            </div>
            <div class="col-sm-3 col-6 mt-3 table-products-qty mt-lg-0">
              <span>
                {if $product.customizations}
                  {foreach $product.customizations as $customization}
                    {$customization.quantity}
                  {/foreach}
                {else}
                  {$product.quantity}
                {/if}
              </span>
              {if $product.customizations}
                {foreach $product.customizations as $customization}
                  {if $product.qty_returned > 0}
                    <p class="mt-2">{l s='Returned' d='Shop.Theme.Customeraccount'}: {$product.qty_returned}</p>
                  {/if}
                  <div id="_mobile_return_qty_{$product.id_order_detail}_{$customization.id_customization}"></div>
                {/foreach}
              {else}
                {if $product.qty_returned > 0}
                  <p class="mt-2">{l s='Returned' d='Shop.Theme.Customeraccount'}: {$product.qty_returned}</p>
                {/if}
                {if $product.quantity > $product.qty_returned}
                  <div id="_mobile_return_qty_{$product.id_order_detail}"></div>
                {/if}
              {/if}
            </div>
            <div class="col-sm-2 col-6 text-right">
              {$product.total}
            </div>
          </div>
        </div>
      {/foreach}

      <div class="table-resp-item">
        {foreach $order.subtotals as $line}
          {if $line.value}
            <div class="order-subtotal row">
              <div class="col-8">{$line.label}</div>
              <div class="col-4 text-right value">{$line.value}</div>
            </div>
          {/if}
        {/foreach}
      </div>
      <div class="order-total table-resp-item row">
        <div class="col-8 font-title">{$order.totals.total.label}</div>
        <div class="col-4 text-right value">{$order.totals.total.value}</div>
      </div>
    </div>

    <div>
      <h2>{l s='Merchandise return' d='Shop.Theme.Customeraccount'}</h2>
      <p class="small opacity-05">{l s='If you wish to return one or more products, please mark the corresponding boxes and provide an explanation for the return. When complete, click the button below.' d='Shop.Theme.Customeraccount'}</p>
      <div class="form-fields">
        <div class="form-group">
          <textarea cols="67" rows="3" name="returnText" class="form-control" required></textarea>
          <div class="invalid-feedback js-invalid-feedback-browser"></div>
        </div>
      </div>
      <input type="hidden" name="id_order" value="{$order.details.id}">
      <button class="form-control-submit btn btn-primary" type="submit" name="submitReturnMerchandise">
        {l s='Request a return' d='Shop.Theme.Customeraccount'}
      </button>
    </div>
  </form>
{/block}
