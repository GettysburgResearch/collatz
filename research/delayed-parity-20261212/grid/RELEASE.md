# The square-root time scale after a forced common prefix

**PROPOSED written theorem, source-qualified.** Let
\(T(2x)=x,\ T(2x+1)=3x+2\), and \(Q_l(x)\) count the odd steps in
\(l\) dates from a Haar binary \(x\). For a positive integer
\(h=2^a g\), \(g\) odd, write \(H_n=\mathbb E|Q_n(x+h)-Q_n(x)|\)
and \(V_n=\mathbb E(Q_n(x+h)-Q_n(x))^2\). The two parity tapes agree
until date \(a\). The statistic \(V_n\) is their mean Hamming distance
through \(n\) steps.

**G3.** Whenever \(k\to\infty\) and \(k=o(\sqrt a)\), uniformly in
all odd positive \(g\),
\[
 \boxed{\qquad H_{a+k}\sim\sqrt{k/\pi},\qquad V_{a+k}\sim k/2 .\qquad}
                                                                    \tag{1}
\]
In fact the two processes
\[
    \frac{2}{\sqrt k}\big(Q_{a+l}(y)-Q_a(y)-l/2\big),
          \qquad y=x,\ x+h,\qquad l=0,\ldots,k
\]
at times \(l/k\), linearly interpolated, converge jointly to
independent standard Brownian motions.

**G4.** This is sharp for uniformity in \(g\). For every fixed
\(c>0\) and \(k/\sqrt a\to c,\ a\to\infty\), a sequence of odd
multipliers makes both ratios in (1) bounded away from one on the
low side. If \(k/\sqrt a\to\infty,\ a\to\infty\), both ratios can
even tend to zero.

The main input is **PR 232** at
**fa63693e44312363bec66d8d3acb71dd55c68248**, under
`research/pointwise-20261212/capacity/`. We use `TOWERS.md` §§1–2,
specifically the local cost (2)–(3) and horizontal estimate (5)
with their inputs, and the clock estimate of `SPECTRUM.md` §2
(5). As in TOWERS we use the geometry of **PR 230** at
**f5fd2bf15543c05146dcfd4d0561eea82cfcb07b**, under
`research/ordinary-rigidity-20261212/`, specifically
`altitude/QUADRATIC.md` §1 (2)–(3) and `iris/SLICES.md` §1.
We use the rational p-adic Subspace Theorem in the form cited in
QUADRATIC §2. We follow TOWERS §§3–4 for the diffusion argument.
There the multiplier has sublinear logarithm on the observation
scale and an exceptional set of exponents is allowed. Here a new
packing argument handles arbitrarily large multipliers on a shorter
time interval for every dyadic valuation.

These statements average over Haar input. The behavior of a
particular ordinary starting value remains open.

## 1. A bound for many nearby powers giving small residues

Fix \(\epsilon>0\), \(C>0\). For a large integer \(M\), an integer
\(1\le p\le 3M\) and an odd positive integer \(g\), consider
\[
  \mathcal B=\{q\in\mathbb Z_{\ge0}:
              \operatorname{dist}(g3^q/2^p,\mathbb Z)
                                \le 2^{-\epsilon M}\}.
\]
In any interval of length \(N\) with \(N/M\to\infty\), only
\(o(N)\) integers are within \(CM\) of \(\mathcal B\), uniformly
in the interval, \(p\), and \(g\).

Indeed for any fixed \(L\ge1\) consider an interval of length \(LM\).
If it contains \(d>4/\epsilon\) members \(q_1<\cdots<q_d\) of
\(\mathcal B\) separated by at least \(4M\), take
\(d=\max(2,\lfloor4/\epsilon\rfloor+1)\) of them. Let \(z_i\) be the
signed least residue of \(g3^{q_i}\bmod 2^p\), and put
\[
                   Y_i=3^{q_1-q_i}z_i .
\]
The \(z_i\) are nonzero by oddness, and
\(1\le |z_i|\le2^{p-\epsilon M}\). At infinity and three use
coordinate forms. At two use \(Y_1\) and \(Y_i-Y_1\), \(i>1\).
The latter differences are zero modulo \(2^p\). Thus the product
of all the local absolute values is at most
\[
   \prod_i \big(|Y_i|_\infty |Y_i|_3\big)\ 2^{-p(d-1)}
         \le 2^{p-d\epsilon M}\le 2^{-M}.
\]
Clear the common denominators by multiplying by \(3^{q_d-q_1}\),
which leaves the product unchanged. The vector is integral with
height \(\le 2^{3M}3^{LM}\). Removing a common gcd can only lower
the product by the product formula. With fixed \(d,L\), the
Subspace Theorem therefore forces a fixed nonzero rational relation
on a subsequence if such examples occur for unbounded \(M\).
This is impossible at infinity, since
\[
          |Y_{i+1}/Y_i|\le 2^{3M}3^{-4M}\longrightarrow0.
\]
The first nonzero coefficient in the relation would dominate.

