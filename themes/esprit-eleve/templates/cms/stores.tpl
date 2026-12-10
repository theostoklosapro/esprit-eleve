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
{extends file='page.tpl'}

{block name='page_title'}
  {l s='Our stores' d='Shop.Theme.Global'}
{/block}

{block name='page_content_container'}
  <section id="content" class="page-content page-stores">
    {foreach $stores as $store}
      <article id="store-{$store.id}" class="card card-store">
        <div class="card-store-top">
          <div class="card-store-description">
            <div class="d-none d-lg-block">
              <picture>
                {if !empty($store.image.bySize.stores_default.sources.avif)}
                  <source srcset="{$store.image.bySize.stores_default.sources.avif} 1x, {$store.image.bySize.stores_default_2x.sources.avif} 2x" type="image/avif">
                {/if}
                {if !empty($store.image.bySize.stores_default.sources.webp)}
                  <source srcset="{$store.image.bySize.stores_default.sources.webp} 1x, {$store.image.bySize.stores_default_2x.sources.webp} 2x" type="image/webp">
                {/if}
                <img
                  src="{$store.image.bySize.stores_default.url}"
                  srcset="{$store.image.bySize.stores_default_2x.url} 2x"
                  {if !empty($store.image.legend)}
                    alt="{$store.image.legend}"
                    title="{$store.image.legend}"
                  {else}
                    alt="{$store.name}"
                  {/if}
                >
              </picture>
            </div>
        
            <div>
              <p class="h2 text-uppercase">{$store.name}</p>
              <address>{$store.address.formatted nofilter}</address>
              {if $store.note || $store.phone || $store.fax || $store.email}
                <a data-toggle="collapse" href="#about-{$store.id}" aria-expanded="false" aria-controls="about-{$store.id}" class="card-store-description-toggle collapsed">{l s='About and Contact' d='Shop.Theme.Global'}<i class="icon-chevron-up"></i></a>
              {/if}
            </div>
          </div>

          <div class="card-store-timetable">
            {foreach $store.business_hours as $day}
              <div class="card-store-timetable-item">
                <p class="font-title">{$day.day}</p>
                <p>
                  {foreach $day.hours as $h}
                    {$h}
                  {/foreach}
                </p>
              </div>
              {/foreach}
          </div>
        </div>
        <div id="about-{$store.id}" class="card-store-bottom collapse">
          <div class="store-item-footer">
            {if $store.note}
              <p class="text-justify">{$store.note}<p>
            {/if}
            <ul>
              {if $store.phone}
                <li>
                  <a href="tel:{$store.phone|replace:' ':''}">
                    <i class="material-icons">&#xE0CD;</i>{$store.phone}
                  </a>
                </li>
              {/if}
              {if $store.email}
                <li>
                  <a href="mailto:{$store.email}">
                    <i class="icon-mail"></i>{$store.email}
                  </a>
                </li>
              {/if}
              {if $store.fax}
                <li><i class="material-icons">&#xE0DF;</i>{$store.fax}</li>
              {/if}
            </ul>
          </div>
        </div>
      </article>
    {/foreach}
    </div>

  </section>
{/block}
