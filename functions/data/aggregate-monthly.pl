#!/usr/bin/perl -w

use strict;

my %mean_interest;
my %square_interest;

my @lines = ();
my %N;

while(my $line = <>) {
    next if $line =~ m/^#/;
    chomp $line;
    push @lines, $line;

    $line =~ m/^\d\d\d\d-(\d\d)/;
    my $date;my $time; my $day; my $interest;

    ($date,$time,$day,$interest) = split /\s+/,$line;
    my $month = $1;
    $N{$month}++;
#     print "$month\n";
    $mean_interest{$month} += $interest;
    $square_interest{$month} += $interest**2;
}

# my $month; my $interest;

# print "##############################\n";

foreach my $month (sort { $a <=> $b } keys %mean_interest)  {

    my $average = $mean_interest{$month}/$N{$month};
    my $var = ($square_interest{$month}-$N{$month} * $average**2)/($N{$month}-1);
    
    print $month;
    print "\t";
    print $average;
    print "\t";
    print sqrt($var);
    print "\n";

}
