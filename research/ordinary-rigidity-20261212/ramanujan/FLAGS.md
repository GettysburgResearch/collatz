# Mixed congruences forced by saturation

Use the setting of [CRITICAL_CRT](CRITICAL_CRT.md), with logarithms and
entropies in bits. Here is additional structure in the nonergodic case.
It concerns **integer** sums of states, with simultaneous control of
all mixed moduli. No external additive-combinatorics estimate is needed.

Let \(D\ge3\) be a fixed integer, \(L\to\infty\), and suppose a
family of starts \(x\in[1,2^{L+o(L)}]\) has cardinality
\(2^{hL+o(L)}\). Suppose the local parity law of a uniform member,
empirically on every fixed positive-length subinterval of \([0,D]\)
in units of L, converges in probability to the **same** stationary
law of mean \(\alpha=1/\log_2 3\) and entropy rate \(h>0\).

Then, after restriction to a subfamily still of size
\(2^{hL+o(L)}\), for **every** \(L\le t\le(D-1)L\) take
\(A_t=\{T^t x\}\) on the subfamily and \(Y=T^t x\) for its uniform
random start. For all integers \(r,s\ge0\), put
\[
        M=2^r3^s,\qquad d=\min(L,\log_2 M).
\]
Uniformly in \(t,r,s\), for every fixed integer \(k\ge1\),
\[
 \boxed{\qquad
 H(Y\bmod M)=h d+o(L),\qquad
 \log|(kA_t-kA_t)\bmod M|=h d+o(L).\qquad}                 \tag{1}
\]
Here k denotes k-fold sum. In particular
\(|kA_t-kA_t|=2^{hL+o(L)}\).
The joint information between the two separate residues of Y,
dyadic and ternary, is
\[
 h\,[\min(L,r)+\min(L,s\log_2 3)-d]+o(L).
\]
This does not yet exclude saturation. There is a simple model of
the simultaneous cardinality constraints alone in §3 below.

## 1. Freezing the low entropy pieces

A finite mesh and a diagonal restriction of probability tending to one
let all the empirical convergences on rational intervals hold uniformly
in the retained family, and
\(Q_j=\alpha j+o(L)\) uniformly in \(j\le DL\).
The mixture conclusion of CRITICAL_CRT, applied with
\(m=\lceil L/2\rceil\), gives
\[
   \pi=h\,\beta+(1-h)\rho,
\]
where \(\beta\) is fair Bernoulli and \(\rho\) has entropy rate zero.
In particular \(0<h\le2(1-\alpha)<1\).

Partition the time range into consecutive blocks of length
\(b=b(L)\to\infty\), \(b=o(L)\), growing sufficiently slowly, allowing
an offset and incomplete end blocks. There is a restriction costing
\(o(L)\) bits of log cardinality on which the following hold.

* A common list of blocks is marked. In every interval I the total
  length of the marked blocks in I equals \(h|I|+o(L)\), uniformly.
* Every unmarked block word is fixed. In a marked block its number
  of ones is fixed, and every prefix of length j contains
  \(j/2+o(b)\) ones, uniformly.

For details, choose a set \(E_b\) of \(2^{o(b)}\) b-words of
\(\rho\)-probability tending to one, by Markov's inequality for
the information content. Of the other words mark those satisfying
the prefix condition with tolerance \(b^{2/3}\). Fair Bernoulli
marks have probability tending to one, by a maximal inequality, and
the remaining words outside both classes have \(\pi\)-probability
tending to zero. For a random start and a random block offset the
proportion of marked blocks on each fixed interval tends to h in
probability in a diagonal choice of b. To see the concentration
over offsets, first keep b fixed and compare the aligned proportion
to the sliding one. Divide time into long chunks of length nb. In
each chunk compare its frequency at each alignment with the average
over alignments. The mean absolute difference is bounded, up to end
effects, by a sliding local test of length \(nb+2b\) averaged over
alignments. Under \(\beta\) the expected absolute difference tends
to zero as n grows by the law of large numbers, under \(\rho\) it
is at most twice the marking probability. More explicitly one can
take the average over dates u of
\[
 \frac1b\sum_{i=0}^{b-1}
 \left|\frac1n\sum_{j=0}^{n-1} f_b(u+i+jb)
       -\frac1{nb}\sum_{j=0}^{nb-1} f_b(u+j)\right|,
\]
where \(f_b\) indicates a mark at the indicated start. Averaging
first over u on the interval while keeping the absolute alignment
fixed gives the desired bound after averaging the alignment.
This proves the assertion by taking n large at fixed b, then b
large. The exceptional words have vanishing proportion by Markov.
Use finitely many mesh intervals and then diagonalize as before.
Thus one may keep a single offset with a positive fraction of the
starts passing all tests. Freezing the block classes and the counts
costs \(O((L/b)\log b)=o(L)\) bits. Freezing the words in \(E_b\)
and the exceptional and incomplete blocks costs another \(o(L)\)
bits. This proves the restriction.

