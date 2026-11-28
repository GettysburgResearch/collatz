# A real Collatz extension with expanding periodic collars and geometric entrance

Write the positive shortcut map as \(Tn=r_n n+b_n\), with \(r_n=1/2\)
for even \(n\) and \(r_n=3/2\) for odd \(n\). Fix \(0<a<1/2\), put
\(d_n=1/r_n\), and use the half-line \([1,\infty)\). Define closed
collars \(B_n=[n-a,n+a]\cap[1,\infty)\), and open gaps
\(I_n=(n+a,n+1-a)\). On \(B_n\) set
\[
 F(n+u)=Tn + d_n\min(|u|,a-|u|).
\]
On the closure of each gap interpolate affinely from \(Tn\) to
\(T(n+1)\). These values agree at the boundaries. The resulting
continuous piecewise linear map satisfies \(F(n)=Tn\) and
\(F(B_n)\subset[Tn,Tn+a]\subset B_{Tn}\), since \(d_n\le2\).
The folds inside the collars matter, especially at the known cycle.

## Geometric entrance from every gap

For normalized Lebesgue measure on any one gap, the probability of
avoiding the collars at times \(1,\ldots,k\) is exactly
\((1-2a)^k\). Indeed the affine image of \(I_n\) is the open interval
between \(Tn,T(n+1)\), with distinct integer endpoints \(p<q\).
It contains all the complete gaps \(I_p,\ldots,I_{q-1}\), of total
length \((1-2a)(q-p)\). Conditioning on any surviving next gap
gives its normalized Lebesgue measure. Induction proves the formula,
including \(I_1\), where \(p=1,q=2\). The endpoints are null.

Consequently almost every initial condition eventually follows one
specific true positive integer itinerary inside its sequence of collars.
Every escaping integer gives an open set of escaping real points, and
a positive-Lebesgue-measure set of escaping real points forces an
escaping integer. The equivalence uses neither uniqueness of the
positive cycle nor a statistical assumption on integer trajectories.
The survivor set outside all collars can instead contain exceptional
infinite gap itineraries.

## Transverse dynamics distinguish the two integer possibilities

After the first step inside a collar, the nonnegative displacement
\(t\in[0,a]\) obeys
\[
     t_{j+1}=d_{n_j}\min(t_j,a-t_j),\qquad n_{j+1}=T n_j.
\]
If \(n_j\) escapes, its homogeneous height \(H\) gives
\(\prod_{j<k}d_{n_j}=H(n_0)/H(n_k)\). Thus the image of the *whole*
initial collar lies within \(aH(n_0)/H(n_k)\) of \(n_k\). Its width tends
to zero. Distinct forward collars are disjoint. The height identity is
the previously used positive escaping-height input.
[Component height](RANKWISE_MINIMA.md)

If \(n_0,\ldots,n_{q-1}\) is an integer cycle, its positive affine offset
gives \(R=\prod_{j<q}r_{n_j}<1\). The lap equation is \(n_0=Rn_0+B\)
with \(B>0\), since an all-even positive cycle cannot exist. The return
on the right half collar is the full composition of \(q\) tent maps.
It is finite piecewise linear, and on every nondegenerate piece its slope
has magnitude \(R^{-1}>1\). Iterating the return preserves this expansion
on each continuity piece. In particular, only points eventually landing
exactly on a transverse periodic orbit can converge to it. Once close
enough, the distance to the current phase of that orbit multiplies by
exactly the slope magnitude, including at a corner where the two
one-sided slopes have the same magnitude. The convergent points
therefore form a countable set for each transverse periodic orbit.
This covers the ordinary \(1,2\) cycle as well. The outcome differs from
the superattracting integer collars of the Letherman–Schleicher–Wood
entire interpolation.
[Companion entire-map result](../analysis/LSW_REAL_INTEGER_CAPTURE.md)

## A single long-range gap samples each existing basin density

Suppose \(E\) is a complete \(T\)-invariant subset of the positive
integers with natural density \(\delta\). Color each collar by
\(\mathbf1_E(n)\). On a starting gap \(I_n\), let \(v_n\) be the
probability that the eventual first collar has color one. Let \(p,q\)
denote the ordered integer endpoints of its image. Define
\[
 A_n = \frac{\tfrac12\mathbf1_E(p)+
                    \sum_{p<m<q}\mathbf1_E(m)
                 +\tfrac12\mathbf1_E(q)}{q-p},\qquad
 (Pv)_n=\frac1{q-p}\sum_{m=p}^{q-1}v_m .
\]
Splitting the uniform image into the half-endpoint collars,
interior collars and surviving gaps gives exactly
\[
     v=2a A+(1-2a)Pv
       =2a\sum_{j=0}^\infty(1-2a)^jP^j A .
\]
For \(n\to\infty\) one has \(p\asymp n\) and \(q-p\asymp n\). Thus
\(A_n\to\delta\). The operator \(P\) preserves a limit at \(+\infty\)
because \(p\to\infty\). Finite iteration followed by the uniform
geometric tail proves \(v_n\to\delta\), separately on every sequence
of large gaps, even when its neighboring integer colors are fixed
adversarially. The full real basin obtained by including the preimages
of its collars also has asymptotic Lebesgue density \(\delta\), by summing
the gap and collar portions in successive unit intervals.

