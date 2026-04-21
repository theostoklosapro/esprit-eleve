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
{block name='address_selector_blocks'}
  {foreach $addresses as $address}
    <article
      class="col-12 col-md-6"
      id="{$name|classname}-address-{$address.id}"
    >
      <div class="card-address{if $address.id == $selected} selected{/if}">
        <label class="custom-radio-label" for="r-{$name|classname}-address-{$address.id}">
          <div class="card-address-header">
            <span class="custom-radio">
              <input
                type="radio"
                name="{$name}"
                value="{$address.id}"
                id="r-{$name|classname}-address-{$address.id}"
                class="custom-control-input"
                {if $address.id == $selected}checked{/if}
              >
              <span></span>
            </span>
            <p class="card-address-title">{$address.alias}</p>
            <div class="card-address-infos">
              {$address.formatted nofilter}
            </div>
          </div>
        </label>
        {if $interactive}
        <div class="card-address-footer">
          <a
            class="edit-address"
            data-link-action="edit-address"
            href="{url entity='order' params=['id_address' => $address.id, 'editAddress' => $type, 'token' => $token]}"
          >
            {l s='Edit' d='Shop.Theme.Actions'}
            <i class="icon-edit"></i>
          </a>
          <a
            data-link-action="delete-address"
            href="{url entity='order' params=['id_address' => $address.id, 'deleteAddress' => true, 'token' => $token]}"
          >
            {l s='Delete' d='Shop.Theme.Actions'}
            <i class="icon-trash"></i>
          </a>
        </div>
        {/if}
      </div>
    </article>
  {/foreach}
  {if $interactive}
    <p>
      <button class="ps-hidden-by-js form-control-submit center-block" type="submit">{l s='Save' d='Shop.Theme.Actions'}</button>
    </p>
  {/if}
{/block}
