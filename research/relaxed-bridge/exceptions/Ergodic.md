# Conditional entropy of general inverse gap processes

**Explore · PROPOSED.** The input is the weighted trit estimate
[Returns (2)](Returns.md). Compare the projected dimension formula
of [Jordan and Rapaport][jr] over the real numbers, and
[Weaver 127 v1, §§3–6][weaver] on inverse chains.
The quantities computed here are entropy rates. No absolute
continuity or almost sure local dimension is needed.
[Generic](Generic.md) gives a matching lower construction on
individual sources for ergodic laws above the threshold.

## 1. A stationary formula

Let $(g_i)_{i\in\mathbb Z}$ be **any** stationary ergodic process
on positive integers, with finite mean, entropy rate $h$ and
past $\mathcal P=\sigma(g_i:i\le0)$. All logarithms are natural.
The mean bound implies finite one-letter entropy by comparison
with a geometric distribution. Define
$$
      Y=\sum_{i\ge1}3^{i-1}2^{-(g_1+\cdots+g_i)}
              \in\mathbb Z_3^\times,\quad
      Y_k=Y\bmod3^k,\quad \beta=H(g_1\mid\mathcal P,Y).
$$
No freedom to choose the state independently of the future
labels is assumed. We claim
$$
 \boxed{\displaystyle
       \beta=(h-\log3)_+,\qquad
             \lim_{k\to\infty}\frac{H(Y_k)}k=\min(h,\log3).}      \tag{1}
$$

Write $W_n=(g_1,\ldots,g_n)$ and $\beta_j=H(g_1\mid\mathcal P,Y_j)$.
Since $Y_n$ is a function of $W_n$,
$$
 H(Y_n\mid\mathcal P)=nh-H(W_n\mid\mathcal P,Y_n)
                      =nh-\sum_{j=1}^n\beta_j .                 \tag{2}
$$
Indeed after the first $i$ labels are given, $Y_n$ contains
precisely the remaining $n-i$ trits of the shifted code, since
the affine slope is $3^i$ times a unit. Likewise
$H(W_n\mid\mathcal P,Y)=n\beta$. By martingale convergence
$\beta_j\downarrow\beta$, using finite one-letter entropy to
truncate its alphabet if necessary. The difference between the
unconditional and conditional trit entropies is bounded above by
$I(W_n;\mathcal P)=H(W_n)-nh=o(n)$ by the entropy rate formula.
Thus $H(Y_n)/n\to h-\beta$, giving $\beta\ge(h-\log3)_+$.

For the reverse inequality let $p_\ell$ be the distribution of
$W_\ell$. For fixed $\ell\ge1$ and $\delta>0$ give words $w$
of that length the weights
$$
       q(w)=\min(3^{-\ell},p_\ell(w))\exp(-\delta S(w)).
$$
Here $S(w)$ is the total. The weights satisfy [Returns (1)](Returns.md).
Split $W_{n\ell}$ into $n$ consecutive words $w_j$. Conditional
on $(\mathcal P,Y)$ they form an integral path from $Y$.
The entropy inequality against unnormalized reference weights
$\prod q(w_j)$, followed by [Returns (2)](Returns.md), gives
$$
 n\ell\beta
 \le \sum_{j=1}^n\mathbb E[-\log q(w_j)]-n\ell\log3+o(n).
$$
To see the inequality, on each conditional support normalize
the reference weights to a probability, use nonnegativity of
relative entropy and bound the normalization by the total weight
of all legal paths from that source. Almost surely each sampled
word has positive reference weight. The displayed expectations
are finite. Dividing by $n\ell$, letting $n\to\infty$ and then
$\delta\downarrow0$ yields
$$
         \beta\le\mathbb E
             \left[(-\ell^{-1}\log p_\ell(W_\ell)-\log3)_+\right].
$$
By Shannon–McMillan–Breiman the normalized information tends to
$h$ almost surely. Its expectations tend to $h$ as well, hence
convergence holds in $L^1$ by nonnegativity. This proves (1).

