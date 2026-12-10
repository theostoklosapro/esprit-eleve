/**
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
 */
import $ from 'jquery';

export function initTopMenu() {
    if ($(window).width() < 1200) {
        $('.js-menu-burger').on('click', (e) => {
            $('.js-menu-burger').toggleClass('menu-burger-open');
            $('#top-menu').toggleClass('show');
            $('body').toggleClass('menu-open');
        });
    }

    function closeSubMenu() {
        $('.has-submenu.open').find('.sub-menu').fadeOut(0);
        $('.has-submenu.open').removeClass('open');
        $('body').removeClass('menu-open');
    }

    function openSubMenu(e) {
        $('body').addClass('menu-open');

        // Fermeture des sous-menus déjà ouverts et pas de délai sur le fadein si on passe d'un sous-menu à un autre
        if ($('.has-submenu.open').length) {
            $('.has-submenu.open').find('.sub-menu').fadeOut();
            $('.has-submenu.open').removeClass('open');

            // Ouvertue du sous-menu
            $(e.currentTarget).parent('.has-submenu').addClass('open').find('.sub-menu')
                .fadeIn(0);
        } else {
            // Ouvertue du sous-menu
            $(e.currentTarget).parent('.has-submenu').addClass('open').find('.sub-menu')
                .fadeIn(300);
        }
    }

    $('.has-submenu .js-submenu-opener').on('click', (e) => {
        if ($(window).width() >= 992) {
            // Si clic sur une entrée déjà ouverte
            if ($(e.currentTarget).parent('.has-submenu').hasClass('open')) {
                closeSubMenu();
            } else {
                openSubMenu(e);
            }
        } else {
            $(e.currentTarget).parent('.has-submenu').siblings('.open').removeClass('open')
                .find('.sub-menu')
                .hide();
            $(e.currentTarget).parent('.has-submenu').toggleClass('open').find('.sub-menu')
                .fadeIn();
        }
    });

    $('.js-submenu-close').on('click', () => {
        closeSubMenu();
    });

    // Close menu on click outside
    const $body = $('body');
    $body.on('click', (e) => {
        if (!$(e.target).closest('#header').length && $body.hasClass('menu-open')) {
            closeSubMenu();
        }
    });
}

export function resetTopMenuEvents() {
    $('.js-menu-burger').off('click');
    $('.has-submenu .js-submenu-opener').off('click');
    $('.js-submenu-close').off('click');
}
