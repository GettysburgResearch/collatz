# How many counted classes survive a large interval of shifts?

**Explore · PROPOSED.** This combines [Chambers](Chambers.md)
with the compression of [PR 222, Mixed affine families][mixed].
The list size may grow without bound. We use moments of the
compression weight, and the number of classes still present at
intermediate times to keep the grade range under control. The
bounds are for ordinary integer affine charts on a common fair
binary input. No distribution assumption is placed on any
single positive Collatz orbit.

## 1. Uniform survival and matching exponents

Start M arms $3^{a_i}X+b_i$ with grades $a_i\ge0$, all data
integral, using the definitions of [Ties](Ties.md). For any
real center $\beta$ set
$$
 \begin{split}
     K&=\max_i a_i-\min_i a_i,\qquad A=1+\log M,\\
     L&=1+\log\sum_{i=1}^M (1+\sqrt{|b_i-3^{a_i}\beta|}),\\
     H&=1+K+\sqrt{LA}.
 \end{split}
$$
Let $C_n$ count distinct grade and intercept pairs after n
dates. For fixed $r\ge2$ put $d=\binom r2$ and $\omega=d/2$.
Then for every $0<\epsilon<\omega$,
$$
            \Pr(C_n\ge r)\ll_{r,\epsilon}
            \min\left(1,\left(\frac{H^2}{1+n}\right)^{
                                            \omega-\epsilon}\right).      \tag{1}
$$
For $r=2$ one can omit $\epsilon$ by the adjacent-pair estimate
below, as in PR 222. For every $s<\omega$, $s>0$, the time
until fewer than r classes remain has s-th moment $O_{r,s}(H^{2s})$.
In particular the expected time to at most two classes is
$O(H^2)$.

For the M consecutive translates $X+b,\ldots,X+b+M-1$ at
initial grade zero, take $\beta=b$. Here $H\asymp1+\log M$.
For $M\ge M_0(r,\epsilon)$ we have the converse
$$
            \Pr(C_n\ge r)\gg_{r,\epsilon}
           \min\left(1,\left(\frac{(\log M)^2}{1+n}\right)^{
                                            \omega+\epsilon}\right).      \tag{2}
$$
Thus the crossover scale $(\log M)^2$ and all the logarithmic
survival exponents are attained by ordinary intervals.

## 2. Moment bounds after compression

At date t on the prefix $X=z+2^t U$ with $0\le z<2^t$,
each distinct chart has the form $3^g U+c$. Use its residual
$$
                 R=c-3^g(z+\beta)/2^t .
$$
On the next bit the update is $R'=(3^e R+e)/2$ with e
marginally fair on each arm. Equal charts have equal residuals.
At a fixed grade different residuals differ by nonzero integers.
Let $B_t$ be the range of the grades. Fix a large even integer
$p\ge8(r+d+1)$ depending only on r. Put
$$
           \theta=1/(2p),\qquad
           W_t=\sum_{\rm distinct\ charts}(1+|R|^\theta).
$$
We use $L^p$ norms, with a conditional norm given the current
prefix indicated by a subscript $p,t$.

The one-step estimate is
$$
               \|W_{t+1}\|_{p,t}\le\rho W_t+C_p(1+B_t),
                         \qquad \rho<1.                          \tag{3}
$$
Indeed before deleting duplicates sum the conditional norms
of the individual contributions by Minkowski. For an arm with
large $|R|$, this norm divided by $1+|R|^\theta$ tends uniformly
to $((1+\sqrt3)/(2\sqrt2))^{1/p}<1$. The remaining bounded
residuals cost a bounded amount at each grade by integer spacing.
This proves (3).

By the marginal binomial tails and a union bound,
$\|B_t\|_p\le K+C_p\min(t,\sqrt{tA})$ since the common shift
$t/2$ cancels. Take $m=\lceil c_p L\rceil$ with $c_p$ large
enough that $\rho^m W_0\le1$. This is possible by
$\theta<1/2$. Iterating (3) in unconditional norm gives
$$
                     \|W_m\|_p+\|B_m\|_p\ll_p H.               \tag{4}
$$

At any date t, sort the surviving charts by grade and use
[Ties (9)](Ties.md) on adjacent pairs. The same bound uses
our centered residuals, since in the normalized displacement
the common center cancels and the update is identical.
Each displacement term $\sqrt{\log(2+|R_i|+|R_j|)}$ is
bounded by $C_p(1+|R_i|^\theta+|R_j|^\theta)$. The grade gaps
telescope, and even if the final order changes, the number
of distinct final classes is at most one plus the number of
adjacent initial pairs that have not fused. Thus for $s\ge1$
$$
   \mathbb E(C_{t+s}-1\mid\text{prefix at }t)
                          \ll_p(B_t+W_t)/\sqrt s .               \tag{5}
$$
In particular $\mathbb E(C_{m+s}-1)\ll_p H/\sqrt s$,
the stated pair estimate after adjusting constants since
$m\ll_p H^2$.

