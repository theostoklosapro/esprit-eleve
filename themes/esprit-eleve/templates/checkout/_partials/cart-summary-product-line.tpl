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
{block name='cart_summary_product_line'}
  <a href="{$product.url}" title="{$product.name}">
    {if isset($product.default_image) && !empty($product.default_image)}
      <picture>
        {if !empty($product.default_image.bySize.small_default.sources.avif)}
          <source srcset="{$product.default_image.bySize.small_default.sources.avif} 1x, {$product.default_image.bySize.small_default_2x.sources.avif} 2x" type="image/avif">
        {/if}
        {if !empty($product.default_image.bySize.small_default.sources.webp)}
          <source srcset="{$product.default_image.bySize.small_default.sources.webp} 1x, {$product.default_image.bySize.small_default_2x.sources.webp} 2x" type="image/webp">
        {/if}
        <img src="{$product.default_image.bySize.small_default.url}" srcset="{$product.default_image.bySize.small_default_2x.url}" alt="{$product.name|escape:'quotes'}">
      </picture>
    {elseif isset($urls.no_picture_image)}
      <picture>
        {if !empty($urls.no_picture_image.bySize.small_default.sources.avif)}
          <source srcset="{$urls.no_picture_image.bySize.small_default.sources.avif} 1x, {$urls.no_picture_image.bySize.small_default_2x.sources.avif} 2x" type="image/avif">
        {/if}
        {if !empty($urls.no_picture_image.bySize.small_default.sources.webp)}
          <source srcset="{$urls.no_picture_image.bySize.small_default.sources.webp} 1x, {$urls.no_picture_image.bySize.small_default_2x.sources.webp} 2x" type="image/webp">
        {/if}
        <img src="{$urls.no_picture_image.bySize.small_default.url}" srcset="{$urls.no_picture_image.bySize.small_default_2x.url} 2x" alt="{$product.name|escape:'quotes'}"/>
      </picture>
    {/if}
  </a>
  <div class="small">
    <div class="product-name mb-2">{$product.name}</div>
    {foreach from=$product.attributes key="attribute" item="value"}
      <div class="xsmall">
          <span>{$attribute}:</span>
          <span>{$value}</span>
      </div>
    {/foreach}
    <div class="clearfix mt-2">
      <span class="product-quantity float-left">x{$product.quantity}</span>
      <span class="product-price float-right">{$product.price}</span>
    </div>
    {hook h='displayProductPriceBlock' product=$product type="unit_price"}
  </div>
{/block}
