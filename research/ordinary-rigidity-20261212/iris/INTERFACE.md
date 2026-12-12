# Exact leading constants at interfaces of orbit labels

**Proposed written theorem.** Let \(T(2x)=x,\ T(2x+1)=3x+2\) on positive
integers and put
\[
                 \gamma=\log_2 3,\qquad \mu=1-\gamma/2 .
\]
Take a label \(f\) with values in a finite or countably infinite set E.
Assume \(f(Tx)=f(x)\) above a fixed bound. Assume every label has
a natural density \(p_a\) and \(\sum_a p_a=1\). In particular this
applies to the actual ordinary components, by the inputs in
[INDEPENDENCE §5](../marks/INDEPENDENCE.md).

For \(x\) uniform on \([X,2X)\) and \(m=\log_2 X\),
\[
 \boxed{\displaystyle
 \sqrt m\,\Pr\{f(x)=a,\ f(x+1)=b\}
        \ \longrightarrow\ 2\sqrt{\mu/\pi}\,p_a p_b\,H(1)
                                  \qquad (a\ne b) .}              \tag{1}
\]
Here
\[
 H(h)=\lim_{t\to\infty}
 2^{-t}\sum_{0\le n<2^t}|Q_t(n+h)-Q_t(n)| ,
\]
where \(Q_t\) counts odd departures in t steps, with the parity rule
also used on signed integers. The limit is finite and \(H(h)\ge1\)
for every nonzero integer h. One can replace \(x+1\) in (1) by
\(x+h\) and \(H(1)\) by \(H(h)\). Thus for a binary label of mean p
the exact constant for either direction of change combined is
\(4\sqrt{\mu/\pi}\,p(1-p)H(1)\).

We prove considerably more. At leading order **only two distinct
labels occur in any fixed finite list** of nearby inputs, even
allowing different grades. The shape of their partition and the
distribution of the low binary digits are determined entirely by
the finite parity dynamics. The identities of the two labels have
the law of two independent samples conditioned to be different.
The result permits a fixed number of low defects in f. It does
not imply uniqueness of the component.

