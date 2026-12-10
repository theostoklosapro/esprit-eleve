{**
 * 2007-2019 PrestaShop and Contributors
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
 * needs please refer to https://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2019 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}
{block name='order_confirmation_table'}
  <table class="table table-products d-none d-lg-table">
    {foreach from=$products item=product}
      <tr>
        <td class="table-products-img">
          {if isset($product.cover) && !empty($product.cover)}
            <picture>
              {if !empty($product.default_image.bySize.medium_default.sources.avif)}
                <source srcset="{$product.default_image.bySize.medium_default.sources.avif} 1x, {$product.default_image.bySize.medium_default_2x.sources.avif} 2x" type="image/avif">
              {/if}
              {if !empty($product.default_image.bySize.medium_default.sources.webp)}
                <source srcset="{$product.default_image.bySize.medium_default.sources.webp} 1x, {$product.default_image.bySize.medium_default_2x.sources.webp} 2x" type="image/webp">
              {/if}
              <img src="{$product.default_image.bySize.medium_default.url}" srcset="{$product.default_image.bySize.medium_default_2x.url} 2x" alt="{$product.name}"/>
            </picture>
          {elseif isset($urls.no_picture_image)}
            <picture>
              {if !empty($urls.no_picture_image.bySize.medium_default.sources.avif)}
                <source srcset="{$urls.no_picture_image.bySize.medium_default.sources.avif} 1x, {$urls.no_picture_image.bySize.medium_default_2x.sources.avif} 2x" type="image/avif">
              {/if}
              {if !empty($urls.no_picture_image.bySize.medium_default.sources.webp)}
                <source srcset="{$urls.no_picture_image.bySize.medium_default.sources.webp} 1x, {$urls.no_picture_image.bySize.medium_default_2x.sources.webp} 2x" type="image/webp">
              {/if}
              <img src="{$urls.no_picture_image.bySize.medium_default.url}" srcset="{$urls.no_picture_image.bySize.medium_default_2x.url} 2x" alt="{$product.name}"/>
            </picture>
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
            {foreach from=$product.customizations item="customization"}
              <div class="customization">
                <a href="#" class="link-border small" data-toggle="modal" data-target="#product-customizations-modal-{$customization.id_customization}">{l s='Product customization' d='Shop.Theme.Catalog'}</a>
              </div>
              <div class="modal fade customization-modal" id="product-customizations-modal-{$customization.id_customization}" tabindex="-1" role="dialog" aria-hidden="true">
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
                        <div class="row mb-4">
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
        <td class="table-products-total text-right">{$product.total}</td>
      </tr>
    {/foreach}

    <tfoot>
      {foreach $subtotals as $line}
        {if isset($line.value) && !empty($line.value)}
          <tr class="table-products-subtotal-line line-{$line.type}">
            <td colspan="3">
              {$line.label}
            </td>
            <td class="text-right value">{$line.value}</td>
          </tr>
        {/if}
      {/foreach}

      {if !$configuration.display_prices_tax_incl && $configuration.taxes_enabled}
        <tr class="line-total">
          <td colspan="3" class="font-title">{$totals.total.label}&nbsp;{$labels.tax_short}</td>
          <td class="text-right value">{$totals.total.value}</td>
        </tr>

        <tr class="table-products-subtotal-line">
          <td colspan="3">{$totals.total_including_tax.label}</td>
          <td class="text-right value">{$totals.total_including_tax.value}</td>
        </tr>
      {else}
        <tr class="line-{$totals.total.type}">
          <td colspan="3" class="font-title">{$totals.total.label}&nbsp;{if $configuration.taxes_enabled}{$labels.tax_short}{/if}</td>
          <td class="text-right value">{$totals.total.value}</td>
        </tr>
      {/if}

      {if $subtotals.tax && $subtotals.tax.label !== null}
        <tr class="taxes table-products-subtotal-line">
          <td colspan="3">{l s='%label%:' sprintf=['%label%' => $subtotals.tax.label] d='Shop.Theme.Global'}</td>
          <td class="text-right value">{$subtotals.tax.value}</td>
        </tr>
      {/if}
    </tfoot>
  </table>

  <div class="order-items table-resp d-lg-none">
    {foreach from=$products item=product}
      <div class="order-item table-resp-item">
        <div class="row align-items-center">
          <div class="col-sm-2 col-4 table-products-img">
            {if isset($product.default_image) && !empty($product.default_image)}
              <picture>
                {if !empty($product.default_image.bySize.medium_default.sources.avif)}
                  <source srcset="{$product.default_image.bySize.medium_default.sources.avif} 1x, {$product.default_image.bySize.medium_default_2x.sources.avif} 2x" type="image/avif">
                {/if}
                {if !empty($product.default_image.bySize.medium_default.sources.webp)}
                  <source srcset="{$product.default_image.bySize.medium_default.sources.webp} 1x, {$product.default_image.bySize.medium_default_2x.sources.webp} 2x" type="image/webp">
                {/if}
                <img src="{$product.default_image.bySize.medium_default.url}" srcset="{$product.default_image.bySize.medium_default_2x.url} 2x" alt="{$product.name}"/>
              </picture>
            {elseif isset($urls.no_picture_image)}
              <picture>
                {if !empty($urls.no_picture_image.bySize.medium_default.sources.avif)}
                  <source srcset="{$urls.no_picture_image.bySize.medium_default.sources.avif} 1x, {$urls.no_picture_image.bySize.medium_default_2x.sources.avif} 2x" type="image/avif">
                {/if}
                {if !empty($urls.no_picture_image.bySize.medium_default.sources.webp)}
                  <source srcset="{$urls.no_picture_image.bySize.medium_default.sources.webp} 1x, {$urls.no_picture_image.bySize.medium_default_2x.sources.webp} 2x" type="image/webp">
                {/if}
                <img src="{$urls.no_picture_image.bySize.medium_default.url}" srcset="{$urls.no_picture_image.bySize.medium_default_2x.url} 2x" alt="{$product.name}"/>
              </picture>
            {/if}
          </div>
          <div class="col-sm-6 col-8 table-products-text">
            <p>{$product.name}</p>
            {if $product.reference}
              <div class="xsmall fw-600">{l s='Reference' d='Shop.Theme.Catalog'}: {$product.reference}</div>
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
            <p>{$product.price}</p>
          </div>
          <div class="col-sm-2 col-6 table-products-qty mt-3 mt-lg-0">
            <span>
              {if $product.customizations}
                {foreach $product.customizations as $customization}
                  {$customization.quantity}
                {/foreach}
              {else}
                {$product.quantity}
              {/if}
            </span>
          </div>
          <div class="col-sm-2 col-6 text-right">
            {$product.total}
          </div>
        </div>
      </div>
    {/foreach}
    
    <div class="table-resp-item">
      {foreach $subtotals as $line}
        {if isset($line.value) && !empty($line.value)}
          <div class="order-subtotal row">
            <div class="col-8">{$line.label}</div>
            <div class="col-4 text-right value">{$line.value}</div>
          </div>
        {/if}
      {/foreach}
    </div>

    {if !$configuration.display_prices_tax_incl && $configuration.taxes_enabled}
      <div class="order-total table-resp-item row">
        <div class="col-8 font-title">{$totals.total.label}&nbsp;{$labels.tax_short}</div>
        <div class="col-4 text-right value">{$totals.total.value}</div>
      </div>

      <div class="order-subtotal table-resp-item row">
        <div class="col-8">{$totals.total_including_tax.label}</div>
        <div class="col-4 text-right value">{$totals.total_including_tax.value}</div>
      </div>
    {else}
      <div class="table-resp-item row order-{$totals.total.type}">
        <div class="col-8 font-title">{$totals.total.label}&nbsp;{if $configuration.taxes_enabled}{$labels.tax_short}{/if}</div>
        <div class="col-4 text-right value">{$totals.total.value}</div>
      </div>
    {/if}

    {if $subtotals.tax && $subtotals.tax.label !== null}
      <div class="order-subtotal table-resp-item row">
        <div class="col-8">{l s='%label%:' sprintf=['%label%' => $subtotals.tax.label] d='Shop.Theme.Global'}</div>
        <div class="col-4 text-right value">{$subtotals.tax.value}</div>
      </div>
    {/if}
  </div>
{/block}
