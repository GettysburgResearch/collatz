# Uniform control of the trit likelihood ratio on multiplier survivors

**PROPOSED written theorem.** We use outer-first inverse words and
the stationary cylinder densities \(\rho_n\) of
[TERNARY_TRACE.md](TERNARY_TRACE.md). The ballot input is
[BALLOT.md, (1)–(3)](../path/BALLOT.md). In particular the
conditioning below is a condition on the **multipliers**. The
result concerns the actual distribution of complete-period
survivors, without claiming that one fixed positive integer lives
on every level.

## 1. A monotone ratio and two laws

Put \(a=\log 2,\ b=\log3,\ p_*=a/b\). Write
\[
    F_g(x)=(3x+1)2^{-g},\qquad A_g=3\cdot2^{-g}\quad(g\ge1).
\]
Here the subscript is a gap rather than a bit. Take any sequence
of gaps \(g_1,\ldots,g_n\) in **forward** order and let
\[
   L_i=g_1+\cdots+g_i,\qquad S_i=bi-aL_i,\qquad
   y_i=F_{g_i}\circ\cdots\circ F_{g_1}(y_0).
\]
The initial trit \(y_0\) is arbitrary. The ratio
\[
             R_i=e^{-S_i}\rho_i(y_i),\qquad R_0=1                 \tag{1}
\]
is independent of \(y_0\), since \(y_i\bmod3^i\) depends only
on the word. It is nondecreasing, since the term with outer
letter \(g_i\) in \(\rho_i(y_i)\) is
\(A_{g_i}\rho_{i-1}(y_{i-1})\).

We prove both assertions below.

* If the gaps are independent geometric variables with success
  probability \(p>p_*\), there is a \(\zeta>0\), depending on p,
  such that \(\mathbb E[(\sup_i R_i)^\zeta]<\infty\).
* Take a fair binary word of length T conditioned to have strictly
  positive \(bQ_l-al\) through all \(1\le l\le T\), with \(Q_l\)
  the number of ones in the first l bits. Write \(P_T\) for this
  law. The word starts in 1. Encode it in forward gaps, appending
  an **artificial** 1 at index T as the endpoint, so
  \(n=Q_T,\ L_n=T\). For some absolute \(\zeta>0\),
  \[
                    \sup_{T\ge1}\mathbb E_{P_T}
                                 [\rho_n(y_n)^\zeta]<\infty .      \tag{2}
  \]
  In particular \(R_n\le\rho_n(y_n)\) has the same uniform
  bound. Under the infinite limiting law \(P_\uparrow\) of
  the ballot note, on the genuine successive gaps,
  \(\mathbb E_{P_\uparrow}[(\sup_i R_i)^\zeta]<\infty\).

Consequently the set of odd 2-adic inputs with infinitely many
ones and bounded (1) has Hausdorff dimension exactly
\(h(p_*)\), where h is binary entropy in bits. On a positive
ordinary odd orbit boundedness of (1) is **equivalent to escape**.
The critical conditioned law gives full probability to a condition
which is still unproved at even one ordinary positive point.

## 2. Finite geometry

For a gap word w in outer-first order, let d be its number of
letters, t its total, and write
\[
              F_w(x)=\beta_w+A_w x=A_w(x+V_w),\qquad
                    A_w=3^d2^{-t}.
\]
The trit cylinder has depth d. At fixed d and t, words in the
same cylinder have distinct \(V_w\) separated by at least one,
by [TRIT_SPECTRUM.md, §1](TRIT_SPECTRUM.md). For fixed n, the
observed reverse d-block is \(w=(g_n,\ldots,g_{n-d+1})\).
All alternatives v considered at this d satisfy
\(F_v\mathbb Z_3=F_w\mathbb Z_3\). The basic estimates are
\[
    A_w=e^{S_n-S_{n-d}},\qquad
    V_w=\frac13\sum_{i=n-d}^{n-1} e^{S_{n-d}-S_i},\qquad
    A_v=2^h A_w,\quad h=t_w-t_v.                                  \tag{3}
\]
Indeed a physical gap contributes \(1/3\) times the reciprocal
product of the preceding multipliers to V. Under independent
geometric-p sampling, the probabilities of w and v have ratio
\((1-p)^h\). In particular, when \(h\ge0\) and
\(V_w\le B2^h\) with \(B\ge1\), the sum of the probabilities
of all possible w for any one v and that h is bounded by
\[
                      2B[2(1-p)]^h \Pr_p(v).                      \tag{4}
\]
This uses the spacing only and remains valid when one drops any
other constraints on w. In binary sampling, each such word covers
its t bits up to but excluding the endpoint 1 and has exactly
the same probability \(p^d(1-p)^{t-d}\).

