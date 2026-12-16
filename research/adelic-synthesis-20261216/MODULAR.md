# A two-error rank bound for the height table of one orbit

**PROPOSED written deduction** of [joint rotation](rotation/ROTATE.md), hence conditional on the analytic chain there. This concerns individual trajectories, including lag sets of arbitrarily slow growing size. The rank bound is logarithmic at fixed absolute tolerance. We first give a statement about any grouping of lags, even one chosen by inspecting the orbit.

## 1. A common predictor cannot track many rows modulo M

Use $N$ distinct consecutive positive odd states $x_t$ with
$2^{a_t} x_{t+1}=3x_t+1$, $a_t\ge1$, $N\ge X^\eta$,
$\sum_{t<N}1/x_t\le N/X$, $X\to\infty$, for fixed $\eta>0$.
Let H be any subset of $0,\ldots,N-1$ of size m tending to infinity. Put
$A_{ht}=x_{t+h}$ wherever $t+h<N$, allowing instead cyclic shifts throughout on one lap of a primitive cycle. Only cells with $A_{ht}\le CX$ for a fixed $C>0$ are tested. Use all $mN$ slots as the denominator. Let M be real with
$$
                   1\ll M=o(m),\quad M\to\infty .
$$
Then for arbitrary real column targets $b_t$ and $B=o(M)$, $B\ge0$,
$$
 \#\{(h,t)\text{ tested}:\operatorname{dist}(A_{ht}-b_t,M\mathbb Z)
                                    \le B\}=o(mN).                 \tag{1}
$$

**Proof.** Fix a small constant $c>0$ and drop all entries below $cX$ at a cost at most $cmN$. Partition by the remaining finitely many grades $g=\lfloor\log_2(A_{ht}/X)\rfloor$. In each grade we may majorize the hit count by using
$$
 Y_{ht}=X2^{\{\log_2(A_{ht}/X)\}}
$$
on *all* existing cells and testing $2^gY_{ht}$ in place of the entry. There may be many very high cells whose folded heights repeat. To keep such cells from dominating the second moment, use a local multiplicity cutoff.

At each t count all existing predictors $P_h=2^gY_{ht}$. Choose a smooth even function $\phi$ weakly decreasing on the positive axis, between zero and one, equal to one on $[-4R,4R]$, supported in $[-8R,8R]$. Give row h weight
$$
 w_h=\psi\left(m^{-1}\sum_{k:\,\mathrm{exists}}\phi((P_h-P_k)/M)\right),
$$
where $\psi$ is smooth weakly decreasing on the positive axis, valued in $[0,1]$, one up to $\delta$ and zero from $2\delta$ on, for a fixed small $\delta>0$. The number of **tested grade-g** cells per column with $w_h<1$ is at most $(1+16RM)/\delta$. Indeed they each have at least $\delta m$ neighbors and each neighbor sees at most $1+16RM$ such cells by distinctness of the actual grade-g integers. This is $o(m)$ for fixed R and $\delta$.

For fixed nonzero integer l, put $e(v)=\exp(2\pi i v)$. We estimate
$$
 \frac1N\sum_t\left|\frac1m\sum_{h:\,\mathrm{exists}}w_h e(lP_h/M)\right|^2 .
                                                                    \tag{2}
$$
We can replace all angles in this expression by their simultaneous rotation through a common uniform angle at cost $o(1)$, with weights recomputed after rotation. Approximate $\psi$ uniformly on $[0,1]$ by a polynomial, expand both weights and Fourier invert the smooth factors. Each term after expansion averages over a fixed number of lag indices with normalization $m^{-d}$ for d indices. Use their common prefix, discarding prefixes shorter than $\epsilon N$ at cost $O_{\rm polynomial}(\epsilon)$, then apply ROTATE with the fixed Fourier coefficients of the phase for each integration variable. On any retained prefix the total angular errors per lag are at most $N/(3X\log 2)$ and its length is at least $X^{\eta/2}$ eventually. On cycles take the whole lap. The result is uniform in the choice of the finitely many lags, by applying ROTATE along any sequence of choices. Repeated lags are allowed. The integrable Fourier majorant, followed by $\epsilon\downarrow0$ and arbitrary approximation accuracy, gives the assertion.

At a given t, during the rotation each predictor is $2^\theta P_h/2^j$ with a single cut from $j=0$ to $j=1$. For pair h,k there may now be many other cuts affecting the weights. Their **total variation** remains bounded independently of m and R: each summand inside $\psi$ has variation at most five (at most two jumps and three monotone pieces). Each weight therefore has variation at most $5\|\psi'\|_\infty$. On the at most three pieces of the h,k pair where the absolute rotated predictor difference exceeds $RM$, partial summation costs $O_l((1+\|\psi'\|_\infty)/R)$ in total. At each angle there are at most $2\delta m^2$ remaining pairs with nonzero weights, from the cutoff formula. We obtain the weighted second moment bound
$$
         2\delta+O_l((1+\|\psi'\|_\infty)/R)+o(1).
$$
Here choose $\delta$ first, then R arbitrarily large, then take the limit in X.

Majorize the arc of radius $B/M$ modulo one by a fixed nonnegative trigonometric polynomial of arbitrarily small mean for all large X (continuous majorant, uniform approximation and constant adjustment). Translate it by $b_t/M$ in each column. Cauchy–Schwarz bounds its finitely many nonconstant modes by the weighted second moments above. Send their bounds to zero, then the mean to zero, and finally $c\downarrow0$. This proves (1).

## 2. Small-height row dictionaries and rank

Now let $Z$ be any real matrix with entries in $2^{-b}\mathbb Z$, $b\ge0$ an integer. Let $q\to\infty$ be integral, $B\ge0$ with $(1+B)/2^q\to0$. Suppose a fixed positive fraction of all slots are tested and satisfy
$$
                   \operatorname{dist}(A_{ht}-Z_{ht},2^q\mathbb Z)\le B.
$$
All other entries may be arbitrary. For any integer $k\le q$ with $(1+B)2^{-k}\to0$,
$$
          m=O\left(2^{k+(b+k)\operatorname{rank}_{\mathbb Q} Z}\right).
                                                                    \tag{3}
$$
Indeed putting $M=2^k$, the number of row types modulo M is at most $2^{(b+k)\operatorname{rank} Z}$. The integer lattice generated by the rows of $2^b Z$ is free of that rank and reduction factors through its quotient by $2^{b+k}$. If (3) fails along a subsequence with the ratio tending to infinity, rows in classes of size at most a slowly growing multiple of M have negligible total density. A remaining class with positive agreement would contradict (1), using any representative row as target.

In particular for *fixed* B,
$$
             \operatorname{rank}_{\mathbb Q} Z
                        =\Omega\big(\log m/(1+b)\big).
$$
Otherwise choose k tending to infinity sufficiently slowly so that $k+(b+k)\operatorname{rank} Z=o(\log m)$, contradicting (3). No upper bound on the size of Z or on the multiples of $2^q$ is imposed. The result also holds for exact real fits on a dyadic grid without modular error, taking q arbitrarily large.

This is an obstruction to compression. No such low-rank fit follows from a failure of descent. In particular the sparse test set can have vanishing density on paths with most states far above the harmonic scale.
