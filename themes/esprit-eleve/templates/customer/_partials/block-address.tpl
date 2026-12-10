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
{block name='address_block_item'}
  <article id="address-{$address.id}" class="card-address" data-id-address="{$address.id}">
    <div class="card-address-header">
      <p class="card-address-title">{$address.alias}</p>

      <div class="card-address-infos">
        {$address.formatted nofilter}
      </div>
    </div>

    {block name='address_block_item_actions'}
      <div class="card-address-footer">
        <a class="edit-address" href="{url entity=address id=$address.id}" data-link-action="edit-address">
          {l s='Modifier' d='Shop.Theme.Actions'}
          <i class="icon-edit"></i>
        </a>
        <a href="{url entity=address id=$address.id params=['delete' => 1, 'token' => $token]}"
          data-link-action="delete-address">
          {l s='Delete' d='Shop.Theme.Actions'}
          <i class="icon-trash"></i>
        </a>
      </div>
    {/block}
  </article>
{/block}