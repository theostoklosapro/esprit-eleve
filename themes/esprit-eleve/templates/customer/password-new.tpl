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

{block name='layoutWrapperClass'}container page-account{/block}

{block name='contentWrapperClass'}col-12 col-md-8 offset-md-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4{/block}

{block name='page_title'}
  {l s='Reset your password' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
    <form action="{$urls.pages.password}" method="post" class="needs-validation" novalidate autocomplete="off">
    <ul class="ps-alert-error">
      {foreach $errors as $error}
        <li class="item">
          {$error}
        </li>
      {/foreach}
    </ul>
      <section class="form-fields renew-password">
        <div class="email form-group">
          {l
            s='Email address: %email%'
            d='Shop.Theme.Customeraccount'
            sprintf=['%email%' => $customer_email|stripslashes]}
        </div>

        <div class="form-group form-group-type-password field-password-policy">
          <label for="new_password">
            {l s='New password' d='Shop.Forms.Labels'}
          </label>
          <div class="form-group-btn-container js-form-password">
            <input
              class="form-control js-child-focus js-visible-password"
              id="new_password"
              type="password"
              data-validate="isPasswd"
              required
              name="passwd"
              value=""
              pattern=".{literal}{{/literal}5,{literal}}{/literal}"
              {if isset($configuration.password_policy.minimum_length)}data-minlength="{$configuration.password_policy.minimum_length}"{/if}
              {if isset($configuration.password_policy.maximum_length)}data-maxlength="{$configuration.password_policy.maximum_length}"{/if}
              {if isset($configuration.password_policy.minimum_score)}data-minscore="{$configuration.password_policy.minimum_score}"{/if}    
            >
            <div class="form-group-btn">
              <button data-action="show-password" type="button" class="btn btn-secondary btn-small btn-icon-only">
                <i class="icon-eye"></i>
                <span class="sr-only">{l s='Voir le mot de passe' d='Shop.Theme.Actions'}</span>
              </button>
            </div>
          </div>

          {include file="_partials/password-policy-template.tpl"}
        </div>

        <div class="form-group form-group-type-password">
          <label for="new_password_validation">
            {l s='Confirmation' d='Shop.Forms.Labels'}
          </label>
          <div class="form-group-btn-container js-form-password">
            <input
              class="form-control js-child-focus js-visible-password"
              id="new_password_validation"
              type="password"
              data-validate="isPasswd"
              required
              name="confirmation"
              value=""
              pattern=".{literal}{{/literal}5,{literal}}{/literal}"
              {if isset($configuration.password_policy.minimum_length)}data-minlength="{$configuration.password_policy.minimum_length}"{/if}
              {if isset($configuration.password_policy.maximum_length)}data-maxlength="{$configuration.password_policy.maximum_length}"{/if}
              {if isset($configuration.password_policy.minimum_score)}data-minscore="{$configuration.password_policy.minimum_score}"{/if}    
            >
            <div class="form-group-btn">
              <button data-action="show-password" type="button" class="btn btn-secondary btn-small btn-icon-only">
                <i class="icon-eye"></i>
                <span class="sr-only">{l s='Voir le mot de passe' d='Shop.Theme.Actions'}</span>
              </button>
            </div>
          </div>
        </div>

        <input type="hidden" name="token" id="token" value="{$customer_token}">
        <input type="hidden" name="id_customer" id="id_customer" value="{$id_customer}">
        <input type="hidden" name="reset_token" id="reset_token" value="{$reset_token}">
      </section>

      <footer class="form-footer">
        <button class="btn btn-primary w-100" type="submit" name="submit">
          {l s='Change Password' d='Shop.Theme.Actions'}
          <i class="icon-chevron-right"></i>
        </button>
      </footer>
    </form>
{/block}

{block name='page_footer'}
  <a class="btn btn-dotted w-100" href="{$urls.pages.authentication}">
    <i class="icon-chevron-left"></i>
    {l s='Back to Login' d='Shop.Theme.Actions'}
  </a>
{/block}
