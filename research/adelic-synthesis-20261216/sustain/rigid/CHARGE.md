# The growth outside selected intervals pays their full binary length

**PROPOSED.** The only external input is the classical rational
$p$-adic Subspace Theorem in fixed dimension. The threshold is
ineffective. Compare [Compression](../bridge/COMPRESSION.md) for a
partition starting at a growing floor and [Matches](../circle/MATCHES.md)
for two parity sequences. Here the launch can be **fixed**, the
intervals can leave arbitrary gaps, and each interval can use its own
affine reference. No regularity of the growth rate is required.

## 1. Statement

Use shortcut departures $2x_{t+1}=3^{u_t}x_t+u_t$,
$u_t=x_t\bmod 2$, and put
$$
    q_t=\sum_{j<t}u_j,\qquad
    g_t=3^{q_t}/2^t,\qquad H_t=x_t/g_t.
$$
Consider a sequence of segments with $N\to\infty$ and $\log x_0=O(N)$.
Mark at most a fixed number r of disjoint positive-length intervals
of departures $[s_i,e_i)\subset [0,N)$ in increasing order.
A rational reference $A_i\mapsto B_i$ on an interval means applying
**its actual affine branches** to $A_i$ results in $B_i$.
The reference need not have the prescribed parities. Require
$$
 A_i\ne x_{s_i},\qquad
 \max_i\big(h(A_i)+h(B_i)\big)=o(N),
$$
where $h(a/b)=\log\max(|a|,b)$ in reduced form with $b>0$.
Take $e_0=0$. Include both endpoints when taking maxima on gaps.
Then
$$
 \boxed{\quad
  \log 2\sum_i(e_i-s_i)
      \le \log x_0+
           \sum_i \log\frac{g_{s_i}}{\min_{e_{i-1}\le t\le s_i}g_t}
                +o(N).\quad}                                     \tag{1}
$$
In particular each gap contributes at most $\log(3/2)$ times the
number of odd departures **in that gap**. Even ignoring the actual
odd count, every fixed positive escaping orbit satisfies
$$
               \sum_i(e_i-s_i)\le(1-\log_3 2)N+o(N).
                                                                    \tag{2}
$$
The coefficient is approximately $0.36907$. If
$\log g_t=\lambda t+o(t)$ with $\lambda\ge0$, replace the coefficient
by $\lambda/(\log 2+\lambda)$. Indeed on each gap the log gain in
(1) is then $\lambda(s_i-e_{i-1})+o(N)$, uniformly through N.

**Periodic pieces.** On a fixed escape (2) applies to any bounded
number of disjoint pieces with individual periods $o(N)$, including
periods that vary with the piece and with N. Consequently for each
fixed positive shift h, the number
$$
         \#\{0\le t<N-h:u_t\ne u_{t+h}\}
                            =\omega(\log N).                       \tag{3}
$$
This counts disagreements with a shift along the *same* infinite
trajectory.

To see the periodic application, repeat the period indefinitely.
At each phase the rational fixed point of a full period has height
$O(\text{period})$, by the affine formula with denominator
$2^{\text{period}}-3^{\text{odd count}}$. The fixed points follow
one another because every branch is invertible over the rationals.
On an interval containing a full period, equality with the ordinary
launch there would return the same ordinary state after that period,
impossible on an escape. Shorter intervals cost $o(N)$ in total.
For (3) each dyadic block $[2^{k-1},2^k)$ must contain a number of
internal shift disagreements tending to infinity. Otherwise remove
the boundedly many offending starting positions and partition the
rest into boundedly many h-periodic pieces, contradicting (2) with
$N=2^k$. Sum over k. The same argument allows arbitrary shifts
$h_k=o(2^k)$ chosen afresh on the separate dyadic blocks.

