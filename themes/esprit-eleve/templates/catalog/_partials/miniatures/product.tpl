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
{block name='product_miniature_item'}
    <article class="product-miniature js-product-miniature fade-in-from-bottom {if isset($class)}{$class}{else}col-xl-4 col-md-6{/if}" data-id-product="{$product.id_product}" data-id-product-attribute="{$product.id_product_attribute}">
        <div class="thumbnail-container">
            <a href="{$product.url}">
                {block name='product_flags'}
                    {include file='catalog/_partials/product-flags.tpl'}
                {/block}
                {block name='product_thumbnail'}
                    <div class="product-miniature-image product-image">
                        {if isset($product.cover) && !empty($product.cover)}
                            <picture>
                                {if !empty($product.cover.bySize.product_miniature.sources.avif)}
                                    <source srcset="{$product.cover.bySize.product_miniature.sources.avif} 1x, {$product.cover.bySize.product_miniature_2x.sources.avif} 2x" type="image/avif">
                                {/if}
                                {if !empty($product.cover.bySize.product_miniature.sources.webp)}
                                    <source srcset="{$product.cover.bySize.product_miniature.sources.webp} 1x, {$product.cover.bySize.product_miniature_2x.sources.webp} 2x" type="image/webp">
                                {/if}
                                <img
                                    src = "{$product.cover.bySize.product_miniature.url}"
                                    srcset = "{$product.cover.bySize.product_miniature_2x.url} 2x"
                                    alt = "{if !empty($product.cover.legend)}{$product.cover.legend}{else}{$product.name|truncate:30:'...'}{/if}"
                                    loading = "lazy"
                                />
                            </picture>
                        {elseif isset($urls.no_picture_image)}
                            <picture>
                                {if !empty($urls.no_picture_image.bySize.product_miniature.sources.avif)}
                                    <source srcset="{$urls.no_picture_image.bySize.product_miniature.sources.avif} 1x, {$urls.no_picture_image.bySize.product_miniature_2x.sources.avif} 2x" type="image/avif">
                                {/if}
                                {if !empty($urls.no_picture_image.bySize.product_miniature.sources.webp)}
                                    <source srcset="{$urls.no_picture_image.bySize.product_miniature.sources.webp} 1x, {$urls.no_picture_image.bySize.product_miniature_2x.sources.webp} 2x" type="image/webp">
                                {/if}
                                <img
                                    src = "{$urls.no_picture_image.bySize.product_miniature.url}"
                                    srcset = "{$urls.no_picture_image.bySize.product_miniature_2x.url} 2x"
                                    alt = "{$product.name|truncate:30:'...'}"
                                    loading = "lazy"  
                                />
                            </picture>
                        {/if}
                    </div>
                {/block}

                <div class="product-miniature-content">
                    {block name='product_name'}
                        {if in_array($page.page_name, ['best-sales','category','manufacturer','new-products','prices-drop','product-list','search','supplier'])}
                            <h2 class="p product-miniature-title">
                                {$product.name}
                            </h2>
                        {else}
                            <p class="product-miniature-title h4">{$product.name}</p>
                        {/if}
                        <div class="product-miniature-description">
                            {$product.description_short nofilter}
                        </div>
                    {/block}

                    {* {block name='product_reviews'}
                        {hook h='displayProductListReviews' product=$product}
                    {/block} *}

                    {block name='product_price_and_shipping'}
                        {if $product.show_price}
                            <div class="product-miniature-price-and-shipping">
                                {if $product.has_discount}
                                    {hook h='displayProductPriceBlock' product=$product type="old_price"}
                                    <span class="sr-only">{l s='Regular price' d='Shop.Theme.Catalog'}</span>
                                    <span class="regular-price">{$product.regular_price}</span>
                                {/if}

                                {hook h='displayProductPriceBlock' product=$product type="before_price"}

                                <span class="sr-only">{l s='Price' d='Shop.Theme.Catalog'}</span>
                                <span class="price h3 mb-0{if $product.has_discount} current-price-discount{/if}">{$product.price}</span>

                                {hook h='displayProductPriceBlock' product=$product type='unit_price'}
                                {hook h='displayProductPriceBlock' product=$product type='weight'}
                            </div>
                        {/if}
                    {/block}
                </div>
            </a>

            {if !$product.customizable}
                <div class="highlighted-informations {if !$product.main_variants} no-variants{/if}">
                    {block name='quick_view'}
                        <span class="quick-view" data-link-action="quickview">
                            <i class="icon-search"></i> {l s='Quick view' d='Shop.Theme.Actions'}
                        </span>
                    {/block}

                    {block name='product_variants'}
                        {if $product.main_variants}
                            {include file='catalog/_partials/variant-links.tpl' variants=$product.main_variants}
                        {/if}
                    {/block}
                </div>
            {/if}
        </div>
    </article>
{/block}
