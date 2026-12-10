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
{block name='brand_miniature_item'}
  <div class="col-xl-3 col-lg-4 col-md-6 col-12">
    <a href="{$brand.url}" class="card card-brand">
      <div class="card-brand-img">
        <img src="{$brand.image}" alt="{$brand.name}">
      </div>
      <div class="card-brand-infos">
        <h2 class="h3">{$brand.name}</h2>
        {$brand.text nofilter}
      </div>
      <div class="card-brand-products">
        <p>{$brand.nb_products}</p>
        <span class="link-border">{l s='View products' d='Shop.Theme.Actions'}</span>
      </div>
    </a>
  </div>
{/block}
