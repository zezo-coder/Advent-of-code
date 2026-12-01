use strict;
use warnings;
use feature 'say';
use List::Util qw(product);

# opening the file #

my $list_of_numbers = "list.txt";

open(my $file, '<:encoding(UTF-8)', $list_of_numbers) or die "ERROR in opening the file";

# read the contents #

chomp(my @numbers = <$file>);
close($file);

# store the numbers in hash to iterate on each number and his number of repetations #

my %counts;
$counts{$_}++ for @numbers;
my @sorted_numbers = sort {$counts{$a} <=> $counts{$b} || $a <=> $b} @numbers;

# sort the numbers from the most repeated to the least repeated #
my @sorted_by_freq = sort {
    $counts{$b} <=> $counts{$a} || $a <=> $b
} keys %counts;

# check if the max index number of numbers in the array is less than 3 #
# if its true set the limit_1 to equal the last number in array #
my $last_element1 = @sorted_by_freq < 3 ? $#sorted_by_freq : 2;
my @top3 = @sorted_by_freq[0 .. $last_element1];

# sort the numbers from the least repeated to the most repeated #
my @sorted_by_freq_least = sort {
    $counts{$a} <=> $counts{$b} || $a <=> $b
} keys %counts;

my $last_element2 = @sorted_by_freq_least < 3 ? $#sorted_by_freq_least : 2;
my @least3 = @sorted_by_freq_least[0 .. $last_element2];

my $product_of_top3 = product(@top3);
my $product_of_least3 = product(@least3);

say "Product of top 3: $product_of_top3";
say "Product of least 3: $product_of_least3";