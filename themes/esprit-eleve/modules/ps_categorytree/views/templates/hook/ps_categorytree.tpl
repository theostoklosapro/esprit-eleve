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

{function name="categories" nodes=[] depth=0}
  {strip}
    {if $nodes|count}
      <ul class="categorytree-submenu">
        {foreach from=$nodes item=node}
          <li data-depth="{$depth}" class="categorytree-submenu_item">
            {if $depth===0}
              <div class="categorytree-submenu_item_line">
                <a href="{$node.link}">{$node.name}</a>
                {if $node.children}
                  <div class="categorytree-icon collapsed" data-toggle="collapse" data-target="#categorytree_item_{$node.id}">
                    <i class="icon-chevron-down"></i>
                  </div>
                {/if}
              </div>
                {if $node.children}
                  <div class="collapse" id="categorytree_item_{$node.id}">
                    {categories nodes=$node.children depth=$depth+1}
                  </div>
                {/if}
            {else}
              <div class="categorytree-submenu_item_line">
                <a class="category-sub-link" href="{$node.link}">{$node.name}</a>
                {if $node.children}
                  <div class="categorytree-icon collapsed" data-toggle="collapse" data-target="#categorytree_item_{$node.id}">
                    <i class="icon-chevron-down"></i>
                  </div>
                {/if}
              </div>
              {if $node.children}
                <div class="collapse" id="categorytree_item_{$node.id}">
                  {categories nodes=$node.children depth=$depth+1}
                </div>
              {/if}
            {/if}
          </li>
        {/foreach}
      </ul>
    {/if}
  {/strip}
{/function}

<div class="card categorytree d-none d-lg-block">
  <ul class="mb-0">
    <li class="h1"><a href="{$categories.link nofilter}">{$categories.name}</a></li>
    {if !empty($categories.children)}
      <li>{categories nodes=$categories.children}</li>
    {/if}
  </ul>
</div>
