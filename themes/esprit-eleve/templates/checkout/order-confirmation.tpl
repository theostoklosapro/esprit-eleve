{extends file='page.tpl'}
{block name='pageWrapperClass'}{/block}
{block name='page_content_container' prepend}
  <section id="content-hook_order_confirmation" class="order-confirmation-top">
    {block name='order_confirmation_header'}
      <h1>
        <i class="icon-check-circle"></i>
        {l s='Your order is confirmed' d='Shop.Theme.Checkout'}
      </h1>
    {/block}

    <p class="small text-center opacity-05">
      {l s='An email has been sent to your mail address %email%.' d='Shop.Theme.Checkout' sprintf=['%email%' => $customer.email]}
    </p>

    {if $order.details.invoice_url}
      <p class="small text-center opacity-05">
        {* [1][/1] is for a HTML tag. *}
        {l
          s='You can also [1]download your invoice[/1]'
          d='Shop.Theme.Checkout'
          sprintf=[
            '[1]' => "<a class='link-border' href='{$order.details.invoice_url}'>",
            '[/1]' => "</a>"
          ]
        }
      </p>
    {/if}

    {block name='order_details'}
      <div id="order-details">
        <p class="text-uppercase font-title">{l s='Order details' d='Shop.Theme.Checkout'}:</p>
        <ul>
          <li>{l s='Order reference: %reference%' d='Shop.Theme.Checkout' sprintf=['%reference%' => $order.details.reference]}</li>
          <li>{l s='Payment method: %method%' d='Shop.Theme.Checkout' sprintf=['%method%' => $order.details.payment]}</li>
          {if !$order.details.is_virtual}
            <li>
              {l s='Shipping method: %method%' d='Shop.Theme.Checkout' sprintf=['%method%' => $order.carrier.name]}<br>
              {$order.carrier.delay}
            </li>
          {/if}
        </ul>
      </div>
    {/block}

    {block name='hook_order_confirmation'}
      {$HOOK_ORDER_CONFIRMATION nofilter}
    {/block}
  </section>
{/block}

{block name='page_content_container'}
  <section id="content" class="page-content page-order-confirmation">
    {block name='order_confirmation_table'}
      <div class="order-confirmation-table">
        {include
          file='checkout/_partials/order-confirmation-table.tpl'
          products=$order.products
          subtotals=$order.subtotals
          totals=$order.totals
          labels=$order.labels
          add_product_link=false
        }
      </div>
    {/block}
  </section>

  {block name='hook_payment_return'}
    {if ! empty($HOOK_PAYMENT_RETURN)}
    <section id="content-hook_payment_return" class="card">
      {$HOOK_PAYMENT_RETURN nofilter}
    </section>
    {/if}
  {/block}

  {* {block name='customer_registration_form'}
    {if $customer.is_guest}
      <div id="registration-form" class="card order-confirmation-registration-form">
        <h3 class="text-center">{l s='Save time on your next order, sign up now' d='Shop.Theme.Checkout'}</h3>
        {render file='customer/_partials/customer-form.tpl' ui=$register_form}
      </div>
    {/if}
  {/block} *}

  {if !$registered_customer_exists}
    {block name='account_transformation_form'}
      <div class="card">
        <div class="card-block">
          {include file='customer/_partials/account-transformation-form.tpl'}
        </div>
      </div>
    {/block}
  {/if}

  {block name='hook_order_confirmation_1'}
    {hook h='displayOrderConfirmation1'}
  {/block}

  {block name='hook_order_confirmation_2'}
    <section id="content-hook-order-confirmation-footer">
      {hook h='displayOrderConfirmation2'}
    </section>
  {/block}
{/block}
