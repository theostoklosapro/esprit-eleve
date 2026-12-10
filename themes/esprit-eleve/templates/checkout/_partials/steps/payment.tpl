{extends file='checkout/_partials/steps/checkout-step.tpl'}

{block name='step_content'}
    {hook h='displayPaymentTop'}
    {* used by javascript to correctly handle cart updates when we are on payment step (eg vouchers added) *}
    <div style="display:none" class="js-cart-payment-step-refresh"></div>
    {if !empty($display_transaction_updated_info)}
        <p class="cart-payment-step-refreshed-info">
            {l s='Transaction amount has been correctly updated' d='Shop.Theme.Checkout'}
        </p>
    {/if}
    {if $is_free}
        <p>{l s='No payment needed for this order' d='Shop.Theme.Checkout'}</p>
    {/if}
    <div class="checkout-options{if $is_free} d-none{/if}">
        {foreach from=$payment_options item="module_options"}
            {foreach from=$module_options item="option"}
                <div id="{$option.id}-container" class="checkout-option payment-option">
                    <label for="{$option.id}" class="checkout-option-content payment-option-content{if $option.logo} payment-option-content-has-image{/if}">
                        <div>
                            {* This is the way an option should be selected when Javascript is enabled *}
                            <span class="custom-radio">
                                <input
                                    class="ps-shown-by-js{if $option.binary} binary{/if}"
                                    id="{$option.id}"
                                    data-module-name="{$option.module_name}"
                                    name="payment-option"
                                    type="radio"
                                    required
                                    {if $selected_payment_option == $option.id || $is_free} checked {/if}
                                >
                                <span></span>
                            </span>
                            {* This is the way an option should be selected when Javascript is disabled *}
                            <form method="GET" class="ps-hidden-by-js">
                                {if $option.id === $selected_payment_option}
                                    {l s='Selected' d='Shop.Theme.Checkout'}
                                {else}
                                    <button class="ps-hidden-by-js" type="submit" name="select_payment_option"
                                            value="{$option.id}">
                                        {l s='Choose' d='Shop.Theme.Actions'}
                                    </button>
                                {/if}
                            </form>
                        </div>
                        <div>
                            <span class="checkout-option-content-name">{$option.call_to_action_text}</span>
                        </div>
                        {if $option.logo}
                            <div class="checkout-option-content-right">
                                <img class="payment-logo" src="{$option.logo}">
                            </div>
                        {/if}
                    </label>

                    <div
                        id="pay-with-{$option.id}-form"
                        class="js-payment-option-form"
                    >
                        {if $option.form}
                            {$option.form nofilter}
                        {else}
                            <form id="payment-form" method="POST" action="{$option.action nofilter}">
                                {foreach from=$option.inputs item=input}
                                    <input type="{$input.type}" name="{$input.name}" value="{$input.value}">
                                {/foreach}
                                <button style="display:none" id="pay-with-{$option.id}" type="submit"></button>
                            </form>
                        {/if}
                    </div>
                </div>

                {if $option.additionalInformation}
                    <div
                        id="{$option.id}-additional-information"
                        class="checkout-option-extra js-additional-information"
                    >
                        {$option.additionalInformation nofilter}
                    </div>
                {/if}
            {/foreach}
            {foreachelse}
            <p class="alert alert-danger">{l s='Unfortunately, there are no payment method available.' d='Shop.Theme.Checkout'}</p>
        {/foreach}
    </div>
    {if $show_final_summary}
        {include file='checkout/_partials/order-final-summary.tpl'}
    {/if}

    {if $conditions_to_approve|count}
        <p class="ps-hidden-by-js">
            {* At the moment, we're not showing the checkboxes when JS is disabled
               because it makes ensuring they were checked very tricky and overcomplicates
               the template. Might change later.
            *}
            {l s='By confirming the order, you certify that you have read and agree with all of the conditions below:' d='Shop.Theme.Checkout'}
        </p>
        <form id="conditions-to-approve" method="GET">
            {foreach from=$conditions_to_approve item="condition" key="condition_name"}
                <div class="form-group">
                    <span class="custom-checkbox">
                        <label class="js-terms" for="conditions_to_approve[{$condition_name}]">
                            <input
                                id="conditions_to_approve[{$condition_name}]"
                                name="conditions_to_approve[{$condition_name}]"
                                required
                                type="checkbox"
                                value="1"
                                class="ps-shown-by-js"
                            >
                            <span class="checkbox-checked"></span>
                            {$condition nofilter}
                        </label>
                    </span>
                </div>
            {/foreach}
        </form>
    {/if}
    <div id="payment-confirmation">
        <div class="ps-shown-by-js">
            <div class="checkout-step-footer">
                <button type="submit" {if !$selected_payment_option} disabled {/if}
                        class="btn btn-primary">
                    {l s='Valider et payer' d='Shop.Theme.Checkout'}
                    <i class="icon-chevron-right"></i>
                </button>
            </div>
            {if $show_final_summary}
                <article class="alert alert-danger mt-2 js-alert-payment-conditions" role="alert" data-alert="danger">
                    {l
                    s='Please make sure you\'ve chosen a [1]payment method[/1] and accepted the [2]terms and conditions[/2].'
                    sprintf=[
                    '[1]' => '<a class="link-border c-danger" href="#checkout-payment-step">',
                    '[/1]' => '</a>',
                    '[2]' => '<a class="link-border c-danger" href="#conditions-to-approve">',
                    '[/2]' => '</a>'
                    ]
                    d='Shop.Theme.Checkout'
                    }
                </article>
            {/if}
        </div>
        <div class="ps-hidden-by-js">
            {if $selected_payment_option and $all_conditions_approved}
                <label for="pay-with-{$selected_payment_option}">{l s='Valider et payer' d='Shop.Theme.Checkout'}<i class="icon-chevron-right"></i></label>
            {/if}
        </div>
    </div>
    {hook h='displayPaymentByBinaries'}
    <div class="modal fade" id="modal">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <p class="mb-0">{l s='Conditions générales de vente' d='Shop.Theme.Checkout'}</p>
                    <button type="button" class="close" data-dismiss="modal"
                            aria-label="{l s='Close' d='Shop.Theme.Global'}">
                        <i class="icon-close"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="js-modal-content"></div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-dotted"
                            data-dismiss="modal">{l s='Close' d='Shop.Theme.Global'}</button>
                </div>
            </div>
        </div>
    </div>
{/block}
