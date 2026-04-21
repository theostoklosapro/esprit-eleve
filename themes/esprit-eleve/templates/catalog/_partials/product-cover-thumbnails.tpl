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

<div class="product-images-container js-images-container">
    {if $product.images|count == 0}
        <div class="product-cover">
            <picture>
                {if !empty($urls.no_picture_image.bySize.product_detail.sources.avif)}
                    <source srcset="{$urls.no_picture_image.bySize.product_detail.sources.avif} 1x, {$urls.no_picture_image.bySize.product_detail_2x.sources.avif} 2x" type="image/avif">
                {/if}
                {if !empty($urls.no_picture_image.bySize.product_detail.sources.webp)}
                    <source srcset="{$urls.no_picture_image.bySize.product_detail.sources.webp} 1x, {$urls.no_picture_image.bySize.product_detail_2x.sources.webp} 2x" type="image/webp">
                {/if}
                <img
                    class="product-image"
                    src="{$urls.no_picture_image.bySize.product_detail.url}"
                    srcset="{$urls.no_picture_image.bySize.product_detail_2x.url} 2x"
                    loading="lazy"
                />
            </picture>
        </div>
    {elseif $product.images|count == 1}
        <div class="product-cover">
            <picture>
                {if !empty($product.default_image.bySize.product_detail.sources.avif)}
                <source srcset="{$product.default_image.bySize.product_detail.sources.avif} 1x, {$product.default_image.bySize.product_detail_2x.sources.avif} 2x" type="image/avif">
                {/if}
                {if !empty($product.default_image.bySize.product_detail.sources.webp)}
                <source srcset="{$product.default_image.bySize.product_detail.sources.webp} 1x, {$product.default_image.bySize.product_detail_2x.sources.webp} 2x" type="image/webp">
                {/if}
                <img
                    class="product-image"
                    src="{$product.default_image.bySize.product_detail.url}"
                    srcset="{$product.default_image.bySize.product_detail_2x.url} 2x"
                    {if !empty($product.default_image.legend)}
                        alt="{$product.default_image.legend}"
                        title="{$product.default_image.legend}"
                    {else}
                        alt="{$product.name}"
                    {/if}
                    loading="lazy"
                >
            </picture>
            <div class="product-layer-zoom" data-toggle="modal" data-target="#product-modal">
                <i class="icon-zoom"></i>
            </div>
        </div>
    {else}
        {block name='product_cover'}
            <div class="product-cover">
                <picture>
                    {if !empty($product.default_image.bySize.product_detail.sources.avif)}
                        <source srcset="{$product.default_image.bySize.product_detail.sources.avif} 1x, {$product.default_image.bySize.product_detail_2x.sources.avif} 2x" type="image/avif">
                    {/if}
                    {if !empty($product.default_image.bySize.product_detail.sources.webp)}
                        <source srcset="{$product.default_image.bySize.product_detail.sources.webp} 1x, {$product.default_image.bySize.product_detail_2x.sources.webp} 2x" type="image/webp">
                    {/if}
                        <img
                        class="product-image"
                        src="{$product.default_image.bySize.product_detail.url}"
                        srcset="{$product.default_image.bySize.product_detail_2x.url} 2x"
                        {if !empty($product.default_image.legend)}
                            alt="{$product.default_image.legend}"
                            title="{$product.default_image.legend}"
                        {else}
                            alt="{$product.name}"
                        {/if}
                        loading="lazy"
                    >
                </picture>
                <div class="product-layer-zoom" data-toggle="modal" data-target="#product-modal">
                    <i class="icon-zoom"></i>
                </div>
            </div>
        {/block}

        <!-- Thumbnails -->
        <section id="thumbnail-carousel" class="product-thumbnail-slider splide">
            <div class="splide__track">
                {if $product.images|count > 1}
                    <ul class="splide__list">
                        {foreach from=$product.images item=image}
                            <li class="splide__slide">
                                <picture>
                                    {if !empty($image.bySize.product_thumb.sources.avif)}
                                        <source srcset="{$image.bySize.product_thumb.sources.avif} 1x, {$image.bySize.product_thumb_2x.sources.avif} 2x" type="image/avif">
                                    {/if}
                                    {if !empty($image.bySize.product_thumb.sources.webp)}
                                        <source srcset="{$image.bySize.product_thumb.sources.webp} 1x, {$image.bySize.product_thumb_2x.sources.webp} 2x" type="image/webp">
                                    {/if}
                                    <img
                                        class="product-image"
                                        src="{$image.bySize.product_thumb.url}"
                                        srcset="{$image.bySize.product_thumb_2x.url} 2x"
                                        data-cover-src="{$image.bySize.product_detail.url}"
                                        data-cover-srcset="{$image.bySize.product_detail_2x.url} 2x"
                                        {if !empty($image.bySize.product_detail.sources.avif)}
                                            data-cover-avif="{$image.bySize.product_detail.sources.avif} 1x, {$image.bySize.product_detail_2x.sources.avif} 2x"
                                        {/if}
                                        {if !empty($image.bySize.product_detail.sources.webp)}
                                            data-cover-webp="{$image.bySize.product_detail.sources.webp} 1x, {$image.bySize.product_detail_2x.sources.webp} 2x"
                                        {/if}
                                        {if !empty($image.legend)}
                                            alt="{$image.legend}"
                                            title="{$image.legend}"
                                        {else}
                                            alt="{$product.name}"
                                        {/if}
                                        loading="lazy"
                                    >
                                </picture>
                            </li>
                        {/foreach}
                    </ul>
                {/if}
            </div>
        </section>
    {/if}
</div>
{hook h='displayAfterProductThumbs'}