For every $s\ge0$ we have
$$
            \|B_{m+s}\|_p+\|W_{m+s}\|_p\ll_p H+\sqrt s.         \tag{6}
$$
For the range it is important to restart the binomial bound
on the remaining charts. From $m+t$ to $m+t+v$ the range
increases by at most twice the maximum absolute centered
binomial increment over $C_{m+t}$ arms. For $1\le v\le t$
the probability this maximum exceeds z is at most
$$
          \min\{1,2\mathbb E(C_{m+t})e^{-2z^2/v}\}.
$$
This uses a conditional union bound and then expectation.
By (5) the $L^p$ norm of the maximum is at most
$C_p\sqrt{t\log(2+H/\sqrt t)}$, by integrating the tail.
Take the first date after m separately, then double t,
shortening the last step if necessary. For $t\le H^2$
the dyadic sum is $O_p(H)$ by comparison to
$H\sum_{j\ge0}2^{-j/2}\sqrt{1+j}$. Later terms sum to
$O_p(\sqrt s)$. This proves the range bound, and (3)
proves the other part of (6).

## 3. From a count expectation to a uniform collection of tuples

Set $U=\lceil H^2\rceil$. At $m+U$ the mean count is bounded
by (5). After at most $4r$ additional blocks of length U,
the count has bounded $2r$-th moment. Indeed suppose at one
such boundary t the $(q-1/2)$-th moment is bounded, for
$q=3/2,2,5/2,\ldots,2r$. Since the count never increases,
(5) implies
$$
 \mathbb E C_{t+U}^q
      \le \mathbb E\left[C_t^{q-1}
                         (1+C_p(B_t+W_t)/\sqrt U)\right]\ll_r1.
$$
Use Hölder with p for the second factor and
$(q-1)p/(p-1)\le q-1/2$ for the first, using (6) and the
bounded number of blocks. Consequently
$$
                 \sup_{t\ge m+(4r+1)U}\mathbb E C_t^{2r}
                                  \ll_r 1 .                     \tag{7}
$$

At such a date t use the sum over all unordered tuples of
r distinct surviving charts
$$
       D_t=\sum_{\mathcal I}
                  (1+B_t(\mathcal I)/\sqrt t)^d ,
$$
where $B_t(\mathcal I)$ is the grade range within the tuple.
By (6), (7) and Cauchy–Schwarz, $\mathbb E D_t\ll_r1$
uniformly. Also $D_t\ge\mathbf1_{C_t\ge r}$.

## 4. Long blocks and lower examples

Apply [Chambers (4)](Chambers.md) on a block from t to
$Pt$ for a fixed large integer P, using our residuals in
its proof. Every final tuple descends from at least one
initial tuple, so summing the nonnegative upper bounds
is valid even with mergers. The initial range here is
$B_t\le K+t\le2t$, meeting the polynomial hypothesis.
Discard prefixes with any $|R|>t^{B_0}$ for a sufficiently
large fixed $B_0$ depending on r. By (6) and Markov this
event has probability $O_r(t^{1/2-\theta B_0})$. Even
bounding $D_{Pt}\ll_{r,P} t^{d/2} C_t^r$ on it, (7) and
Cauchy–Schwarz give an expected cost $O_{r,P}(t^{-d-1})$
for large enough $B_0$. Therefore for t sufficiently large
depending on r and P,
$$
              \mathbb E D_{Pt}
                  \le C_r P^{-d/2}\mathbb E D_t
                              +O_{r,P}(t^{-d-1}).
$$
Choose P large enough that $C_r P^{-d/2}<P^{-d/2+\epsilon}$.
Start at the first admissible integer date
$t_0\ll_{r,\epsilon}H^2$, using §3. Iteration and
monotonicity of the count give (1), and summing tails with
$\epsilon<\omega-s$ gives the moment assertion.

For (2) let $j=\lfloor\log_2 M\rfloor$. At date j on
**every** prefix the M translates realize all grades
$0,1,\ldots,j$ by the parity bijection, since a complete
residue system modulo $2^j$ occurs. Choose r with grades
spaced by $G=\lfloor j/(r-1)\rfloor$. Their intercepts
are unrestricted. The lower block bound of
[Chambers §5](Chambers.md), at scale $u=G^2$, therefore
applies for sufficiently large M. Iterate with a fixed
large P for which $c_rP^{-d/2}>P^{-d/2-\epsilon}$.
For $n>j$ use the next date of the form $j+(P^l-1)u$
and monotonicity. For $n\le j$ survival is certain. This
proves (2).

For integer anchors uniform over a full binary period
the same tests are exact. On a translated interval of
length X, arbitrary selection of the relevant counted
event through n dates incurs at most $2^n/X$ additional
error by removing the incomplete period. For positive
anchors and nonnegative offsets, distinct eventual labels
of an invariant mark require distinct counted classes
through every date, so (1) supplies an upper bound for
the number of different colors present in a growing
ordinary interval. There is no converse from nonfusion
at a finite date to distinct components.

[mixed]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
