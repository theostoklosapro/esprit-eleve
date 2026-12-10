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
{extends file='checkout/_partials/steps/checkout-step.tpl'}

{block name='step_content'}
  <div id="hook-display-before-carrier">
    {$hookDisplayBeforeCarrier nofilter}
  </div>

  <div class="delivery-options-list">
    {if $delivery_options|count}
      <form
        class="clearfix"
        id="js-delivery"
        data-url-update="{url entity='order' params=['ajax' => 1, 'action' => 'selectDeliveryOption']}"
        method="post"
      >
        <div class="form-fields">
          {block name='delivery_options'}
            <div class="checkout-options">
              {foreach from=$delivery_options item=carrier key=carrier_id}
                <div class="checkout-option delivery-option{if $delivery_option == $carrier_id} selected{/if}">
                  <label for="delivery_option_{$carrier.id}" class="checkout-option-content delivery-option-content">
                    <div>
                      <span class="custom-radio">
                        <input
                          type="radio"
                          name="delivery_option[{$id_address}]"
                          id="delivery_option_{$carrier.id}"
                          value="{$carrier_id}"
                          {if $delivery_option == $carrier_id} checked{/if}
                        >
                        <span></span>
                      </span>
                      <span class="sr-only">{$carrier.name}</span>
                    </div>
                    <div>
                      {if $carrier.logo}
                        <img class="carrier-logo" src="{$carrier.logo}" alt="{$carrier.name}" />
                      {/if}
                      <span class="carrier-name checkout-option-content-name">{$carrier.name}</span>
                    </div>
                    <div>
                      <span class="carrier-delay">{$carrier.delay}</span>
                    </div>
                    <div class="checkout-option-content-right">
                      <span class="carrier-price fw-700">{$carrier.price}</span>
                    </div>
                  </label>
                </div>
                {if $carrier.extraContent}
                  <div class="checkout-option-extra carrier-extra-content"{if $delivery_option != $carrier_id} style="display:none;"{/if}>{$carrier.extraContent nofilter}</div>
                {/if}
              {/foreach}
            </div>
          {/block}
          <div class="order-options">
            <div id="delivery" class="form-group">
              <label for="delivery_message">{l s='If you would like to add a comment about your order, please write it in the field below.' d='Shop.Theme.Checkout'}</label>
              <textarea class="form-control" rows="2" cols="120" id="delivery_message" name="delivery_message">{$delivery_message}</textarea>
            </div>

            {if $recyclablePackAllowed}
              <div class="form-group">
                <span class="custom-checkbox">
                  <label for="input_recyclable">
                    <input type="checkbox" id="input_recyclable" name="recyclable" value="1" {if $recyclable} checked {/if}>
                    <span class="checkbox-checked"></span>
                    {l s='I would like to receive my order in recycled packaging.' d='Shop.Theme.Checkout'}
                  </label>
                </span>
              </div>
            {/if}

            {if $gift.allowed}
              <div class="form-group">
                <span class="custom-checkbox">
                  <label for="input_gift"">
                    <input class="js-gift-checkbox" type="checkbox" id="input_gift" name="gift" value="1" value="1" {if $gift.isGift}checked="checked"{/if}>
                    <span class="checkbox-checked"></span>
                    {$gift.label}
                  </label>
                </span>
              </div>

              <div id="gift" class="collapse{if $gift.isGift} show{/if}">
                <div class="form-group">
                <label for="gift_message">{l s='If you\'d like, you can add a note to the gift:' d='Shop.Theme.Checkout'}</label>
                <textarea class="form-control" rows="2" cols="120" id="gift_message" name="gift_message">{$gift.message}</textarea>
                </div>
              </div>
            {/if}
          </div>
        </div>

        <div id="hook-display-after-carrier">
          {$hookDisplayAfterCarrier nofilter}
        </div>
        <div id="extra_carrier"></div>

        <div class="checkout-step-footer">
          <button type="submit" class="continue btn btn-primary btn-lg" name="confirmDeliveryOption" value="1">
            {l s='Continue' d='Shop.Theme.Actions'}
            <i class="icon-chevron-right"></i>
          </button>
        </div>
      </form>
    {else}
      <p class="alert alert-danger">{l s='Unfortunately, there are no carriers available for your delivery address.' d='Shop.Theme.Checkout'}</p>
    {/if}
  </div>
{/block}