Here is a deterministic summation rule eliminating polynomial
losses in the length n. Suppose every legal prefix v of gap
length \(0\le d\le n\) at a trit y satisfies
\[
 A_v\le M(1+\min(d,n-d))^{-J}                                      \tag{5}
\]
for \(M\ge1\) and a sufficiently large absolute J. Then
\[
                              \rho_n(y)\ll M.                      \tag{6}
\]
The same holds with \(n-d\) in place of the minimum. In fact
the prefix bound gives \(\beta_v\ll M\) for every prefix,
since \(\beta_v\) is a third of the sum of the successive
gap-prefix multipliers. Use \(\rho_n\ll\sum_{d\le n}G_d\)
from (2) of the trace note. In a fixed nonempty last-minimum
cell of d gaps and total t, choose a large ordinary positive
representative Y of y. The inverse sources
\(x=(Y-\beta_v)/A_v\) lie in an interval of length \(O(M/A_v)\),
are distinct, and have physical scores \(22l-35Q_l\le0\) through
time t. Since \(M/A_v\ge1\), the first
\[
                 m=\min(t,\lfloor\log_2(M/A_v)\rfloor)
\]
bits give a count \(O((M/A_v)e^{-c m})\) by the binary
dictionary and the binomial upper tail. Multiplying by \(A_v\)
bounds the weight at fixed t by
\(O(M(e^{-c t}+(A_v/M)^\delta))\) with \(\delta>0\).
At fixed d each increment of t halves the multiplier. Thus the
sum over t is at most
\(C M(e^{-c d}+(1+\min(d,n-d))^{-J\delta})\).
Take J with \(J\delta>2\), also \(J>2\), and sum over d, including
the empty input separately. This proves (6).

In particular (6) remains true even when both ends of the word
have multipliers of constant order and only the interior gains
decay with distance from the ends.

## 3. Independent positive drift

Fix p strictly between \(p_*\) and 1, and write
\(\kappa=-\log(2(1-p))/a>0\). Choose K large compared to J so
\(\kappa(K-J)>2J+20\). For \(D\ge1\), except on an event of
probability \(O(e^{-cD})\),
\[
                    S_i\ge K\log(1+i)-D\quad(i\ge0).               \tag{7}
\]
Indeed the steps have positive mean and an exponential moment
on each side of zero in a neighborhood. For small fixed
\(\epsilon>0\), \(m=\mathbb E e^{-\epsilon S_1}<1\).
The union bound costs at most
\(e^{-\epsilon D}\sum_i m^i(1+i)^{K\epsilon}\).