Hence at large \(M\), in each interval of length \(LM\), fewer than
\(d\) points form a maximal \(4M\)-separated family. Their
\((C+4)M\)-neighborhoods cover the \(CM\)-neighborhood of all bad
indices from that interval. Partition the original interval enlarged
by \(CM\) on either side into such blocks. The limiting upper
proportion is \(O_{\epsilon,C}(1/L)\). Sending \(L\) to infinity
proves the claim. The same reasoning applies to a union over a
fixed number of choices of \(p\).

## 2. Long vertical stacks on the powers board

We prove a more general estimate. Let \(g\) be any odd positive
integer and let \(b\) vary over any interval \(J\) of \(N\)
consecutive nonnegative integers, with \(M\to\infty,\ N/M\to\infty\).
For a common Haar binary \(x\), let
\[
       D_r(b)=Q_r(x+g3^b)-Q_r(x).
\]
We will prove
\[
                \sum_{b\in J}\sum_{0\le r<M}
                       \Pr(D_r(b)=0)=o(NM).                      \tag{2}
\]
For the first \(2M\) steps we may replace \(g\) by its least
nonnegative residue modulo \(2^{10M}\) plus \(2^{10M}\),
since the parities are determined by congruence. Denote this new
integer also by \(g\). It gives ample room in the real coordinate
for the board argument.

Put \(\gamma=\log_2 3,\ \mu=1-\gamma/2\). Set
\(Q_*=100M,\ P_*=\lfloor\log_2 g-\gamma Q_*\rfloor\) and
\(X=g2^{-P_*}3^{-Q_*}\in[1,2)\). Use QUADRATIC's board for
\(X\) with \(10(Q_*+\max J+1)\) rows. In its coordinates write
\[
    w=v+\mu u,\qquad t=P_*+\gamma u,\qquad q=u+v-Q_*.
\]
Then \(q-t/2=w-Q_*-P_*/2\).

Fix \(0<\eta<1/10\) and \(0<\theta<\eta/100\),
\(T=\lfloor\theta M\rfloor\). Fix a date \(\eta M\le r<M\)
and a first grade \(q_0\) with \(|q_0-r/2|\le M^{2/3}\). Use the
horizontal interval and vertical centers
\[
 I=((r+2T-P_*)/\gamma,\ (r+2T-P_*)/\gamma+T),
 \qquad w_b=Q_*+P_*/2+b+q_0-r/2.
\]
Form the stack of adjacent rectangles of width \(T\) in \(u\) and
height \(T/32\) in \(w\) covering all bands
\(w_b+[-\sqrt T/2,\sqrt T/2]\) with one spare rectangle on either
end. Throughout, \(u>2T\), \(v\gg M\), and the upper board boundary
is far away. Indeed
\(\gamma v=\log_2 g-\log_2 X+\gamma q-t\), with \(q\ge -O(T)-O(M^{2/3})\)
and \(t<2M\). These bounds have ample margin for perturbations of
size \(2T\) in \(u,v\).

