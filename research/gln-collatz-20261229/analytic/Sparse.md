# A sparse Fourier approximation with a separate supremum bound

**Explore · PROPOSED · source-qualified.** The sole probabilistic
input is the counted merger estimate [PR 248, Pair (P)][pair]
at equal initial grades. We build on the projection of
[PR 237, Lists §2][lists] and the small-endpoints code of
[PR 237, Entropy §3][entropy]. The distinction here is that
the selected frequencies admit a projection whose cost on
bounded functions is much smaller than the number of frequencies.
This will allow multiplication of several approximations
without assuming independent input bits in the different
blocks. See [Products](Products.md).

## 1. Statement

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$ on binary integers and
$Q_j$ for the count of odd departures in j steps. For integers
$n\ge1$, $1\le u\le n$, and an arbitrary bounded complex table b
of modulus at most one consider
$$
     f(x)=b(Q_n(x), T^n x\bmod 2^u)\quad (x\bmod2^{n+u}).
$$
The data are well-defined by the branch recurrence.
The normalization for functions and their Fourier transforms
uses uniform input and counting measure on frequencies.

Fix $0<\rho<1/10$ and let $r\to\infty$ be integral with
$r\le n^{1/6}$. There is a list $\mathcal L$ of frequencies
depending on $n,u,r,\rho$ alone such that
$$
 \begin{split}
 \log_2 |\mathcal L| &\le u+2\rho n+O(r\log(2n)),\\
 \|f-\Pi_{\mathcal L} f\|_2&\ll_\rho \exp(-c_\rho r),\\
 \|\Pi_{\mathcal L}\|_{\infty\to\infty}
                 &\le \exp(Cr\log(2n)).
 \end{split}                                                      \tag{F1}
$$
Here $\Pi_{\mathcal L}$ denotes the orthogonal Fourier
projection. The list length alone is weaker at fixed
error than the earlier square-root coding bounds for some
special terminal marks. The third estimate is uniform on
the whole function space.

## 2. Projections under translation

Write $p_{j,b}=|\widehat f_{j,b}|^2$ where $f_{j,b}$ has
the form in §1 at horizon j, always with the same u, and
$b^{+d}(v,w)=b(v+d,w)$. These are subprobabilities.
Project frequencies from j to $0\le k<j$ by reduction
modulo $2^{k+u}$, denoting a projected measure by a superscript k.
Two facts we will use are
$$
 \begin{split}
 p_{j,b}^k
     &=\sum_{d=0}^{j-k} \pi_{j-k}(d)(3^d)_*p_{k,b^{+d}},\\
 (\mathbf1_{H_j}p_{j,b})^k
     &\le \sum_{d=0}^{j-k}\lambda_d(3^d)_*p_{k,b^{+d}},
 \\
 H_j&=\{h:\|h/2^{j+u}\|_{\mathbb R/\mathbb Z}\ge 2^{-3a}\},
       \qquad a=\lceil n/r\rceil,\\
 0\le\lambda_d&\le C\pi_{j-k}(d),\qquad
          \sum_d\lambda_d\le C\sqrt{a/(j-k)} .
 \end{split}                                                     \tag{F2}
$$
Here $\pi_l$ is the fair binomial law at length l, and
$(3^d)_*$ means multiplication of frequencies by $3^d$.

For completeness put $l=j-k$ and $x=s+2^l y$, $0\le s<2^l$.
By Parseval over s, the projected energy at each frequency
is the mean over s of the energies as functions of y.
For either $z=s$ or $z=s+c$, c an integer,
$$
 Q_l(z+2^l y)=Q_l(z)=d,\qquad
 T^l(z+2^l y)=T^l z+3^d y.
$$
At fixed z the Fourier energies therefore turn into
$(3^d)_*p_{k,b^{+d}}$ since the additive translation is
absorbed by shifting y. Both choices have grade law $\pi_l$
by the parity bijection. This proves the first line.

Use the same argument on $(f_{j,b}(x+c)-f_{j,b}(x))/2$.
Its energy before projection is
$\sin^2(\pi c h/2^{j+u})p_{j,b}(h)$. When the two arms
have merged in state and grade by l the difference vanishes
identically in y. Otherwise its energy at each frequency
is bounded by the average of the two arm energies.
Consequently the coefficients of the resulting bound
are at most $\pi_l(d)$ and have sum bounded by the
nonmerger probability, at most
$C(1+\sqrt{\log(1+|c|)})/\sqrt l$ by [Pair (P)][pair].
Average over $1\le c\le 2^{3a+1}$. On $H_j$ the mean
squared sine is at least a positive constant by geometric
summation. This proves (F2).

## 3. A test on the final frequency alone

Use cuts $j_i=\lfloor in/r\rfloor$ for $0\le i\le r$.
For a frequency h modulo $2^{n+u}$ call a cut $j=j_i$ good
if there is an integer d with
$$
       0\le d\le n-j,\qquad
       |d-(n-j)/2|\le a/8,\qquad
       \|3^{-d}h/2^{j+u}\|_{\mathbb R/\mathbb Z}<2^{-3a},          \tag{F3}
