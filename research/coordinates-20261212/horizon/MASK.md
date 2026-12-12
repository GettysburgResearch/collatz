# The cost of hiding jumps from the mixed digit

**PROPOSED lemma for [ALL.md](ALL.md).** Use exactly its lift
notation, including \(K=D_*+H(T\mid k)\) and the history of
k, T and all earlier clocks. We prove its estimates (7) and
(5), namely
\[
 \mathbb E\sum_{i:a_i\ne0}(1+t_i)\ll B+K+1,\qquad
                       B+\log(n+1)\ll D_*+L.                    \tag{1}
\]
The second assertion is for large n. Constants may depend on
the fixed clock law. The proof works with unbounded geometric
gap pairs. Two different sizes of the total-count information
will matter. For the first logarithmically many positions it
is important to use \(D_*\), before revealing T. For counting
many jumps we can afford the entropy of T itself.

## 1. Visits to large phases

Write \(D_i=1+\log(1/|x_i|)\) for \(1\le i\le n\),
\(b_i=t_i\log b_*-\log Q\), and let \(\bar b\) be its fresh-clock
mean. At a zero step \(D_{i+1}=D_i-b_i\).
There is a positive decreasing function w with
\[
      \mathbb E\sum_{1\le i<n} w(D_i)\ll 1+B+K .                \tag{2}
\]
For \(\bar b\ge0\) we can use \(w(D)=(1+D)^{-3}\).
For \(\bar b<0\) use \(w(D)=\exp(-\eta D)\) with \(\eta\)
arbitrarily small positive. Here and below \(b_*\) in the clock
multipliers is the prime from ALL §1.

