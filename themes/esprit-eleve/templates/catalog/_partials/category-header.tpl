{if isset($category)}
    {assign var="image" value=$category.image}
    {assign var="title" value=$category.name}
    {assign var="description" value=$category.description}
{/if}
<section class="category-header{if !isset($image)} category-header-no-image{/if}{if !isset($description)} category-header-no-desc{/if}" id="js-product-list-header">
    <div class="container">
        <h1 class="category-header-title">{$title}</h1>
        {if isset($description)}
            <div class="row">
                <div id="category-description" class="category-header-desc col-lg-6 col-md-8 col-12">{$description nofilter}</div>
            </div>
        {/if}
        {if isset($image)}
            <picture>
                {if !empty($category.image.large.sources.avif)}
                    <source srcset="{$image.bySize.category_top.sources.avif} 1x, {$image.bySize.category_top_2x.sources.avif} 2x" type="image/avif">
                {/if}
                {if !empty($category.image.large.sources.webp)}
                    <source srcset="{$image.bySize.category_top.sources.webp} 1x, {$image.bySize.category_top_2x.sources.webp} 2x" type="image/webp">
                {/if}
                {if !empty($image.bySize.category_top)}
                    <img
                        class="category-header-image"
                        src="{$image.bySize.category_top.url}"
                        srcset="{$image.bySize.category_top_2x.url} 2x"
                        alt="{if !empty($image.legend)}{$image.legend}{else}{$title}{/if}"
                    >
                {/if}
            </picture>
        {/if}
    </div>
</section>

{* <div class="card-category">
    <div class="card-category-text">
        <h1>{$category.name}</h1>
        {if $category.description}
            <div id="category-description">{$category.description nofilter}</div>
        {/if}
    </div>
    {if isset($category.image)}
        <img src="{$category.image.bySize.category_top.url}" srcset="{$category.image.bySize.category_top_2x.url} 2x" alt="{if !empty($category.image.legend)}{$category.image.legend}{else}{$category.name}{/if}" loading="lazy">
    {/if}
</div> *}