**Only \(o(N)\) centers have their band meeting a non-normal rectangle**,
uniformly in \(r,q_0\). To see this, suppose a tile
\(u<h_i,\ v<a_i,\ u+v>b_i\) of side \(>T\) meets such a rectangle.
There is a point within \(2T\) in \(u,v\) of the contact and with
slack \(\gg T\) in all three inequalities. For example shrink the
full triangle towards a contact point by factor \(T/(2s_i)\),
with \(s_i\) its side, and take the barycenter. Round \(t,q\)
there to the nearest integers. The perturbation is bounded and the
slacks are still \(\gg T\). Thus \(1\le t<2M,\ q\ge0\) and
\(|q-b|=O(M)\) for a band meeting this rectangle. For \(q\ge0\)
use \(q=b+q_0+O(5T+\sqrt T)\) at the perturbed point and
\(q_0\ge\eta M/2-M^{2/3}\).

Use the tile center \(Z_i\in\mathbb Z[1/3]\) of QUADRATIC §1.
The number \(2^{-\gamma u}3^{u+v} Z_i\) at that rounded point
is integral by its valuation bounds, and its distance from
\(2^{-t}3^q g\) is at most \(3^{v-a_i}\le2^{-cT}\) for some
absolute \(c>0\). Round \(t\) down to a multiple \(p\) of
\(\lfloor c T/4\rfloor\), reducing \(c\) if necessary to ensure
\(p>0\). Multiplication by \(2^{t-p}\) preserves a distance
\(\le2^{-cT/2}\) to the integers. There are only \(O_\theta(1)\)
possible \(p\). Section 1 applies, with \(\epsilon=c\theta/4\).
It bounds the total number of such \(b\) by \(o(N)\) as claimed.

## 3. A fresh cost at almost every restart

