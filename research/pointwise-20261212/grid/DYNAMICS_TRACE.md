# A pointwise family through the weak endpoint

**Proposed written theorem.** At \(r=2\) take the constant representative
function \(G=1\) of [DYNAMICS_BOUNDARY](DYNAMICS_BOUNDARY.md).
For \(1<s<2\), the corresponding \(P_s\)-fixed density has an
explicit version \(h_s\) with finite positive values on **every**
ordinary positive integer. The formula makes sense on the positive
dyadics, where it is holomorphic in \(s\) throughout
\(\Re s>1\), passing from the weak \(L^{2/(2-s)}\) regime through
\(s=2\) to bounded solutions. All the fixed equations hold
pointwise on that domain. At the ordinary positive integers,
\[
 \begin{aligned}
  &1-h_2(y)\ll_\epsilon y^{-1+\epsilon},\\
  &\limsup_{y\to\infty}\frac{h_s(y)}{y^{2-s}}=M^{2-s}
                                            &&(1<s<2),\\
  &\liminf_{y\to\infty} y^{s-2}h_s(y)=M^{-(s-2)}
                                            &&(s>2),               \tag{1}\\
  &M=\sup_{x\ge1}\frac{U(x)}x,\qquad
  U(x)=\prod_{\substack{i\ge0\\T^i x\ {\rm odd}}}
                  \frac{3T^i x}{3T^i x+1}.
 \end{aligned}
\]
Use \(+\infty\) in the third line for \(M=0\).
Both envelopes are attained as limits along any sequence
\(D(y)/y\to M\) tending to infinity, with \(D\) defined below.
Here \(M=0\) is equivalent to the absence of escaping positive
orbits. Its value remains open.

The version on a countable set is important. It comes from a path
formula continued from negative powers of a maximum. We make no
claim that ball averages of the Haar density converge to those
values. The arithmetic comparisons adapt
[PR 231, INTEGER_EIGEN](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/INTEGER_EIGEN.md),
which uses a centered walk and an infinite boundary measure.
Here the probability walk has positive drift. Its overlap estimates
give all positive powers strictly below one, in addition to
negative powers.

## 1. Formula

Use shortcut letters \(F_i(z)=(3^i z+i)/2\) for \(i=0,1\).
On words \(v\) in chronological order write
\[
 F_v(z)=C_v z+\beta_v=C_v(z+V_v),\qquad
 C_v=3^{Q(v)}2^{-|v|},\qquad
 Q(v)=\#\{\text{ones in }v\}.
\]
These are prescribed affine maps. Only \(T\) in (1) tests actual
parity. Set
\[
 D(z)=\sup_{v:\ z\in F_v\mathbb Z_3} C_v,\qquad
 A(e,z)=\sup_{n\ge0}\frac{D(F_{e|n}z)}{C_{e|n}} .
\]
The empty word is included. Let \(e\) have independent bits with
probability \(3/4\) of one, and write \(C_n,V_n,Q_n\) for the
corresponding prefix quantities. Define
\[
       h_s(z)=\mathbb E\left[1_{\{A<\infty\}}A(e,z)^{\,2-s}
                                    \mid e_1=1\right] .            \tag{2}
\]
Throughout, the integrand is defined to be zero at infinity, even
for complex exponents.

The gaps starting at successive ones under this conditioning have
independent probabilities \(\pi(g)=3/4^g\), and a gap of size g acts
by \(z\mapsto(3z+1)/2^g\). In \(D\), deleting initial zeros of
a word preserves its image cylinder and increases its multiplier.
Thus the gap alphabet gives the same \(D\). The supremum for \(A\)
is unchanged by taking just the dates immediately before ones.
Indeed \(D(F_i z)\ge(3^i/2)D(z)\), so the ratios increase along
every word. Consequently \(A\) is precisely
\(\sup_{\chi\sim\xi}d(\xi,\chi)^{-1}\) in the notation of
DYNAMICS_BOUNDARY, where \(\xi\) has input \(z\) and the specified
gap sequence. That quantity equals \(d(\xi_*,\xi)\) on the conull
set used there. This proves the identification with \(G=1\).

After the first gap of size g, \(A\) is multiplied by \(3/2^g\).
Therefore, whenever (2) is absolutely integrable, splitting the
expectation gives
\[
 h_s(z)=P_s h_s(z)=\tfrac13\sum_{g\ge1}
                 (3/2^g)^s h_s((3z+1)/2^g).                       \tag{3}
\]
For real \(s\ge2\) one has \(0\le h_s\le1\) everywhere,
and \(h_2=1\) Haar almost everywhere. For \(1<s<2\) the boundary
theorem gives the asserted weak space and its two-sided tail.

## 2. Controlling the short competitors

