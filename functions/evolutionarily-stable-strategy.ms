.LP
Biologists often claim that traits endow functions to an organism,
and that the traits have been established and later been maintained through Natural Selection.
In this section I demonstrate how an Evolutionarily Stable Strategy, an ESS,
is a sufficient condition for a function shall appear to be optimal under the given circumstances.
First a definition:
.QS
.LP
.vs 12
.ps 10
A \[oq]strategy\[cq] is a behavioural phenotype;
i.e., it is a specification of what an individual will do in any situation in which it may find itself.
An ESS is a strategy such that,
if all members of a population adopt it,
then no mutant strategy could invide the population under the influence of natural selection.
.[
Maynard Smith evolution theory games
.]
.QE
Hence, an ESS is characterised by that when a strategy is adopted by a majority of a population no mutant is able to invade that population when rare.
Here we see how the properties of few individuals are having crucial importance of the fate of the many,
even when they occur in hardly detectable numbers.
.LP
In terms of dynamical systems,
the ESS is an equlibrium state which is not invasible or susceptibility to evolutionary change.
.PP
The analysis below is inspired by.
.[ 
#
Reed Stenseth
.]
Assume that we have a population with a trait $T$ which corresponds to a function $x$.
Let the trait $T$ be evolutionarily stable when the function assumes the value $x = x *$.
.PP
This population grows according to some law $R$ such that its population changes from $N sub t$ one year to $N sub t+1$ the year after.
.EQ I (1)
N sub t+1 = N sub t left ( 1 + R( x , N sub t ) right )
.EN
.so another-ess-graph.ms
Further,
let $AA$ the be dominating genotype in the population,
i.e. its wild type.
The mutant has a variation of the $A$ gene which we call $a$.
As long as the mutation is rare,
that gene occurs in individuals with the genotype $Aa$.\**
.FS
Most plants and animals are diploid,
which means that they carry two copies of each gene.
.FE
The frequence of the $a$ allele $q approx M / ( 2 N + 2 M )$ is small in comparison with that of the $A$ allele which is $p = 1 - q$.
Given the assumptions and the Hardy-Weinberg law, the frequencies of $AA$ is $p sup 2 approx 1$,
$Aa$ is $2 p q approx 2 q << 1$ and $aa$ is negligible $q sup 2 approx 0$.
.PP
Assume that the mutants with genotype ($Aa$) have a modified trait where $x = x * + delta x$.
Let the number of wild type individuals ($AA$) be $N sub t$ and mutants ($Aa$) $M sub t$.
.EQ I (2a)
N sub t+1 = N sub t left ( 1 + R ( x * , N sub t , M sub t ) right )
.EN
.EQ I (2b)
M sub t+1 = M sub t left ( 1 + R ( x * + delta x , N sub t , M sub t ) right )
.EN
.LP
Clearly, $M sub t+1 > M sub t$ when $R ( x * + delta x , N sub t , M sub t ) > 0$.
Given that the mutant is rare ($M sub t $ is close to zero) and $delta x$ is really small we can calculate $R$ through a series expansion
.EQ I (3)
R ( x * + delta x , N sub t , 0 ) = R (x * , N * , 0  ) + diff(R,x) delta x + 1 over 2 diff2(R, x) delta x sup 2 + ...
.EN
So, when the wild type population is stable and the is mutant unable to invade this lead to,
.EQ I (4)
left {
lpile {
{  R (x * , N * , 0  ) = 0 }
above
{diff(R,x) = 0 }
above
{ diff2(R, x) < 0 }
}
right ""
.EN
Equation (4) are necessary and sufficient conditions for that
$R$ is at an extreme value with respect to $x = x *$ and because of the second derivative that value must be at a maximum as shown in Figure 2.
When  $delta x = 0$ the mutant is identical phenotypically with the wild type,
and $R ( x *, N * , 0 ) = 0$.
Hence we will see how evolutionary stability causes that a function is locally the best one.
Obviously, $x$ is the the device (Q1), the reproductive rate $R$ is acted upon bhe natural selection (Q2) such that $R$ is maximised (Q3) at equilibrium.
Thus far we have been discussing heritable traits,
the development of humankind has not been limited that.
