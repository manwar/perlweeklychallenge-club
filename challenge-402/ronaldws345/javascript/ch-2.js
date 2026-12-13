#!/usr/bin/env node

import { test } from 'node:test';
import assert from 'node:assert/strict';

function rotate_str(str, ...rot_args) {
  if (! /^[a-z]*$/.test(str)) {
    throw new Error('String must contain only lowercase letters.');
  }
  const strlen = str.length;
  if (strlen < 2) return str;

  let rot_count = 0
  rot_args.forEach((rot_arg) => {
    if (Array.isArray(rot_arg) &&
      typeof rot_arg[0] === 'number' &&
      typeof rot_arg[1] === 'number' &&
      (rot_arg[0] == 0 || rot_arg[0] == 1)
    ) {
    }
    else {
      throw new Error('invalid rotation control array');
    }

    let [direction, count_el] = rot_arg;
    if (direction == 1) {
      rot_count += count_el
    }
    else {
      rot_count -= count_el
    }
  });

  if (rot_count == 0) return str;
  rot_count %= strlen;

  if (rot_count > 0) {
    return str.slice(- rot_count) +
      str.slice(0, strlen - rot_count);
  }
  else {
    rot_count = - rot_count;
    return str.slice(rot_count - strlen) +
      str.slice(0, rot_count);
  }
}

test('rotate abcde two right', () => {
  assert.strictEqual(
    rotate_str('abcde', [1, 5], [0, 3]), 'deabc'
  );
});
test('rotate abcde two right', () => {
  assert.strictEqual(
    rotate_str('abcde', [0, 5], [1, 3]), 'cdeab'
  );
});
let rc, except = '';
try { rc = rotate_str('abcde', 5, 3) }
// try { rc = rotate_str('abcde', [1, 3]) }
catch (e) { except = e.message }
test('invalid control array', () => {
  assert.match(except, /\binvalid\b.*\barray\b/);
});

