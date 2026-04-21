// A modifier
module.exports = {
    root: true,
    extends: 'airbnb-base',
    settings: {
        'import/resolver': {
            webpack: {
                config: 'webpack.common.js',
            },
        },
    },
    rules: {
        indent: ['error', 4],
        'default-case-last': 0,
        'default-param-last': 0,
        'grouped-accessor-pairs': 0,
        'no-constructor-return': 0,
        'no-nonoctal-decimal-escape': 0,
        'max-len': ['error', { code: 150 }],
        'consistent-return': 0,
        'no-unused-vars': 0,
    },
    globals: {
        google: true,
        document: true,
        navigator: false,
        window: true,
        prestashop: true,
    },
    env: {
        browser: true,
        es6: true,
        node: true,
        jquery: true,
    },
};
