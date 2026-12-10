/* eslint import/no-extraneous-dependencies: "off" */

// Imports: Dependencies
const { merge } = require('webpack-merge');
const CopyPlugin = require('copy-webpack-plugin');

const path = require('path');
const MiniCssExtractPlugin = require('mini-css-extract-plugin');
const common = require('./webpack.common');
const SVGIconsFontGenerator = require('./webpack/plugins/ee-icons-font');

// Exports
module.exports = merge(common, {
    mode: 'development',
    watch: true,
    watchOptions: {
        ignored: [
            '**/_dev/node_modules', // Exclu les fichiers dans le dossier _dev/node_modules
            '**/_dev/webpack.*.js', // Exclu les fichiers à la racine de _dev : webpack.*.js
            '**/_dev/*.json', // Exclu les fichiers à la racine de _dev : package.json, package-lock.json, composer.json
            '**/assets', // Exclu les fichiers dans le dossier assets/
            '**/config', // Exclu les fichiers dans le dossier config/
        ],
    },
    devtool: 'source-map',
    // Output
    output: {
        path: path.resolve(__dirname, '../assets/'),
        filename: 'js/[name].js',
    },
    module: {
        rules: [
            // Fonts
            {
                test: /\.(woff(2)?|ttf|eot|svg)(\?v=\d+\.\d+\.\d+)?$/,
                exclude: [
                    path.resolve(__dirname, '../_dev/backgrounds'),
                ],
                type: 'asset/resource',
                generator: {
                    filename: 'webfonts/[name][ext][query]',
                },
            },
            // Background images
            {
                test: /\.(jpeg|jpg|png|gif|svg)(\?v=\d+\.\d+\.\d+)?$/,
                include: [
                    path.resolve(__dirname, '../_dev/backgrounds'),
                    path.resolve(__dirname, '../_dev/node_modules'),
                ],
                type: 'asset/resource',
                generator: {
                    filename: 'backgrounds/[name]-[contenthash][ext]',
                },
            },
        ],
    },
    // Plugins
    plugins: [
        new MiniCssExtractPlugin({
            filename: 'css/[name].css',
        }),
        new SVGIconsFontGenerator({
            mode: 'development',
        }),
        // Keep the assets/img folder on compilation
        new CopyPlugin({
            patterns: [
                { from: '../assets/img', to: '../assets/img', noErrorOnMissing: true },
            ],
        }),
    ],
});
