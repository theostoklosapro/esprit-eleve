{assign var=_counter value=0}
{function name="menu" nodes=[] depth=0 parent=null}

  {if $nodes|count}
    {if $depth === 0}
      <div class="top-menu" id="top-menu">
        <div id="_mobile_header_search"></div>
        <div class="d-flex justify-content-between">
          <div id="_mobile_header_user"></div>
          <div id="_mobile_header_cart"></div>
        </div>
      {/if}

      <ul data-depth="{$depth}">
        {foreach from=$nodes item=node}
          <li
            class="{if $depth === 0}top-menu-item{if $node.children|count} has-submenu{/if}{/if}"
            id="{$node.page_identifier}"
          >
            {assign var=_counter value=$_counter+1}
            {if $depth === 0 && $node.children|count}
              <span class="{if $depth === 0} top-menu-item-title js-submenu-opener{/if}">{$node.label} <i class="icon-chevron-down"></i></span>
            {else}
              <a
                class="{if $depth === 0}top-menu-item-title{/if}{if $node.page_identifier == "lnk-nos-formations"} btn btn-primary btn-small{/if}"
                href="{$node.url}"
                data-depth="{$depth}"
                {if $node.open_in_new_window} target="_blank" {/if}
              >
                {$node.label}
              </a>
            {/if}

            {if $node.children|count}
              {if $depth === 0}
                <div class="sub-menu">
                  <div class="container">
                    <div class="sub-menu-name">
                      <span class="h1 mb-0">{$node.label}</span>
                      <button class="js-submenu-close btn btn-secondary-dark btn-icon btn-small btn-icon-only">
                        <i class="icon-close"></i>
                        <span class="sr-only">{l s='Fermer' d='Shop.Theme.Actions'}</span>
                      </button>
                    </div>
                    <div class="row sub-menu-row">
                      <div class="col-md-4">
                        <a href="{$node.url}" class="btn btn-primary" {if $node.open_in_new_window} target="_blank" {/if}>
                          {l s='Voir tous les produits' d='Shop.Theme.Catalog'}
                          <i class="icon-chevron-right"></i>
                        </a>
                      </div>
                      <div class="col-md-8 sub-menu-list">
                        {menu nodes=$node.children depth=$node.depth parent=$node}
                      </div>
                    </div>
                  </div>
                </div>
              {else}
                {menu nodes=$node.children depth=$node.depth parent=$node}
              {/if}
            {/if}
          </li>
        {/foreach}
      </ul>

    {if $depth === 0}
      <div class="top-menu-bottom">
        <div id="_mobile_contact_link"></div>
        <div id="_mobile_currency_selector"></div>
        <div id="_mobile_language_selector"></div>
      </div>
      </div>
    {/if}
  {/if}
{/function}

<nav class="menu">
  {if $menu.children|count}
    <button class="menu-burger js-menu-burger btn btn-icon-only d-lg-none">
      <span class="menu-burger-inner"></span>
      <span class="sr-only">{l s='Menu' d='Shop.Theme.Catalog'}</span>
    </button>
  {/if}

  {menu nodes=$menu.children}
</nav>
