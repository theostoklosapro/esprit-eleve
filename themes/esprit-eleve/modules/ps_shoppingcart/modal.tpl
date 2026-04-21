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

{* Function to show product line *}
{function name="product_line" product=null}
  <div class="blockcart-modal-product">
    {if isset($product.cover) && !empty($product.cover)}
      <picture>
        {if !empty($product.cover.bySize.medium_default.sources.avif)}
            <source srcset="{$product.cover.bySize.medium_default.sources.avif} 1x, {$product.cover.bySize.medium_default_2x.sources.avif} 2x" type="image/avif">
        {/if}
        {if !empty($product.cover.bySize.medium_default.sources.webp)}
            <source srcset="{$product.cover.bySize.medium_default.sources.webp} 1x, {$product.cover.bySize.medium_default_2x.sources.webp} 2x" type="image/webp">
        {/if}
          <img
          src="{$product.cover.bySize.medium_default.url}"
          srcset="{$product.cover.bySize.medium_default_2x.url} 2x"
          {if !empty($product.cover.legend)}
              alt="{$product.cover.legend}"
              title="{$product.cover.legend}"
          {else}
              alt="{$product.name}"
          {/if}
        >
      </picture>
    {elseif isset($urls.no_picture_image)}
      <picture>
        {if !empty($urls.no_picture_image.bySize.medium_default.sources.avif)}
            <source srcset="{$urls.no_picture_image.bySize.medium_default.sources.avif} 1x, {$urls.no_picture_image.bySize.medium_default_2x.sources.avif} 2x" type="image/avif">
        {/if}
        {if !empty($urls.no_picture_image.bySize.medium_default.sources.webp)}
            <source srcset="{$urls.no_picture_image.bySize.medium_default.sources.webp} 1x, {$urls.no_picture_image.bySize.medium_default_2x.sources.webp} 2x" type="image/webp">
        {/if}
        <img
          src="{$urls.no_picture_image.bySize.medium_default.url}"
          srcset="{$urls.no_picture_image.bySize.medium_default_2x.url} 2x"
          alt="{$product.name}"
        />
      </picture>
    {/if}
    <div>
      <span>{$product.name}</span>
      {if $product.attributes|@count}
        <div class="product-attributes">
          {foreach from=$product.attributes item="property_value" key="property"}
            <div class="small">
              {l s='%label%:' sprintf=['%label%' => $property] d='Shop.Theme.Global'} {$property_value}
            </div>
          {/foreach}
        </div>
      {/if}
      <div class="modal-product-qty">
        {l s='Quantity:' d='Shop.Theme.Checkout'} {$product.cart_quantity}
      </div>

      <div class="product-price">
        {if $product.has_discount}
          <span class="regular-price">{$product.regular_price}</span>
          {* {if $product.discount_type === 'percentage'}
              <span class="discount discount-percentage">-{$product.discount_percentage_absolute}</span>
          {else}
              <span class="discount discount-amount">-{$product.discount_to_display}</span>
          {/if} *}
        {/if}
        <span class="price fw-700{if $product.has_discount} current-price-discount{/if}">{$product.price}</span>
        {if $product.unit_price_full}
          <div>{$product.unit_price_full}</div>
        {/if}
      </div>
    </div>
    {hook h='displayProductPriceBlock' product=$product type="unit_price"}
  </div>
{/function}

<div id="blockcart-modal" class="modal fade blockcart-modal" tabindex="-1" role="dialog" aria-labelledby="blockcart-modal-label" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      {* <div class="modal-header"> *}
      {* </div> *}
      <div class="modal-body">
        <button type="button" class="close" data-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
          <i class="icon-close"></i>
        </button>
        <p class="h3 modal-title" id="blockcart-modal-label">
          <i class="icon-check"></i>
          {l s='Le produit a bien été ajouté au panier' d='Shop.Theme.Checkout'}
        </p>

        {product_line product=$product}
        {hook h='displayCartModalContent' product=$product}

        <div class="blockcart-modal-cart">
          {if $cart.products_count > 1}
            <p class="h5">{l s='Il y a %products_count% articles dans votre panier.' sprintf=['%products_count%' => $cart.products_count] d='Shop.Theme.Checkout'}</p>
          {else}
            <p class="h5">{l s='Il y a %product_count% article dans votre panier.' sprintf=['%product_count%' =>$cart.products_count] d='Shop.Theme.Checkout'}</p>
          {/if}

          <div class="cart-summary-line">
            <span>{l s='Subtotal' d='Shop.Theme.Checkout'}</span>
            <span class="text-right value">{$cart.subtotals.products.value}</span>
          </div>

          <div class="cart-summary-line">
            <span>{l s='Shipping' d='Shop.Theme.Checkout'}</span>
            <span class="text-right value">{$cart.subtotals.shipping.value} {hook h='displayCheckoutSubtotalDetails' subtotal=$cart.subtotals.shipping}</span>
          </div>

          {if !$configuration.display_prices_tax_incl && $configuration.taxes_enabled}
            <div class="cart-summary-line">
              <span>{$cart.totals.total.label}&nbsp;{$cart.labels.tax_short}</span>
              <span>{$cart.totals.total.value}</span>
            </div>
            <div class="cart-summary-line cart-total">
              <span class="font-title">{$cart.totals.total_including_tax.label}</span>
              <span class="text-right value">{$cart.totals.total_including_tax.value}</span>
            </div>
          {else}
            <div class="cart-summary-line cart-total">
              <span class="font-title">{$cart.totals.total.label}&nbsp;{if $configuration.taxes_enabled}{$cart.labels.tax_short}{/if}</span>
              <span class="text-right value">{$cart.totals.total.value}</span>
            </div>
          {/if}

          {if $cart.subtotals.tax}
            <p class="product-tax small">{l s='%label%:' sprintf=['%label%' => $cart.subtotals.tax.label] d='Shop.Theme.Global'}&nbsp;<span class="value">{$cart.subtotals.tax.value}</span></p>
          {/if}
        </div>

        <button type="button" class="btn btn-dotted w-100" data-dismiss="modal"><i class="icon-chevron-left"></i> {l s='Continue shopping' d='Shop.Theme.Actions'}</button>
        <a href="{$cart_url}" class="btn btn-primary mt-3 w-100">{l s='Proceed to checkout' d='Shop.Theme.Actions'} <i class="icon-chevron-right"></i></a>

        <div class="blockcart-modal-cart-products">
          <p class="h3">{l s='Votre panier' d='Shop.Theme.Checkout'}</p>
          {foreach from=$cart.products item=cart_product}
            {product_line product=$cart_product}
          {/foreach}
        </div>
      </div>
      {* <div class="modal-footer">
        <button type="button" class="btn btn-dotted" data-dismiss="modal"><i class="icon-chevron-left"></i> {l s='Continue shopping' d='Shop.Theme.Actions'}</button>
        <a href="{$cart_url}" class="btn btn-primary">{l s='Proceed to checkout' d='Shop.Theme.Actions'} <i class="icon-chevron-right"></i></a>
      </div> *}
    </div>
  </div>
</div>
