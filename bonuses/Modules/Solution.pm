package Solution;

use 5.30.0;
use strict;
use warnings;
use Exporter qw(import);
our @EXPORT_OK = qw(bonus);

use Data::Dumper qw(Dumper);

# parameters: array_ref, integer; return array
sub bonus {
	my ($absences, $bonus_sum) = @_;

	my @absent_days = @{$absences};

	my $first_absent_days = shift @absent_days;

	my $multiplier = 1;
	map { $multiplier *= $_ } @absent_days;

	my $scaled_sum = $multiplier;
	foreach my $absence (@absent_days) {
		$scaled_sum += $first_absent_days * $multiplier / $absence;
	}

	my @bonuses;

	my $first_bonus = $bonus_sum * $multiplier / $scaled_sum;
	push @bonuses, $first_bonus;

	foreach my $absence (@absent_days) {
		push @bonuses, $first_bonus * $first_absent_days / $absence;
	}

	@bonuses;
}
