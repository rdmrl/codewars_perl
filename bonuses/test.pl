use strict;
use warnings;
use Test::More;
use lib './Modules';
use Solution qw(bonus);

sub dotest { 
    my ($s, $sm, $exp) = @_;
    my $ss = join " ", (@{$s});
    my $sexp = join " ", (@{$exp});
    my @ans = bonus($s, $sm);
    my $sans = join " ", @ans;
    is($sans, $sexp, "");
    print "\n";
};

subtest "basics1" => sub {
    dotest([18, 15, 12], 851, [230, 276, 345]);
    dotest([22, 3, 15], 18228, [1860, 13640, 2728]);
    dotest([8, 14, 11], 23541, [10241, 5852, 7448]);
    dotest([8, 20, 17], 25281, [13515, 5406, 6360]);
    dotest([6, 15, 23], 22156, [13340, 5336, 3480]);
    dotest([7, 9, 12], 10880, [4608, 3584, 2688]);
};

done_testing();

