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

{block name='contentWrapperClass'}offset-xl-4 col-xl-4 offset-lg-3 col-lg-6 offset-md-2 col-md-8{/block}

{block name='page_title'}
  {l s='Forgot your password?' d='Shop.Theme.Customeraccount'}
{/block}

{block name='page_content'}
  <p class="send-renew-password-link small opacity-05">
    {l s='Veuillez entrer l\'adresse e-mail que vous avez utilisée pour vous inscrire.' d='Shop.Theme.Customeraccount'}<br>
    {l s='Vous recevrez un lien temporaire pour réinitialiser votre mot de passe.' d='Shop.Theme.Customeraccount'}
  </p>

  <form action="{$urls.pages.password}" class="forgotten-password needs-validation" method="post" novalidate autocomplete="off">
    {if isset($errors) && !empty($errors)}
      <ul class="ps-alert-error">
        {foreach $errors as $error}
          <li class="item">
            {$error}
          </li>
        {/foreach}
      </ul>
    {/if}

    <section class="form-fields">
      <div class="form-group">
        <label for="email">{l s='Email address' d='Shop.Forms.Labels'}</label>
          <input type="email" name="email" id="email" placeholder="exemple@adresse.com" value="{if isset($smarty.post.email)}{$smarty.post.email|stripslashes}{/if}" class="form-control" required autocomplete="email">
          <div class="invalid-feedback js-invalid-feedback-browser"></div>
      </div>
    </section>

    <footer class="form-footer">
      <button class="form-control-submit btn btn-primary w-100" name="submit" type="submit">
        <span class="d-none d-lg-inline-block">{l s='Réinitialiser mon mot de passe' d='Shop.Theme.Actions'}</span>
        <span class="d-lg-none">{l s='Send' d='Shop.Theme.Actions'}</span>
        <i class="icon-chevron-right"></i>
      </button>
    </footer>
  </form>
{/block}

{block name='page_footer'}
  <a href="{$urls.pages.authentication}" class="btn btn-dotted w-100">
    <i class="icon-chevron-left"></i>
    <span>{l s='Back to login' d='Shop.Theme.Actions'}</span>
  </a>
{/block}
