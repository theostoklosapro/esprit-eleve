{extends file='customer/page.tpl'}

{block name='page_title'}
  <h1 class="h1">{l s='Return details' d='Shop.Theme.Customeraccount'}</h1>
{/block}

{block name='page_content'}
  {block name='order_return_infos'}
    <div id="order-return-infos">
      <p>
        <strong>{l
          s='%number% on %date%'
          d='Shop.Theme.Customeraccount'
          sprintf=['%number%' => $return.return_number, '%date%' => $return.return_date]}
        </strong>
      </p>
      <p>{l s='We have logged your return request.' d='Shop.Theme.Customeraccount'}</p>
      <p>{l
        s='Your package must be returned to us within %number% days of receiving your order.'
        d='Shop.Theme.Customeraccount'
        sprintf=['%number%' => $configuration.number_of_days_for_return]}</p>
      <p>
        {* [1][/1] is for a HTML tag. *}
        {l
          s='The current status of your merchandise return is: [1] %status% [/1]'
          d='Shop.Theme.Customeraccount'
          sprintf=[
            '[1]' => '<strong>',
            '[/1]' => '</strong>',
            '%status%' => $return.state_name
          ]
        }
      </p>
      <p>{l s='List of items to be returned:' d='Shop.Theme.Customeraccount'}</p>

      <section>
        <table class="table table-products d-none d-lg-table">
          <thead>
            <tr>
              <th colspan="2">{l s='Product' d='Shop.Theme.Catalog'}</th>
              <th>{l s='Quantity' d='Shop.Theme.Checkout'}</th>
            </tr>
          </thead>
          <tbody>
          {foreach from=$products item=product}
            <tr>
              <td class="table-products-img">
                {if isset($product.cover) && !empty($product.cover)}
                  <img src="{$product.cover.medium.url}" alt="{$product.name}">
                {elseif isset($urls.no_picture_image)}
                  <img src="{$urls.no_picture_image.medium.url}">
                {/if}
              </td>
              <td class="table-products-text">
                <p>{$product.product_name}</p>
                {if $product.product_reference}
                  <p class="xsmall fw-600">
                    {l s='Reference' d='Shop.Theme.Catalog'}: {$product.product_reference}
                  </p>
                {/if}
                {if $product.customizations}
                  {foreach from=$product.customizations item="customization"}
                    <div class="customization">
                      <a href="#" class="link-border small" data-toggle="modal" data-target="#product-customizations-modal-{$customization.id_customization}">{l s='Product customization' d='Shop.Theme.Catalog'}</a>
                    </div>
                    <div class="modal fade customization-modal" id="product-customizations-modal-{$customization.id_customization}" tabindex="-1" role="dialog" aria-hidden="true">
                      <div class="modal-dialog" role="document">
                        <div class="modal-content">
                          <div class="modal-header">
                            <span class="modal-title">{l s='Product customization' d='Shop.Theme.Catalog'}</span>
                            <button type="button" class="close" data-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
                              <i class="icon-close"></i>
                            </button>
                          </div>
                          <div class="modal-body">
                            {foreach from=$customization.fields item="field"}
                              <div class="row mb-4">
                                <div class="col-sm-3 col-4">
                                  {$field.label}
                                </div>
                                <div class="col-sm-9 col-8">
                                  {if $field.type == 'text'}
                                    {if (int)$field.id_module}
                                      {$field.text nofilter}
                                    {else}
                                      {$field.text}
                                    {/if}
                                  {elseif $field.type == 'image'}
                                    <img src="{$field.image.small.url}">
                                  {/if}
                                </div>
                              </div>
                            {/foreach}
                          </div>
                        </div>
                      </div>
                    </div>
                  {/foreach}
                {/if}
              </td>
              <td class="table-products-qty">
                <span class="xsmall">
                {if $product.customizations}
                  {$product.product_quantity}
                {else}
                  {foreach $product.customizations as $customization}
                    {$customization.quantity}
                  {/foreach}
                {/if}
                {$product.product_quantity}
                </span>
              </td>
            </tr>
          {/foreach}
          </tbody>
        </table>

        <div class="order-items table-resp d-lg-none">
          {foreach from=$products item=product}
            <div class="order-item table-resp-item">
              <div class="row align-items-center">
                <div class="col-sm-2 col-4 table-products-img">
                  {if isset($product.cover) && !empty($product.cover)}
                    <img src="{$product.cover.medium.url}" alt="{$product.name}">
                  {elseif isset($urls.no_picture_image)}
                    <img src="{$urls.no_picture_image.medium.url}">
                  {/if}
                </div>
                <div class="col-sm-8 col-8 table-products-text">
                  <p>{$product.product_name}</p>
                  {if $product.product_reference}
                    <p class="xsmall fw-600">
                      {l s='Reference' d='Shop.Theme.Catalog'}: {$product.product_reference}
                    </p>
                  {/if}
                  {if $product.customizations}
                    {foreach from=$product.customizations item="customization"}
                      <div class="customization">
                        <a href="#" class="link-border small" data-toggle="modal" data-target="#product-customizations-modal-{$customization.id_customization}">{l s='Product customization' d='Shop.Theme.Catalog'}</a>
                      </div>
                      <div class="modal fade customization-modal" id="product-customizations-modal-{$customization.id_customization}" tabindex="-1" role="dialog" aria-hidden="true">
                        <div class="modal-dialog" role="document">
                          <div class="modal-content">
                            <div class="modal-header">
                              <span class="modal-title">{l s='Product customization' d='Shop.Theme.Catalog'}</span>
                              <button type="button" class="close" data-dismiss="modal" aria-label="{l s='Close' d='Shop.Theme.Global'}">
                                <i class="icon-close"></i>
                              </button>
                            </div>
                            <div class="modal-body">
                              {foreach from=$customization.fields item="field"}
                                <div class="row mb-4">
                                  <div class="col-sm-3 col-4">
                                    {$field.label}
                                  </div>
                                  <div class="col-sm-9 col-8">
                                    {if $field.type == 'text'}
                                      {if (int)$field.id_module}
                                        {$field.text nofilter}
                                      {else}
                                        {$field.text}
                                      {/if}
                                    {elseif $field.type == 'image'}
                                      <img src="{$field.image.small.url}">
                                    {/if}
                                  </div>
                                </div>
                              {/foreach}
                            </div>
                          </div>
                        </div>
                      </div>
                    {/foreach}
                  {/if}
                </div>
                <div class="col-sm-2 col-6 table-products-qty text-md-center mt-3 mt-md-0">
                  {l s='Quantité' d='Shop.Theme.Customeraccount'}
                  <span class="mt-2 mx-md-auto">
                    {if $product.customizations}
                      {$product.product_quantity}
                    {else}
                      {foreach $product.customizations as $customization}
                        {$customization.quantity}
                      {/foreach}
                    {/if}
                    {$product.product_quantity}
                  </span>
                </div>
              </div>
            </div>
          {/foreach}
        </div>
      </section>
    </div>
  {/block}

  {if $return.state == 2}
    <section class="card">
      <h2>{l s='Reminder' d='Shop.Theme.Customeraccount'}</h2>
      <p>
        {l
          s='All merchandise must be returned in its original packaging and in its original state.'
          d='Shop.Theme.Customeraccount'
        }<br>
        {* [1][/1] is for a HTML tag. *}
        {l
          s='Please print out the [1]returns form[/1] and include it with your package.'
          d='Shop.Theme.Customeraccount'
          sprintf=[
            '[1]' => '<a href="'|cat:$return.print_url|cat:'">',
            '[/1]' => '</a>'
          ]
        }
        <br>
        {* [1][/1] is for a HTML tag. *}
        {l
          s='Please check the [1]returns form[/1] for the correct address.'
          d='Shop.Theme.Customeraccount'
          sprintf=[
            '[1]' => '<a href="'|cat:$return.print_url|cat:'">',
            '[/1]' => '</a>'
          ]
        }
      </p>
      <p class="mb-0">
        {l
          s='When we receive your package, we will notify you by email. We will then begin processing order reimbursement.'
          d='Shop.Theme.Customeraccount'
        }<br>
        <a class="link-border" href="{$urls.pages.contact}">
          {l
            s='Please let us know if you have any questions.'
            d='Shop.Theme.Customeraccount'
          }
        </a><br>
        {l
          s='If the conditions of return listed above are not respected, we reserve the right to refuse your package and/or reimbursement.'
          d='Shop.Theme.Customeraccount'
        }
      </p>
    </section>
  {/if}
{/block}
