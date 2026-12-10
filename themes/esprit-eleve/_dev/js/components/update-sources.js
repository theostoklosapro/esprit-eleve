/**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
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
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 */
import $ from 'jquery';

export default function updateSources(newImg, imgSource) {
    if (imgSource === undefined) {
        return;
    }

    // Get source siblings of the img tag
    const newImg1x = $(newImg).data('cover-src');
    const newImg2x = $(newImg).data('cover-srcset');
    const newImgWebp = $(newImg).data('cover-webp');
    const newImgAvif = $(newImg).data('cover-avif');

    // Update them if they exist and we have a source for them
    if (newImgWebp && newImgWebp.length) {
        imgSource.siblings('source[type="image/webp"]').attr('srcset', newImgWebp);
    }
    if (newImgAvif && newImgAvif.length) {
        imgSource.siblings('source[type="image/avif"]').attr('srcset', newImgAvif);
    }
    imgSource.attr({
        src: newImg1x,
        srcset: newImg2x,
    });
}