Call \(v\) legal at date n if \(F_{e|n}z\in F_v\mathbb Z_3\).
It is short if also \(|v|\le n\). Put
\[
    A_0=\sup_{n,\ v\ {\rm short\ legal}} C_v/C_n,\qquad
    B_0=\sup_{n,\ v\ {\rm short\ legal}}\beta_v/C_n .
\]
We claim, for each \(0<b<1\),
\[
           \sup_{z\in\mathbb Z_3}\mathbb E (A_0+B_0)^b<\infty .      \tag{4}
\]
Here we use the unconditioned bit law. A constant factor suffices
for the conditional version.

First we give a single random bound \(K\ge1\), independent of z,
for \((C_v+\beta_v)/C_n\) for **all** legal v with
\(Q(v)\le Q_n\), regardless of length. It will have every moment
of order \(b<1\). In fact, for a fixed b take \(1<s_0<2-b\).
Write \(Z_0\) for the number of initial zeros and \(w\) for the
subsequent sequence of independent gaps. Use \(J\) of
DYNAMICS_BOUNDARY §1 with \(s=s_0,r=2\), and use \(w_i\) for
the first i gaps. A bound is
\[
        K_b=4\cdot 2^{Z_0}\sum_{i\ge0} C_{w_i}^{-1}
                                     J(\sigma^i w)^{1/s_0}.       \tag{5}
\]
Indeed \(J\) has moment \(2/s_0-1>b/s_0\), while
\(\mathbb E C_{w_i}^{-b}=R_{2-b}^i\) decays geometrically, and the
initial run has geometric tail \(4^{-k}\). Independence and
subadditivity give the finite b-th moment.

To verify the bound, for a legal word with d ones, \(1\le d\le Q_n\),
strip its initial zeros. It has the same cylinder as the actual
suffix starting at the d-th one counted from the end. The actual
suffix consists of d gaps with the last possibly incomplete.
Complete it by appending zeros to both words. Their multiplier
ratio does not change, and their cylinders still agree. Thus
the gain of the stripped word divided by \(C_n\) is at most
\[
             2^{Z_0} C_{w_i}^{-1} J(\sigma^i w)^{1/s_0},
                                      \qquad i=Q_n-d .
\]
For \(d=0\) the same bound follows from
\(C_n\ge2^{-Z_0}C_{w_{Q_n}}\). Apply these estimates to all suffixes
of any legal v with \(Q(v)\le Q_n\). Each suffix is legal. For a
fixed d the gains sum to at most twice the stripped bound because
the extra zeros give a geometric series. Since \(\beta_v\) is a
sum of half the gains of suffixes following the ones, (5) suffices.
Take \(K\) to be the supremum being bounded, over all z as well.
This is measurable by the cylinder test and has all the stated
moments. In particular \(V_n\le K\).

For a short legal v with \(Q(v)>Q_n\), cut from its end just after
reading \(Q_n\) ones in reverse, taking the empty cut if \(Q_n=0\).
If the cut piece has length \(n-i\), its relative gain is
\(2^i\le K\). The remaining part has at most \(i\le\log_2 K\)
letters. The same suffix expression for the intercept gives
\[
                     B_0\le K+(1+\log_2 K)A_0 .                   \tag{6}
\]

It remains to bound \(A_0\). Fix \(R\ge2\), a date n, and restrict
to \(K\le R\). If a short legal f gives \(C_f/C_n>R\), we must have
\[
          q=Q(f)-Q_n>0,\qquad h=n-|f|\ge0,\qquad
                         C_f/C_n=3^q2^h>R .
\]
For fixed \(f,q,h\), two possible driving prefixes have \(V_n\)'s
differing by an element of \(3^q\mathbb Z_3\), since
\[
           F_f^{-1} F_{e|n}z=(z+V_n)/(3^q2^h)-V_f .
\]
Each \(V_n\in\mathbb Z[1/3]\), so their difference is an ordinary
integer multiple of \(3^q\). Distinct words of this length and grade
have distinct intercepts by the parity dictionary. Indeed, after
multiplication by \(2^n\), the intercept determines the required
input residue modulo \(2^n\) for an integral output. There are thus at
most \(1+R/3^q\) driving prefixes with \(V_n\le R\).
Their individual probability is \(3^{-q}4^{-h}\) times the bit
probability of f. Summing gives
\[
 \Pr\{\exists f\ {\rm short\ legal\ at\ }n,\ C_f>R C_n,\ K\le R\}
   \le \sum_{\substack{q>0,\ h\ge0\\3^q2^h>R}}
                       3^{-q}4^{-h}(1+R/3^q)
   \ll \frac{1+\log R}{R}.                                         \tag{7}
\]
For each h with \(2^h\le R\), summing q gives
\(O(2^{-h}/R+1/R)\), and the other h give \(O(1/R)\) in total.
The event increases with n by appending the same letter to a
witness. Hence (7) passes to the supremum. Adding \(\Pr(K>R)\)
and using any moment strictly between b and one gives the b-th
moment of \(A_0\). Equation (6) and Hölder now prove (4).

## 3. Aligned sources and signs

