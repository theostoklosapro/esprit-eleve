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
import prestashop from 'prestashop';
import Splide from '@splidejs/splide';
import updateSources from './components/update-sources';

$(document).ready(() => {
    function createInputFile() {
        $('.js-file-input').on('change', (event) => {
            const target = $(event.currentTarget)[0];
            const file = (target) ? target.files[0] : null;

            if (target && file) {
                $(target).prev().text(file.name);
            }
        });
    }

    function createProductSpin() {
        const $quantityInput = $('#quantity_wanted');

        $quantityInput.TouchSpin({
            buttondown_class: 'btn js-touchspin',
            buttonup_class: 'btn js-touchspin',
            min: parseInt($quantityInput.attr('min'), 10),
            max: 1000000,
        });

        $('body').on('change keyup', '#quantity_wanted', (e) => {
            $(e.currentTarget).trigger('touchspin.stopspin');
            prestashop.emit('updateProduct', {
                eventType: 'updatedProductQuantity',
                event: e,
            });
        });
    }

    // createProductSpin();
    createInputFile();

    // Splide thumbnail carousel-
    function initProductSliders() {
        if ($('#product').length && $('#product .js-images-container #thumbnail-carousel').length) {
            const productCoverImg = $('#product .js-images-container .product-cover img');
            const productCoverModalImg = $('#product .product-cover-modal img');
            const hasModalThumbnails = $('#product .js-images-container #thumbnail-carousel').length;
            let modalThumbnails = '';

            const thumbnails = new Splide('#product .js-images-container #thumbnail-carousel', {
                perPage: 5,
                gap: 10,
                rewind: true,
                pagination: false,
                isNavigation: true,
                breakpoints: {
                    600: {
                        perPage: 3,
                    },
                },
            });

            thumbnails.mount();

            if (hasModalThumbnails) {
                modalThumbnails = new Splide('#product .product-zoom-modal #modal-thumbnail-carousel', {
                    perPage: 6,
                    autoWidth: true,
                    gap: 10,
                    rewind: true,
                    pagination: false,
                    paginationDirection: 'ttb',
                    isNavigation: true,
                    direction: 'ttb',
                    height: '100%',
                    breakpoints: {
                        768: {
                            direction: 'ltr',
                            paginationDirection: 'ltr',
                            perPage: 5,
                            height: 'auto',
                            autoWidth: false,
                        },
                        576: {
                            perPage: 3,
                        },

                    },
                });
                modalThumbnails.mount();
            }

            thumbnails.on('moved', (destIndex) => {
                const selectedSlide = $('.js-images-container .splide__slide.is-active img');
                updateSources(selectedSlide, productCoverImg);
                if (hasModalThumbnails) {
                    modalThumbnails.go(destIndex);
                }
            });
            modalThumbnails.on('moved', (destIndex) => {
                const selectedSlide = $('.product-zoom-modal .splide__slide.is-active img');
                updateSources(selectedSlide, productCoverModalImg);
                thumbnails.go(destIndex);
            });
        }
    }

    initProductSliders();
    // end Splide thumbnail carousel

    prestashop.on('updatedProduct', (event) => {
        createInputFile();

        if (event && event.product_minimal_quantity) {
            const minimalProductQuantity = parseInt(event.product_minimal_quantity, 10);
            const quantityInputSelector = '#quantity_wanted';
            const quantityInput = $(quantityInputSelector);

            // @see http://www.virtuosoft.eu/code/bootstrap-touchspin/ about Bootstrap TouchSpin
            quantityInput.trigger('touchspin.updatesettings', { min: minimalProductQuantity });
        }
        $($('.tabs .nav-link.active').attr('href')).addClass('active').removeClass('fade');
        $('.product-zoom-modal').replaceWith(event.product_images_modal);

        initProductSliders();
    });

    prestashop.on('handleError', () => {
        $('.js-add-to-cart').attr('disabled', false);
    });
});
