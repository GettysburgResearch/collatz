# Almost no information per bit in a sparse random erasure

**Proposed written theorem.** On a long ordinary segment confined to
a fixed height ratio, take an arbitrary distribution of launch states
and observe one binary height's worth of parity bits, possibly in
separated intervals. Erase a small random fraction of the blocks.
Given all the remaining observations, the average entropy lost
**per erased bit** goes to zero with the fraction. Even if the
eligible blocks are chosen adversarially, only boundedly many of
equal length can each cost a fixed positive entropy per bit when
erased separately. These bounds concern the true trajectory, with
no random parity model for it.

The observation length here is critical. Recovery above this length
is in [ERASURE_PROJECTIONS](ERASURE_PROJECTIONS.md). We use the
additive construction of [GROUP_LIFTS](GROUP_LIFTS.md) at exactly
this length, the finite-group idea of
[PR 230, CRITICAL_CRT §2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CRITICAL_CRT.md)
and a comparison of erasures with different numbers of pieces.
The comparison is important. Merely knowing entropy increments
for a consecutive word does not make the later blocks nearly
independent given an earlier prefix with a gap.

## 1. Quantifiers and conclusions

Use binary logarithms and entropies. Let $L\to\infty$ be integral,
$N=O(L)$, and take any probability law on length-N positive shortcut
trajectories satisfying
$$
           S\le x_t\le R S,\qquad \log_2 S=L+o(L),\qquad
                              0\le t\le N,                         \tag{1}
$$
for a fixed $R>1$. Write $W$ for the observation of L departure
parities on a bounded number of intervals in $[0,N)$. Leave
at least one unobserved interval of length L for testing. In
particular one can use the first L parities when $N=2L$.
Choose K disjoint intervals from the observed positions of
equal integer length $b\gg L$, where K is fixed in the height
limit and the implied positive constant may depend on K.
Other observed bits are always retained.

For $1\le s\le K$ choose s of these K blocks uniformly without
replacement, independently of the trajectory. Denote the index set
by U, and erased and retained words by $W_U,W_{\setminus U}$.
Then
$$
 \boxed{\quad
  \limsup_{L\to\infty}
       \frac{H(W_U\mid W_{\setminus U},U)}{s b}
       \ \ll_R\ \frac{\log\log(4K/s)}{\log(4K/s)} .\quad}          \tag{2}
$$
The implicit constant does not depend on K, the positions,
their total coverage, the number of observation intervals or
the law. The convergence need not be uniform in K. The spare
test interval need only have length Kb, and is never counted
among the conditioning data.

In particular the following hold.

* Take $K$ equal pieces of the first L dates (rounding down
  and retaining the leftover bits), then erase any fixed number
  chosen uniformly. As L tends to infinity and then K to infinity,
  the conditional entropy is little-oh of the erased length.
* For any fixed $\delta>0$ there is $K_0(R,\delta)$ such that,
  for K fixed and L sufficiently large, at most $K_0$ of the K
  individual blocks can have
  $H(W_i\mid W_{\setminus\{i\}})\ge\delta b$.
  Otherwise apply (2) with $s=1$ just to a sufficiently large
  fixed number of those blocks, retaining all others.
* For any fixed $s,K$ and a given law, a list of size
  $2^{\epsilon sb}$ chosen from the retained data and U covers
  the actual erased word with limiting failure probability at
  most the right side of (2) divided by $\epsilon$, up to the
  same constant. Take words with conditional probability at
  least $2^{-\epsilon sb}$ and use Markov's inequality.

These are Shannon entropy statements. A very rare row can be
ambiguous even when typical rows have short lists. We have no
uniform reconstruction algorithm from these bounds.

## 2. An entropy estimate with an omitted output word

Fix an integer d with $2^d>R$. No d successive bits in (1)
can all vanish, since that would divide the starting state of
the string by $2^d$.

Take any $p\ge2$ random residues $Y_1,\ldots,Y_p$ modulo $2^m$
and side data D. Write
$$
        \mathcal I=\sum_i H(Y_i\mid D)-H(Y_1,\ldots,Y_p\mid D).
$$
Suppose $Z=A(D)+\sum_i Y_i\bmod2^m$ is read in binary from
low to high through a tree permutation (allowed to depend on D)
and the resulting string cannot contain d consecutive zeros.
Then
$$
     \boxed{\quad
       \sum_i H(Y_i\mid D)
          \le C_d(m\log(2p)+p\mathcal I)+p d .\quad}              \tag{3}
$$

To prove this, fix an offset j with $0\le j\le m-d$.
Condition on D and on all the lower j digits of each input.
Let $P_i$ be the conditional law of the next d digits in
$\mathbb Z/2^d$, and P the joint conditional law.
Write $p_i$ for the probability of an odd value under $P_i$,
$e_i=\min(p_i,1-p_i)$. If $\sum_i e_i\ge B_d$ for a sufficiently
large constant, then the convolution of the $P_i$ assigns
probability at least $2^{-d-1}$ to every value. Indeed for each
nontrivial character the phases at any two residues of opposite
parity differ by at least a fixed positive chord depending on d.
The variance identity using two independent copies gives
$|\widehat P_i|\le\exp(-c_d e_i)$ at that character. Use
Fourier inversion and sum the $2^d-1$ errors.