## Removing the collars gives a recurrent gap chain and a critical crossover

Scale the collar radius as \(a=a_n\) depending on the *starting*
gap. The map for that start uses this same radius throughout. Let
\(n\to\infty\) and suppose \(2a_n\log n\to c\in[0,\infty]\). Then
\[
 \lim_{n\to\infty}v_n(a_n)
  =\delta(1-e^{-c/\mu})+\mathbf1_E(1)e^{-c/\mu},
 \qquad
 \mu=-\int_{1/2}^{3/2}\log u\,du>0 .
\]
Use \(e^{-\infty}=0\). Strict positivity of \(\mu\) follows by strict
concavity of the logarithm, since the interval has mean one. In
particular a fixed positive radius samples \(\delta\) at large gaps,
whereas sending the radius to zero first at any fixed gap samples the
actual color of \(1\).

Here is a stopped-walk proof. Let \(X_j\) have transition \(P\), started
at \(n\). Its state 1 is absorbing. Its logarithmic increments are
bounded in absolute value by an absolute constant. For \(n=2k\) the
possible successors are \(k,\ldots,3k+1\); for \(n=2k+1\) they are
\(k+1,\ldots,3k+1\). Consequently Riemann summation of the Lipschitz
function \(\log u\) on the relevant scaled interval gives
\[
 {\mathbb E}[\log(X_{j+1}/X_j)\mid X_j=x]
   = -\mu+O(1/x).
\]
Fix \(M\) large enough that the drift is at most \(-\mu/2\) on \(x>M\).
Stopping the inequality for the nonnegative potential \(\log X_j\) at
\(X_j\le M\) gives an expected entrance time at most \(2\log n/\mu\).
From the finite set \([1,M]\), repeated minimum successors reach 1 in a
fixed number of steps with a uniformly positive probability. After any
failed attempt of this fixed duration the state remains in a fixed
bounded set, from which the preceding drift bound gives a uniformly
bounded expected next entrance time. Thus \({\mathbb E}_n\tau_1\le
C(1+\log n)\), where \(\tau_1\) denotes first entrance at 1.

Now take \(L=\lfloor\exp(\sqrt{\log n})\rfloor\), and let \(\tau\) be
the first entrance into \([1,L]\). Before \(\tau\) the drift is
\(-\mu+O(1/L)\). The centered stopped sum of logarithmic increments has
second moment \(O({\mathbb E}\tau)=O(\log n)\), by orthogonality of its
bounded martingale differences. Also \(0\le\log X_\tau\le\log L\).
Telescoping yields \(\tau/\log n\to1/\mu\) in probability. From the
previous expectation bound and the Markov property,
\({\mathbb E}(\tau_1-\tau)\le C(1+\log L)=o(\log n)\); in particular
\(\tau_1/\log n\to1/\mu\) in probability as well.

An independent geometric clock \(K\), supported on \(0,1,\ldots\) with
success probability \(2a_n\), realizes \(v_n(a_n)={\mathbb E}A_{X_K}\).
Before \(\tau\) the test \(A\) is uniformly \(\delta+o(1)\). At and
after \(\tau_1\) it is \(A_1=\mathbf1_E(1)\), since \(T1=2\) and \(E\)
is complete. The probabilities of surviving the clock to \(\tau,\tau_1\)
are respectively the expectations of \((1-2a_n)^\tau\) and
\((1-2a_n)^{\tau_1}\). Both tend to \(e^{-c/\mu}\). This follows from
the stopping-time limits when \(c<\infty\), and the exponential upper
bound when \(c=\infty\). The intervening probability therefore vanishes,
proving the formula. At fixed \(n\), the almost sure finiteness of
\(\tau_1\) gives the asserted limit as \(a\downarrow0\).

In this construction a full-support finite invariant conservative
measure equivalent to Lebesgue on the entire half-line is impossible
even if every integer reaches the known cycle. Almost every gap point
enters the forward-invariant collar union and never returns to any gap.
Collars indexed by preperiodic integers are likewise transient.
Recurrence of the surviving gap chain concerns points conditioned on
avoiding capture. The crossover explains quantitatively why that
recurrence can coexist with an arbitrary existing positive-density
integer basin. This model supplies no independent exclusion of a true
positive wandering collar or a nontrivial integer cycle.