For a general stationary process of finite mean with ergodic
decomposition $\mu=\int\mu_\omega\,d\pi(\omega)$, the result is
$$
          \beta=\int(h_\omega-\log3)_+\,d\pi(\omega),\qquad
          \lim H(Y_k)/k=\int\min(h_\omega,\log3)\,d\pi(\omega).    \tag{3}
$$
The component is measurable from the past by backward word
frequencies. Thus the conditional entropies given the past are
averages of the component quantities. Use (2) and the same
$o(n)$ bound on the information in the past.

## 2. Counting paths with a prescribed empirical law

For each $n$ choose **any** supplied ternary unit $y_n$ and any
nonempty finite family $\mathcal W_n$ of legal length-$n$ gap
words from it. Suppose every word has total at most $An$ for
a fixed $A$. Take a word uniformly in this family, repeat it
periodically in both directions and shift the origin uniformly
over its $n$ positions. Write $\mu_n$ for this stationary law.
On every subsequence where $\mu_n$ converges weakly to $\mu$,
$$
   \boxed{\displaystyle
      \limsup\frac{\log|\mathcal W_n|}{n}
                   \le\int(h_\omega-\log3)_+\,d\pi(\omega),}      \tag{4}
$$
where the limsup is on that subsequence and the integral uses
the ergodic decomposition of $\mu$. Such subsequences exist by
tightness of each coordinate from the mean bound, and $\mu$ has
finite mean by Fatou. No lower bound on the probability of a
ternary source is imposed.

Fix $m$ and expand $H(W_n)=\log|\mathcal W_n|$ by the chain rule
before introducing the random shift. For $m\le i\le n-m$, the
source $y_n$ and the first $i$ letters determine the state
after $i$ steps. Its first $m$ trits are also determined by the
next $m$ letters and agree with the corresponding trits in the
periodic coding. Thus in the entropy of $g_{i+1}$ we can replace
all previous information by only the last $m$ letters and
these trits, obtaining an upper bound. Allowing all $n$ shifts
in that upper bound and using concavity of conditional entropy,
$$
 \frac1n\log|\mathcal W_n|
    \le H_{\mu_n}(g_1\mid g_{-m+1},\ldots,g_0,Y_m)
                                 + O(m\log(An+1)/n).
$$
The omitted end letters each have at most $An$ possible values.
For fixed $m$ the conditional entropy passes to the limit.
Indeed for any fixed number of coordinates the entropy in the
tail is uniformly small under the common mean bound. For a
single coordinate the entropy contribution on $g>K$ is at
most $\delta A+p\log(Z_\delta/p)$, where
$p\le A/K$ and $Z_\delta=\sum_{j\ge1}e^{-\delta j}$.
This follows by comparing to the normalized exponential law.
Take $K\to\infty$ then $\delta\downarrow0$. Subadditivity
covers finitely many coordinates and $Y_m$ has finite range.
Finally take $m\to\infty$ to get $\beta$ in (3), proving (4).

## 3. What the bound can distinguish

For an ergodic empirical limit of mean $a$ we get at most
$(H(a)-\log3)_+$, where $H(a)$ denotes the geometric entropy
of [OptimalSupply](OptimalSupply.md) and $H(1)=0$. This follows
by maximizing one-letter entropy at fixed mean. The same upper
bound applies if every component has mean $\ge a_*$, by
concavity and monotonicity of $H$ on that interval.

There is an important obstruction to applying this to total
cost alone. A component with zero conditional entropy pays no
negative rate. In a mixture, a short-mean component could thus
leave more room for branching elsewhere than the positive
part of the *averaged* excess suggests. Formula (4) by itself
neither excludes such mixtures nor rules out isolated legal
words below $a_*$, even at fixed positive integer sources.

[jr]: https://arxiv.org/abs/1908.00271v2
[weaver]: https://rstation.ai/problems/collatz/papers/127/v1
