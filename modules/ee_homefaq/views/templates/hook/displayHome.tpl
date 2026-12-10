{* Esprit Eleve - FAQ Home *}
{if isset($ee_homefaq_items) && $ee_homefaq_items|count > 0}
  <div class="ee-homefaq container" id="eeHomefaqAccordion">
    <div class="row">
      <div class="col-lg-8 offset-lg-2">
        <h2 class="text-center">{l s='Questions fréquentes' d='Modules.Ee_homefaq.Theme'}</h2>
        <p class="text-center ee-homefaq__subtitle">{l s='Tout ce que vous devez savoir sur nos formations' d='Modules.Ee_homefaq.Theme'}</p>
        {foreach from=$ee_homefaq_items item=faqItem name=faq}
          {assign var='faqContentId' value="eeHomefaqCollapse`$faqItem.id_ee_homefaq_item`"}
          {assign var='faqHeadingId' value="eeHomefaqHeading`$faqItem.id_ee_homefaq_item`"}
          <div class="accordion-item">
            <div class="accordion-item__header" id="{$faqHeadingId}">
              <p class="accordion-item__header__label h5" data-toggle="collapse" data-target="#{$faqContentId}" aria-expanded="false" aria-controls="{$faqContentId}">
                {$faqItem.title}
              </p>
            </div>
            <div id="{$faqContentId}" class="accordion-item__content collapse" aria-labelledby="{$faqHeadingId}" data-parent="#eeHomefaqAccordion">
              <div class="mt-3">
                {$faqItem.content nofilter}
              </div>
            </div>
          </div>
        {/foreach}
      </div>
    </div>
  </div>
{/if}
