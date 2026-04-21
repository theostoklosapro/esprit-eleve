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
<section class="contact-form">
  <form class="js-customer-form needs-validation" action="{$urls.pages.contact}" method="post" {if $contact.allow_file_upload}enctype="multipart/form-data"{/if} novalidate autocomplete="off">
      {if $notifications}
        <div {if $notifications.nw_error}class="alert alert-danger"{/if}>
          <ul>
              {foreach $notifications.messages as $notif}
                <li>{$notif}</li>
              {/foreach}
          </ul>
        </div>
      {/if}

      {if !$notifications || $notifications.nw_error}
        <section class="form-fields">
          <div class="card contact-form-card">
            <h1>{l s='Contact us' d='Shop.Theme.Global'}</h1>
            <div class="form-group">
              <label for="id_contact">{l s='Subject' d='Shop.Forms.Labels'}</label>
              <div class="select-replace">
                <select name="id_contact" id="id_contact">
                  {assign var=first_key value=$contact.contacts|@key}
                  {foreach from=$contact.contacts item=contact_elt}
                    <option value="{$contact_elt.id_contact}">{$contact_elt.name}</option>
                  {/foreach}
                </select>
                <span class="select-replace-value">
                  {$contact.contacts.$first_key.name}
                </span>
                <div class="select-replace-drop" style="display: none;">
                  {foreach from=$contact.contacts item=contact_elt}
                    <span data-value="{$contact_elt.id_contact}" data-label="{$contact_elt.name}">{$contact_elt.name}</span>
                  {/foreach}
                </div>
              </div>
            </div>

            {if $contact.orders}
              {* open row *}
              <div class="row">
            {/if}

            <div class="form-group{if $contact.orders} col-xl-6{/if}">
              <label for="from">{l s='Email address' d='Shop.Forms.Labels'}</label>
                <input
                  class="form-control"
                  name="from"
                  type="email"
                  id="from"
                  value="{$contact.email}"
                  placeholder="{l s='your@email.com' d='Shop.Forms.Help'}"
                  autocomplete="email"
                  required
                >
              <div class="invalid-feedback js-invalid-feedback-browser"></div>
            </div>

            {if $contact.orders}
              <div class="form-group col-xl-6">
                <label for="id_order">{l s='Order reference' d='Shop.Forms.Labels'}<span class="xsmall"> ({l s='Optional' d='Shop.Forms.Labels'})</span>
                </label>
                <div class="select-replace">
                  <select name="id_order" id="id_order">
                    <option value="">{l s='Select reference' d='Shop.Forms.Help'}</option>
                    {foreach from=$contact.orders item=order}
                      <option value="{$order.id_order}">{$order.reference}</option>
                    {/foreach}
                  </select>
                  <span class="select-replace-value">
                    {l s='Select reference' d='Shop.Forms.Help'}
                  </span>
                  <div class="select-replace-drop" style="display: none;">
                    <span data-value="" data-label="{l s='Select reference' d='Shop.Forms.Help'}">{l s='Select reference' d='Shop.Forms.Help'}</span>
                    {foreach from=$contact.orders item=order}
                      <span data-value="{$order.id_order}" data-label="{$order.reference}">{$order.reference}</span>
                    {/foreach}
                  </div>
                </div>
              </div>
              
              {* Close row *}
              </div>
            {/if}

            {if $contact.allow_file_upload}
              <div class="form-group">
                <label for="fileUpload">{l s='Attachment' d='Shop.Forms.Labels'}<span class="xsmall"> ({l s='Optional' d='Shop.Forms.Labels'})</span>
                </label>
                  <div class="custom-file">
                    <input name="fileUpload" type="file" class="custom-file-input" id="fileUpload">
                    <div class="custom-file-label" for="fileUpload" data-browse="{l s='Choose file' d='Shop.Theme.Actions'}">
                      <span class="sr-only">{l s='Choose file' d='Shop.Theme.Actions'}</span>
                    </div>
                  </div>
              </div>
            {/if}

            <div class="form-group mb-0">
              <label for="message">{l s='Message' d='Shop.Forms.Labels'}</label>
              <textarea
                class="form-control"
                name="message"
                placeholder="{l s='How can we help?' d='Shop.Forms.Help'}"
                rows="3"
                required
                id="message"
              >{if $contact.message}{$contact.message}{/if}</textarea>
              <div class="invalid-feedback js-invalid-feedback-browser"></div>
            </div>
          </div>

          {if isset($id_module)}
            <div class="form-group">
                  {hook h='displayGDPRConsent' id_module=$id_module}
            </div>
          {/if}
          
          <div class="form-footer">
            <input type="text" name="url" value="" class="d-none"/>
            <input type="hidden" name="token" value="{$token}" />
            {* <input class="btn btn-primary" type="submit" name="submitMessage" value="{l s='Envoyer la demande' d='Shop.Theme.Actions'}"> *}
            <button class="btn btn-primary" type="submit" name="submitMessage">
              {l s='Envoyer la demande' d='Shop.Theme.Actions'}
              <i class="icon-chevron-right"></i>
            </button>
          </div>
        </section>
      {/if}
  </form>
</section>
