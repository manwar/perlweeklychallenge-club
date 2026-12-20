#!/usr/bin/raku

sub fromStdin() {
    my @addresses;

    for $*IN.lines -> $line {
        chomp $line;
        push @addresses, $line;
    }

    return make(@addresses);
}

sub slurp($filename) {
    my @addresses;

    for $filename.IO.lines -> $line {
        chomp $line;
        push @addresses, $line;
    }

    return make(@addresses);
}

sub make(@addresses) {
    return @addresses.map({
        my ($mailbox, $domain) = $_.split(q{@});
        (address => $_, mailbox => $mailbox, domain => $domain).Hash;
    });
}

sub sorted(@addresses) {
    return  @addresses.sort({
        %$^a<domain>.uc cmp %$^b<domain>.uc || %$^a<mailbox> cmp %$^b<mailbox>
    });
}

sub unique(@addresses) {
    my %uniqueAddresses;
    my @uniques;

    for @addresses -> $address {
        my $key = ($address<mailbox>, $address<domain>.uc).join(q{@});
        unless %uniqueAddresses{$key}:exists {
            %uniqueAddresses{$key} = True;
            @uniques.push($address);
        }
    }

    return @uniques;
}

multi sub MAIN(
    #= gets input from standard input
) {
    for sorted(fromStdin()) -> $address {
        say %$address<address>;
    }
}

multi sub MAIN(
    #= gets input from standard input
    Bool :$u! where .so #= unique addresses only
) {
    for sorted(unique(fromStdin())) -> $address {
        say %$address<address>;
    }
}


multi sub MAIN(
    *@filenames #= files containing addresses
) {
    my @addresses;

    for @filenames -> $filename {
        @addresses.push(| slurp($filename));
    }

    for sorted(@addresses) -> $address {
        say %$address<address>;
    }
}

multi sub MAIN(
    *@filenames, #= files containing addresses
    Bool :$u! where .so #= unique addresses only
) {
    my @addresses;

    for @filenames -> $filename {
        @addresses.push(| slurp($filename));
    }

    for sorted(unique(@addresses)) -> $address {
        say %$address<address>;
    }
}
