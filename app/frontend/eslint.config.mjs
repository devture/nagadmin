import eslint from '@eslint/js';
import { defineConfig } from 'eslint/config';
import tseslint from 'typescript-eslint';
import eslintReact from '@eslint-react/eslint-plugin';
import globals from 'globals';

export default defineConfig(
	// Base JavaScript recommended rules
	eslint.configs.recommended,

	// TypeScript recommended rules
	...tseslint.configs.recommended,

	// React and TypeScript configuration
	{
		files: ['**/*.{ts,tsx,js,jsx}'],
		// Includes the Rules of Hooks and exhaustive-deps checks.
		extends: [eslintReact.configs['recommended-typescript']],

		languageOptions: {
			parser: tseslint.parser,
			parserOptions: {
				ecmaVersion: 'latest',
				sourceType: 'module',
				ecmaFeatures: {
					jsx: true,
				},
			},
			globals: {
				...globals.browser,
			},
		},

		rules: {
			// TypeScript specific adjustments
			'@typescript-eslint/no-explicit-any': 'warn',
			'@typescript-eslint/explicit-module-boundary-types': 'off',
			'@typescript-eslint/no-unused-vars': ['warn', {
				argsIgnorePattern: '^_',
				varsIgnorePattern: '^_',
			}],

			// General rules
			'no-console': 'off',
			'prefer-const': 'warn',
			'no-var': 'error',
		},
	},

	// Ignore patterns
	{
		ignores: [
			'node_modules/**',
		],
	}
);
