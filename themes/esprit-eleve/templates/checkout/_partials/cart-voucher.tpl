{**
 * 2007-2019 PrestaShop and Contributors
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
 * needs please refer to https://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2019 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}
{if $cart.vouchers.allowed}
    {block name='cart_voucher'}
        <div class="cart-voucher">
            <p class="promo-code-button display-promo{if $cart.discounts|count > 0} with-discounts{/if}">
                {l s='Have a promo code?' d='Shop.Theme.Checkout'}
            </p>

            <div id="promo-code" class="promo-code">
                {block name='cart_voucher_form'}
                    <form action="{$urls.pages.cart}" data-link-action="add-voucher" method="post">
                        <input type="hidden" name="token" value="{$static_token}">
                        <input type="hidden" name="addDiscount" value="1">
                        <label class="sr-only" for="discount_name">{l s='Have a promo code?' d='Shop.Theme.Checkout'}</label>
                        <div class="form-group form-group-btn-container">
                            <input class="form-control" type="text" id="discount_name" name="discount_name" placeholder="{l s='Promo code' d='Shop.Theme.Checkout'}">
                            <div class="form-group-btn">
                                <button type="submit" class="btn btn-primary btn-small btn-icon-only">
                                    <i class="icon-chevron-right"></i>
                                    <span class="sr-only">{l s='Valider' d='Shop.Theme.Actions'}</span>
                                </button>
                            </div>
                        </div>
                    </form>
                {/block}

                {block name='cart_voucher_notifications'}
                    <div class="alert alert-danger js-error promo-code-alert" role="alert">
                        <span class="ml-1 js-error-text"></span>
                    </div>
                {/block}

                {* <a class="collapse-button promo-code-button cancel-promo" role="button" data-toggle="collapse" href ="#promo-code" aria-expanded="true" aria-controls="promo-code">
                    {l s='Close' d='Shop.Theme.Checkout'}
                </a> *}
            </div>

            {if $cart.vouchers.added}
                {block name='cart_voucher_list'}
                    {foreach from=$cart.vouchers.added item=voucher}
                        <div class="cart-summary-line">
                            <div>
                                <span>{$voucher.name}</span>
                                <a href="{$voucher.delete_url}" data-link-action="remove-voucher">
                                    <i class="icon-trash"></i>
                                </a>
                            </div>
                            <span class="text-right value">{$voucher.reduction_formatted}</span>
                        </div>
                    {/foreach}
                {/block}
            {/if}

            {if $cart.discounts|count > 0}
                <p class="mb-0">{l s='Take advantage of our exclusive offers:' d='Shop.Theme.Actions'}</p>
                <ul class="js-discount promo-discounts">
                    {foreach from=$cart.discounts item=discount}
                        <li>
                            <span class="code">{$discount.code}</span> : {$discount.name}
                        </li>
                    {/foreach}
                </ul>
            {/if}
        </div>
    {/block}
{/if}
