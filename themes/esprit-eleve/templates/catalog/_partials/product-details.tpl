<div class="tab-pane fade{if !$product.description} show active{/if}"
    id="product-details"
    data-product="{$product.embedded_attributes|json_encode}"
    role="tabpanel"
  >
  {block name='product_reference'}
    {if isset($product_manufacturer->id)}
      <div class="product-manufacturer mb-3">
        {if isset($manufacturer_image_url)}
          <a href="{$product_brand_url}">
            <img src="{$manufacturer_image_url}" class="img img-thumbnail manufacturer-logo" alt="{$product_manufacturer->name}">
          </a>
        {else}
          <label class="label">{l s='Brand' d='Shop.Theme.Catalog'}</label>
          <span>
            <a href="{$product_brand_url}">{$product_manufacturer->name}</a>
          </span>
        {/if}
      </div>
    {/if}
    {if isset($product.reference_to_display) && $product.reference_to_display neq ''}
      <div class="product-reference mt-2">
        <span class="fw-600">{l s='Reference' d='Shop.Theme.Catalog'} : </span>
        <span>{$product.reference_to_display}</span>
      </div>
    {/if}
  {/block}

  {block name='product_quantities'}
    {if $product.show_quantities}
      <div class="product-quantities mt-2">
        <span class="fw-600">{l s='In stock' d='Shop.Theme.Catalog'} : </span>
        <span data-stock="{$product.quantity}" data-allow-oosp="{$product.allow_oosp}">{$product.quantity} {$product.quantity_label}</span>
      </div>
    {/if}
  {/block}

  {block name='product_availability_date'}
    {if $product.availability_date}
      <div class="product-availability-date mt-2">
        <span class="fw-600">{l s='Availability date:' d='Shop.Theme.Catalog'} </span>
        <span>{$product.availability_date}</span>
      </div>
    {/if}
  {/block}

  {block name='product_out_of_stock'}
    <div class="product-out-of-stock mt-2">
      {hook h='actionProductOutOfStock' product=$product}
    </div>
  {/block}

  {block name='product_features'}
    {if $product.grouped_features}
      <section class="product-features mt-4">
        <p class="h4 mb-2">{l s='Data sheet' d='Shop.Theme.Catalog'} : </p>
        <ul class="list mb-0">
        {foreach from=$product.grouped_features item=feature}
          <li>
            <span class="fw-600">{$feature.name} : </span>
            <span>{$feature.value|escape:'htmlall'|nl2br nofilter}</span>
          </li>
        {/foreach}
        </ul>
      </section>
    {/if}
  {/block}

  {* if product have specific references, a table will be added to product details section *}
  {block name='product_specific_references'}
    {if !empty($product.specific_references)}
      <section class="product-features mt-4">
        <p class="h4 mb-2">{l s='Specific References' d='Shop.Theme.Catalog'} : </p>
        <ul class="list mb-0">
          {foreach from=$product.specific_references item=reference key=key}
            <li>
              <span class="fw-600">{$key} : </span>
              <span>{$reference}</span>
          </li>
          {/foreach}
        </ul>
      </section>
    {/if}
  {/block}

  {block name='product_condition'}
    {if $product.condition}
      <div class="product-condition mt-2">
        <label class="label">{l s='Condition' d='Shop.Theme.Catalog'} </label>
        <span>{$product.condition.label}</span>
      </div>
    {/if}
  {/block}
</div>
