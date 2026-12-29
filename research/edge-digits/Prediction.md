# Predicting a physical bit column from the concurrent parity word

**Explore · PROPOSED.** This uses [Oscillation](Oscillation.md)
with a bounded or slowly growing ratio of odd heights.
The observation times inside one trial are **all shortcut
steps**, including the even departures. Its initial date
is sampled among the odd states on the single given trajectory.
The digit position is measured from the **units** bit.

## 1. A prediction bound

Write $T(x)=x/2$ for $x$ even, $T(x)=(3x+1)/2$ for $x$ odd.
Fix $0<a<B$. Let $x_i$, $0\le i<N$, be consecutive odd
states with
$$
             N^a\le M\le N^B,\qquad M\le x_i\le 2^H M .
$$
Use binary logs. Choose a physical bit index $\ell$ with
$$
          \ell/\log\log N\to\infty,\qquad
                       \ell\le \tfrac12\log M.
$$
For a sufficiently small fixed $c=c(a,B)>0$, take an integer
$t\to\infty$ with $t\le c\,\omega(\ell)$ and $H=o(t)$,
using $\omega$ from Oscillation. For example one may take
$t=\lfloor c\,\omega(\ell)\rfloor$ when the ratio is bounded.

Choose $i$ uniformly from $0\le i<N-t$. Read the two words
$$
 W=(T^j x_i\bmod2)_{0\le j<t},\qquad
 U=\left(\left\lfloor T^j x_i/2^\ell\right\rfloor\bmod2\right)_{0\le j<t}.
$$
Let $\theta=H_2(1/\log 3)=0.9499555\ldots$ with $H_2$ binary
entropy. For **any** function $g$ on binary words of length
$t$ with values in the same space, and fixed $0\le b<1/2$,
$$
        \Pr\big(d_{\rm Ham}(U,g(W))\le b t\big)
                \le 2^{-(1-\theta-H_2(b)-o(1))t}.              \tag{1}
$$
Here $d_{\rm Ham}$ counts differing positions. In particular
the right side tends to zero for $b=0.0055$, since
$H_2(0.0055)<0.0493$. The function itself may be chosen using
the entire trajectory. It receives only the current parity
word at test time.

Each particular column word occurs with probability at most
$2^{-(1-\theta-o(1))t}$. The conditional Shannon entropy
of $U$ given $W$ is at least $(1-\theta-o(1))t$ bits.
These conclusions do not assert fair or independent physical
bits. In particular the statement is compatible with exactly
the parity bias required by a hypothetical cycle.

## 2. Counting possible parity words

For $W=w$, write $q_j$ for the number of ones before date
$j$ and
$$
           N_j=\sum_{l<j}w_l\,2^l3^{q_j-q_{l+1}}.
$$
All the first $t+1$ shortcut states starting at $x_i$ are
between $M$ and $2^{H+1}M$. Indeed each even descent is
between the first step after an odd state and the next odd
state, and there are at least $t$ more odd dates available.
Therefore
$$
    q_t\log 3-t
      =\log(T^t x_i/x_i)
        -\sum_{j<t,\ w_j=1}\log(1+1/(3T^j x_i))
      = O(H+1+t/M)=o(t).
$$
The number of possible $w$ is at most $2^{(\theta+o(1))t}$
by the binomial bound and continuity of $H_2$.

## 3. Counting simultaneous observations

Fix a candidate initial height $h=\lfloor\log x_i\rfloor$ and
a candidate $w$. At all rows realizing both, use
$m_i=2^{\{\log x_i\}}$ and
$$
                    Y_i=\{2^{h-\ell-t}m_i\}.
$$
Unrolling the shortcut gives the exact identity
$$
 U_j=\left\lfloor
          3^{q_j}2^{t-j} Y_i + 2^{-\ell-j}N_j
                                    \right\rfloor\bmod 2.
$$
The discarded integer contributes an even multiple since $j<t$.
For uniform $Y\in[0,1)$ these $t$ tests are independent fair
bits. Indeed condition on $\{2^tY\}$. In the integer
$\lfloor2^tY\rfloor$, bit $j$ from the right enters the
$j$-th answer with odd coefficient, and lower bits and the
fixed fraction determine the carry. This is also the finite
affine permutation proved in [Bits.lean][bits] after taking the
integer part of the shifted fraction and carry in each test.

For this fixed $h$, consider $Y_i$ over **all** the initial
rows, with no restrictions on $h_i$ or $W$. Its interval
discrepancy is $O(2^{-\nu\omega(\ell)})$ for some $\nu>0$
uniformly in small enough $c$. Indeed use Oscillation with a
smaller fixed lower exponent, for example $a/2$, on frequencies
$s2^{h-\ell-t}$ for $1\le s\le 2^{\nu_0\omega(\ell)}$ with
small fixed $\nu_0>0$. They are at least $N^{a/4}$ and at
most $M2^{-\ell/2}$ since $H=o(t)$, $t\le c\ell$.
The Erdős–Turán bound as in [Bottom §2](Bottom.md) gives
the result. The missing $t$ final starts have negligible cost.

For each $u$ the set of $Y$ producing $u$ in the displayed
formula is a union of at most $2^{O(t)}$ intervals, by
counting the cuts in all the tests. Discrepancy makes its
probability over these unrestricted rows at most
$2^{-t}+O(2^{-2t})$ by choosing $c$ small enough.
The rows realizing $(h,w,u)$ are a subset, so this is
also an upper bound for their proportion. Summing over the
at most $H+2$ possible heights gives
$$
                    \Pr(W=w,U=u)\le2^{-t+o(t)} .                \tag{2}
$$
No conditional equidistribution on a fixed parity word was used.

Sum (2) over all possible $w$ and the at most $2^{tH_2(b)}$
words in the indicated ball around each prediction. This gives
(1). For the entropy assertion subtract the upper bound on
the entropy of $W$ from the lower bound $t-o(t)$ on joint
entropy supplied by (2).

## Scope

The affine permutation would fail as an independent-input
argument if $Y$ were taken to be uniform **conditional** on
the unknown word. The loss $\theta t$ is what allows the
unconditional estimate instead. The window $\ell$ is also far
enough above the units bit that the first $t$ parities do not
determine all of $U$ by the ordinary finite parity congruence.

[bits]: ../bulk-digits/Bits.lean