We use [ARCSINE (2)](../marks/ARCSINE.md), the
[PR222 mixed-family estimate (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md),
and the two-arm case of
[PR212 coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
The challenge is to get a small enough error from a limit theorem
with no specified rate. We stop the low digits when the grade range
is unusually large compared with the square root of the number of
digits used. This pays for replacing a sparse progression by a
whole interval without needing joint mark estimates on progressions.

## 1. The capacities of cuts

Fix finitely many arms \(X_i=3^{g_i}x+b_i\) for \(i\in I\), with
nonnegative integer grades and signed integer offsets. Use independent
fair low bits of x for the definitions in this section. All tests
at date t use only \(x\bmod 2^t\), so they also make sense on
ordinary lifts. Write \(\mathcal F_t\) for these bits,
\[
 G_i(t)=g_i+Q_t(X_i),\qquad
 r_t=\max_i G_i(t)-\min_i G_i(t).
\]
At \(x=r+2^t v,\ 0\le r<2^t\), the state is exactly
\(3^{G_i(t)}v+B_i(t)\). Two arms are joined if both the grade and
the intercept agree. They then stay joined. Denote by L the date
when all arms are joined. By the mixed-family estimate,
\[
                          \Pr(L>t)\ll (1+t)^{-1/2}.                \tag{2}
\]
Here constants can depend on the fixed family. We also use its
uniform two-arm version. For arms \(3^{u_i}v+c_i\), if at a common
real center \(\beta\) we have \(|c_i-3^{u_i}\beta|\le B\), the
failure probability by date t is at most
\[
              C(1+|u_1-u_2|+\sqrt{\log(2+B)})/\sqrt{1+t}.         \tag{3}
\]

Each \(G_i(t)-t/2\) is a martingale. For \(D_t=G_i(t)-G_j(t)\),
the next change is either zero or a fair sign, as determined
by the prefix. Thus \(\mathbb E D_t^2\ll\sqrt{1+t}\) by summing
(2). Since \(D_t=0\) on \(L\le t\), Cauchy–Schwarz gives
\[
        \mathbb E r_t^2\ll\sqrt{1+t},\qquad \mathbb E r_t\ll1 .   \tag{4}
\]
For each nonempty \(J\subseteq I\),
\(M_J(t)=\max_{i\in J}G_i(t)-t/2\) is a submartingale whose
expectations are bounded above by (4).

For a nonempty proper \(S\subset I\) set
\[
        c_S(t)=\big(\min_{i\notin S}G_i(t)-\max_{i\in S}G_i(t)\big)_+ .
\]
These are the lengths of all the gaps, indexed by the arms on
their lower side. Thus \(\sum_S c_S(t)=r_t\), and
\[
        \sum_{S\supseteq J} c_S(t)=M_I(t)-M_J(t)
                                      \qquad(\varnothing\ne J\subseteq I).
\]
By finite inversion the expressions
\[
                  K_S(C)=\lim_{t\to\infty}\mathbb E[1_C c_S(t)]   \tag{5}
\]
exist for every binary cylinder event C. Indeed the corresponding
expectations for each M are eventually nondecreasing and bounded
above, since those on the complement are eventually nondecreasing
as well. These consistent finite measures on prefixes define finite
measures on the infinite tape. Write \(K_S=K_S(\Omega)\).

The same limits hold with the time in (5) replaced by a bounded
stopping time \(\tau\ge t_0\), with error \(o(1)\) as \(t_0\to\infty\),
**uniformly in \(C\in\mathcal F_{t_0}\)**. For each M and any
deterministic date past the upper bound of \(\tau\), the expected
increase after \(\tau\) on C is nonnegative, and bounded by the
total expected increase after \(t_0\), by optional sampling.
Now use the same finite inversion. The uniformity implies total
variation convergence on these prefix spaces.

For two arms \(\sum_S K_S=\lim_t\mathbb E|D_t|\). This is the
harmonic capacity of the pair, expressed as the initial absolute
grade gap plus the expected number of mixed departures from gap
zero. Indeed precisely these departures give positive conditional
drift, of size one, to the absolute gap. This agrees with Leen's
capacity in the notation of
[PR214, exact merger gauge](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/EXACT_MERGER_GAUGE.md).
In the equal-grade case of displacement \(h\ne0\), identical
parities persist until the first \(v_2(h)\) halvings of the
difference, with odd multipliers possibly interspersed. The next
departure is mixed. This proves the assertions about \(H(h)\).

## 2. Statement for every pattern

Take x uniform on the integers of \([cX,CX)\), with fixed
\(0<c<C<\infty\), and use the same arms as in §1. Take any
\(k=k(X)=o(m)\) of the lowest binary digits. The following
asymptotic equality of measures holds **in total variation**,
on the joint space of the k digits and all nonconstant
label patterns:
\[
 \begin{split}
 &\sqrt m\,\Pr\{x\bmod2^k\in\cdot,\ (f(X_i))_{i\in I}\in\cdot,\
                                  (f(X_i))_{i\in I}\text{ nonconstant}\}\\
 &\qquad =
 2\sqrt{\mu/\pi}\sum_S K_S|_{\mathcal F_k}\otimes
          \sum_{a\ne b} p_a p_b\,\delta_{a\text{ on }S,\ b\text{ off }S}
       +o(1).                                                     \tag{6}
 \end{split}
\]
A prescribed two-label pattern occurs twice on the right,
once in each orientation of the cut. This gives (1). In particular
the coefficient for any change in the family is
\[
                2\sqrt{\mu/\pi}\,
                  (1-\textstyle\sum_a p_a^2)\sum_S K_S .
\]

One may also use arms \(2^{e_i}3^{g_i}x+b_i\) with fixed nonnegative
\(e_i\), by taking the first \(e_i\) steps of each before forming
the capacities. This leaves the arm
\(3^{g_i+Q_{e_i}(b_i)}x+T^{e_i}b_i\). All the initial passages
are safely above the cutoff for large x.

## 3. The diffusive comparison on full intervals

For now let E be finite. If y is uniform on an interval of N
consecutive integers with \(y\asymp N,\ n=\log_2 N\), and
\(0\le d\le B\sqrt n\) is integral with B fixed, then for \(a\ne b\)
\[
 \Pr\{f(y)=a,\ f(3^d y)=b\}
     =p_a p_b\,\operatorname{erf}(\sqrt{\mu}\,d/\sqrt n)+o(1).    \tag{7}
\]
This is uniform for fixed height comparison constants. Here
\(\operatorname{erf}(s)=(2/\sqrt\pi)\int_0^s e^{-u^2}\,du\).

To prove (7) set \(l=\operatorname{nint}(d/\mu)\),
\(j=\lfloor\gamma l\rfloor\), \(\lambda=3^l2^{-j}\in[1,2)\).
Add a uniform independent \(\theta\in[0,1)\) to y. We first show
that \(f(3^dy)\) can be replaced with \(f(\lfloor\lambda(y+\theta)\rfloor)\)
at cost \(o(1)\). Write \(y=r+2^j w\) and take the first j steps
of \(3^dy\). For fixed r and \(\theta\) the resulting arm and the
proposed replacement are
\[
       3^{d+Q_j(3^dr)} w+T^j(3^dr),
       \qquad 3^l w+\lfloor\lambda(r+\theta)\rfloor .
\]
The intercepts have log size \(O(1+j+d)\). Averaged over r the
grade gap has mean absolute size \(O(1+\sqrt j)\), since
\(d+j/2=l+O(1)\), multiplication by \(3^d\) permutes binary
residues, and the parity word is uniform there. The distribution
of r differs from uniform by \(O(2^j/N)\) in total variation.
Apply (3) for \(\lfloor n/3\rfloor\) further digits in w. The cost
of transferring each test to the interval of w is
\(O(2^{j+n/3}/N)\) by complete periods. The total error tends to
zero. All marks are recovered because the values in the tested
runs stay large by the halving bound.

On each octave of \(y+\theta\), rotation by \(l\gamma\) on the log
circle now gives exactly the desired second coordinate, except
for possible division by two to stay in the octave. Dividing the
real coordinate by two before rounding preserves the label of
its integer part except for an adjacent change. Such changes have
probability \(O(n^{-1/2})\) by (3), since the real coordinates on
each octave have density \(O(1/N)\). There are only boundedly many
octaves.

Apply [ARCSINE (2)](../marks/ARCSINE.md) on each octave, to all
complex linear combinations of label indicators, and polarize.
For any two such indicators the rotated product integral is
\[
   p_a p_b + (1_{a=b}p_a-p_a p_b)
                      \operatorname{erfc}(\mu^{3/2}l/\sqrt n)+o(1).
\]
The height parameter of any octave differs from n by \(O(1)\).
The formula also holds for normalized integration on a fixed
subinterval with a bounded density. Indeed the product is bounded
and changes by \(o(1)\) in \(L^1\) upon a single further rotation
of the integration variable, by the one-rotation estimate of
ARCSINE §5. Every weak-* limit is therefore constant by irrationality.
This suffices for our finitely many subintervals with the log
Jacobian, even for varying endpoints by subsequence compactness
and boundedness. Finally
\(\mu^{3/2}l/\sqrt n=\sqrt\mu\,d/\sqrt n+o(1)\).
This proves (7) by passing to subsequences with \(d/\sqrt n\)
convergent. No convergence rate in (7) is needed.

## 4. Finding a favorable prefix

Fix a large \(A>1\). For small \(\eta>0\) and a fixed integer
\(J\ge1\), use the deterministic dates
\[
        t_1=\lfloor 2^{1-J}\eta m\rfloor,\quad
        t_j=2^{j-1}t_1\quad(1\le j\le J).
\]
Stop at the first of these dates with \(r_t\ge A\sqrt t\). Call
this a success. If none exists stop at \(t_J\) and call it a miss.
Write \(\tau\) for the resulting date. We can make
\[
                     \limsup_{m\to\infty}
                       \mathbb E[r_\tau\,;\,\text{miss}]           \tag{8}
\]
arbitrarily small by increasing J at fixed A. This works for
every fixed positive \(\eta\) with the **same** choice of J.

Here are details. At every t define residuals
\(R_i=B_i(t)-3^{G_i(t)}r/2^t\), for \(r=x\bmod2^t\).
For parity e at the next departure their updates are
\(R'_i=(3^eR_i+e)/2\). Each parity is marginally fair given the
past. By subadditivity of the square root,
\(\mathbb E\sqrt{|R'_i|}\le\chi\mathbb E\sqrt{|R_i|}+1\)
with \(\chi=(\sqrt{1/2}+\sqrt{3/2})/2<1\). In particular
\[
             \Pr(\max_i |R_i|>t^{20})\ll t^{-10}.                  \tag{9}
\]

Consider a pair, put \(D_t=G_i(t)-G_j(t)\), and fix \(0<u<1\).
On a prefix at t with \(u\sqrt t\le |D_t|\le A\sqrt t\) and the
good residual bounds in (9), the conditional probability of
\(|D_{2t}|> A\sqrt{2t}\) is bounded below by \(c(A,u)>0\) for all
large t. To see this, use the smaller-grade state as the Haar
variable in the unread bits. The other state equals
\(3^{|D_t|}\) times this variable plus an ordinary integer of
absolute value at most \((1+3^{|D_t|})t^{20}\), by cancellation of
the common center. The coalescing path theorem cited above applies
on the next t steps. Along every subsequence with
\(|D_t|/\sqrt t\) converging in \([u,A]\), the normalized absolute
gap at the end has the law in the limit of a Brownian motion of
variance rate \(1/2\), started at that limit and absorbed at zero.
The mass above \(A\sqrt2\) is continuous and strictly positive
on this compact range, by reflection. This proves the uniform
assertion.

Let \(E_j\) be no success by \(t_j\), and
\(U_j=\mathbb E[|D_{t_j}|1_{E_j}]\). In passing from t to \(2t\),
\(t=t_j\), the expected gain of the absolute gap on \(E_j\)
is at most its unconditional expected gain, by submartingality.
A success removes at least a fixed fraction \(c'>0\) in conditional
expectation of the current gap on the good prefixes just considered.
Smaller gaps have total weight \(O(u)\) by (2), and the bad residual
weight is \(o(1)\) by (9). Thus
\[
 U_{j+1}\le(1-c')U_j+c'O(u)+
             \mathbb E|D_{2t}|-\mathbb E|D_t|+o(1) .
\]
The constant in \(O(u)\) is independent of A and u. For fixed J
the summed unconditional gains tend to zero by (4) and monotonicity.
Taking u small and then J large proves (8), since the range is
bounded by the sum of all pair gaps.

We also have, for \(B>A\),
\[
              \mathbb E[r_\tau\,;\,r_\tau>B\sqrt\tau]\ll J/B       \tag{10}
\]
by summing (4) over these dates.

## 5. Paying for the passage to a full interval

The law of all low bits through \(t_J\) on the actual population
differs from the fair law by \(O(2^{t_J}/X)\) in total variation.
We take \(0<\eta<1/10\). Given a stopped prefix at \(t=\tau\), the
ordinary variable \(v=(x-r)/2^t\) is uniform on an interval of
\(V\asymp X/2^t\) consecutive integers of size comparable to V.
Stopping is essential here, since no unread digits were tested.

All original arms stay above the fixed cutoff through t and a
further \(\lfloor m/3\rfloor\) dates. On a prefix with \(L\le t\)
the labels are constant. On any other prefix with good residuals
as in (9), (3) and the union bound give conditional probability
of a nonconstant pattern at most
\[
               C\frac{r_t+\sqrt{\log m}}{\sqrt m}+O(2^{m/3}/V).
                                                                    \tag{11}
\]
For this application take the common center \(r/2^t\). By (2),
\(\sqrt{\log m}\Pr(L>t_1)=o(1)\). Thus after multiplying by
\(\sqrt m\), the total mass of nonconstant patterns on misses
and on excess ranges \(r_t>B\sqrt t\) is bounded by a constant
times (8) and (10), up to \(o(1)\). Bad residuals at any of our
dates also cost \(o(1)\) by (9).

On a retained success prefix, compare any two arms ordered by
increasing grade. Their current states are
\[
                y=a v+b,\qquad 3^d y+h,\qquad
                a=3^g,\quad 0\le d\le r_t ,
\]
where \(g\le t+O(1)\), \(b\) and h have size at most \(\exp(O(t))\),
and \(y\asymp aV\). The latter holds since
\(b/a=r/2^t+O(t^{20})\) by the residual bound.
Choose independently a uniform integer \(i\in[0,a)\), replacing
the pair by
\[
                              y+i,\quad 3^d(y+i).
\]
The variables y and \(3^d y+h\) each have odd slope in v. Therefore
their first \(\lfloor m/3\rfloor\) bits are each uniform up to
\(O(2^{m/3}/V)\) in total variation. For **each fixed i**, apply
(3) separately to the displacements i and \(3^di-h\), both of
size at most \(\exp(O(t))\). Averaging over i costs
\(O(\sqrt{t/m})\) in probability. No simultaneous fusion of an
interval of offsets is required. The new first variable is exactly
uniform over an interval of length \(aV\).

With \(n=\log_2(aV)=m+O(t)\), (7) now applies since B is fixed.
All constants multiplying \(\sqrt{t/m}\) above are independent
of A, B and J. For any prescribed distinct colors \(\alpha,\beta\)
on the pair, the conditional probability is therefore
\[
       2\sqrt{\mu/\pi}\,p_\alpha p_\beta\,\frac{d}{\sqrt m}
      + O\!\left(\sqrt{t/m}+
             (\eta+B^2\eta)\frac{r_t}{\sqrt m}\right)+o(1).        \tag{12}
\]
We used the Taylor error \(O(z^3)\) at
\(z=\sqrt\mu\,d/\sqrt n\), with \(z^2=O(B^2\eta)\). The \(o(1)\)
is uniform on these prefixes by (7) at fixed parameters. Crucially
\(\sqrt t\le r_t/A\) on every retained prefix.

## 6. One change in grade order

Sort the arms at the stopping time in nondecreasing grade order,
breaking ties by index. Let W be the number of adjacent changes
of color in this order, and Z the indicator that the colors of
the two extreme arms differ. We have \(W-Z\ge1_{\{W\ge2\}}\).
By (12) summed over distinct colors, **the leading term cancels**
in the conditional expectation of \(W-Z\), because consecutive
grade gaps sum to the full range. Thus the probability of two or
more changes is at most a constant times the error bound in (12).

For a specified pattern with \(\alpha\) on S and \(\beta\ne\alpha\)
off S, a single change is possible only at the end of the prefix S
or of the prefix \(I\setminus S\) in this order. Its probability
is given by the oriented adjacent comparison (12) at that cut,
up to the error for multiple changes. A tied cut has zero leading
term. In all cases the resulting leading term is
\[
          \frac{2\sqrt{\mu/\pi}}{\sqrt m}p_\alpha p_\beta
                        (c_S(t)+c_{I\setminus S}(t)).
\]
Every pattern with at least three colors has only an error term.

Average with the indicator of an arbitrary test on the lowest k
bits, known by \(t_1\) for all large m. Multiply by \(\sqrt m\).
The uniform \(o(1)\) in (12) costs \(o(1)\) by
\(\Pr(L>t_1)=O(m^{-1/2})\) at fixed parameters. For the remaining
errors use \(\mathbb E r_\tau\le\mathbb E r_{t_J}\ll1\), by the
submartingale property of the range. The cost is
\(O(1/A+(1+B^2)\eta)\). Restoring the cut lengths on all discarded
prefixes costs at most (8), (10) and \(o(1)\), since they are
bounded by the range. Transferring prefix expectations to Haar
costs exponentially little even with weights \(O(m)\).
Apply the optional-time conclusion of (5). The overall error can
be made arbitrarily small by choosing A large, J large after A,
B large after J, and \(\eta\) small after B, then taking m large.
All estimates are uniform on the prefix tests. This proves (6)
for a finite set E.

Finally suppose E is countable. Collapse all colors outside a
finite set into one. The total probability of a change involving
this last color and one retained color is controlled by (6) for
that finite alphabet. To bound patterns with two different omitted
colors, assign every omitted color an independent fair binary
label and all retained colors zero. For every fixed assignment,
the new label has the same invariance cutoff and natural density
at most the omitted mass q, by finite truncation and \(\sum p_a=1\).
Its scaled change probability is bounded uniformly by (2) on the
first \(\lfloor m/3\rfloor\) bits, with the usual negligible
complete-period error. Thus (6) and dominated convergence over the
assignments bound its limiting averaged scaled change probability
by \(O(q)\). Each pattern containing two different omitted colors
gives a change under at least half the assignments. Consequently
the limsup of all discarded mass on the left is \(O(q)\), and
the same bound holds immediately on the right. Sending q to zero
finishes (6).