Take an ordinary positive input y. A legal inverse f of exactly
n letters from \(F_{e|n}y\) has an ordinary integer source x,
because multiplication of the affine equality by \(2^n\) clears
all denominators apart from a division by \(3^{Q(f)}\), which is
legal. Any longer inverse goes through such a source. We have
\[
                  (C_f/C_n)x=y+V_n-\beta_f/C_n.                  \tag{8}
\]
For positive x, \(D(x)\le x\) by positivity of the ordinary inverse
sources. For \(x=0\), \(D(x)=1\). For negative nonperiodic x one
has \(D(x)\ll |x|\), as in PR 231, INTEGER_EIGEN §5. This last
bound also follows by applying the octave proof of
[DYNAMICS_RIESZ §2](DYNAMICS_RIESZ.md) to each finite simple
negative inverse segment. Omit the final \(O(\log X)\) sites
when applying the parity count in an octave of absolute size X.
The uniform reciprocal sum controls the product of
\((1-1/(3|x_i|))^{-1}\) over odd departures. At a negative periodic
point \(D=\infty\), since one lap has positive intercept and
negative fixed point.

Thus, up to null sets, \(A(e,y)=\infty\) exactly when an aligned
source is negative periodic. This needs \(B_0>y\).
When \(A\) is finite, (8) and the preceding bounds give
\[
                     A(e,y)\ll y+K+A_0+B_0 .                      \tag{9}
\]
Indeed each long relative gain is bounded by
\((C_f/C_n)D(x)\). Equation (4) proves the first line of (1),
and (9) yields integrability in (2) for \(\Re s>1\).
For any positive dyadic \(z=y/2^l\) prepend l zero bits from y.
Under the unconditioned law this has positive probability and
\(A\) after the prefix is \(2^{-l}\) times the original \(A\).
Consequently integrability holds at z too, including after conditioning
on the next bit being one. On compact subsets of the indicated
half-plane the integrand is dominated by a fixed power of order
less than one on \(\{A<\infty\}\). This proves holomorphy and (3).

For large y positivity follows already from (4). For all y at once
we can use the deterministic argument of PR 231, INTEGER_EIGEN §6.
For clarity, the word hypotheses needed in that argument hold here
on a family of positive probability. Choose tails with
\(\sum_{i\ge0} C_i^{-1}\) bounded, possible by positive log drift.
Prepend one zero followed by sufficiently many ones to give words
u beginning with zero and satisfying
\[
          \frac{F_{u|n}(-1)+1}{C_{u|n}}<2\quad\text{for every n}.
\]
Indeed the quotient is the sum over zero bits of \(1/(2C_{i+1})\)
at their ending dates. Restrict to a positive-probability subset
with \(K\) uniformly bounded, using (5). These are the bounds used
in that proof, with the deterministic estimate preceding (5)
in place of INTEGER_EIGEN (12). Its comparison of aligned sources
then shows that prepending sufficiently many ones to u makes all
aligned ordinary sources positive simultaneously for every positive
integer input. The resulting family still has positive probability,
including after conditioning on the first letter. This proves strict
positivity of (2) for real \(s>1\) on the positive integers.

## 4. Envelopes

On the positive integers
\[
 \frac{D(y)}y=\sup_{x,n:\ T^n x=y}\frac{U_n(x)}x,\qquad
                    \limsup_{y\to\infty}\frac{D(y)}y=M ,
\]
where \(U_n\) is the partial product through n departures.
These are the elementary identities of INTEGER_EIGEN §7. A positive
limsup uses bounded x by \(U_n\le1\), then a fixed x along a
subsequence. Conversely follow any escaping path, using the positive
limit of \(U_n\) from DYNAMICS_RIESZ §2.

Fix \(0<\delta<1\). Outside an event of probability
\(O_{\epsilon,\delta}(y^{-\delta(1-\epsilon)})\), uniformly in y,
we have \(K+A_0+B_0\le y^\delta\). Thus all aligned sources in (8)
are positive and at least \((y-y^\delta)y^{-\delta}\). On this
good event,
\[
       D(y)\le A(e,y)\le
           \max\!\left(y^\delta,(y+y^\delta)
                \sup_{x\ge (y-y^\delta)y^{-\delta}} D(x)/x\right)
           \le (M+o(1))y .                                       \tag{10}
\]
The supremum is over positive integers. The estimate holds under
the conditional law in (2) as well.

For \(1<s<2\), (9) and (4) show that
\(1_{\{A<\infty\}}(A/y)^{2-s}\) is uniformly integrable, by taking
a slightly higher moment still below one. Equation (10) gives the
upper envelope, with equality in the limit wherever \(D(y)/y\to M\).
For \(s>2\), (10) gives the lower envelope, while \(A\ge D(y)\)
gives the reverse bound on those sequences when \(M>0\).
This proves (1).

## 5. Lean scope

[DynamicsTrace.lean](DynamicsTrace.lean) checks the residue class
packing bound for the scaled integer intercepts and the summable
majorant for strict powers of the tail in (7). The path comparison,
holomorphic family, and envelope theorem are written proofs.