For clarity we spell out the transfer from TOWERS. The number of
bands crossing stack cuts is \(O((1+N/T)\sqrt T)=o(N)\). In
each normal rectangle use TOWERS (5) with fixed \(\delta>0\).
Except on a set of \(w\)-length at most \(\delta T/32\), each
horizontal slice supports a probability on changed bits \((p,i)\)
with \(p/\gamma\in I+[-C,C]\), \(|i-p/2-w|\le C\) and the
interval bound \(O_\delta((|I'|/T)^{3/4})\) in \(p\), for lengths
\(|I'|\ge1\). At most \(O(\delta N)+o(N)\) bands are more than
half bad or have already been discarded. Indeed centers have spacing
one, so each point occurs in \(O(\sqrt T)\) bands.

On a retained band sample \(w\) uniformly in its good part and
then the changed bit. Set
\[
 t=P_*+p,\quad l=t-r,\quad q=i-Q_*-b-q_0,\quad
 z=q-l/2=i-p/2-w_b .
\]
Now \(T<l<5T,\ |z|\ll\sqrt T\), and the probability of intervals
of lengths \(u,v\ge1\) in \(l,z\) is at most
\[
      O_\delta\big(\min(1,u/T)^{3/4}\min(1,v/\sqrt T)\big)
\]
since only a bounded enlargement in \(w\) contributes. The bit
change gives
\(\operatorname{dist}(2^{-t}3^{q+q_0+b}g,2\mathbb Z)\ge1/2\).

For the fixed date \(r\), condition on a prefix of \(x\) with grade
\(q_0\). Discard atypical grades as above and either arm's affine
intercept exceeding \(M^4\), at cost \(o(1)\) uniformly per pair.
See (12) of [the finite-horizon proof](DEFECT_CAPACITY.md) at a
deterministic date, or use the elementary fair-word square-root
moment. At a tie \(D_r(b)=0\) the fresh shift is the positive integer
\[
             d=2^{-r}3^{b+q_0}g+I'_r-I_r,
\]
positive because of our choice of representative of \(g\).
Then \(2^{-l}3^q d\) differs from the quantity at the changed bit
by at most \(2M^4 2^{-\mu l+O(\sqrt T)}<1/4\). Thus the local
cost estimate of TOWERS (2)–(3) applies on the retained band.
Its proof after (4) only requires the endpoint to be larger than
all sampled \(l\), so \(6T\) suffices here. We get
\[
       \mathbb E(|D_{r+6T}(b)|-|D_r(b)|\mid x\bmod 2^r)
                             \gg_\delta\sqrt T .
\]
All other prefixes have nonnegative conditional drift. The exceptional
band count at each \(r,q_0\) is valid before imposing the tie, since
the first arm is the same for all \(b\).

For each \(b\), summing the expected drift over \(r\) counts
each one-step increment at most \(6T\) times, giving
\(O(T\sqrt M)\) by the second moment bound at \(2M\). Therefore
the left side of (2) divided by \(NM\) is
\[
              O(\eta+\delta)+O_\delta(\sqrt\theta)+o(1).
\]
Let \(M\) tend to infinity, then \(\theta\) to zero, and then
\(\eta,\delta\) to zero. This proves (2).

## 4. Diffusion after the delay

In G3, condition on the prefix of length \(a\) common to both
arms in parity. The first state is Haar and the other differs by
\(g3^b\), with \(b=Q_a(x)\) binomial of parameters \(a,1/2\).
Apply (2) with \(M=k\) on \(|b-a/2|\le C\sqrt a\) for any fixed
\(C\). The maximal probability of an exponent is \(O(1/\sqrt a)\).
Then let \(C\to\infty\) to see that expected tie occupation on the
\(k\) active dates is \(o(k)\).

The clock theorem SPECTRUM (5), uniform in the fresh shift, now
gives
\[
        \max_{l\le k}|\mathcal L_l-l/2|=o_{\Pr}(k),
\]
where \(\mathcal L_l\) counts mixed departures on the first
\(l\) dates after release. Apply it first at a finite grid and
then use monotonicity. As in TOWERS §4 the two centered processes
before division by \(\sqrt k\) can be realized as
\(A_{l-\mathcal L_l}+B_{\mathcal L_l}\) and
\(A_{l-\mathcal L_l}-B_{\mathcal L_l}\), with \(A,B\) independent
simple walks. This follows by taking fresh fair signs from the
appropriate walk since mixed status is known before the fresh bit.
Donsker's theorem and the deterministic limiting clocks yield
independent standard Brownian motions. The expected Hamming cost
is \(\mathbb E\mathcal L_k\), giving the second estimate of (1).
The count gap divided by \(\sqrt k\) has a bounded second moment
and converges to a centered normal of variance \(1/2\). Taking
absolute first moments gives the first estimate.

## 5. The obstruction at and beyond this scale

For every deterministic shift in a fresh \(k\)-step experiment
the same clock theorem gives
\(\mathcal L_k\le k/2+o_{\Pr}(k)\) uniformly. Thus \(V_k\le k/2+o(k)\).
Also \(H_k\le\sqrt{k/\pi}+o(\sqrt k)\). Indeed \(\mathcal L_k\)
is a bounded stopping time in the mixed walk \(B\) with the whole
other walk supplied in advance. Stop it first at
\(m_0=\lfloor(1/2+\epsilon)k\rfloor\) if needed. By submartingale
stopping the expected absolute gap for the truncated clock is at
most \(\mathbb E|B_{m_0}|\). The truncation costs \(o(\sqrt k)\)
by Cauchy–Schwarz and the negligible probability of exceeding \(m_0\).
Use the simple walk limit, then \(\epsilon\downarrow0\).

Take \(b_0=\lfloor a/2\rfloor\) and choose the odd representative
\(1\le g<2^k\) with \(3^{b_0}g\equiv1\bmod 2^k\).
On \(b_0\le b\le b_0+\delta k\) the effective shift for \(k\)
steps is \(3^{b-b_0}\). Equations (7) and (13) of the finite-horizon
proof give on such a prefix
\[
 H_k(3^{b-b_0})\ll\sqrt{1+\delta k},\qquad
 V_k(3^{b-b_0})\ll\sqrt{k(1+\delta k)} .
\]
Choose \(\delta>0\) sufficiently small that both bounds are below
half the leading terms in (1) for large \(k\).
When \(k/\sqrt a\to c>0\) finite, this event has limiting probability
strictly positive by the binomial central limit theorem. On the other
prefixes use the uniform upper estimates. This proves the stated
strict deficits.

When \(k/\sqrt a\to\infty\), take instead
\(b_0=\lfloor a/2-L\sqrt a\rfloor\) with \(L\to\infty\) so slowly
that \(L\sqrt a=o(k)\) and \(L=o(\sqrt a)\). With probability tending
to one we have \(0\le b-b_0\le 3L\sqrt a=o(k)\), and the same bounds
give ratios tending to zero. This proves G4.
