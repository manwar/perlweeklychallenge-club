#!/usr/bin/raku

class Node {
    has $.val;
    has Node $.left is rw;
    has Node $.right is rw;
}

sub makeTree(@values) {
    my Node @tree;

    for @values.keys -> $i {
        if @values[$i] eq q{-} {
            next;
        }
        @tree[$i] = Node.new(val => @values[$i]);
    }

    for @tree.keys -> $i {
        if (!@tree[$i]) {
            next;
        }

        my $l = 2 * $i + 1;
        my $r = 2 * $i + 2;

        if $l <= @tree.elems - 1 && @tree[$l] {
            @tree[$i].left = @tree[$l];
        }

        if $r <= @tree.elems - 1 && @tree[$r] {
            @tree[$i].right = @tree[$r];
        }
    }

    return @tree[0];
}

sub invertTree($node) {
    unless $node.defined {
        return;
    }

    my $left = $node.left;
    $node.left = $node.right;
    $node.right = $left;

    invertTree($node.left);
    invertTree($node.right);
}

sub treeLabelWidth($node) {
    unless $node.defined {
        return 0;
    }

    return (
        $node.val.Str.chars,
        treeLabelWidth($node.left),
        treeLabelWidth($node.right)
    ).max;
}

sub printTree($root) {
    my $labelWidth = treeLabelWidth($root);
    my $stride = $labelWidth + 1;
    my $counter = 0;
    my @nodeRows;
    my @edgeRows;

    sub place($node, $depth) {

        while @nodeRows.elems <= $depth {
            @nodeRows.push([]);
            @edgeRows.push([]);
        }

        my $leftCenter;
        if $node.left.defined {
            $leftCenter = place($node.left, $depth + 1);
        }

        my $center = $counter++ * $stride + ($labelWidth div 2);
        @nodeRows[$depth].push($center => $node.val.Str);

        if $leftCenter.defined {
            @edgeRows[$depth].push((($leftCenter + $center) div 2) => '/');
        }

        if $node.right.defined {
            my $rightCenter = place($node.right, $depth + 1);
            @edgeRows[$depth].push((($center + $rightCenter) div 2) => '\\');
        }

        return $center;
    }

    place($root, 0);

    my $width = $counter * $stride;
    for 0 .. @nodeRows.end -> $depth {
        my @line = q{ } xx $width;
        for @nodeRows[$depth].list -> $entry {
            my $center = $entry.key;
            my $label = $entry.value;
            my $start = $center - ($label.chars div 2);
            for $label.comb.kv -> $offset, $char {
                @line[$start + $offset] = $char;
            }
        }
        say @line.join.subst(/\s+$/, q{});

        if @edgeRows[$depth].elems {
            my @edgeLine = q{ } xx $width;
            for @edgeRows[$depth].list -> $entry {
                my $position = $entry.key;
                my $char = $entry.value;
                @edgeLine[$position] = $char;
            }
            say @edgeLine.join.subst(/\s+$/, q{});
        }
    }
}

sub MAIN(
    *@nodes
) {
    my $tree = makeTree(@nodes);
    invertTree($tree);
    printTree($tree);
}
