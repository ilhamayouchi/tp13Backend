const js = require('@eslint/js');
const globals = require('globals');
module.exports = [
  { ignores: ['coverage/**', 'reports/**'] },
  js.configs.recommended,
  { languageOptions: { sourceType: 'commonjs', globals: globals.node },
    rules: { 'no-unused-vars': ['error', { argsIgnorePattern: '^_' }], 'eqeqeq': 'error' } },
  { files: ['test/**/*.js'], languageOptions: { globals: globals.jest } }
];
