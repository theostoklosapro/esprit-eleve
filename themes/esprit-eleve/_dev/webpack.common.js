/* eslint import/no-extraneous-dependencies: "off" */

// Imports: Dependencies
const webpack = require('webpack');
const path = require('path');
const fs = require('fs');

// Linters
const ESLintPlugin = require('eslint-webpack-plugin');
const StylelintPlugin = require('stylelint-webpack-plugin');

// const WebpackAssetsManifest = require('webpack-assets-manifest');
const MiniCssExtractPlugin = require('mini-css-extract-plugin');
const { CleanWebpackPlugin } = require('clean-webpack-plugin');

require('@babel/register');

// Webpack Configuration
module.exports = {
    // Entry
    entry: {
        theme: [
            './js/theme.js',
            './css/theme.scss',
        ],
        error: ['./css/error.scss'],
    },
    // Loaders
    module: {
        rules: [
            // JavaScript Files
            {
                test: /\.js$/,
                exclude: /node_modules/,
                use: {
                    loader: 'babel-loader',
                    options: {
                        presets: ['@babel/preset-env'],
                        plugins: ['@babel/plugin-transform-class-properties'],
                    },
                },
            },
            // CSS Files
            {
                test: /\.(scss|css)$/,
                use: [
                    {
                        loader: MiniCssExtractPlugin.loader,
                        options: {
                            publicPath: '../',
                        },
                    },
                    'css-loader',
                    'postcss-loader',
                ],
            },
        ],
    },
    externals: {
        prestashop: 'prestashop',
        $: '$',
        jquery: 'jQuery',
    },
    // Plugins
    plugins: [
        new CleanWebpackPlugin({
            cleanStaleWebpackAssets: false,
        }),
        new ESLintPlugin({
            failOnError: false,
            fix: true,
            context: 'js',
        }),
        new StylelintPlugin({
            failOnError: false,
            fix: true,
            context: 'css',
        }),
    ],
};
