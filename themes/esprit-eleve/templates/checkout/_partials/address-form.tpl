{extends file='customer/_partials/address-form.tpl'}

{block name='form_field'}
  {if $field.name eq "alias" and $customer.is_guest}
    {* we don't ask for alias here if customer is not registered *}
  {else}
    {$smarty.block.parent}
  {/if}
{/block}

{block name="address_form_url"}
    <form
      method="POST"
      action="{url entity='order' params=['id_address' => $id_address]}"
      data-id-address="{$id_address}"
      data-refresh-url="{url entity='order' params=['ajax' => 1, 'action' => 'addressForm']}"
      class="needs-validation"
      novalidate
    >
{/block}

{block name='form_fields' append}
  <input type="hidden" name="saveAddress" value="{$type}">
  {if $type === "delivery"}
    <div class="form-group form-group-type-checkbox">
      <span class="custom-checkbox">
        <label for="use_same_address">
          <input id="use_same_address" name="use_same_address" type = "checkbox" value = "1" {if $use_same_address} checked {/if}>
          <span class="checkbox-checked"></span>
          {l s='Use this address for invoice too' d='Shop.Theme.Checkout'}
        </label>
      </span>
    </div>
  {/if}
{/block}

{block name='form_buttons'}
  {if !$form_has_continue_button}
    <div class="checkout-addresses-form-footer">
      <a class="js-cancel-address btn btn-dotted" href="{url entity='order' params=['cancelAddress' => {$type}]}">{l s='Cancel' d='Shop.Theme.Actions'}</a>
      <button type="submit" class="btn btn-primary">{l s='Save' d='Shop.Theme.Actions'}</button>
    </div>
  {else}
    <form>
      <div class="checkout-addresses-form-footer">
        {if $customer.addresses|count > 0}
          <a class="js-cancel-address btn btn-dotted" href="{url entity='order' params=['cancelAddress' => {$type}]}">{l s='Cancel' d='Shop.Theme.Actions'}</a>
        {/if}
        <button type="submit" class="continue btn btn-primary btn-lg" name="confirm-addresses" value="1">
          {l s='Continue' d='Shop.Theme.Actions'}
        </button>
      </div>
    </form>
  {/if}
{/block}
