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
import { fadeInFromBottom } from './components/animations';

$(document).ready(() => {
    const productConfig = (qv) => {
        qv.find('#quantity_wanted').TouchSpin({
            buttondown_class: 'btn js-touchspin',
            buttonup_class: 'btn js-touchspin',
            min: 1,
            max: 1000000,
        });
    };

    // Slider subcategories
    if ($('.subcategories-slider').length) {
        const subcategories = new Splide('.subcategories-slider', {
            autoWidth: true,
            gap: 20,
            arrows: false,
            pagination: false,
            start: 0,
        });
        subcategories.mount();
    }

    function initQuickviewSlider() {
        if ($('.quickview .js-images-container #thumbnail-carousel').length) {
            const quickviewCoverImg = $('.quickview .js-images-container .product-cover img');

            if ($('.quickview .js-images-container #thumbnail-carousel').length) {
                const quickviewThumbnails = new Splide('.quickview .js-images-container #thumbnail-carousel', {
                    perPage: 4,
                    gap: 10,
                    rewind: true,
                    pagination: false,
                    isNavigation: true,
                });

                quickviewThumbnails.mount();

                quickviewThumbnails.on('moved', (destIndex) => {
                    const selectedQuickviewSlide = $('.quickview .js-images-container .splide__slide.is-active img');
                    updateSources(selectedQuickviewSlide, quickviewCoverImg);
                });
            }
        }
    }

    prestashop.on('clickQuickView', (elm) => {
        const data = {
            action: 'quickview',
            id_product: elm.dataset.idProduct,
            id_product_attribute: elm.dataset.idProductAttribute,
        };
        $.post(prestashop.urls.pages.product, data, null, 'json').then((resp) => {
            $('body').append(resp.quickview_html);
            const productModal = $(`#quickview-modal-${resp.product.id}-${resp.product.id_product_attribute}`);
            productModal.modal('show');
            initQuickviewSlider();

            productModal.on('hidden.bs.modal', () => {
                productModal.remove();
            });
            productModal.on('shown.bs.modal', () => {
                productConfig(productModal);
            });
        }).fail((resp) => {
            prestashop.emit('handleError', { eventType: 'clickQuickView', resp });
        });
    });

    prestashop.on('updatedProduct', (event) => {
        initQuickviewSlider();
    });

    const parseSearchUrl = (event) => {
        if (event.target.dataset.searchUrl !== undefined) {
            return event.target.dataset.searchUrl;
        }

        if ($(event.target).parent()[0].dataset.searchUrl === undefined) {
            throw new Error('Can not parse search URL');
        }

        return $(event.target).parent()[0].dataset.searchUrl;
    };

    $('body').on('change', '#search_filters input[data-search-url]', (event) => {
        const encodedUrl = parseSearchUrl(event);
        const decodedUrl = atob(encodedUrl);
        prestashop.emit('updateFacets', decodedUrl);
    });

    $('body').on('click', '#search_filter_toggler, .js-search-filters-close', () => {
        $('body').toggleClass('body-backdrop');
        $('#search_filters_wrapper').toggleClass('show');
        $('#search_filters').scrollTop(0);
    });

    $(window).on('resize', () => {
        if ($(window).width() >= 992) {
            $('body').removeClass('body-backdrop');
            $('#search_filters_wrapper').removeClass('show');
        }
    });

    $('body').on('click', '.js-search-filters-clear-all', (event) => {
        prestashop.emit('updateFacets', parseSearchUrl(event));
    });

    $('body').on('click', '.js-search-link', (event) => {
        event.preventDefault();
        prestashop.emit('updateFacets', $(event.target).closest('a').get(0).href);
    });

    $('body').on('change', '#select-sort-order', () => {
        const urlsearch = $('#select-sort-order option:selected').val();
        prestashop.emit('updateFacets', urlsearch);
    });

    $('body').on('change', '#search_filters select', (e) => {
        const encodedUrl = $(e.target).val();
        const decodedUrl = atob(encodedUrl);
        prestashop.emit('updateFacets', decodedUrl);
    });

    function updateProductListDOM(data) {
        $('#search_filters').replaceWith(data.rendered_facets);
        $('#js-active-search-filters').replaceWith(data.rendered_active_filters);
        $('#js-product-list-top').replaceWith(data.rendered_products_top);
        $('#js-product-list').replaceWith(data.rendered_products);
        $('#js-product-list-bottom').replaceWith(data.rendered_products_bottom);
        if (typeof (data.rendered_products_header) !== 'undefined' && data.rendered_products_header) {
            $('#js-product-list-header').replaceWith(data.rendered_products_header);
        }
    }

    prestashop.on('updateProductList', (data) => {
        updateProductListDOM(data);
        fadeInFromBottom();
        // window.scrollTo(0, 0);
    });
});
