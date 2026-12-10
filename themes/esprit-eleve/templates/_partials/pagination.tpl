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
{block name='pagination_summary'}
  {if $page.page_name === 'search'}
    <p class="small opacity-05 mb-0">{l s='Showing %from%-%to% of %total% item(s)' d='Shop.Theme.Catalog' sprintf=['%from%' => $pagination.items_shown_from ,'%to%' => $pagination.items_shown_to, '%total%' => $pagination.total_items]}</p>
  {/if}
{/block}

<nav>
  {block name='pagination_page_list'}
    {if $pagination.should_be_displayed}
      <ul class="pagination">
        {foreach from=$pagination.pages item="page"}
          <li class="pagination-item{if $page.current} active{/if}{if !$page.clickable && !$page.current} disabled{/if}{if $page.type === 'previous'} pagination-item-prev{elseif $page.type === 'next'} pagination-item-next{/if}">
            {if $page.type === 'spacer'}
              <span class="medium" aria-hidden="true">&hellip;</span>
            {else}
              <a
                rel="{if $page.type === 'previous'}prev{elseif $page.type === 'next'}next{else}nofollow{/if}"
                href="{if $page.page == 1}{$page.url|replace:'?page=1':''|replace:'&page=1':''}{else}{$page.url}{/if}"
                class="medium {if $page.type === 'previous'}previous btn btn-body-color btn-icon-only btn-square {elseif $page.type === 'next'}next btn btn-body-color btn-icon-only btn-square {/if}{['disabled' => !$page.clickable, 'js-search-link' => true]|classnames}"{if !$page.clickable} tabindex="-1"{/if}
              >
                {if $page.type === 'previous'}
                  <i class="icon-chevron-left"></i>
                  <span class="sr-only">{l s='Previous' d='Shop.Theme.Actions'}</span>
                {elseif $page.type === 'next'}
                  <i class="icon-chevron-right"></i>
                  <span class="sr-only">{l s='Next' d='Shop.Theme.Actions'}</span>
                {else}
                  {$page.page}
                {/if}
              </a>
            {/if}
          </li>
        {/foreach}
      </ul>
    {/if}
  {/block}
</nav>