For any fixed n put \(M=e^{4D+S_n}\) and test (5) with \(n-d\)
instead of the minimum. The empty prefix passes by (7). If
v violates the bound at \(1\le d\le n\), write \(k=n-d\).
On (7) its h in (3) satisfies
\[
       ah>4D+S_k-J\log(1+k)\ge3D+(K-J)\log(1+k).
\]
Also (3) and (7) give
\[
        V_w\ll e^D e^{S_k}
           = e^D e^{S_n} 2^h/A_v
           \ll 2^h(1+k)^J .
\]
For each d and h use (4) on the observed suffix, dropping
the constraints on the other gaps. Sum first over all v of
length d, of total probability one. Summing over h above the
displayed threshold and then over k gives \(O(e^{-c'D})\).
Outside these exceptional events (6) yields \(R_n\ll e^{4D}\),
uniformly in n. The resulting power tail and monotonicity in n
give the first assertion. At \(p=1\) the conclusion also follows
from the bound \(\rho_n(-1)\ll(3/2)^n\) in
[POSITIVE_LIFT.md, §2](POSITIVE_LIFT.md).

## 4. The critical finite bridge

For this section \(p=p_*\), with the same choices of
\(\kappa,J,K\). Use the raw log score \(s_l=bQ_l-al\).
Set \(k_l=\min(l,T-l)\). We first record
\[
     0<s_T\le D,\qquad
     s_l\ge K\log(1+k_l)-D\quad(0\le l\le T)                      \tag{8}
\]
except with \(P_T\)-probability \(O(e^{-cD})\).

Here and below we scale the centered score of the ballot note
by b. It gives the killed transition bound
\(C(1+u)(1+v)(1+l)^{-3/2}\) between nonnegative endpoints u,v.
Relative to the Bernoulli-p word probability, the normalized
weight of \(P_T\) is
\(1_{\rm survival} e^{-\xi s_T}/Z_T\) for
\(\xi=\log(p/(1-p))/b>0,\ Z_T\asymp(1+T)^{-3/2}\).
The terminal upper tail is exponentially small by the killed
bound. Applying it on both sides of a date l and summing the
terminal heights with the exponential weight gives
\[
        P_T\{s_l=u\}\ll(1+u)^2(1+k_l)^{-3/2}
\]
at the allowed values u. The lower envelope in (8) can fail
only for \(1+k_l>e^{D/K}\). Sum this last bound up to
\(u\le K\log(1+k_l)\), then sum in l. The factor
\((1+k_l)^{-3/2}\) absorbs the log powers and gives the
claimed exponential bound in D.

Put \(M=e^{4D}\). For a reverse d-block as in §2, its observed
forward start occurs at raw index \(i=L_{n-d}\) with
\(t_w=T-i\). We prove, simultaneously for all d and all legal v,
\[
                        A_v\le M(1+k_i)^{-J}                       \tag{9}
\]
except with probability \(O(e^{-c'D})\). This implies (5)
since \(i\ge n-d\) and \(T-i\ge d\).

Assume (8) and take a violation at the smallest possible d.
Let \(k=k_i\). Since \(S_{n-d}=s_i\) and \(S_n=s_T\), (3)
gives
\[
       ah>2D+(K-J)\log(1+k),\qquad
                       V_w\ll 2^h(1+k)^J.                         \tag{10}
\]
For the second inequality use \(\sum_l e^{-s_l}\ll e^D\)
from (8), and \(e^{s_i}=e^{s_T}2^h/A_v\). The factor from
the sum is bounded independently of T because each possible k
occurs at most twice. For each possible i and h, (4) therefore
costs at most \(C(1+k)^J[2(1-p)]^h\) times the independent
total probability of the candidate alternative words v, before
the conditioning.

The conversion from independent to conditional probabilities
requires care near the beginning of the observed word.

* For \(i>T/2\), any fixed suffix w of length \(T-i\) has
  \(P_T\)-probability at most \(C(1+T-i)\Pr_p(w)\).
  In fact use the killed bound up to i, and then sum over
  possible starting heights u of the suffix. The terminal
  height must be \(v=u+\log A_w>0\). We have
  \(1+u\le C(1+T-i)(1+v)\), and the terminal exponential
  weight is summable. Division by \(Z_T\) costs a bounded
  factor after the bound up to i. In this case \(k=T-i\).
  The total independent probability of candidate v words is
  at most one, since their bit length \(T-i-h\) is fixed.
* For \(i\le T/2\), the crude conditioning cost is
  \(C(1+T)^{3/2}\). But **the alternative itself satisfies
  a ballot constraint**. For every proper outer prefix its
  multiplier is at most M by the first-violation choice.
  This includes prefixes ending in zeros between ones, which
  only decrease the multiplier. Its full gain is at most
  \(3M/2\) since the last gap multiplies by at most \(3/2\).
  Consequently every forward partial log gain of v is at
  least \(-J\log(1+k)\), by subtracting the complementary
  reverse prefix log gain from the total. Its final log gain
  lies between \(4D-J\log(1+k)\) and
  \(4D+\log(3/2)\). The killed estimate starting at height
  \(1+J\log(1+k)\) bounds the total Bernoulli-p probability
  of all these alternatives of length \(t'=T-i-h\) by
  \[
           C(1+D+\log(1+k))^3(1+t')^{-3/2}.
  \]
  No conditioning is put on the observed prefix beyond the
  crude cost. Since \(T\le2(t'+h)\), the remaining ratio of
  powers is at most \(C(1+h)^{3/2}\).

In both cases d need not be summed separately. At fixed i and h
the alternative bit word specifies d, and the multiplicity bound
in (4) counts all matching observed words of the required
length. Summing the two cases costs at most a constant times
\[
 \sum_{k\ge0}(1+k)^{J+1}(1+D+\log(1+k))^3
    \sum_{\substack{h\ge0\\ah>2D+(K-J)\log(1+k)}}
                (1+h)^2 e^{-\kappa ah}
                  \ll e^{-c'D}.
\]
Here the choice of K allows even half the exponential rate to be
used for summability. This proves (9). Applying (6) gives (2)
for some \(\zeta>0\).

Finally, for each fixed number m of initial gaps, the surviving
word length before the next 1 is bounded in terms of m alone:
positivity requires \(L_m<bm/a\) when that gap finishes, and
a longer terminal run without the next 1 is excluded for large
T by the same count. Thus \(R_m\) uses only a fixed finite
prefix on these laws. Passage to the limiting cylinder law and
monotonicity for \(m\to\infty\) give the stated bound under
\(P_\uparrow\).

## 5. Dimension and the integer test

For the upper bound use the uniform trit floor
\(\rho_n\ge c\) on units. The observed trit \(y_n\)
is always a unit for \(n\ge1\). Thus bounded R gives
\(S_n\ge-C\), and the raw log score between odd sites also
stays above \(-C\), since it first rises at the 1 and then
decreases at each zero. The binary prefix counts at depth t
are bounded by \(2^{t h(p_*)+o(t)}\) for each fixed C using
the binomial estimate, and the parity coding preserves cylinder
diameters. Take a countable union over integer C.
The lower bound follows already by using independent bits of
any parameter \(p>p_*\), conditioned to start in 1. They give
independent geometric-p gaps. The strong law makes the negative
logarithm in base two of a sampled prefix mass equal to
\(t h(p)+o(t)\), giving the usual cylinder lower bound on the
dimension of any full-measure set. Let \(p\downarrow p_*\).
The critical law also has this lower dimension at the endpoint
by (1) of the ballot note and the binomial upper tail.

For an ordinary positive odd x, use \(y_i=S^i x\) for the
successive odd Collatz sites, now regarding S as the odd
map. On escape the sites are nonperiodic and
\(\rho_i(y_i)\ll y_i\) by (13) and (2) of the trace note.
The multiplier \(e^{S_i}\) in (1) is
\[
          \frac{y_i}{x}\prod_{l<i}\frac{3y_l}{3y_l+1}
                    \gg y_i/x
\]
by simple-path packing. Hence \(\sup_i R_i\ll x\). On a
bounded trajectory the product tends to zero, the \(y_i\)
stay bounded, and the trit floor makes \(R_i\to\infty\).
This is the asserted equivalence, with no assumption on the
number of positive cycles.

## 6. Checks and consequence

[BridgeTrace.lean](BridgeTrace.lean) proves the cylinder count and
weighted comparison (4) with a strict cutoff, and the finite
first-violation ballot implication for arbitrary additive bit
scores with nonpositive zero increment. The counting and ballot
arguments are over arbitrary linearly ordered fields. Build the
local dependency [TritTrace.lean](TritTrace.lean) first with
\(\texttt{lean -o TritTrace.olean TritTrace.lean}\), with this
directory in the Lean import path.
[check_bridge_trace.py](check_bridge_trace.py) tests the exact
trit recursions including the infinite geometric tail, and the
alternative-word comparisons on finite bridges with rational
parameters. The asymptotic and probabilistic parts are written
proofs.

[POSITIVE_LIFT.md](POSITIVE_LIFT.md) identifies bounded ratio with
an independent geometric condition. It is exactly what permits
an escaping positive-height component with the given itinerary,
all legal inverse branches and a positive finite counting density
when the real and trit coordinates are allowed to be separate.
