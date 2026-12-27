#!/usr/bin/env node

import { test } from 'node:test';
import assert from 'node:assert/strict';

/*
 * Levenshtein distance copied from e-choroba
 * but showing here that npm for node.js
 * keeping up with Perl and CPAN.
 */
import { distance as levenshteinDistance }
    from 'fastest-levenshtein';

function oneEdit(source, target) {
    return levenshteinDistance(source, target) == 1 ? 
        'true' : 'false'
}

const examples = [
    { source: 'ab', target: 'acb', out: 'true' },
    { source: '1203', target: '1213', out: 'true' },
    { source: 'a', target: '', out: 'true' },
    { source: 'cab', target: 'ad', out: 'false' },
    { source: 'abc', target: 'abc', out: 'false' },
]


for (const { source, target, out } of examples) {
    test(`test edit distance one from "${source}" to "${target}"`, () => {
        assert.equal(oneEdit(source, target), out);
    });
}

