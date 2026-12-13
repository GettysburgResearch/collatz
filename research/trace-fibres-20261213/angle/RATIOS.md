# Sparse differences between times with a common high digit

**PROPOSED written theorem.** Use (1) of [RECORDS](RECORDS.md)
with fixed K and $0<\delta<1/4$. Let $\mathcal A$ contain all
trit units v modulo $3^p$ satisfying those conditions at the
same p and h. The following is purely arithmetic. For each
fixed positive integer k put
$$
 \mathcal J_k=\{j\in\mathbb Z:2^j\equiv
       v_1\cdots v_k/(w_1\cdots w_k)\pmod{3^p},
                    \quad v_i,w_i\in\mathcal A\}.
$$
For each $\epsilon>0$, uniformly in the location of any
interval I of length $J\ge p$,
$$
             \boxed{\#(\mathcal J_k\cap I)
                  \ll_{\delta,K,k,\epsilon} J p^{-1+2\delta+\epsilon}.}       \tag{1}
$$
In particular even allowing a *different pair* of large
record frequencies for every j, almost every rotation
fails to join any such pair. The proof uses the classical
Subspace Theorem at $\infty,2,3$ as stated in
[Evertse–Ferretti, §1.1 (1.1)][S]. The scale selection is
related to [PR 232, REAL_MARKS §1][M]. Here we apply it to
multiplicative relations of several independently chosen
records. The estimate is ineffective.

## 1. Excluding two nearby indices at one scale

Choose witnesses once for each index j, including the
representations in RECORDS (1) for its $2k$ units.
Use a fixed integer base $B\ge4$ for the scales $D=B^d$,
$$
             p^{2\delta}\le D\le p,\qquad
             l=\lfloor D/(1000 k B)\rfloor .
$$
At one scale call j good if the total number of nonzero
labels of these witnesses at dates
$\lfloor\eta l\rfloor\le i<l$ is at most U. We will
choose $\eta>0$ sufficiently small and
$U=\lceil C_0(1+\log(1/\eta))\rceil$ for fixed $C_0$.
For **every** fixed choice of $C_0,B$, and sufficiently small
fixed $\eta$, we claim that two good indices cannot have
$$
                         D/B\le j-j'\le D                            \tag{2}
$$
once p is large. This claim concerns just this scale.

Indeed for each unit v used in either witness put
$$
              X(v)=z+\sum_{i<l}2^{-8(i+1)}3^{R_i}a_i .
$$
We have $R_l\ge l$ for large p. Hence $v_3(X(v))=h-1=o(l)$,
and subtracting the two multiplicative congruences after
cross multiplication gives
$$
                   2^{j-j'} P-Q\equiv0\pmod{3^l},                   \tag{3}
$$
where P and Q are each products of $2k$ such X values.
Both have order $2k(h-1)$ at three. The first portion of
each X, through the dates $i<\lfloor\eta l\rfloor$, is
one dyadic rational of numerator and denominator bounded
by $p^K 2^{O(\eta l)}$ up to an absolute factor. The rest
has at most U terms, each an integer bounded by $10^4$
times a unit outside 2 and 3.

Expand both products with the initial portions grouped.
Each side has at most $(1+U)^{2k}$ terms. Omit zeros.
Every term of P or Q has denominator dividing $2^{16kl}$,
and modulus at most $2^{40kl}$ for large p, by
$R_i\le 8i$ and $\log p=o(l)$. For the combined list of
terms x, with the P terms multiplied by $2^{j-j'}$,
$$
   \prod_x\prod_{v\in\{\infty,2,3\}}|x|_v
    \le \exp\{O_k((1+U)^{2k}(\eta l+K\log p+1))\}
    \le 3^{l/4}.                                                    \tag{4}
$$
Here powers of two and three contribute one. The bound is
valid also for any sublist since all denominators are dyadic.
The last inequality holds for $\eta$ small in terms of
$C_0,k$ since U grows at most logarithmically in $1/\eta$.

We detail the linear dependence issue in applying the theorem.
On any hypothetical infinite sequence of failures pass to
constant list lengths. Take a subsequence with the **smallest**
possible dimension of its rational linear span. No further
infinite subsequence lies in a proper subspace of that span.
Every fixed rational linear relation on the list separates
into two relations, one on each side, for all sufficiently
large members. Indeed a nonzero combination on the P side
has modulus at least a fixed constant times
$2^{j-j'-16kl}$, whereas the Q side is $O(2^{40kl})$.
Use this on a finite basis of relations and drop finitely
many members. Thus within each side we can select coordinates
so all the others there are fixed rational linear combinations
of the selected ones, and the union of the two selections
has no nontrivial linear relation on any infinite subsequence.

Rewrite (3) on those coordinates. At least one P coordinate
with nonzero coefficient has 3-order $\le2k(h-1)+O(1)$,
by the known order of P and fixed coefficients. At the
place 3 replace that coordinate form by the difference
in (3), passing to a fixed choice. Keep the coordinate
forms elsewhere. This is an invertible change at 3. In
(4) for the selected sublist we gain a factor
$3^{-l+o(l)}$. The height of the coordinate vector is
at most $\exp(O_{k,B}(l))$ since $j-j'\le D$ and we can
clear its dyadic denominators. Consequently the product
of the absolute values of all forms is below a fixed
negative power of height. This implies the normalized
hypothesis (1.1) of [S], since the product of the max
norms at these three places is at least the height.
There are coordinates on both sides. The Subspace
Theorem contradicts the choice of span. This proves
the claim, including when individual terms within a
side could cancel exactly.

## 2. Counting scales by the digits of j

It suffices to work inside aligned blocks of $B^{d_*}$
consecutive integers, $d_*=\lfloor\log_B p\rfloor$.
The number of such blocks meeting I is $O_B(J/p)$.
Inside any one block supporting exceptions, choose j
uniformly from its exceptional indices. For each scale
in §1 let $q_d$ be the probability j is bad. A nonzero
label can count at only $O_B(1+\log(1/\eta))$ scales
since l grows geometrically. There are at most
$2kK\log p$ nonzero labels per j. Thus the average
of $q_d$ over the scales is as small as desired by
choosing $C_0$ large in terms of $B,k,K,\delta$ and
the desired bound, independently of the subsequent
small choice of $\eta$.

Read the base B digits of the index within the block,
most significant first. At scale D the earlier digits
restrict the index to one aligned interval of length D.
The good indices there use at most two children of
length $D/B$: otherwise (2) holds for the two extremes.
Hence the conditional entropy of this digit, in nats,
is at most
$$
                     H_{\rm bin}(q_d)+\log 2+q_d\log B ,
$$
by revealing the good flag and using concavity. Choose
B large first and then $C_0$ so the sum of these bounds
is at most $\epsilon\log p$ by concavity, for p large.
The remaining low digits cost at most
$2\delta\log p+O_B(1)$. The full entropy is the log
of the number of exceptional indices in the block.
Exponentiation and summation give (1).

In particular if the additive spectrum of each of two
marks is tested at threshold $p^{-A}$ by the mean absolute
record sum of RECORDS, then all simultaneous above-threshold
matches under a shift j are covered by (1) with $k=1$.
No assertion about the number of individual large
frequencies is necessary.

[S]: https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2
[M]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_MARKS.md
