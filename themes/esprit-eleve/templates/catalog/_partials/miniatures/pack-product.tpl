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
{block name='pack_miniature_item'}
  <article class="pack-miniature-item">
      <a href="{$product.url}" title="{$product.name}" class="d-block">
        {if isset($product.cover) && !empty($product.cover)}
          <picture>
            {if !empty($product.cover.bySize.product_thumb.sources.avif)}
                <source srcset="{$product.cover.bySize.product_thumb.sources.avif} 1x, {$product.cover.bySize.product_thumb_2x.sources.avif} 2x" type="image/avif">
            {/if}
            {if !empty($product.cover.bySize.product_thumb.sources.webp)}
                <source srcset="{$product.cover.bySize.product_thumb.sources.webp} 1x, {$product.cover.bySize.product_thumb_2x.sources.webp} 2x" type="image/webp">
            {/if}
            <img
                src = "{$product.cover.bySize.product_thumb.url}"
                srcset = "{$product.cover.bySize.product_thumb_2x.url} 2x"
                alt = "{if !empty($product.cover.legend)}{$product.cover.legend}{else}{$product.name|truncate:30:'...'}{/if}"
                loading = "lazy"
            />
          </picture>
        {elseif isset($urls.no_picture_image)}
          <picture>
            {if !empty($urls.no_picture_image.bySize.product_thumb.sources.avif)}
                <source srcset="{$urls.no_picture_image.bySize.product_thumb.sources.avif} 1x, {$urls.no_picture_image.bySize.product_thumb_2x.sources.avif} 2x" type="image/avif">
            {/if}
            {if !empty($urls.no_picture_image.bySize.product_thumb.sources.webp)}
                <source srcset="{$urls.no_picture_image.bySize.product_thumb.sources.webp} 1x, {$urls.no_picture_image.bySize.product_thumb_2x.sources.webp} 2x" type="image/webp">
            {/if}
            <img
                src = "{$urls.no_picture_image.bySize.product_thumb.url}"
                srcset = "{$urls.no_picture_image.bySize.product_thumb_2x.url} 2x"
                alt = "{$product.name|truncate:30:'...'}"
                loading = "lazy"
            />
          </picture>
        {/if}
      </a>
      <a href="{$product.url}" title="{$product.name}">
        {$product.name}
      </a>
      <div class="pack-miniature-item__price">
        <strong>{$product.price}</strong>
      </div>
      <div class="pack-miniature-item__quantity">
        <span>x {$product.pack_quantity}</span>
      </div>
  </article>
{/block}
