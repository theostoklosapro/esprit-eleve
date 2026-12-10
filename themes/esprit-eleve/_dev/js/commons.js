import $ from 'jquery';
import Splide from '@splidejs/splide';
import {
    fadeIn, fadeInFromBottom, fadeInFromLeft, fadeInFromRight, fadeInOutFromRight, fadeInOutFromLeft, animImage,
} from './components/animations';

/** * Déclaration des variables utiles ** */
// const $window = $(window);
// const windowWitdh = $window.width();
const $document = $(document);

// JS for fake select animation and value
$document.on(
    'click',
    '.select-replace-value',
    (e) => {
        e.stopPropagation();
        e.preventDefault();

        const $this = $(e.currentTarget);
        const parent = $this.parents('.select-replace');
        const drop = parent.find('.select-replace-drop');

        $('.select-replace-drop').not(drop).each((i, elt) => {
            $(elt)
                .stop()
                .hide()
                .siblings('.select-replace-value')
                .removeClass('open');
        });

        if (drop.find('> span').length > 0) {
            drop.stop().slideToggle().siblings('.select-replace-value').toggleClass('open');
        }
    },
);
$document.on(
    'click',
    '.select-replace-drop span',
    (e) => {
        e.stopPropagation();
        e.preventDefault();

        const $this = $(e.currentTarget);
        const value = $this.attr('data-value');
        const label = $this.attr('data-label');
        const select = $this.parents('.select-replace').find('select');
        const options = $this.parents('.select-replace').find('option');
        const inputValue = $this.parents('.select-replace').find('.select-replace-value');
        const drop = $this.parents('.select-replace-drop');
        const img = $this.attr('data-img');

        $this.siblings('span').removeClass('selected');
        $this.addClass('selected');
        options.attr('selected', false);
        select
            .val(value)
            .trigger('change')
            .find(`option[value="${value}"]`)
            .attr('selected', true);
        if (img) {
            inputValue.html(`<img src="${img}">${label}`).removeClass('open');
        } else {
            inputValue.text(label).removeClass('open');
        }
        drop.stop().slideUp();
    },
);

// Click on body for hide elements
$document.on(
    'click',
    'body',
    () => {
        const $selectDrop = $('.select-replace-drop');
        // const $searchInput = $('.search-widget-input-wrapper');

        if ($selectDrop.length > 0) {
            $selectDrop.each((i, elt) => {
                const $this = $(elt);
                $this.stop().slideUp().siblings('.select-replace-value').removeClass('open');
            });
        }
    },
);

$document.ready(() => {
    // Alerte IE
    $(document).on('click', '.js-alert-ie', (e) => {
        $(e.currentTarget).parents('#alert-ie').hide();
    });

    $('.open-search').on('click', () => {
        $('.header-search').slideToggle();
        $('.open-search').toggleClass('open');
    });

    // Prettyblocks - Section slider
    if ($('.section-block-splide').length) {
        $('.section-block-splide').each((i, elt) => {
            new Splide(elt, {
                pagination: false,
                arrows: true,
            }).mount();
        });
    }

    // Slider home tabs
    if ($('.nav-tabs-slider').length) {
        const tabs = new Splide('.nav-tabs-slider', {
            autoWidth: true,
            arrows: false,
            pagination: false,
            start: 0,
        });
        tabs.mount();
    }

    // Gestion du header sticky
    // const header = document.querySelector('#header');
    // let topHeaderHeight = $('.header-banner').outerHeight() + $('.header-top').outerHeight();
    // function stickyHeader() {
    //     $(document).on('scroll', () => {
    //         const { scrollTop } = $(document);
    //         if (scrollTop < topHeaderHeight) {
    //             header.style.top = `-${scrollTop}px`;
    //         } else {
    //             header.style.top = `-${topHeaderHeight}px`;
    //         }
    //     });
    // }

    // $(window).on('resize', () => {
    //     topHeaderHeight = $('.header-banner').outerHeight() + $('.header-top').outerHeight();
    // });

    // Smooth scroll anchor
    $('body').on('click', '.js-smooth-anchor', (e) => {
        $('html,body').animate({
            scrollTop: $($(e.currentTarget).data('anchor')).offset().top - ($('#header').height()),
        }, 'slow');
    });

    // stickyHeader();

    // Animations
    fadeIn();
    fadeInFromBottom();
    fadeInFromLeft();
    fadeInFromRight();
    fadeInOutFromRight();
    fadeInOutFromLeft();
    animImage();
});

// Animation button replace
$(document).on('mouseenter', '.animation-btn-replace', (e) => {
    e.stopPropagation();
    $(e.currentTarget).find('span').removeClass('btnanimreset');
    $(e.currentTarget).find('span').addClass('btnanim');
});

$(document).on('mouseleave', '.animation-btn-replace', (e) => {
    $(e.currentTarget).find('span').removeClass('btnanim');
    $(e.currentTarget).find('span').addClass('btnanimreset');
});

// Animation button splash
$(document).on('mouseenter', '.js-animation-btn-splash', (e) => {
    e.target.querySelector('.btn-bg').style.top = `calc(0px - 50% - ${e.target.offsetHeight}px + ${e.offsetY}px)`;
    e.target.querySelector('.btn-bg').style.left = `calc(0px - 50% + ${e.offsetX}px)`;
});
