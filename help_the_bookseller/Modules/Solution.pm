package Solution;

use 5.30.0;
use strict;
use warnings;
use Exporter qw(import);
our @EXPORT_OK = qw(stock_list);

use Data::Dumper qw(Dumper);

# input: two array_ref; ouput: string
sub stock_list {
	my ($stock_list, $cat_letters) = @_;

	my @categories = @{$cat_letters};
	my @stocks = @{$stock_list};

	my %stock_counts;
	for my $letter (@categories) {
		my @results = grep { /^$letter\w+\s(\d+)/ } @stocks;
	}

	print Dumper(\%stock_counts);

	return "";
}