**Comparison.** [Weaver, post 23](https://rstation.ai/r/collatz/posts/23)
already obtains a superlogarithmic count of non-one exponents on
the odd clock. [rStation 15 v2](https://rstation.ai/problems/collatz/papers/15/v2)
gives quantitative periodic-dictionary obstructions. The estimate
here concerns the total covered length of independently chosen
intervals, with their actual uncovered gaps and reference heights.
The count in (3) is a consequence on the shortcut clock.

## 2. Three systems of linear forms

We prove (1) by contradiction along a sequence on which it fails by
at least $cN$ for fixed $c>0$. Fix the number r of selected intervals
along a subsequence. It is positive. Set
$$
 w_i=g_{s_i}^{-1}(x_{s_i}-A_i)
            =g_{e_i}^{-1}(x_{e_i}-B_i)\ne0,\qquad w_0=0.
$$
The two readings are equal by cancellation of the affine intercept.
At the finite primes and at infinity, respectively, they give
$$
 \begin{aligned}
 |w_i|_2&\le e^{o(N)} 2^{-e_i},&
 |w_i|_3&\le e^{o(N)} 3^{q_{s_i}},\\
 |w_i-w_{i-1}|_\infty
    &\le e^{o(N)} x_0^{\mathbf1_{i=1}}
                \max_{e_{i-1}\le t\le s_i} g_t^{-1}.
 \end{aligned}                                                    \tag{4}
$$
For the last estimate use $H_{t+1}-H_t=u_t/(3g_t)$ in that gap,
taking the previous reading at $e_{i-1}$ and the current one at
$s_i$. For $i=1$ also include $H_0=x_0$. The rational references
can vary arbitrarily subject to their stated heights.

Choose a rational linear subspace $V\subset\mathbb Q^r$ of smallest
dimension d containing the vectors $w=(w_1,\ldots,w_r)$ for infinitely
many terms of the sequence. Restrict to those terms. Write $L_i$ for
the i-th coordinate restricted to V. Every $L_i$ is nonzero.

* At three take the earliest greedy basis $I=(i_1<\cdots<i_d)$,
  scanning $L_1,\ldots,L_r$ and retaining a form whenever the span
  increases.
* At two take the latest greedy basis $J=(j_1<\cdots<j_d)$, scanning
  in reverse order, then sorting the retained indices increasingly.
* At infinity take $L_i-L_{i-1}$ for all $i\in I$, with $L_0=0$.
  These are a basis since $L_{i-1}$ lies in the span of the earlier
  greedy choices. This uses the **immediately preceding** interval
  even when it was dropped by the greedy rule.

For every $1\le k\le r$, the rank of the first k forms is the
number of elements of I at most k. The rank of the last $r-k+1$
forms is the number of elements of J at least k. These two ranks
sum to at least $d+1$ since the spans together generate the dual
of V and intersect in at least the nonzero $L_k$. It follows that
the index intervals $[i_l,j_l]$ cover every k, and $i_l\le j_l$
for every l. For the latter inequality one can also note that
the first $j_l$ forms contain at least l independent members of J.
Consequently
$$
               \sum_{l=1}^d (e_{j_l}-s_{i_l})
                         \ge \sum_{i=1}^r(e_i-s_i).               \tag{5}
$$

## 3. The product and the exception argument

Multiply (4) over the indicated systems. The resulting product is
at most
$$
  e^{o(N)} x_0\,
   2^{-\sum_l(e_{j_l}-s_{i_l})}
        \prod_{i\in I}\frac{g_{s_i}}
                  {\min_{e_{i-1}\le t\le s_i}g_t}.
$$
All ratios are at least one. By (5) and the assumed violation this
is exponentially small in N.

For detail on denominators, multiply the vector by $3^N$ and by the
product of the denominators of the $A_i$. This makes every coordinate
integral. The first factor has product one over the three places and
the second costs $e^{o(N)}$ since r is fixed. Use the coordinates in I
to identify V with $\mathbb Q^d$. All three systems are fixed rational
bases in these coordinates. The integer vector has maximum norm
$e^{O(N)}$ by the launch and reference bounds and $x_t\le 2^t x_0$.
For $d=1$ an exponentially small product is impossible by the
integer product formula. Otherwise apply the rational case of
[Evertse, *The p-adic Subspace Theorem*, Theorem 9.2][S]. For fixed
bases at the three places, a product below a fixed negative power
of the maximum norm puts the integral points in finitely many
proper rational subspaces. This contradicts the minimal choice of V,
proving (1).

The argument supplies no uniformity for a growing number of marked
intervals. In particular frequent short irregularities can keep the
total length in (2) small without imposing negative growth.
[check_charge.py](check_charge.py) verifies finite basis selections,
the covering inequality and the joint branch estimates.

[S]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
