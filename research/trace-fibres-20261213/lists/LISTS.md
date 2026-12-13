# Reconstructing the low digits of a critical Collatz word

**PROPOSED written theorem.** The translation is sampled by a
**passing start**, so intervals with many passing starts receive
proportionally more weight. The bound is simultaneous over all
competing starts. We use no external analytic input. See
[TUBE](TUBE.md) for a faster rate under a two-sided condition
and [CLUSTERS](CLUSTERS.md) for actual mergers.

Use the shortcut map $T(x)=(3^e x+e)/2$, $e=x\bmod2$, and the
number $Q_j$ of odd departures before date j. Use binary logs,
$\gamma=\log 3$, $p=1/\gamma$, $H(s)=-s\log s-(1-s)\log(1-s)$
with continuous endpoints. Take integers L tending to infinity,
$n=\lceil C L\rceil$ for fixed $C\ge64$, and
$$
       \mathcal B_n=\{0\le x<2^n:\ Q_j(x)\ge pj,\quad 0\le j\le n\}.
$$
Passing guarantees $T^j x\ge x$ through date n.
Let X be uniform on this finite set. Observing
$\lfloor X/2^L\rfloor$ forgets **all the first L input bits**.

## 1. List bound

For $0<\epsilon\le .01$, with probability at least
$1-2^{-\Omega_{\epsilon,C}(L)}$, the number of integers y with
$$
       |y-X|\le2^L,\qquad Q_j(y)\ge pj-\epsilon L
                                    \quad(0\le j\le n)
$$
is at most
$$
 \boxed{\displaystyle
     2^{[4H(21/(C-5))+\gamma\epsilon+o(1)]L}.}                      \tag{1}
$$
The count includes X. Negative y and crossing an endpoint of
the period are allowed. At $C=16385,\ \epsilon=.001$ the
exponent is below .059. For any $\eta>0$, a sufficiently large
fixed C gives at most $2^{\eta L}$ exact-barrier candidates
except with exponentially small probability, even if competitors
are chosen adaptively after seeing X.

In the successive limits $L\to\infty$ and $C\to\infty$ the
conditional entropy of X given its high digits is $o(L)$.
Indeed on the exact candidate set the posterior is uniform,
and the log of its size is always at most L. At fixed C the
number of occupied aligned intervals of width $2^L$ is at least
$$
       2^{nH(p)-[4H(21/(C-5))+o(1)]L},
$$
by (1) for arbitrarily small fixed $\epsilon$ and (4) below.

This complements the [worst-translation method limit][M].
That limit concerns a particular upper bound from two collision
counts. Our result allows exceptions. In particular it gives no
exclusion for the interval starting at zero, or for any fixed
positive orbit. Even subexponentially many seeds could include
a counterexample.

## 2. The tilted experiment

Draw independent parity bits $e_j$ of probability p of a one,
and take X to be their starting residue in $[0,2^n)$. The first j
bits specify $X\bmod 2^j$ bijectively. For each $|d|\le2^L$ put
$Y=X+d$ and denote its bits by $f_j$. Then $u_j=1_{\{f_j\ne e_j\}}$
is known before $e_j$ is drawn. The two possible lifts of the
starting residue flip both next parities, since their images after
j steps differ by an odd number. Let
$$
  J_t=\sum_{j<t}u_j,\quad K_t=Q_t(Y)-Q_t(X),\qquad
  a=\tfrac12\log\frac p{1-p},\qquad b=-\log(2\sqrt{p(1-p)}) .
$$
Here $.386<a<.387$ and $.051<b<.052$. Both
$$
                     2^{aK_t+bJ_t},\qquad 2^{2aK_t}               \tag{2}
$$
are mean-one martingales. At a differing date the increment
of K is $1-2e_j$, and these are the elementary moment identities
for that increment. The first is the Hellinger comparison in
[PR 192][H] before deleting merged trajectories.

Except with probability $2^{-\Omega_{\epsilon,C}(L)}$,
simultaneously
$$
  |Q_t(X)-pt|\le\epsilon L,\quad
  aK_t+bJ_t\le(1+\epsilon)L,\quad 2aK_t\le(1+\epsilon)L             \tag{3}
$$
for all dates through n and all d. Use the independent bounded
sum inequality for the first and Markov's inequality with a
union bound on (2) for the others.

This exceptional probability transfers to the uniform experiment.
Every member of $\mathcal B_n$ has tilted probability at least
$2^{-nH(p)}$ because $p>1/2$. Also
$$
        2^{nH(p)}/\operatorname{poly}(n)\le |\mathcal B_n|
                                      \le2^{nH(p)}.                 \tag{4}
$$
For the lower bound take words with $\lceil pn\rceil$ ones and
rotate immediately following a minimum of the partial sums of
$e_j-p$. The rotated word passes, by the nonnegative final sum.
There are at most n preimages and the binomial coefficient has
the asserted order up to polynomial factors.

## 3. A short block distinguishes many alternatives

On (3), every admissible Y has $K_n\ge-2\epsilon L$, so
$$
 J_n\le (1+\epsilon+2a\epsilon)L/b<21L,\qquad
       Q_t(Y)-pt\le(\epsilon+(1+\epsilon)/(2a))L .
$$
Use the first $\lfloor n/(4L)\rfloor$ consecutive blocks of
length $4L$. One has relative Hamming distance at most
$21/(C-5)$ between the two tapes. Record such a block's start t,
the number $Q_t(Y)$, and the locations of disagreement within
the block. Given X, this determines the block of Y and therefore
$T^tY\bmod 2^{4L}$.

For $Q=Q_t(Y)$ use the exact real affine identity
$$
        T^tY=\frac{3^Q}{2^t}(Y+R_t(Y)),\qquad
        R_t(Y)=\sum_{i<t}\frac{f_i 2^i}{3^{Q_{i+1}(Y)}} .
$$
The barrier gives $0\le R_t(Y)\le n2^{\gamma\epsilon L}$.
Thus for fixed t and Q the length of the possible output interval
is at most
$$
       2^{\gamma(\epsilon+(1+\epsilon)/(2a))L}
                       (2^{L+1}+n2^{\gamma\epsilon L})<2^{4L}
$$
for large L, since the log coefficient is below 3.1. The
residue therefore fixes the integer output. Now $Y+R_t(Y)$
is fixed too, leaving at most $1+n2^{\gamma\epsilon L}$
possible integers. The mask costs at most
$4L H(21/(C-5))$ bits by the binomial bound, the other data
$O_C(\log L)$, proving (1). No independent resampling of the
competitors is used.

[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/CEILING.md
[H]: https://github.com/GettysburgResearch/collatz/blob/ae48a04cca29abe5fc8273bcda45e7eee0874896/research/astra-sixhour-20261127/transport/HELLINGER.md