We detail the bounded-potential estimate. At depth D we seek
a bounded function V of depth and a bounded test \(F_D(b)\)
with
\[
 V(D_{i+1})-V(D_i)\ge F_D(b_i)-C1_{\{a_i\ne0\}},\qquad
 \mathbb E_{\pi_c}F_D\ge c w(D),\quad
 \mathbb E_{\pi_c}F_D^2\le C w(D).
\]
The bounds are uniform in D. They imply
\(\log\mathbb E_{\pi_c}\exp(-\lambda F_D)\le-c'\lambda w(D)\)
for a fixed small \(\lambda>0\), by Taylor's inequality.
Thus the actual conditional expectation of the test is at
least \(c'w(D)\) minus \(1/\lambda\) times the conditional
clock divergence. Summing and telescoping proves (2).

For \(\bar b\ge0\) take \(V(D)=1/(1+D)\). On a zero step
its increment is
\[
             \frac{b}{(1+D)^2}
          +  \frac{b^2}{(1+D)^2(1+D-b)} .
\]
Choose fixed R with \(\mathbb E_{\pi_c} b^2 1_{|b|\le R}>0\),
available by positive variance. Take
\[
 F_D(b)=\frac{\min(b,D+C_0)}{(1+D)^2}
          +\frac{b^2 1_{|b|\le R}}{(1+R)(1+D)^3} .
\]
This is a lower bound on zero steps and is bounded on all
steps. The mean loss from the cap in its numerator is
\(O(\exp(-c(D+C_0)))\), so for sufficiently large \(C_0\)
the required positive mean follows even at zero drift.
The second moment follows from the clock tail.

For \(\bar b<0\), choose small \(\eta\) such that
\(\mathbb E_{\pi_c}\exp(\eta b)<1\) and the second exponential
moment exists. Use \(V(D)=1-\exp(-\eta D)\) and
\[
            F_D(b)=\exp(-\eta D)
                    (1-\exp(\eta\min(b,D))).
\]
This agrees with the increment on zero steps, is bounded
and has the required moments.

We next estimate the cost of labels. The entropy inequality
for a nonnegative clock test G gives
\[
 \mathbb E_{\rm actual}(G\mid\text{history})
      \le \lambda^{-1}
       \big(D_{\rm cond}+\log\mathbb E_{\pi_c}\exp(\lambda G)\big)
                                                                    \tag{3}
\]
where \(D_{\rm cond}\) is the conditional divergence.
On forced dates, known before the clock, use
\(G=(1+t_i)1_{t_i>A}\). For small fixed \(\lambda\)
the log moment is \(O(\exp(-c A))\) for \(A\ge0\).
On other dates a side exit requires
\(D_i\le C_1(1+t_i)\), so impose this further restriction
in G. The log moment is then
\(O(\exp(-c' A-c'D_i))\), by the exponential tail.
Date zero is always forced. Use (2), choosing \(\eta<c'\)
when needed, to obtain
\[
 \mathbb E\sum_{i:a_i\ne0}(1+t_i)1_{t_i>A}
                 \ll \exp(-c' A)(1+B+K)+K .                     \tag{4}
\]
Allow the constants and the positive tail rate to decrease
as needed. The same calculation with no cutoff proves the
first part of (1).

## 2. Detecting jumps between active dates

A detection at threshold \(\delta>0\) means an active date i
with \(|x_{i+1}|\ge\delta\). If \(L=o(U)\) for some sequence
of scales U, the expected number of detections is \(o(U)\)
at every fixed positive threshold, by the active mask bound
in ALL §1.

We will use a quantitative observation about any interval
of at most \(2h\) dates whose clock sum is at most \(A h\).
If the phases at both endpoints have magnitude at most
\(\exp(-C_A h)\) for sufficiently large \(C_A\), there is
no jump in the interval and all its phases are smaller than
any specified fixed \(\delta_0>0\), choosing \(C_A\) also
depending on \(\delta_0\). Indeed, for length l and clock
sum s the difference
\(Q^l x_{\rm end}-b_*^s x_{\rm start}\) is an integer of
magnitude less than one. Its vanishing forces the first
label divisible by Q, by reduction modulo Q and coprimality.
That label has magnitude less than Q from the incoming
phase bound. Continue with zero labels inductively,
using total growth at most \(b_*^{A h}\). This proves the
observation. The same proof applies between any two dates
inside the indicated window if their phases have the bound.

## 3. The initial cost is at least logarithmic

We claim \(\log(n+1)\ll D_*+L\). Otherwise take examples
with \(D_*+L=o(\log n)\). Let \(l=\lceil C_2\log(n+1)\rceil\)
with \(C_2\) a sufficiently large fixed constant. In the
first l steps the expected jump count is \(o(l)\). To see
this, fix h. Ignore the first and last h dates in this
segment. Except at dates whose preceding or following h
clocks have no active date, or whose surrounding \(2h\)-window
has clock sum exceeding \(A h\), a jump implies a nearby
detection at a fixed threshold by §2. For the preceding
and following tests at a jump date i use the dates
\([i-h,i)\) and \([i,i+h)\). For A large, the exception
events have combined probability \(O(\exp(-c h))\) under
product clocks. The sum of their probabilities over the l
dates under the actual law is at most
\[
         O(l\exp(-c h))+O(\sqrt{l h D_*}).
\]
Indeed the sum of the marginal window divergences is at
most \(2hD_*\) by the chain rule and convexity, and one
uses Pinsker and Cauchy–Schwarz. Detections charge at most
\(2h\) possible jump dates each. First take the sequence
limit for fixed h and then let h increase.

On the other hand, for every fixed k, under fresh clocks
the probability of at most \(\epsilon l\) jumps on that
initial string is \(O(n^{-c})\) for sufficiently small
fixed \(\epsilon>0\). Fix the initial l clocks. Except on
a set of probability \(O(\exp(-c l))\), the possible
label strings with at most \(\epsilon l\) jumps number
at most \(n^{1/4}\), by the sparse-label estimate in
ALL §4 with l replacing P. Each determines \(Y_l\),
so by (2) of ALL it specifies
\[
                   k b_*^{T_l-T}\equiv Y_l\pmod{Q^l}.
\]
As \(Q\nmid k\), the same multiplicative order calculation
there specifies at most one value of \(T-T_l\) in
\([0,n^2]\) when \(C_2\) is large. The remaining clocks
are independent, with largest total atom \(O(n^{-1/2})\)
and an exponentially small upper tail beyond \(n^2\).
This proves the probability bound, uniformly in k.

Relative to the reference law retaining k and drawing fresh
clocks, the actual divergence is \(D_*\). An event of
reference probability at most \(Cn^{-c}\) and actual
probability tending to one costs at least
\((1-o(1))c\log n-O(1)\) by the binary entropy inequality.
This contradicts the assumed bound, proving the claim.

## 4. The cost when many jumps occur

If the second bound in (1) fails, by §3 we have a sequence
with \(\log(n+1)=o(B)\), \(D_*+L=o(B)\), hence \(K=o(B)\)
by (6) of ALL. We restrict to \(D_*\le n\), since otherwise
the desired bound holds trivially. Use (4) with a large
fixed A. All but at most \(B/2\) jumps in expectation
have \(t_i\le A\). Such a jump requires at least one
incident phase of magnitude at least some fixed
\(\delta_0>0\), by the bounded multiplier at those dates.
The expected count of such **large phases** is at least
\(B/4\).

Here is a useful form of (3). At any predictable start s
a test on at most \(2h\) subsequent clocks has conditional
actual probability at most
\[
         ( \exp(1)-1 ) P_{\rm fresh}
                                    + D_{{\rm cond},s}^{(2h)}.    \tag{5}
\]
Use an indicator as G and \(\lambda=1\). The sum over
all start dates of the expected conditional divergences
on the right is at most \(2hK\) by the chain rule. Tests
or their inclusion may depend on the history at s.

Fix large h. A large phase \(x_i\), ignoring the first
and last \(2h+1\) dates, is followed by h inactive clocks
on at most \(O(\rho^h B)+o_h(B)\) dates in expectation,
by (5) and (2), where \(\rho<1\) is the inactive probability.
Otherwise there is an active output within the following
h steps. Ignore large phases near any detection in the
surrounding \(2h\)-window, costing \(o_h(B)\) in expectation
for any fixed threshold. We bound the rest.

Choose a large fixed \(A_1\) so the fresh probability of
a sum exceeding \(A_1 h\) over \(2h\) clocks is at most
\(O(\exp(-c h))\). Use threshold \(\exp(-C h)\) from §2
for this choice and \(\delta_0\), increasing C so
\(D_i\le C h\) at all large phases. Put \(s=i-h\).
There are two cases.

* If \(D_s\le 2Ch+2\), either the h clocks at s are
  all inactive or the next \(2h\) clocks at s have sum
  greater than \(A_1 h\). Otherwise two active outputs
  surround the large phase and contradict §2. The expected
  count in this case is at most
  \[
   O\big((\rho^h+\exp(-c h))B/w(2Ch+2)\big)+o_h(B)
  \]
  by (2) and (5). This tends to zero relative to B as h
  increases, choosing the parameter \(\eta\) in (2) small
  enough in the negative-mean case. The constants \(A_1,C\)
  and \(\delta_0\) can be fixed first. In fact (4) can be
  proved using one initial choice of \(\eta\), with (2)
  then used afresh at any smaller parameter.
* If \(D_s>2Ch+2\), discard also the test that the next
  \(2h\) clocks have sum at least \(c_1D_s\), with a small
  fixed \(c_1>0\). Its expected count is
  \(O(\exp(-c_2 h)B)+o_h(B)\): increase C if needed so the
  fresh probability is at most
  \(O(\exp(-c_2 h-c_2D_s))\), by the exponential moment
  bound, then use (5) and (2). Choose \(\eta<c_2\) when
  needed. Without this test, until the first jump from s
  the depth remains above \(Ch+1\), since each clock
  decreases depth by at most \(t_j\log b_*\) on a zero step.
  A side exit cannot be this first jump since its clock
  would require \(b_*^{t_j}|x_j|\ge Q/2\). Both statements
  follow, for example, with \(c_1\log b_*<1/4\) and large C.
  There must be a first jump j before i, since \(x_i\)
  is large. It is forced. From j to the following active
  output the incoming and outgoing phases have magnitude
  at most \(\exp(-Ch)\). By §2 the sum of the clocks in
  the \(2h\)-window starting at j must exceed \(A_1 h\).
  Forced dates are predictable before their clocks, so (5)
  bounds the expected number of these j by
  \(O(\exp(-c h)B)+o_h(B)\). Each j is used by at most h
  such central dates i.

Taking the limit for each fixed h and then increasing h
contradicts the lower bound \(B/4\). This proves (1).
