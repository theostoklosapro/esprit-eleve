{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License version 3.0
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License version 3.0
 *}
{if $elements}
    <div id="block-reassurance" class="blockreassurance">
        <div class="container">
            <div class="row">
                {foreach from=$elements item=element}
                    <div class="col-md-4">
                        <div class="block-reassurance-item" {if $element['type_link'] !== $LINK_TYPE_NONE && !empty($element['link'])} style="cursor:pointer;" onclick="window.open('{$element['link']}')"{/if}>
                            <div class="block-icon">
                                <img src="{$element.image}" alt="{$element.text|escape:'quotes'}"/>
                            </div>
                            {if empty($element['description'])}
                                <p class="block-title h3 mb-0">{$element['title']}</p>
                            {else}
                                <span class="block-title h3 mb-0">{$element['title']}</span>
                                <p class="text-center">{$element['description'] nofilter}</p>
                            {/if}
                        </div>
                    </div>
                {/foreach}
            </div>
        </div>
    </div>
{/if}
