# Repeatedly reducing the critical list

**PROPOSED written result.** Use [LISTS](LISTS.md) and
[BALLOT](BALLOT.md). Here the competitors must also stay below
a second line. We can reduce the possible list successively
using fresh portions of the reference tape.

Let $m\ge1$ be any fixed integer, $\epsilon=2^{-m-10}$,
$L\to\infty$, and $n=\lceil C L\rceil$ with
$$
              C\ge\sum_{i=0}^{m-1}8192(i+1).
$$
For X uniform on $\mathcal B_n$, except on a set of
probability $2^{-\Omega_C(L)}$ we have
$$
 \boxed{\ \#\{d\in\mathbb Z:\ |d|\le2^L,\quad
               |Q_j(X+d)-pj|\le\epsilon L\ (0\le j\le n)\}
                           \le2^{2^{-m} L}.\ }                     \tag{1}
$$
In particular the exponent decreases as
$\exp(-\Omega(\sqrt C))$ at these widths. With the same
probability X itself satisfies this upper bound on its grade
deviation. This gives a list decoder from the upper digits with
that rate for the actual sampled X, allowing exponentially
small error. Exact-barrier alternatives outside the upper line
are not counted.

## Proof

Work first in the iid experiment of LISTS §2. We may exclude
the event that $|Q_j(X)-pj|>\epsilon L$ somewhere, by the
bounded sum inequality. This exclusion is applied after the
probability estimates below, never as a condition on future bits.

Divide the first part of the tape into successive stages of
length $8192(i+1)L$, $0\le i<m$. Retain candidates that satisfy
the two-sided condition so far. At the start of stage i,
use $s=2^{-i}$. The list is already known, since each shift is
fixed and all prefix parities of X are known. When its size
is at most $3\cdot 2^{sL}$, apply the first martingale of
LISTS (2) restarted at that date, with threshold
$2^{(s+\epsilon)L}$ at the end. Conditionally on the past,
the probability of any violation is at most
$3\cdot2^{-\epsilon L}$. A shutdown if the list exceeds the
bound is allowed. The bound holds initially, and the next
argument verifies it for the next stage on the good event.

For every survivor, its relative grade K changes by at most
$4\epsilon L$ in absolute value over the stage. Therefore
at most
$$
                  (s+\epsilon+4a\epsilon)L/b\le21sL
$$
parities in this stage differ from X. On some block of
length $2L$ in the stage the fraction of differences is
at most $v=21s/(8192(i+1))$. Repeat the integer recovery
in LISTS §3. The output interval now has length at most
$2^{\gamma\epsilon L}(2^{L+1}+n2^{\gamma\epsilon L})<2^{2L}$.
The log of the new list size is at most
$$
       (2H(v)+\gamma\epsilon)L+O_C(\log L)<(s/2)L .
$$
Indeed $H(v)\le v\log_2(e/v)$ and
$\log_2(e/v)\le11+i+\log_2(i+1)\le11(i+1)$.
This proves the induction. Sum the exceptional probabilities
and transfer by LISTS (4).

The same argument allows $m=m(L)$ with $m=O(\log L)$ provided
$n=O((m+1)^2 L)$ meets the length requirement and
$4^{-m}L/((m+1)^2\log L)\to\infty$. The exception then
decays faster than any inverse power of L. The comparison
with $\epsilon L$ uses exponent $\gg\epsilon^2 L/(m+1)^2$,
all combinatorial factors outside the displayed exponential
are polynomial in n, and the transfer in LISTS costs a
polynomial in n. For instance one may take
$m=\lfloor .49\log_2 L\rfloor$.
