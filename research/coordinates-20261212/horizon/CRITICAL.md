# An additional square-root cost at zero real drift

**PROPOSED theorem and written proof.** Take either Collatz
law of [ALL](ALL.md) at \(p=\log_3 2\). For characters of
order \(d^n\),
\[
 \boxed{\displaystyle
               \max_{\ell(\xi)=n}|\widehat\mu(\xi)|
                                      \le n^{-1+o(1)}.}          \tag{1}
\]
The exponent in the uniform [CLOCK](CLOCK.md) upper bound
was \(-1/2\). The new estimate uses [REVERSE](REVERSE.md)
to control the depth attained by a jump of the frequency
lift. No lower bound at this bias is asserted here.

## 1. A fresh-clock estimate

First take n **pairs** in the notation of ALL. Put \(b=b_*\),
\(Q=d^2\). Fix any integer \(\kappa\) not divisible by Q.
Use iid pair clocks of mean \(\mu\) and the lifts
\[
 T_i=\sum_{j<i}t_j,\qquad
 x_i=Q^{-i}\operatorname{center}_{Q^i}(\kappa b^{T_i}),
            \qquad Qx_{i+1}=b^{t_i}x_i+a_i .
\]
They give \(x_0=0,\ x_i\ne0\) for \(i>0\), and date zero
is always a jump. Define
\[
       Z_i=t_i\log b-\log Q,\qquad D_i=1+\log(1/|x_i|)\ (i>0).
\]
The variables \(Z_i\) are centered at the specified bias
and have positive variance. We prove for every fixed A
\[
   \Pr_{\mathrm{iid}}\big(\#\{i<n:a_i\ne0\}\le A\log n\big)
                                    \le n^{-1/2+o(1)}           \tag{2}
\]
uniformly in \(\kappa\). Here \(\kappa\) is fixed before
the clocks. We will condition on the total later.

We use three elementary estimates.

* The largest atom of a sum of l clocks is \(O(l^{-1/2})\)
  by ALL §4.
* Regularity (1) of REVERSE holds except with probability
  \(O_B(n^{-B})\) for every fixed B. Indeed the centered
  clock sum over l dates has two-sided tail at u at most
  \(2\exp(-c\min(u^2/l,u))\) by the exponential moment
  argument of BRIDGE §1. Sum over all intervals.
* If \(S_j=\sum_{i<j}Z_i\), then for \(a\ge0\)
  \[
       \Pr\left(\max_{j\le l}S_j\le a\right)
                     \ll (1+a)/\sqrt l,                        \tag{3}
  \]
  also with sign reversed.

For (3) assume \(a\le\sqrt l\), and stop on exiting
\([-\sqrt l,a]\) or at l. For either sign the overshoot
at an exit has bounded first and second moments uniformly
conditional on the previous state and the direction of
exit. For the bounded clock law this is immediate. The
unbounded clock has probability
\((t-1)p^2(1-p)^{t-2}\) at \(t\ge2\), so the conditional tail
above any threshold decays uniformly exponentially in the
additional distance, by summing a geometric series times a
linear function. Write \(\tau\) for the stopped time.
Then \(\mathbb E S_\tau=0\), \(\mathbb E(S_\tau)_+\le a+C\),
and hence \(\mathbb E|S_\tau|\le 2(a+C)\). The lower exit
has probability at most \((a+C)/\sqrt l\). Also
\(\mathbb E S_\tau^2\ll\sqrt l(1+a)\), by
\(|S_\tau|\le\sqrt l\) off exits and the overshoot bounds
on exits. The stopped second-moment identity gives
\(\operatorname{Var}(Z_0)\mathbb E\tau=\mathbb E S_\tau^2\),
so \(\Pr(\tau=l)\ll(1+a)/\sqrt l\). This proves (3).

## 2. Cost of a jump to depth D after a zero interval

Condition on a history at date s immediately after a jump,
so \(x_s\ne0\) and the lift discrepancy \(\Delta_s\) of ALL
§3 is known. Use fresh clocks from s and number dates locally
from zero in this section. Put \(d_0=D_s\). Let
\(K=\lceil A\log n\rceil\) with \(A>0\) fixed. Fix
\(\epsilon>0\) and a target \(D\ge n^\epsilon\). Use
\(\rho=\lfloor c_0D\rfloor\) as in REVERSE, and put
\(u=\lfloor\rho/(2K)\rfloor\).

Consider a possible terminal time j in the remaining segment.
Require all of the following.

1. The clocks through j are regular, with at most K jumps.
2. The date \(j-1\) is a jump and \(|x_{s+j}|\le e^{-D}\).
3. The first jump of the segment occurs at local date h,
   where \(h\ge u,\ j-h\le\rho\).

The conditional probability of any such j is bounded by
\[
        n^{o(1)}\min\left(D^{-1/2},\,d_0/D\right) .              \tag{4}
\]
The error is uniform in the history, D and s for fixed
\(\epsilon,A\). If \(u>n\) the event is empty.

To count possible dates, use dyadic ranges
\(G\le j<2G\) with \(G\ge u/2\). When \(G\le\rho\) all
candidates in this range satisfy REVERSE §2 with \(t=0\),
\(H=G\). When \(G>\rho\), split the range into blocks
\([v,v+\rho)\) beginning at v at least G. All candidates
in one block have a common zero prefix length
\(t=v-\rho\), since \(h\ge j-\rho\), and
\(j-t\in[\rho,2\rho)\). Use REVERSE §2 with \(H=\rho\).
In each block there are at most \(n^{o(1)}\) possible j and
\(O((\log n)^2)\) possible sums of the j clocks. These are
lists over **all** candidate words for the given initial
phase, before inspecting the fresh clocks.

For each listed j and total we can charge two independent
segments. There are no jumps in the first
\(l=\lfloor\min(u,G)/4\rfloor\) dates, or in the first
\(\lfloor G/4\rfloor\) if \(G\ge2\rho\). Up to this l the
walk must satisfy
\(S_i\le\log(1/(2|x_s|))\) because
\(x_{s+i}=x_s\exp(S_i)\). In all cases
\(l\gg G/(K+1)\). A middle segment of length at least
\(G/4\), disjoint from this initial segment and the final
\(\lfloor G/4\rfloor\) dates, must have a prescribed total
after the other clocks are fixed. Thus by (3) and the atom
bound the cost for one j and total is
\[
              n^{o(1)}G^{-1/2}\min(1,d_0/\sqrt G).             \tag{5}
\]
When \(G<2\rho\) this proves (4) after summing, since
\(G\gg D/(K+1)\) and there are a bounded number of blocks
per range.

For larger G distinguish the first jump types of ALL §3.

* If forced, h is determined before the fresh clocks, being
  the exact Q-divisibility length of \(\Delta_s\). The allowed
  j belong to \([h+1,h+\rho]\), meeting only a bounded number
  of blocks per range. Apply (5).
* At a side exit,
  \(|x_s|\exp(S_{h+1})\ge1/2\), while
  \(|x_s|\exp(S_i)\le1/2\) for \(i\le h\). Here \(S_i\)
  denotes the free walk through local time i, even beyond
  the first jump. By regularity, every fluctuation over at
  most \(\rho\) dates has size at most
  \(C(\log n)^2\sqrt\rho\). Hence
  \[
      S_j-S_i\ge -C'(\log n)^2\sqrt\rho\qquad(0\le i\le j).
  \]
  For \(i\le h\) compare to \(S_{h+1}\), and for larger i
  use the fluctuation bound directly. This requires the
  last \(\lfloor G/4\rfloor\) increments in reverse to have
  all their partial sums above the same negative threshold.
  By (3) it gives an **additional** factor
  \(O((\log n)^2\sqrt{\rho/G})\) in (5), since the initial
  and final tests use disjoint increments, with the atom
  test in the middle.

There are \(O(G/\rho)\) blocks in this last case. Multiplying
(5) by that count and the extra factor gives at most
\[
              n^{o(1)}\rho^{-1/2}\min(1,d_0/\sqrt G).
\]
Summing logarithmically many ranges proves (4).

## 3. Recursing on depth

Let V be the largest \(D_i\) immediately after any of the
first K jumps through time n. In particular
\(V\le1+n\log Q\) since the phases are nonzero multiples
of \(Q^{-i}\). We claim
\[
                            \mathbb E V\le n^{o(1)}.            \tag{6}
\]

Suppose a jump through this cutoff reaches \(|x_j|\le e^{-D}\)
with \(D\ge n^\epsilon\), and assume regularity. Then
\(j\ge D/\log Q>\rho\). Among the zero runs immediately
preceding this jump and earlier jumps back to date zero,
some run has length at least \(u=\lfloor\rho/(2K)\rfloor\).
Otherwise \(j\le K(u+1)<\rho\). Choose the **latest** such
run. Its start s is immediately after a preceding jump since
date zero is forced. From its end, including the next jump
date, to j there are at most \(K(u+1)\le\rho\) dates.
Thus (4) applies at this s.

Use a union bound at the successive stopping times immediately
after each of the first K jumps. At each such start the fresh
clocks are independent of its history. The probability of
failure of regularity can be charged once in the original
process. With \(D\) replaced by \(D/2\) to allow the additive
one in depth, this proves uniformly for \(D\ge n^\epsilon\)
\[
   \Pr(V\ge D)
        \le O(n^{-10})+\frac{n^{o(1)}}D
                          \mathbb E\min(V,\sqrt D).            \tag{7}
\]
For the replacement one may use \(\epsilon/2\) in §2.
The factor K from summing over starts is \(n^{o(1)}\).
Importantly, the random variable inside the expectation on
the right can be taken to be V since at each selected start
its observed depth is at most V.

Let \(M(R)=\mathbb E\min(V,R)\). Integration of (7) gives,
for \(R\le1+n\log Q\),
\[
             M(R)\le n^\epsilon+o(1)+n^{o(1)} M(\sqrt R).
\]
Iterate a fixed number of times depending only on \(\epsilon\)
until the argument is at most \(n^\epsilon\). We obtain
\(\mathbb E V\le n^{\epsilon+o(1)}\) for every fixed
\(\epsilon>0\), proving (6).

On the event of at most K jumps some zero interval immediately
following one of these jumps has length at least
\((n-K)/K\), since date zero is forced. At each possible
start s the probability of that many zero steps is at most
\(O(D_s\sqrt{K/n})\) by (3). Summing over these stopping
times and using (6) proves (2).

## 4. Restoring the clock total

Use BRIDGE §§1–2 and the variational formula in ALL §2 at
a single numerator k. It suffices to consider joint laws
with \(D_*+L\le2\log n\), where \(D_*\) is expected clock
divergence from the product law conditional on k, and L is
the mean negative log mask. The same proof works for k
random as long as this inequality holds. By CLOCK (6) and
BRIDGE (3),
\[
         W+B+L=O(\log n),\qquad H(T\mid k)=o(\log n),
\]
using CLOCK (1) with arbitrarily small fixed coefficient.
In particular \(|T-n\mu|\le\sqrt n\log n\) except on a
set of probability \(o(1)\), by the definition of W, and
there are at most \(A\log n\) jumps except with probability
\(O(1/A)\).

For each such total T and fixed k, take a prefix of
\(m=\lfloor n/(\log n)^6\rfloor\) clocks. Under the reference
bridge the probability of at most \(A\log n\) jumps there
is at most \(n^{-1/2+o(1)}\), uniformly for fixed A.
Indeed the lift parameter \(\kappa=k b^{-T}\bmod Q^n\)
is now fixed. By BRIDGE §2 the prefix law is bounded by
a constant times the product with parameter matching
\(T/n\). That parameter differs from p by \(O(\log n/\sqrt n)\).
Except for a tail \(O(\exp(-c(\log n)^2))\), the prefix sum
differs from \(m\mu\) by at most \(2\sqrt m\log n\).
On this set the likelihood ratio to the original product
law is bounded, since its log is
\[
   O\big((\log n/\sqrt n)\sqrt m\log n
                            +m(\log n)^2/n\big).
\]
This follows by Taylor expansion of the two pair-clock
probabilities in BRIDGE §2, whose log derivatives are affine
in the clock and have mean zero at p. Apply (2) with m in
place of n, increasing A by a constant factor.

The divergence relative to the bridge is therefore
\[
             D_{\rm br}\ge(1-O(1/A)-o(1))
                                      (\tfrac12-o(1))\log n-O(1)
\]
by the binary entropy inequality, testing the event that
the total is in range and its prefix has at most the stated
number of jumps. The comparison law retains k and T.
Let A be arbitrarily large after taking the limit. Using
the exact chain identity of BRIDGE (2) and the maximal
total atom \(O(n^{-1/2})\),
\[
       D_*=D_{\rm br}+\mathbb E[-\log p_n(T)]-H(T\mid k)
                                  \ge (1-o(1))\log n .          \tag{8}
\]
The single-frequency variational formula proves (1), also
for the larger mask expectation. The factor of two between
pair count and character depth changes only constants.

The proof gives a further moment bound by combining (1)
with CLOCK (2) at any one fixed admissible exponent \(r_0\).
For fixed \(r\ge r_0\) it is
\[
       \sum_{\ell(\xi)=n}|\widehat\mu(\xi)|^r
                          \le n^{-r+(r_0+1)/2+o(1)}.
\]
This does not identify the sharp additive constant in the
moment exponent.
