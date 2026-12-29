# What would obstruct an arbitrarily slowly growing margin?

**PROPOSED, conditional sufficient criterion.** Keep the map,
frequency tests and constants of [Oscillation](Oscillation.md)
and assume $M\le x_i$ at every date. Here the input still
satisfies $N^a\le M\le N^B$. Logs are binary. Put
$$
        E_i=M\log(1+1/(3x_i)),\qquad
        \bar E=\frac1N\sum_{i<N}E_i,\qquad
                 G(s)=\frac{s}{\log(2+s)}\quad(s\ge0).
$$
In particular $0<E_i\le1$.

## 1. Criterion

Suppose that for some fixed $\kappa>0$ and all integers
$2\le h\le\min(N^\kappa,N)$ one has
$$
   \frac1N\sum_{i=0}^{N-h}
       \left|\frac1h\sum_{j<h} E_{i+j}-\bar E\right|
                         \ll 2^{-24G(\log h)}.                   \tag{1}
$$
Any fixed power saving in $h$ implies (1). Then the following
is uniform for $N^{a/2}\le|\xi|\le M/2$:
$$
          \Phi(\xi)\ll 2^{-cG(L)},\qquad
                           L=\log(M/|\xi|).                     \tag{2}
$$
If the right side of (1) can be taken to be $O(h^{-\delta})$
for any fixed $\delta>0$, then $G(L)$ in (2) can be replaced
by $L$.

In particular in [Bottom](Bottom.md) one may now take any
$L\to\infty$ in place of $L/\log\log N\to\infty$. For the
rates there use $G(S)$ in place of $\omega(S)$, or $S$
with a power saving. The same substitutions apply in
[Prediction](Prediction.md). Indeed these functions are
increasing, at most linear and change by at most a constant
factor upon halving the argument, the only properties used
there aside from the frequency bound. In applying (2) to smaller
powers one may decrease $a$ as needed.

Thus failure of the bottom-window conclusion for a growing
length on such a family would force large block-to-block
fluctuations. For each fixed $\kappa>0$, after passing to a
subsequence, some $h\to\infty$ with $h\le\min(N^\kappa,N)$
would make the left side of (1) exceed $2^{-24G(\log h)}$
by an unbounded factor. To see this, take a sequence with
a fixed positive fraction of violating rows at a fixed
tolerance. Otherwise (1) would hold on this sequence.

## 2. Centering the near-return

Take $\sigma>0$ as in Oscillation with $\eta=1$, shrinking it
so that $4\sigma<\kappa$. Write $n=\log N$. The fixed power
bound for $L\ge\sigma n$ is unchanged.
For sufficiently large $L<\sigma n$ set
$$
           R=\lfloor L+8G(L)\rfloor,\qquad
                              H=\lfloor 2^{G(L)}\rfloor .
$$
Choose $q,p,z=q\beta-p$ as in Oscillation §2 at this $R$.
For $1\le j<H$, put $h=jq$, and
$$
                      z_j=jz+h\bar E/M .
$$
In replacing the actual phase shift at lag $h$ by $z_j$
the mean absolute error modulo one is at most
$$
                 O((h/M)2^{-24G(\log h)})
$$
by (1), with the trivial bound at $h=1$. Every pointwise
error is at most $h/M$. Also $|z_j|\asymp j|z|$ since
$q/M\ll 2^{2L}/M=o(2^{-DR})$ uniformly in this range.
As before discard wraps and endpoint ambiguities using the
pointwise bound together with phase discrepancy. For the
smooth part the mean error in the exponential test is at most
$$
                O(2^{-L} h\,2^{-24G(\log h)})
                                      \ll2^{-2G(L)}.
$$
Indeed if $\log h\le L-2G(L)$ this is immediate. Otherwise
$G(\log h)\ge G(L)/2$ for sufficiently large $L$, and
$\log h\le L+9G(L)$. All these lags are in (1).

As in Oscillation §2 we obtain
$$
          \Phi(\xi)^2\ll2^{-G(L)}
                         +\max_{1\le j<H}\Phi(\xi(2^{z_j}-1)).
$$
Each new frequency stays above $N^{a/2}$ by the lower bound
on $|z|$. Its logarithmic gap $L'$ satisfies
$$
        L'\ge 2L+6G(L),\qquad             G(L')\ge2G(L).
$$
For the second inequality use monotonicity of $G$ and
$\log(2+2L+6G(L))\le \log(2+L)+3$. The induction in
Oscillation §3 now applies directly with the size parameter
$G(L)$, since it at least doubles on every branch. Choosing
$c>0$ small enough for the terminal power bound and $2c\le1$,
the majorant $A2^{-cG(L)}$ works if $C(1+A)\le A^2$
for the implied constant $C$ in the recurrence. This proves
(2), absorbing bounded $L$ in the implied constant.

In the power-saving case reduce $\delta$ to at most $1/2$
and use $R=\lfloor(1+\delta/4)L\rfloor$,
$H=\lfloor 2^{\delta L/8}\rfloor$. Then
$2^{-L}h^{1-\delta}\ll 2^{-\delta L/2}$ and the new gap is
at least $2L$ for large $L$. The same induction works with
$G(L)$ replaced by $L$ and smaller fixed $c$.

## 3. Boundary

The extra hypothesis is on the actual accumulated real error,
with no conditioning on the frequency or chosen shifts.
No rate such as (1) has been proved here on general ordinary
segments. Without the extra rate the displayed choice of $R$
can make the smooth-phase error larger than one. Merely using
the pointwise size of each $E_i$ leads back to Oscillation,
where the available margin is divided among the levels.
