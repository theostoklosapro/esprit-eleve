{**
  * 2007-2019 PrestaShop.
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
  * @copyright 2007-2019 PrestaShop SA
  * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
  * International Registered Trademark & Property of PrestaShop SA
  *}
  {if $displayedFacets|count}
    <div id="search_filters" class="search_filters">
      {block name='facets_clearall_button'}
        {if $activeFilters|count}
          <div class="clear-all-wrapper">
            <button data-search-url="{$clear_all_link}" class="btn btn-dotted w-100 js-search-filters-clear-all">
              <i class="icon-close"></i>
              {l s='Tout réinitialiser' d='Shop.Theme.Actions'}
            </button>
          </div>
        {/if}
      {/block}
  
      <div class="update-filters-wrapper d-lg-none">
        <button class="btn btn-primary w-100 js-search-filters-close">
          {l s='Valider les filtres' d='Shop.Theme.Actions'}
          <i class="icon-check"></i>
        </button>
      </div>
  
      {foreach from=$displayedFacets item="facet"}
  
          {assign var=_expand_id value=10|mt_rand:100000}
          {assign var=_collapse value=true}
          {foreach from=$facet.filters item="filter"}
              {if $filter.active}{assign var=_collapse value=false}{/if}
          {/foreach}
        <div class="search_filters_item">
          <p class="h3 d-none d-lg-block">{$facet.label}</p>
          <div data-target="#facet_{$_expand_id}" class="search_filters_item_title d-lg-none{if $_collapse} collapsed{/if}" data-toggle="collapse"{if !$_collapse} aria-expanded="true"{/if}>
              <p class="h3 mb-0">{$facet.label}</p>
              <i class="icon-chevron-up"></i>
          </div>
  
          {if in_array($facet.widgetType, ['radio', 'checkbox'])}
            {block name='facet_item_other'}
              <div id="facet_{$_expand_id}" class="collapse{if !$_collapse} show{/if}">
                {foreach from=$facet.filters key=filter_key item="filter"}
                  {if !$filter.displayed}
                    {continue}
                  {/if}
  
                  {if $facet.widgetType == 'radio'}
                    <div class="form-group">
                      <label class="custom-radio-label" for="facet_input_{$_expand_id}_{$filter_key}">
                        <span 
                          class="custom-radio{if isset($filter.properties.color) || isset($filter.properties.texture)} custom-radio-color{/if}"
                          {if isset($filter.properties.color)}
                            style="background-color:{$filter.properties.color}"
                          {elseif isset($filter.properties.texture)}
                            style="background-image:url({$filter.properties.texture})"
                          {/if}
                        >
                          <input 
                            id="facet_input_{$_expand_id}_{$filter_key}"
                            name="facet_input_{$_expand_id}_{$filter_key}"
                            data-search-url="{$filter.nextEncodedFacetsURL}"
                            type="radio"
                            {if $filter.active }checked{/if}
                          >
                          <span></span>
                        </span>
                        {$filter.label}
                        {*{if $filter.magnitude and $show_quantities}*}
                              {*<span class="magnitude">({$filter.magnitude})</span>*}
                          {*{/if}*}
                      </label>
                    </div>
                  {else}
                  <div class="form-group">
                    <span class="custom-checkbox{if isset($filter.properties.color) || isset($filter.properties.texture)} custom-checkbox-color{/if}">
                      <label for="facet_input_{$_expand_id}_{$filter_key}">
                        <input
                          id="facet_input_{$_expand_id}_{$filter_key}"
                          name="facet_input_{$_expand_id}_{$filter_key}"
                          data-search-url="{$filter.nextEncodedFacetsURL}"
                          type="checkbox"
                          {if $filter.active }checked{/if}
                        >
                        <span
                          class="checkbox-checked"
                          {if isset($filter.properties.color)}
                            style="background-color:{$filter.properties.color}"
                          {elseif isset($filter.properties.texture)}
                            style="background-image:url({$filter.properties.texture})"
                          {/if}
                        >
                        </span>
                        {$filter.label}
                        {*{if $filter.magnitude and $show_quantities}*}
                          {*<span class="magnitude">({$filter.magnitude})</span>*}
                        {*{/if}*}
                      </label>
                    </span>
                  </div>
                  {/if}
                {/foreach}
              </div>
            {/block}
  
          {elseif $facet.widgetType == 'dropdown'}
            {block name='facet_item_dropdown'}
              <div id="facet_{$_expand_id}" class="form-group collapse{if !$_collapse} show{/if}">
                <div class="select-replace select-replace-small">
                  <select name="facet_{$_expand_id}" id="facet_{$_expand_id}">
                    <option value="">---</option>
                    {foreach from=$facet.filters item="filter"}
                      <option value="{$filter.nextEncodedFacetsURL}" {if $filter.active} selected="selected"{/if}>
                        {$filter.label}
                        {if $filter.magnitude and $show_quantities}
                            ({$filter.magnitude})
                        {/if}
                      </option>
                    {/foreach}
                  </select>
                  <span class="select-replace-value">
                    {foreach from=$facet.filters item="filter"}
                      {if $filter.active}
                        {assign var='selected_value' value=$filter.label}
                          {if $filter.magnitude and $show_quantities}
                            {assign var='selected_magnitude' value=$filter.magnitude}
                          {/if}
                      {/if}
                    {/foreach}
                    {if isset($selected_value) && !empty($selected_value)}
                      {$selected_value} {if isset($selected_magnitude) && !empty($selected_magnitude)}({$selected_magnitude}){/if}
                    {else}
                      ---
                    {/if}
                  </span>
                  <div class="select-replace-drop">
                    {foreach from=$facet.filters item="filter"}
                      <span data-value="{$filter.nextEncodedFacetsURL}" data-label="{$filter.label} {if $filter.magnitude and $show_quantities}({$filter.magnitude}){/if}">{$filter.label} {if $filter.magnitude and $show_quantities}({$filter.magnitude}){/if}</span>
                    {/foreach}
                  </div>
                </div>
              </div>
            {/block}
  
          {elseif $facet.widgetType == 'slider'}
            {block name='facet_item_slider'}
              {foreach from=$facet.filters item="filter"}
                <ul id="facet_{$_expand_id}"
                  class="faceted-slider collapse{if !$_collapse} show{/if}"
                  data-slider-min="{$facet.properties.min}"
                  data-slider-max="{$facet.properties.max}"
                  data-slider-id="{$_expand_id}"
                  data-slider-values="{$filter.value|@json_encode}"
                  data-slider-unit="{$facet.properties.unit}"
                  data-slider-label="{$facet.label}"
                  data-slider-specifications="{$facet.properties.specifications|@json_encode}"
                  data-slider-encoded-url="{$filter.nextEncodedFacetsURL}"
                >
                  <li>
                    <p id="facet_label_{$_expand_id}">
                      {$filter.label}
                    </p>
  
                    <div id="slider-range_{$_expand_id}"></div>
                  </li>
                </ul>
              {/foreach}
            {/block}
          {/if}
        </div>
      {/foreach}
    </div>
  {/if}
  