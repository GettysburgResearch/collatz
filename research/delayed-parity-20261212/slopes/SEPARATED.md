# Recovering several separated pieces from one sum

**PROPOSED written theorem** using the classical S-adic Subspace
Theorem. We extend the individual-piece calculation of
[PR 236, TRANSFERS §1](https://github.com/GettysburgResearch/collatz/blob/aadf648f894c52cb00cfc11c571a2c4428c708a7/research/dec12_integral_orbits/independent/TRANSFERS.md)
to an arbitrary fixed number of pieces at once. This gives the
freedom to join the first and last parts against the middle
in [FOLD](FOLD.md). The only form of the Subspace Theorem needed
is the **classical** final paragraph of
[Exact charge for sums](../cycles/TANGENT.md#exact-charge-for-sums).
No effective Vojta or abc statement is used.

All logs are binary. Use the shortcut $T(x)=(3^b x+b)/2$,
$b=x\bmod 2$, and let $q_j$ be its number of odd departures
in j steps. For a word W of length n and grade k (number
of ones), let
$$
 D_W=\sum_{0\le i<n} b_i 2^i 3^{k-q_{i+1}(W)} .
$$
Then $2^n T^n x=3^k x+D_W$ on that word. Words of fixed
length and grade have distinct $D_W$ modulo $2^n$, since
the residue specifies x modulo $2^n$, hence its word.

## 1. The assertion

Partition L consecutive parity bits into a bounded number
of successive words, of fixed lengths and grades, with total
grade q. A piece W starting at date s with cumulative grade r
**through its end** has the contributions
$$
 V_W=[-3^{-r} D_W]_{2^{L-s}},\qquad
 A_W=3^{q-r}(3^r V_W+D_W)/2^{L-s},
$$
using the least nonnegative residue. The identities of
TRANSFERS (2)–(3) are
$$
 x=\sum_W2^s V_W+2^L k,\qquad
 T^L x=\sum_W A_W+3^q k.                                      \tag{1}
$$
Here the integer k has only boundedly many choices for x
in a given interval of length $2^L$, independently of the
translation. Indeed the full numerator is
$\sum_W2^s3^{q-r}D_W$, and each binary contribution
$2^s V_W$ is in $[0,2^L)$.

Take **any group** G of the pieces and $m=O(L)$ a nonnegative
integer. For each piece in G suppose the allowed words have
$$
       0\le D_W\le 2^{d_W+o(L)},\qquad
        d_W\ge0,\quad \sum_{U\in G:\ s_U\le s}d_U\le r\log 3+\epsilon L,\quad \epsilon\ge0.
$$
The multiplicity of a residue of
$\sum_{W\in G}A_W\bmod 2^m$ on tuples of these allowed
words is at most
$$
         2^{(\sum_{W\in G}d_W-m)_+ + |G|\epsilon L+o(L)}.         \tag{2}
$$
For this estimate the lengths, grades and starting dates
may vary with L. The constants are ineffective. There is
no need to include the words between members of G.

## 2. Proof

Write $B_W$ for a difference of two allowed values of $D_W$
at that position. Given a fixed $\delta>0$, put
$d'_W=(d_W-(\epsilon+\delta)L)_+$. Choose real numbers
$e_W\in[0,d'_W]$ with
$$
        \sum e_W=\min\left(\sum d'_W,(m-\delta L)_+\right).
$$
Partition the integers in each allowed range into bins of
length $2^{e_W}$, using singleton bins when $e_W=0$.
The product of bin counts has log at most
$$
       \left(\sum d_W-m\right)_+ + |G|\epsilon L
                           + (|G|+1)\delta L+o(L).
$$
If $m\le\delta L$ this already suffices. Otherwise compare
two tuples inside one product bin giving the same sum residue.
Put
$$
             v=\sum_{W\in G} 2^s\Delta V_W,\qquad
             z_W=2^s3^{-r}B_W.
$$
After multiplying the difference of the sums by $2^L3^{-q}$,
we obtain
$$
          v+\sum z_W\equiv0\bmod 2^{L+m},\qquad |v|\ll 2^L.      \tag{3}
$$
For each changed word $B_W\ne0$ and $v_2(B_W)<|W|$ by the
fixed-grade observation. Thus no nonempty sum of the nonzero
$z_W$ vanishes. Their 2-orders are in disjoint date intervals.

For a bounded number of nonzero S-integers $a_i$,
$S=\{\infty,2,3\}$, of logarithmic height $O(L)$, with no
nonempty zero subsum, the classical input linked above gives,
at $p=2$ or $3$,
$$
   \left|\sum a_i\right|_p
       \ \ge\ 2^{-o(L)}\max_i |a_i|_p
               \left(\prod_i R(a_i)\right)^{-1},\qquad
        R(a)=\prod_{\ell\text{ prime},\ \ell>3}\ell^{v_\ell(a)}. \tag{4}
$$
For completeness, away from finitely many proper rational
subspaces replace a largest coordinate by the sum at p only,
using coordinate forms at the other places, and apply the
S-adic Subspace Theorem after clearing denominators by a common
S-unit. The product formula gives (4) there. On an exceptional
subspace, keep the sum form F and start with its span.
Repeatedly take a minimal nonempty block of unused coordinate
forms whose span meets the current span nontrivially. Such a
block exists because the sum of unused coordinates is in the
current span and is nonzero on the points under consideration.
The block is independent and any nonzero intersection form
uses the whole block. Apply the preceding estimate to that
fixed combination on the block (constant factors are harmless),
then adjoin the block to the span. Its largest p-norm is
bounded by the preceding maximum including F, times the product
of the new outside factors and $2^{o(L)}$. Multiplication over
the disjoint blocks yields (4). Further exceptions pull back to
proper subspaces since the block forms are independent, so
dimension induction applies. This argument permits any fixed
positive loss in the exponent divided by L, hence the indicated
sublinear losses.

First apply (4) at 3 to **any** nonempty subset of the
changed pieces, with last member $W_*$ of cumulative grade
$r_*$. Since $e_{W_*}>0$, the hypothesis on partial sums gives
$\sum e_W\le r_*\log 3-\delta L$ over that subset. Thus
$$
   \left|\sum z_W\right|_3
     \ge 2^{-o(L)}
        \frac{3^{r_*}|B_{W_*}|_3}{\prod R(B_W)}
     \ge 2^{-o(L)}\frac{3^{r_*}}{\prod |B_W|}
     \ge 2^{\delta L-o(L)}.
$$
In the second inequality the outside part of the last
integer is at most $|B_{W_*}|\,|B_{W_*}|_3$.
Consequently no such sum can cancel an integer v.

Suppose some piece changed. Apply (4) at 2 to (3), deleting
zero terms. If $v\ne0$, use its term for the maximum lower
bound and cancel $|v|_2$ against $R(v)\le |v|\,|v|_2$.
If $v=0$, use any changed piece, cancel $|B_W|_2$ in the
same way, and use $s\le L$. Either way
$$
          \left|v+\sum z_W\right|_2
               \ge 2^{-L-\sum e_W-o(L)}
               \ge 2^{-L-m+\delta L-o(L)}.
$$
This contradicts (3). Hence each product bin is injective
on the specified residue fibre for large L. Letting $\delta$
decrease to zero proves (2).

The partial sums hypothesis is needed in this argument to
exclude a zero subsum containing v. The total binary budget
alone would not justify (4) at that step.
