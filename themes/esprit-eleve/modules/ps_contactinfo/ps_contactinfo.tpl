{**
 * 2007-2017 PrestaShop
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
 * @copyright 2007-2017 PrestaShop SA
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}

<div class="footer-middle-contact col-xl-5 col-lg-3">
  <img class="logo" src="{$shop.logo}" alt="{$shop.name}">

  <p class="small opacity-07 mb-0">{$contact_infos.address.formatted nofilter}</p>
  {if $contact_infos.phone}
    <p class="mb-0">
      <a class="small opacity-07" href="tel:{$contact_infos.phone|replace:' ':''}">{$contact_infos.phone}</a>
    </p>
  {/if}
  {if $contact_infos.email}
    <p class="mb-0">
      <a class="small opacity-07" href="mailto:{$contact_infos.email}">{$contact_infos.email}</a>
    </p>
  {/if}
  {if $contact_infos.fax}
    <p class="small opacity-07 mb-0">
    {l
      s='Fax: [1]%fax%[/1]'
      sprintf=[
        '[1]' => '<span>',
        '[/1]' => '</span>',
        '%fax%' => $contact_infos.fax
      ]
      d='Shop.Theme.Global'
    }
    </p>
  {/if}
</div>
