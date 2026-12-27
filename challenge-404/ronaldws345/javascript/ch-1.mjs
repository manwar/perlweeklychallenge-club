#!/usr/bin/env node

import { test } from 'node:test';
import assert from 'node:assert/strict';

function removeVowels(s) {
    if (typeof s !== 'string' || !/^[a-z\s]*$/.test(s)) {
        throw new Error('invalid input string for removeVowels');
    }
    return s.replace(/[aeiou]/g, '');
}

const examples = [
    { in: 'algorithm', out: 'lgrthm'  },
    { in: 'uoiea',     out: ''        },
    { in: 'rhythms',   out: 'rhythms' },
    { in: 'baaabaa',   out: 'bb'      },
    { in: 'z',         out: 'z'       },
];

for (const { in: input, out } of examples) {
    test(`removes vowels from "${input}"`, () => {
        assert.equal(removeVowels(input), out);
    });
}

const invalid = ['ABC', '345', "can't", undefined];

for (const i of invalid) {
    test(`throws on invalid input: ${String(i)}`, () => {
        assert.throws(
            () => removeVowels(i),
            /\binvalid\b.*\bstring\b/
        );
    });
}

