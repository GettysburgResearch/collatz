# Sharp entropy on the quotient

**PROPOSED written theorem.** Write $H$ for discrete entropy in
nats. In the notation of [CLUSTERS](CLUSTERS.md),
$$
              H(J,W_b\mid Y_k)\asymp\frac{1+b}{k}
                     \quad(k\ge1,\ 0\le b\le k).                \tag{1}
$$
In particular $H(J\mid Y_k)\asymp1/k$. Using also the asymptotic
input in [DECODE](DECODE.md), this gives
$$
             H(J,W_b\mid Y_k)\sim\frac{b}{4k}
                    \quad(b\to\infty,\ b=o(k)).
$$
The lower bound in (1) follows from [OVERLAP](OVERLAP.md)
since the conditional entropy dominates the minimum error.
For the upper bound it suffices to prove $H(J\mid Y_k)\ll 1/k$
and use DECODE (1),(3) by the chain rule. We give a direct
argument through $b\le k/16$, requiring only the pair and
density inputs of CLUSTERS. The entropy input of DECODE is
then only needed for the wider stated range and the asymptotic.

Take $N\le k\le 2N$, $0\le b\le N/8$. Remove the individual
summands in CLUSTERS (3) before taking the entropy. This costs
$O(1)$ in the sum over k. Indeed the full label is determined
by s and the summand index $(t,a)$. Split according to whether
the index is removed. By the chain rule the additional cost is
at most the entropy of the indicator plus the probability of
removal times the entropy of the index conditional on removal.
The joint probability of each index has upper bound
$C(1+a)^{-2}$ and also the negative-binomial date bound for t.
In fact the two bounds multiply up to a constant, since the
integral for a fixed index is exactly
$$
     2^{-t}\binom{t-1}{k-1}\int_a^{a+1} f(v)\,dv.
$$
To see this, use the $t$-bit classes of p in OVERLAP (4);
the first bit is one and there are $k-1$ other ones. Thus
the indicated entropy cost is
$O(N^{-2}\log N)+O(e^{-cN})$ per k by summing
$p\log(1/p)$ over the removed indices and including the
remaining symbol. Here we used
$\sum_{a>N^3}a^{-2}\log a\ll N^{-3}\log N$ at each
$t\le5N$, and the exponential date bound off the permitted
range.

Denote the retained densities by $D_i$, with sum D. Their
contribution to the conditional entropy is the integral of
$$
    \sum_{i\ne j}\frac{D_iD_j}D
       L(D_i/D),\qquad L(p)=\frac{\log(1/p)}{1-p} ,
$$
with zero terms omitted. Expand only the two numerators and
use the same moving windows and scales as in CLUSTERS. Orient
the larger dyadic height A on the first side, including both
orders by using $L(D_i/D)+L(D_j/D)$.

In each window and common date n, group both sides by fusion
at r as in CLUSTERS §3. Assign each candidate to a single
representative on its side, using only data known at r.
For fixed k, s, sum retained masses in one such class on each
side to get $x,y$. Every term in each class has the same
label at n. For a pair of nonempty classes with distinct labels
i and j we have $x\le D_i$, $y\le D_j$. Hence the total
contribution of this class pair is at most
$$
   C\frac{xy}D\big(1+\log(D/x)+\log(D/y)\big)
                    \ll x^{3/4}y^{1/4}.                         \tag{2}
$$
Indeed $L(p)\ll1+\log(1/p)$, and after division by D on
both sides the estimate follows from
$u^{1/4}v^{3/4}(1+\log(1/u)+\log(1/v))\ll1$ for $u,v\in(0,1]$.
This handles arbitrarily unequal masses without a factor
growing with k.

Sum (2) by Hölder over these class pairs, n, k and the common
probability space. For the sum of x use exactly the estimate
(6),(7) of CLUSTERS. Indeed each first-side candidate in x
is counted at most once per second-side representative and
only on the event of an equal grade and different labels.
The same estimate interchanging the two sides applies to the
sum of y, since the count of representatives in (5) holds
for either scale without any ordering assumption. After
division by the covering multiplicity H, the resulting
bound for the block is
$$
 C(b+1)\frac{H}{\sqrt N}e^{-cH^2/N}
 \left(\frac{(A')^{1-\delta}\log(2A')}{A}\right)^{3/4}
 \left(\frac{A^{1-\delta}\log(2A)}{A'}\right)^{1/4}.
$$
Its height factor is bounded by
$C(A'/A)^{1/2}A^{-\delta/4}(A')^{-3\delta/4}\log(2A)$,
summable over dyadic $A\ge A'\ge1$. Summing the windows proves
$\sum_{k=N}^{2N}H(J,W_b\mid Y_k)\ll b+1$. Monotonicity in k
now gives the stated estimate through $b\le k/16$ (adjusting
a bounded number of endpoints or taking $N=\lceil k/2\rceil$
and using the interval ending at k).

For $b\le k$ use the chain rule
$H(J,W_b\mid Y_k)=H(J\mid Y_k)+H(W_b\mid X_k)$.
DECODE (1),(3) bound the second term by $O(b/k)$ for $b\ge1$:
for the binomial variable $Q\le3k/4$ telescope over Q
indices, and the remaining probability is exponentially
small with cost $O(\log(2k))$. This proves (1) and also gives
the displayed asymptotic.