## 2. Integer carries

At any t, the value \(Q_t\) has \(O(L)\) possibilities and
\[
       T^t x=3^{Q_t}2^{-t}x+O(2^{o(L)}).
\]
Indeed the slope is \(2^{o(L)}\) in both directions and the same
holds for every suffix slope, so the accumulated affine corrections
obey the displayed bound. Thus \(Y\le 2^{L+o(L)}\) and each possible
Y has at most \(2^{o(L)}\) preimages among our starts. This gives
\(H(Y)=hL+o(L)\).

For an interval of length a in the observed time range the number
of possible integer carries \(C_W\), even after taking k sums and
k differences, is at most
\[
                         2^{ha+o(L)}.                             \tag{2}
\]
In a marked b-block the prefix condition bounds each carry by
\(2^{b+o(b)}\), by summing its defining terms
\(2^i3^{(b-i)/2+o(b)}\). The number of possible sums of k such
integers minus k others is at most \(2^{b+o(b)}\) as well.
Concatenation is linear with common coefficients once all block
counts are fixed. The at most two partial blocks at the ends
can be listed outright for each summand at cost \(O_k(b)\) bits,
after which all the coefficients are fixed. Multiplication of the
bounds proves (2). It also holds with one summand, and for fixed
integer linear combinations.

The first r future steps specify Y modulo \(2^r\) via
\(-3^{-Q}C_W\), with Q the future block count. For
\(r\le L\) this gives the bound \(2^{hr+o(L)}\) on projections
of the indicated sums, using (2) with the at most two end blocks
listed in advance. For the ternary residue modulo \(3^s\), take
a suffix of the past of length \(s\log_2 3+o(L)\) with at least s
ones, using the uniform count estimate, for \(s\log_2 3\le L\).
If t is too early, take the full past, losing at most \(o(L)\)
missing bits in the bound. The congruence is now
\(Y\equiv 2^{-a} C_W\) modulo the available power of three.
This proves \(2^{hs\log_2 3+o(L)}\) as above.

For the lower bound when \(\log M\le L\), extend the dyadic
prefix by \(a=\lfloor L-\log M\rfloor\) bits. Conditional on
the two residues so far, it suffices to give the next a parity
bits after the dyadic prefix, at cost \(ha+o(L)\) bits by §1.
The combined modulus now leaves \(2^{o(L)}\) possibilities for Y.
This proves the lower bound for Y, hence for the sumset by
translation. For larger moduli Y itself is recovered at a cost
of \(o(L)\) bits and the corresponding upper count follows by
taking \(r=L,s=0\) and lifting integer sums at a cost of
\(o(L)\) bits. This proves (1).

## 3. Why the mixed profile alone is not enough

Take \(b\to\infty\), \(J\to\infty\), \(L=bJ\),
\(q=\lfloor b/\log_2 3\rfloor\). Consider positive integers
\[
      1+\sum_{i=0}^{J-1}2^{bi}3^{q(J-1-i)}c_i,
            \qquad 0\le c_i<2^{\lfloor h b\rfloor}
\]
with independent uniform coefficients. They are at most
\(2^{L+o(L)}\). Each of the low dyadic blocks recovers one
coefficient from the left, by subtracting the earlier terms and
dividing by the known power of two. Each low ternary block
recovers one from the right, since \(2^{\lfloor h b\rfloor}<3^q\)
for large b. Fully exposed blocks give the lower bounds in (1).
For the upper bounds only the union of the two exposed ends and
at most two partial coefficients enter the projection, and each
coefficient sum costs \(hb+O_k(1)\) bits. Thus this model also
satisfies (1). The actual trajectories have the additional
constraint that all these state sets are related by specific
time evolution, with the parity marks tied to the same evolution.
