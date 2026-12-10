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
<div class="product-line row no-gutters">
    <div class="col-md-7 col-12">
        <div class="product-line-left">
            <div class="product-line-img">
                <a href="{$product.url}">
                    {if $product.default_image}
                        <picture>
                            {if !empty($product.default_image.bySize.cart_default.sources.avif)}
                                <source srcset="{$product.default_image.bySize.cart_default.sources.avif} 1x, {$product.default_image.bySize.cart_default_2x.sources.avif} 2x" type="image/avif">
                            {/if}
                            {if !empty($product.default_image.bySize.cart_default.sources.webp)}
                                <source srcset="{$product.default_image.bySize.cart_default.sources.webp} 1x, {$product.default_image.bySize.cart_default_2x.sources.webp} 2x" type="image/webp">
                            {/if}
                            <img src="{$product.default_image.bySize.cart_default.url}" srcset="{$product.default_image.bySize.cart_default_2x.url} 2x" alt="{$product.name|escape:'quotes'}">
                        </picture>
                    {elseif isset($urls.no_picture_image)}
                        <picture>
                            {if !empty($urls.no_picture_image.bySize.cart_default.sources.avif)}
                                <source srcset="{$urls.no_picture_image.bySize.cart_default.sources.avif} 1x, {$urls.no_picture_image.bySize.cart_default_2x.sources.avif} 2x" type="image/avif">
                            {/if}
                            {if !empty($urls.no_picture_image.bySize.cart_default.sources.webp)}
                                <source srcset="{$urls.no_picture_image.bySize.cart_default.sources.webp} 1x, {$urls.no_picture_image.bySize.cart_default_2x.sources.webp} 2x" type="image/webp">
                            {/if}
                            <img src="{$urls.no_picture_image.bySize.cart_default.url}" srcset="{$urls.no_picture_image.bySize.cart_default_2x.url} 2x" alt="{$product.name|escape:'quotes'}"/>
                        </picture>
                    {/if}
                </a>
            </div>
            <div class="product-line-infos">
                <a href="{$product.url}" data-id_customization="{$product.id_customization|intval}">{$product.name}</a>
                {if $product.attributes|@count > 0}
                    <div class="product-line-attributes">
                        {foreach from=$product.attributes key="attribute" item="value"}
                            <div class="xsmall fw-600">
                                {$attribute} : {$value}
                            </div>
                        {/foreach}
                    </div>
                {/if}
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
                        <div class="unit-price-cart">{$product.unit_price_full}</div>
                    {/if}
                </div>
                {if is_array($product.customizations) && $product.customizations|count}
                    {block name='cart_detailed_product_line_customization'}
                        <div class="mt-3">
                        {foreach from=$product.customizations item="customization"}
                            <a href="#" class="link-border" data-toggle="modal" data-target="#product-customizations-modal-{$customization.id_customization}">{l s='Product customization' d='Shop.Theme.Catalog'}</a>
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
                        </div>
                    {/block}
                {/if}
            </div>
        </div>
    </div>

    <div class="col-md-5 col-12">
        <div class="product-line-actions">
            {if isset($product.is_gift) && $product.is_gift}
                <span class="gift-quantity">{$product.quantity}</span>
            {else}
                <div>
                    <label for="cart_quantity_{$key}" class="d-none">Quantité</label>
                    <input
                        id="cart_quantity_{$key}"
                        class="js-cart-line-product-quantity"
                        data-down-url="{$product.down_quantity_url}"
                        data-up-url="{$product.up_quantity_url}"
                        data-update-url="{$product.update_quantity_url}"
                        data-product-id="{$product.id_product}"
                        type="number"
                        value="{$product.quantity}"
                        name="product-quantity-spin"
                        min="{$product.minimal_quantity}"
                        hidden
                    />
                </div>
            {/if}
            <span class="product-price fw-700">
                {if isset($product.is_gift) && $product.is_gift}
                    {l s='Gift' d='Shop.Theme.Checkout'}
                {else}
                    {$product.total}
                {/if}
            </span>
            <div>
                {if !isset($product.is_gift) || !$product.is_gift}
                    <a
                        rel                         = "nofollow"
                        href                        = "{$product.remove_from_cart_url}"
                        data-link-action            = "delete-from-cart"
                        data-id-product             = "{$product.id_product|escape:'javascript'}"
                        data-id-product-attribute   = "{$product.id_product_attribute|escape:'javascript'}"
                        data-id-customization   	= "{$product.id_customization|escape:'javascript'}"
                    >
                        <i class="icon-trash"></i>
                        <span class="sr-only">{l s='Remove' d='Shop.Theme.Actions'}</span>
                    </a>
                {/if}

                {block name='hook_cart_extra_product_actions'}
                    {hook h='displayCartExtraProductActions' product=$product}
                {/block}
            </div>
        </div>
    </div>
</div>