$$
where the inverse is taken modulo $2^{j+u}$. Call all
other cuts bad. Let B be the number of bad cuts and take
$\mathcal L=\{B\le\rho r\}$. This definition makes no
selection of a hidden grade path.

To count the list, give one witnessing d for each good cut,
and the nearest nonnegative integer to $(n-j)/2$ for each
bad cut, along with the flags. Write $h_j$ for the centered
integer representative of $3^{-d_j}h$ at that cut. For
consecutive cuts $j<k$,
$$
       h_k\equiv3^{d_j-d_k}h_j\pmod{2^{j+u}},\qquad
                       0\le d_j-d_k\le a
$$
for large n. If both are good this is equality of ordinary
integers, since
$|h_k|<2^{j+u+a-3a}$ and
$|3^{d_j-d_k}h_j|<3^a2^{j+u-3a}$.
On each of at most $2\rho r$ other edges give at most a
lift bits. Starting from u bits for $h_0$ this recovers
$h_n=h$ and proves the size bound.

For the operator bound, each individual frequency predicate
in (F3) at fixed d is the pullback of a centered interval
by a unit permutation after projection. The normalized
absolute sum of its inverse transform is $O(n+u+1)$.
Indeed the inverse transform is supported on a subgroup,
and there up to normalization and permutation it is the
Dirichlet kernel of an interval on the smaller cyclic group.
The geometric sum bound by the smaller of the interval size
and $1/(2\|t\|)$ gives the logarithm of that group size.
This absolute sum bounds the projection norm on bounded
functions by convolution.

For fixed h the admissible d satisfying (F3) form a single
interval, possibly empty. Starting at the largest successful
d and decreasing by at most $a/4+1$, the centered residue
is merely multiplied by powers of three. It cannot wrap
around because $3^{a/4+1}2^{-3a}<1/2$. Thus the union
indicator equals the sum of the individual indicators minus
the sum of their consecutive pair products. The good and
bad projections at one cut cost at most $(2n)^C$ each in
operator norm. Multiply the projections within each flag
pattern, then sum over at most $2^{r+1}$ patterns. This
proves the third estimate in (F1).

## 4. Exponentially few frequencies with many bad cuts, by energy

Fix $1\le i_1<\cdots<i_k\le r$ and set $i_0=0$. We claim
$$
  p_{n,b}\{j_{i_1},\ldots,j_{i_k}\text{ all bad}\}
       \le \prod_{l=1}^k\frac C{\sqrt{i_l-i_{l-1}}}
                     + e^{-c n/r^4+C r}.                         \tag{F4}
$$
First project from n to the largest specified cut by the
first line of (F2), omitting this step if already there.
At every projection of length l discard the terms with
$|d-l/2|>a/(16r)$ at error $O(\exp(-c n/r^4))$ times
the incoming coefficient by (F2) and the binomial tail.
There are at most $r+1$ projections and each increases
total coefficients by at most a constant. This gives the
second term of (F4).

On each retained term at a cut j the accumulated multiplier
is $3^D$ with $0\le D\le n-j$ and
$|D-(n-j)/2|\le a/8$. In particular if the cut is required
to be bad then the frequency **before** multiplication must
lie in $H_j$. All requirements at smaller cuts are still
tests on lower residues of the multiplied frequency.
Apply the second line of (F2) and project to the next
specified cut in descending order, ending at cut zero.
Each step has length at least $(a-1)(i_l-i_{l-1})$,
so its total coefficient costs at most the corresponding
factor in (F4). This proves the claim, without requiring
a product law on the hidden grades.

Since the cut zero can cost one, use the number $B'$ of
bad cuts at positive indices. Summing (F4) over k-tuples,
$$
 \int\binom{B'}k\,dp_{n,b}
       \le (C'\sqrt{r/k})^k+e^{-cn/r^4+C'r}.
$$
For the first term multiply by $e^k$ and allow all positive
successive gaps t with weight $e^{-kt/r}$ on each. The
result bounds the restricted sum since the original total gap
is at most r, and $\sum_{t\ge1}t^{-1/2}e^{-kt/r}\ll\sqrt{r/k}$.
For $B>\rho r$ and r large, $B'\ge\rho r/2$ and the binomial
is at least $(\rho r/(2k))^k$ if $k\le\rho r/2$.
Take $k=\lfloor c_0\rho^2 r\rfloor$ for a small absolute
$c_0>0$. Since $n/r^4\gg r^2$, this proves the squared error
in (F1), after changing constants.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[lists]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/LISTS.md
[entropy]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/ENTROPY.md

## 5. Small checks

[check_sparse.py](check_sparse.py) checks the projected
translation bound before averaging in c, the single-interval
property and the no-wrap edges in §3, and the fractional
updates of Products. It reports 3,192 projected frequencies,
96 good edges and 22,585 chart updates. The energy comparisons
use floating point. The residue checks are exact. These do
not test asymptotic constants.
