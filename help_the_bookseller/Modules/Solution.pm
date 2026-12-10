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

	my %stock_counts;
	for my $letter (@categories) {
		$stock_counts{$letter} = 0;
	}

	my $letter_ix = 0;
	my $letter = $categories[$letter_ix];

	for my $stock_entry (@{$stock_list}) {
		print $stock_entry, ", ", $letter, "\n";
		if ($stock_entry =~ /^$letter/) {
			$stock_counts{$letter}++;
		} else {
			$letter_ix++;
			$letter = $categories[$letter_ix];
		}
	}

	print Dumper(\%stock_counts);

	return "";
}
