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
{$autocomplete =
['firstname' => 'given-name',
'lastname' => 'family-name',
'email'=>'email',
'password'=>'current-password',
'new_password'=>'new-password',
'postcode'=>'postal-code',
'birthday'=>'bday',
'address1'=>'street-address',
'address2'=>'address-line2',
'id_state'=>'address-level1',
'city'=>'address-level2',
'company'=>'organization'
]}
{if $field.type == 'hidden'}

    {block name='form_field_item_hidden'}
        <input type="hidden" name="{$field.name}" value="{$field.value}">
    {/block}

{else}
    {assign var=uniqId value=10|mt_rand:100000}
<div class="form-group form-group-type-{$field.type}{if isset($password_policy) && $password_policy == true && $field.type === 'password'} field-password-policy{/if}">
      {if $field.type == 'checkbox' || $field.type == 'radio-buttons'}
          {if $field.type == 'radio-buttons'}
              <div class="label">{$field.label}</div>
          {/if}
      {else}
          <label for="f-{$field.name}_{$uniqId}">
              {$field.label} {if $field.required}*{/if}
              {block name='form_field_comment'}
                  {if (!$field.required && !in_array($field.type, ['radio-buttons', 'checkbox']))}
                          <span class="xsmall">({l s='Optional' d='Shop.Forms.Labels'})</span>
                  {/if}
              {/block}
          </label>
      {/if}

      {if $field.type === 'select'}
        {block name='form_field_item_select'}
          <div class="select-replace{if !empty($field.errors)} is-invalid{/if}">
            <select name="{$field.name}" id="f-{$field.name}_{$uniqId}" {if $field.required}required{/if}>
              {foreach from=$field.availableValues item="label" key="value"}
                <option value="{$value}" {if $value eq $field.value} selected {/if}>{$label}</option>
              {/foreach}
            </select>
            <span class="select-replace-value">
              {foreach from=$field.availableValues item="label" key="value"}
                {if $value eq $field.value}
                  {$label}
                {/if}
              {/foreach}
            </span>
            <div class="select-replace-drop">
              {foreach from=$field.availableValues item="label" key="value"}
                <span data-value="{$value}" data-label="{$label}">{$label}</span>
              {/foreach}
            </div>
          </div>
        {/block}

        {elseif $field.type === 'countrySelect'}
          {block name='form_field_item_country'}
            <div class="select-replace{if !empty($field.errors)} is-invalid{/if}">
              <select name="{$field.name}" class="js-country" id="f-{$field.name}_{$uniqId}" {if $field.required}required{/if}>
                {foreach from=$field.availableValues item="label" key="value"}
                  <option value="{$value}" {if $value eq $field.value} selected {/if}>{$label}</option>
                {/foreach}
              </select>
              <span class="select-replace-value">
                {foreach from=$field.availableValues item="label" key="value"}
                  {if $value eq $field.value}
                    {$label}
                  {/if}
                {/foreach}
              </span>
              <div class="select-replace-drop">
                {foreach from=$field.availableValues item="label" key="value"}
                  <span data-value="{$value}" data-label="{$label}">{$label}</span>
                {/foreach}
              </div>
            </div>
          {/block}

        {elseif $field.type === 'radio-buttons'}
          {block name='form_field_item_radio'}
            {foreach from=$field.availableValues item="label" key="value" name="radiolist"}
              <label class="custom-radio-label radio-inline" for="field-{$field.name}-{$value}">
                <span class="custom-radio">
                  <input
                    name="{$field.name}"
                    id="field-{$field.name}-{$value}"
                    type="radio"
                    value="{$value}"
                    {if $field.required}required{/if}
                    {if $value eq $field.value} checked {/if}
                  >
                  <span></span>
                </span>
                {$label}
              </label>
            {/foreach}
          {/block}

        {elseif $field.type === 'checkbox'}
          {block name='form_field_item_checkbox'}
            <span class="custom-checkbox">
              <label for="f-{$field.name}_{$uniqId}">
                <input name="{$field.name}" type="checkbox" value="1" id="f-{$field.name}_{$uniqId}"{if !empty($field.errors)} class="is-invalid"{/if} {if $field.value}checked="checked"{/if} {if $field.required}required{/if}>
                <span class="checkbox-checked"></span>
                {$field.label nofilter}
              </label>
            </span>
          {/block}

        {elseif $field.type === 'date'}
          {block name='form_field_item_date'}
            <input name="{$field.name}" class="form-control{if !empty($field.errors)} is-invalid{/if}" type="date" value="{$field.value}" placeholder="{if isset($field.availableValues.placeholder)}{$field.availableValues.placeholder}{/if}" id="f-{$field.name}_{$uniqId}"{if isset($autocomplete[$field.name])} autocomplete="{$autocomplete[$field.name]}"{/if}>
            {if isset($field.availableValues.comment)}
              <span class="form-text">
                {$field.availableValues.comment}
              </span>
            {/if}
          {/block}

        {elseif $field.type === 'birthday'}
          {block name='form_field_item_birthday'}
            <div class="js-parent-focus">
              {html_select_date
              field_order=DMY
              time={$field.value}
              field_array={$field.name}
              prefix=false
              reverse_years=true
              field_separator='<br>'
              day_extra='class="form-control form-control-select"'
              month_extra='class="form-control form-control-select"'
              year_extra='class="form-control form-control-select"'
              day_empty={l s='-- day --' d='Shop.Forms.Labels'}
              month_empty={l s='-- month --' d='Shop.Forms.Labels'}
              year_empty={l s='-- year --' d='Shop.Forms.Labels'}
              start_year={'Y'|date}-100 end_year={'Y'|date}
              }
            </div>
          {/block}

        {elseif $field.type === 'password'}
            {block name='form_field_item_password'}
              <div class="form-group-btn-container js-form-password">
                <input
                  class="form-control js-child-focus js-visible-password{if !empty($field.errors)} is-invalid{/if}"
                  name="{$field.name}"
                  id="f-{$field.name}_{$uniqId}"
                  type="password"
                  value=""
                  pattern=".{literal}{{/literal}5,{literal}}{/literal}"
                  {if isset($configuration.password_policy.minimum_length)}data-minlength="{$configuration.password_policy.minimum_length}"{/if}
                  {if isset($configuration.password_policy.maximum_length)}data-maxlength="{$configuration.password_policy.maximum_length}"{/if}
                  {if isset($configuration.password_policy.minimum_score)}data-minscore="{$configuration.password_policy.minimum_score}"{/if}    
                  {if isset($autocomplete[$field.name])} autocomplete="{$autocomplete[$field.name]}"{/if}
                  {if $field.required}required{/if}
                >
                <div class="form-group-btn">
                  <button data-action="show-password" type="button" class="btn btn-secondary btn-small btn-icon-only">
                    <i class="icon-eye"></i>
                    <span class="sr-only">{l s='Voir le mot de passe' d='Shop.Theme.Actions'}</span>
                  </button>
                </div>
              </div>
              {include file='_partials/form-errors.tpl' errors=$field.errors required=$field.required label=$field.label}
            {/block}

            {include file="_partials/password-policy-template.tpl"}
        {elseif $field.type === 'file'}
          <div class="custom-file">
            <input name="{$field.name}" type="file" class="custom-file-input{if !empty($field.errors)} is-invalid{/if}" id="f-{$field.name}_{$uniqId}"{if $field.required} required{/if}>
            <label class="custom-file-label" for="f-{$field.name}_{$uniqId}" data-browse="{l s='Choose file' d='Shop.Theme.Actions'}">{l s='Choose file' d='Shop.Theme.Actions'}{if $field.required}*{/if}</label>
          </div>
        {else}
          {block name='form_field_item_other'}
            <input
              class="form-control{if !empty($field.errors)} is-invalid{/if}"
              name="{$field.name}"
              type="{if $field.name === "phone" || $field.name === "phone_mobile"}tel{else}{$field.type}{/if}"
              value="{$field.value}"
              id="f-{$field.name}_{$uniqId}"
              {if isset($field.availableValues.placeholder)}placeholder="{$field.availableValues.placeholder}"
              {elseif $field.type === "email"}placeholder="exemple@adresse.com"
              {elseif $field.name === "firstname"}placeholder="Jean"
              {elseif $field.name === "lastname"}placeholder="Dupont"{/if}
              {if $field.maxLength}maxlength="{$field.maxLength}"{/if}
              {if $field.required}required{/if}
              {if isset($autocomplete[$field.name])} autocomplete="{$autocomplete[$field.name]}"{/if}
            >
            {if isset($field.availableValues.comment)}
              <small class="form-text">
                {$field.availableValues.comment}
              </small>
            {/if}
          {/block}
        {/if}

      {block name='form_field_errors'}
          {if $field.type !== 'password'}
          {include file='_partials/form-errors.tpl' errors=$field.errors required=$field.required label=$field.label}
          {/if}
      {/block}
    </div>

{/if}
