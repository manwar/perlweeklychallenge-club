#!/usr/bin/perl
use 5.40.1;
use warnings;
use feature qw/ class /;
no warnings qw/ experimental::class /;

class Node {
    field $val :param;
    field $left;
    field $right;

    method val { return $val; }
    method left { return $left; }
    method right { return $right; }

    method setLeft($node) { $left = $node; }
    method setRight($node) { $right = $node; }
}

sub max(@arr) {
    my $highest = '-inf';
    for my $i (@arr) {
        if ($i > $highest) {
            $highest = $i;
        }
    }

    return $highest;
}

sub makeTree(@values) {
    my Node @tree;

    for my $i (keys @values) {
        if ($values[$i] eq q{-}) {
            next;
        }
        $tree[$i] = Node->new(val => $values[$i]);
    }

    for my $i (keys @tree) {
        if (!$tree[$i]) {
            next;
        }

        my $l = 2 * $i + 1;
        my $r = 2 * $i + 2;

        if ($l <= scalar @tree - 1 && $tree[$l]) {
            $tree[$i]->setLeft($tree[$l]);
        }

        if ($r <= scalar @tree - 1 && $tree[$r]) {
            $tree[$i]->setRight($tree[$r]);
        }
    }

    return $tree[0];
}

sub invertTree($node) {
    unless (defined $node) {
        return;
    }

    my $left = $node->left;
    $node->setLeft($node->right);
    $node->setRight($left);

    invertTree($node->left);
    invertTree($node->right);
}

sub treeLabelWidth($node) {
    unless (defined $node) {
        return 0;
    }

    return max(
        length $node->val,
        treeLabelWidth($node->left),
        treeLabelWidth($node->right)
    );
}

sub printTree($root) {
    unless (defined $root) {
        return;
    }

    my $labelWidth = treeLabelWidth($root);
    my $stride = $labelWidth + 1;
    my $counter = 0;
    my @nodeRows;
    my @edgeRows;
    my $place;
    $place = sub($node, $depth) {
        while (@nodeRows <= $depth) {
            push @nodeRows, [];
            push @edgeRows, [];
        }

        my $leftCenter;
        if (defined $node->left) {
            $leftCenter = $place->($node->left, $depth + 1);
        }

        my $center = $counter++ * $stride + int($labelWidth / 2);
        push @{$nodeRows[$depth]}, [$center, $node->val];

        if (defined $leftCenter) {
            push @{$edgeRows[$depth]}, [
                int(($leftCenter + $center) / 2),
                q{/}
            ];
        }

        if (defined $node->right) {
            my $rightCenter = $place->($node->right, $depth + 1);
            push @{$edgeRows[$depth]}, [
                int(($center + $rightCenter) / 2),
                q{\\}
            ];
        }

        return $center;
    };

    $place->($root, 0);

    my $width = $counter * $stride;
    for my $depth (0 .. $#nodeRows) {
        my @line = (q{ }) x $width;
        for my $entry (@{$nodeRows[$depth]}) {
            my ($center, $label) = @$entry;
            my $start = $center - int(length($label) / 2);
            for my $offset (0 .. length($label) - 1) {
                $line[$start + $offset] = substr($label, $offset, 1);
            }
        }
        my $line = join q{}, @line;
        $line =~ s/\s+\z//;
        say $line;

        if (@{$edgeRows[$depth]}) {
            my @edgeLine = (q{ }) x $width;
            for my $entry (@{$edgeRows[$depth]}) {
                my ($position, $char) = @$entry;
                $edgeLine[$position] = $char;
            }
            my $edgeLine = join q{}, @edgeLine;
            $edgeLine =~ s/\s+\z//;
            say $edgeLine;
        }
    }
}


my @nodes = @ARGV;

my $tree = makeTree(@nodes);
invertTree($tree);
printTree($tree);