With the conditioning fixed, the carry into the d positions is
known and one residue of their sum would give d zeros in the
transformed output. The joint law assigns that event zero mass.
Thus the conditional relative entropy of P with respect to
$\bigotimes_i P_i$ is at least $-\log(1-2^{-d-1})$ whenever
$\sum_i e_i\ge B_d$, by considering just that event. In the
other case the sum of the entropies of the first bits of these
blocks is at most $C_d\log(2p)$, by concavity of binary entropy
and $\sum_i e_i<B_d$. In both cases it is at most
$$
            C_d\big(\log(2p)+p\,D_{\rm KL}(P\Vert\otimes_i P_i)\big).
$$

Average and sum over j. For each of the d phases modulo d,
the expected relative entropies sum to at most $\mathcal I$ by
the chain rule on successive nonoverlapping d-bit groups.
In detail the joint conditional entropy uses the full joint
past and each individual conditional entropy can only increase
on replacing that past by its own. Complete the two partial
end blocks as separate shorter groups with nonnegative costs.
The sum of first-bit entropies conditional on all pasts is
at least the joint entropy minus $pd$ by subadditivity and the
chain rule. Adding $\mathcal I$ proves (3). The estimate still
holds when $m<d$.

## 3. Supplying the inputs to the estimate

Let $F(u)$ be the entropy of u erased blocks given all remaining
data in W and the choice of indices, averaged over that choice,
divided by b. Set $F(0)=0$, $A(u)=F(u)/u$ for $u\ge1$.
The successive increments of F are nondecreasing. Indeed the
increment is $1/b$ times the entropy of one uniformly chosen
block conditioned on the always-retained data and a uniformly
chosen set of $K-u$ other blocks, averaged over the indices.
It increases as the number of conditioned blocks decreases.
In particular $0\le A(u)\le1$ and A is nondecreasing.

Take integers $p\ge2,\ k\ge1,\ t=pk\le K/2$.
Erase t blocks and partition them uniformly at random into
p groups of k. For each fixed index choice apply
[GROUP_LIFTS (1)](GROUP_LIFTS.md) with $m=kb$, using the
first m bits of the spare test interval. Each erased group gives
one residue $Y_i$ encoding that group's word injectively given
the class label. Put the retained observations and this label
in D. Then (3) applies because the output gives true parities
on the test.

For fixed indices the entropy of the label is $o(L)$.
Consequently the individual and joint entropies in (3) are
those of the corresponding words conditioned on just the retained
observations, up to $o(L)$. The number of possible choices is
fixed before L grows. After averaging over indices the individual
entropies, divided by b, are $F(t)-F(t-k)+o(1)$ by the chain
rule: revealing that group leaves $t-k$ erased blocks with the
uniform marginal law on their indices. The joint entropy divided
by b is $F(t)+o(1)$. So
$$
     \frac{\mathcal I_{\rm av}}{kb}
        = \frac{p(F(t)-F(t-k))-F(t)}k+o(1)
        \le 2p(A(2t)-A(t))+o(1).                                 \tag{4}
$$
For the inequality use convexity to bound the average increment
over $[t-k,t]$ by that over $[t,2t]$.

Along any subsequence take a further subsequence where all F
values converge. Denote limits by the same letters. In (3) the
sum on the left dominates the joint entropy. Divide by $pkb$
and use (4). There exists $C=C(R)\ge1$ such that
$$
 \boxed{\qquad
     A(t)\le C\frac{\log(2p)}p+C p(A(2t)-A(t))
                  \qquad (t=pk,\ 2t\le K).\qquad}                 \tag{5}
$$

## 4. Consequence at small erasure rates

Let $a=A(s)>0$. With a sufficiently large constant $C_1$,
for each $0<x\le1$ there is a dyadic integer $p(x)\ge2$ with
$$
           C\log(2p(x))/p(x)\le x/2,\qquad
                 p(x)\le C_1 x^{-1}\log(2/x).
$$
For example round a large fixed multiple of $x^{-1}\log(2/x)$
up to a power of two. At every $t=2^j s\le K/2$ with
$2^j\ge C_1 a^{-1}\log(2/a)$ we may use $p(A(t))$ in (5),
since it divides $2^j$. It follows that
$$
     A(2t)-A(t)\ \ge\ c\,A(t)^2/\log(2/A(t)).
$$
Each such step reduces $1/A(t)$ by at least $c'/\log(2/a)$:
divide by $A(2t)A(t)$ if $A(2t)\le2A(t)$, and otherwise
use $A(t)\le1$. There are at most $O_R(a^{-1}\log(2/a))$ such
steps. Including the initial skipped steps gives
$$
                  \log(4K/s)\ll_R a^{-1}\log(2/a).
$$
If $a<1/\log(4K/s)$ the claimed bound holds already, and
otherwise use this lower bound on a inside the logarithm on
the right. This proves (2).

## 5. What this leaves open

The simultaneous group lifts and the entropy comparison apply
to arbitrary distributions, including repeated launches on a
cycle as long as the height condition holds. In particular they
exclude a code in which an unbounded number of disjoint blocks
each retain positive conditional entropy per bit given all the
other observed blocks. They allow a code in which any small
fraction of erased blocks can be recovered from the rest.
A proof that the parity words on a long high path must resist
such recovery would have to use additional properties of those
words.

[ErasureIncrement.lean](ErasureIncrement.lean) checks the finite
clock and entropy arithmetic in (4), the increment estimate and
the reciprocal summation. The projection and probabilistic parts
are written arguments.
