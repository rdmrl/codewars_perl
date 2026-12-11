package Solution;

use 5.30.0;
use strict;
use warnings;
use Exporter qw(import);
our @EXPORT_OK = qw(stock_list);

# input: two array_ref; ouput: string
sub stock_list {
	my ($stock_list, $cat_letters) = @_;

	my @categories = @{$cat_letters};
	my @stocks = @{$stock_list};

	return '' if scalar @stocks == 0;

	my %stock_counts;
	foreach my $letter (@categories) {
		$stock_counts{$letter} = 0;

		my @results = grep { /^$letter/ } @stocks;
		foreach my $result (@results) {
			my ($count) = $result =~ m/^.*\s(\d+)$/;
			$stock_counts{$letter} += $count;
		}
	}

	my @output_parts;
	foreach my $letter (@categories) {
		push @output_parts, "($letter : $stock_counts{$letter})";
	}

	return join ' - ', @output_parts;
}

=for
    my ($listOfArt, $listOfCat) = @_;
    return "" unless (@$listOfArt and @$listOfCat);
    my %dict = map {$_ => 0} @$listOfCat;
    for (@$listOfArt) {/(\S)\S+ (\d+)/; $dict{$1} += $2;}
    join " - ", map {"($_ : $dict{$_})"} @$listOfCat;
=cut
