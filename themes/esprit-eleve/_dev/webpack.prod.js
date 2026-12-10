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
    mode: 'production',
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
    plugins: [
        new MiniCssExtractPlugin({
            filename: 'css/[name].css',
        }),
        new SVGIconsFontGenerator({
            mode: 'production',
        }),
        // Keep the assets/img folder on compilation
        new CopyPlugin({
            patterns: [
                { from: '../assets/img', to: '../assets/img', noErrorOnMissing: true },
            ],
        }),
    ],
});
