{*
 * This file allows you to customize your search page.
 * You can safely remove it if you want it to appear exactly like all other product listing pages
 *}
{extends file='catalog/listing/product-list.tpl'}

{block name='product_list_header'}
{/block}

{block name='search_header'}
    <h1 id="js-product-list-header">{l s='Résultats de la recherche pour «%search%»' sprintf=['%search%' => $smarty.get.s] d='Shop.Theme.Catalog'}</h1>
{/block}