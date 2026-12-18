#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;

sub slurp($filename) {
    my @contents;

    open my $fh, '<', $filename or die "$OS_ERROR! $filename";
    local $INPUT_RECORD_SEPARATOR = undef;
    push @contents, split /\n/, <$fh>;
    close $fh;

    return @contents;
}

sub get(@args) {
    my @addresses;

    if (@args) {
        for my $arg (@args) {
            push @addresses, slurp($arg);
        }
    } else {
        while (my $line = <STDIN>) {
            chomp $line;
            push @addresses, $line;
        }
    }

    return map {
            my ($mailbox, $domain) = split /@/, $_;
            { address => $_, mailbox => $mailbox, domain => $domain };
        }
        @addresses;
}

sub sorted(@addresses) {
    return
        sort {
            uc $a->{domain} cmp uc $b->{domain} || $a->{mailbox} cmp $b->{mailbox}
        }
    @addresses;
}

sub unique(@addresses) {
    my %unique_addresses;
    my @uniques;

    for my $address (@addresses) {
        my $key = join q{@}, ($address->{mailbox}, uc $address->{domain});
        unless (exists $unique_addresses{$key}) {
            $unique_addresses{$key} = true;
            push @uniques, $address;
        }
    }

    return @uniques;
}

my $unique_opt = false;
if (@ARGV && $ARGV[0] eq '-u') {
    $unique_opt = true;
    shift @ARGV;
}

my @addresses = get(@ARGV);
@addresses = sorted($unique_opt ? unique(@addresses) : @addresses);

for my $address (@addresses) {
    say $address->{address};
}
