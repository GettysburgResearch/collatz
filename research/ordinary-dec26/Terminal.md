# Fourier decay and digit windows for ordinary terminal corrections

**Explore · PROPOSED, conditional on two analytic inputs in §2.**
This concerns positive ordinary starts with natural sampling. Use
\(T(x)=(3^e x+e)/2,\ e=x\bmod 2\), and write
\[
                  c(x)=\log\left(1+\frac{e}{3x}\right)
\]
with natural log. The observation is the accumulated logarithmic
correction to the multiplicative approximation of the orbit.

For example, stop on the first visit to a fixed positive m and retain
only the starts making that visit. The limiting law of the sum of c
before the visit has Fourier transform
\(O_\epsilon((\log |t|)^{-1/2+\epsilon})\). Almost every point
under the law is normal in every integer base. The same holds after
regular changes of the observation, and there is a total variation
version for growing digit windows. We allow arbitrary invariant
labels, including restrictions to an individual component. There
is also an application to escape, conditional on such a component
existing.

For context [rStation 175][terminal] studies natural terminal
correction laws and gives conditional results on singularity and
exact dimension. Our proof works with finite-source averages and
a single scale chosen from the Fourier frequency. The source-trit
step and the limiting flux argument are adapted from [Source][source]
and [Harmonic][harmonic] of PR #244. None of these statements
determines the mass of an unknown component.

## 1. A uniform version

Let \(B\ge1\) and take a weight \(u:\mathbb N_{>0}\to\mathbb C\)
of modulus at most one, with \(u(Tx)=u(x)\) for \(x>B\). On
its nonzero set take a real observation Z in a fixed compact
interval J, with
\[
              Z(Tx)=Z(x)+c(x)\qquad (x>B,\ u(x)\ne0).           \tag{1}
\]
Extend Z arbitrarily into J elsewhere. Let g be real, twice
continuously differentiable on a neighborhood of J and satisfy
\(\inf_J|g'|>0\). All estimates can depend on J and g. The weak
limit on J
\[
          \nu_u=\lim_{M\to\infty}\frac1M
                       \sum_{1\le x\le M}u(x)\delta_{Z(x)}
\]
exists. Fix \(0<\eta<1\). Uniformly for \(V\to\infty\) and
\(B\le V^{1-\eta}\), for any \(\epsilon>0\),
\[
 \boxed{\left|\int \exp(2\pi\mathrm i V g(z))\,d\nu_u(z)\right|
        \ll_{\eta,\epsilon} (\log V)^{-1/2+\epsilon}.}          \tag{2}
\]
The condition on B allows the data to depend on V. The limit in
ordinary sampling defining each measure comes first.

For \(0\le u\le1\), observe the first s binary digits of
\(\{Vg(z)\}\), with half-open cells, where \(s=o(\log V)\).
The resulting measure on bit strings differs by \(o_\eta(1)\) in
total variation from \(\nu_u(J)\) times the uniform law. This is
an absolute bound, without division by the mass of the label.
The conclusion extends to any fixed digit base by the same proof.

## 2. Analytic inputs

[Inputs](Inputs.md) now gives alternative proofs of both estimates.
We identify the external statements here to keep the dependencies
of the argument in this note separate.

We use the pair bound [Translations (3)](Translations.md), including
its source qualifications. Namely for a uniform launch modulo
\(2^j\) and any fixed integer shift h, the probability of **failure**
to agree in both state and odd count at time j is
\[
                  \ll \sqrt{(1+\log(1+|h|))/j}.
\]
See [Leen v1, Theorem 2.11][leen] as stated in
[Petojević–Tamura v1, Remark 12.14][pt].

For clarity, the only trit estimate needed is the following special
case of joint mixing, taken as stated in [Source §1][source] with
its inputs [rStation 5 v1, Theorem 1][j5] and
[rStation 6 v1, Proposition 3][j6]. For independent positive
geometric letters \(\Pr(A_i=a)=2^{-a}\), put
\[
 S_j=\sum_{i=1}^j A_i,\qquad
 Y_j=\sum_{i=1}^j3^{i-1}2^{-S_i}.
\]
Use the joint mass \(P_j(s,w)\) of
\((S_j,Y_j\bmod 3^{n+1})\), with \(\mathcal U\) averaging the
second coordinate over the three lifts of a residue modulo
\(3^n\). We assume
\[
                 \|(1-\mathcal U)P_{n+1}\|_1\ll_A n^{-A}
                       \qquad(A>0),                                \tag{3}
\]
where the norm sums absolute values. The same estimate holds for
\(P_n\), since
\[
 R(s,w)=P_{n+1}(s,w+3^n2^{-s})
         =\sum_{a\ge1}2^{-a}P_n(s-a,w),\qquad
 P_n(s,w)=2R(s+1,w)-R(s,w).
\]
These identities preserve the bound up to a factor three, since the
shifts commute with \(\mathcal U\). We do not independently verify
the two external estimates.

## 3. Localizing the source-trit argument above a cutoff

Let \(|F(x)|\le1\) and assume
\[
              |F(Tx)-F(x)|\le L/x\qquad(x>B),
                    \qquad S=\max(2,B,L).
\]
For \(Y\ge S\), set \(R=\log_2(Y/S)\). We claim for every
interval \(I\subset[Y,2Y]\), every trit b and every \(A>0\)
\[
 \left|\sum_{x\in I\cap\mathbb N}
        F(x)(\mathbf1_{x\equiv b\bmod3}-1/3)\right|
                 \ll_A Y(1+R)^{-A}.                              \tag{4}
\]
The distance above S determines the available number of steps.
We give details since a bound for exactly invariant labels alone
would not justify the frequency-dependent cutoff.

For odd launches and large R take \(n=\lfloor R/32\rfloor\)
successive odd returns, of total shortcut length s. Launches with
\(s>4n\) force at most n odd departures through \(4n\) shortcuts
and cost \(O(Y e^{-c n})\) by parity lifting and a binomial
tail bound. Indeed even an incomplete interval is covered by at most
\(O(Y/2^{4n})\) whole periods. For shorter clocks, all states
are at least \(Y 2^{-4n}>B\). The mark can be replaced by F of
the terminal odd integer w at cost \(O(n L2^{4n}/Y)\) per launch.

Reading a word of halving counts backwards from w gives the odd launch
\[
                 x=2^s3^{-n}(w-Y_n).
\]
The condition \(w\equiv Y_n\bmod3^n\) is necessary and sufficient
for all the inverse divisions to be integral. In fact, it gives
integrality at three at the launch, hence at each state by propagating
forward. The denominators of the backward states are powers of
three. Each integral inverse \((2^a v-1)/3\) at a positive odd v
is again a positive odd integer with exactly the required halving
count. The source trit b corresponds to
\[
           Y_n\equiv w-3^n2^{-s}b\pmod{3^{n+1}}.
\]

Replace \(x\in I\) by \(2^s3^{-n}w\in I\), losing
\(O(2^{4n})\) launches, since the displacement is at most \(2^s\)
and each ordinary launch occurs only once. Each word with total s
has probability \(2^{-s}\). For fixed s and w the signed count
after this replacement is
\[
            2^s (1-\mathcal U)P_n(s,w-3^n2^{-s}b).
\]
Each trit residue modulo \(3^{n+1}\) occurs for at most
\(O(1+Y 2^{-s})=O(Y 2^{-s})\) candidate w. Sum absolute values
over w and s, then apply (3) at length n. This proves the odd
case of (4). For general x split off its exact power \(2^j\)
for \(j\le R/4\). Replacing the weight by its value at the odd
part costs \(O(L2^j/Y)\) per launch, and the trit is permuted.
Sum the odd case at the reduced scales. Larger valuations cost
\(O(Y2^{-R/4}+1)\). This proves (4).

## 4. Flux and the natural mean

Write \(G(v)=F(\lfloor2^v\rfloor)\) on \(v\ge0\),
\(\beta=\log_2 3-1\), and
\[
   PG(v)=\tfrac12(G(v-1)+G(v+\beta)),\qquad
   D_F(s)=\tfrac12\int_{s-1}^s G(v)\,dv
             -\tfrac12\int_s^{s+\beta} G(v)\,dv.
\]
Separating even and odd inputs on a subinterval I of \([Y,2Y]\)
gives, for large R,
\[
 \int_I F(\lfloor x\rfloor)\,dx=
      \tfrac12\int_I\big(F(\lfloor x/2\rfloor)
                    +F(\lfloor 3x/2\rfloor)\big)\,dx
          +O_A(Y(1+R)^{-A}).
\]
Indeed the odd images sample the trit two on \(3I/2\), up to
bounded endpoint errors. Apply (4) there, and use the
\(L/x\) bound for the step. Partial summation converts this to
\[
          \left|\int_s^{s+h}(G-PG)(v)\,dv\right|
                \ll_A (1+s-\log_2 S)^{-A}
                   \quad (0\le h\le1,\ s\ge\log_2 S+2).         \tag{5}
\]
The left side is \(|D_F(s+h)-D_F(s)|\). Summing at unit
increments and using a higher exponent yields a limit with error
\(O_A((1+s-\log_2 S)^{-A})\), independent of the fractional
part of s.

In fact for a constant \(p_F\) we have
\[
 \lim_{M\to\infty} M^{-1}\sum_{1\le x\le M} F(x)=p_F,\quad
 D_F(s)=\tfrac{1-\beta}{2}p_F
                     +O_A((1+s-\log_2 S)^{-A}).                    \tag{6}
\]
To identify the limit, take any sequence of translates
\(G(s_j+\cdot)\), \(s_j\to\infty\). A subsequence converges
weak-star locally, by boundedness and separability of the test
space. Its limit H satisfies \(H=PH\) almost everywhere by (5)
on all intervals. Iterating n times gives averaging by a binomial
kernel on the translates \(-n+k(1+\beta)\). A shift by
\(1+\beta\) changes the kernel in sum norm by twice its maximal
atom, tending to zero. Thus H has period \(1+\beta\), hence
also period one by its equation. Incommensurability forces constancy
almost everywhere, for example by convolution with smooth tests.
The limit of the flux identifies this constant uniquely as
\(p_F\). This proves the natural mean by change of variables
on any fixed number of last octaves of \([1,M]\), then discarding
the small lower tail. This proves (6).

For \(F(x)=u(x)\phi(Z(x))\) with bounded Lipschitz \(\phi\),
(1) gives the required step bound with L controlled by the Lipschitz
constant, after normalizing the test to have modulus at most one.
By density of these tests in continuous functions on J, this also
establishes existence of \(\nu_u\).

## 5. Oscillation by matched ordinary launches

Let \(h:\mathbb R/\mathbb Z\to\mathbb C\) have modulus at most
one and Lipschitz constant at most \(2^r\), \(r\ge0\).
Use \(F(x)=u(x)h(Vg(Z(x)))\) and \(N=\log_2 V\).
Suppose \(r=o(N)\), and take a parameter
\[
        D\ge r+1,\qquad D\to\infty,\quad D=o(N),\qquad
        Y=V2^{3D},\quad H=\lfloor 2^{4D}\rfloor.
\]
Here H is a number of shifts. In (6) one can take
\(L=C_g V2^r\), so \(s=\log_2Y\) has a margin of at least D
above \(\log_2 S\) for large V.

Consider any subinterval I of \([Y/2,2Y]\). For each integer
\(0\le j<H\), launches x in I and \(x+j\) agree in both
state and count after \(k=\lfloor\eta N/2\rfloor\) shortcut
steps, with at most \(O_\eta(Y\sqrt{D/N})\) exceptions.
This is the pair estimate, covering the full interval by periods
\(2^k\). All the states through this comparison exceed B, since
they are at least \(Y/2^{k+1}\). On agreement,
\[
         u(x+j)=u(x),\qquad
         Z(x+j)=Z(x)+\log(1+j/x)\quad\text{if }u(x)\ne0 .           \tag{7}
\]
Indeed the sum of the c corrections on a k-step word with q odd
departures from x is
\(\log(T^k x/x)+k\log2-q\log3\). This exact identity explains
the choice of logarithmic observation.

In the sum of F over I replace each term by the average over
\(x+j\), with a total endpoint cost \(O(H)\). On agreements
Taylor expansion in (7) replaces the phase inside h by
\[
                     Vg(Z(x))+Vg'(Z(x))j/x
\]
at cost \(O_g(2^r V(H/Y)^2)\) per term. On failures include
the linearized phase anyway at cost at most two. For fixed x the
linearized progression has step magnitude \(\asymp_g 2^{-3D}\)
and total length \(\asymp_g 2^D\). Comparing to the integral
and discarding partial periods shows its mean differs from
\(\bar h=\int_0^1 h\) by
\(O_g(2^{r-3D}+2^{-D})\). Thus
\[
 \frac1Y\left|\sum_{x\in I\cap\mathbb N}
        (F(x)-\bar h u(x))\right|
   \ll_{g,\eta}\sqrt{D/N}+H/Y+2^{r+2D}/V+2^{-D}.
\]
Use partial summation in both integrals defining the flux, and
apply (6) to F and u. We obtain
\[
 \boxed{\left|\int h(Vg(z))\,d\nu_u(z)-\bar h\,\nu_u(J)\right|
       \ll_{A,g,\eta} \sqrt{D/N}+2^{-D}+D^{-A}.}                 \tag{8}
\]
Here the two exponentially small terms involving V are absorbed for
large V. For the first character choose
\(D=N^{\min(\epsilon,1/2)}\) and then large A to obtain (2).
For the digit assertion sandwich any union of s-bit cells on the
circle between Lipschitz minorants and majorants with ramps of width
\(2^{-2s-\sqrt N}\). Their integrals differ by
\(O(2^{-s-\sqrt N})\), uniformly over the union. Apply (8) with
\(r=2s+\sqrt N+O(1)\) and \(D=r+2\). This gives the claimed
total variation estimate.

## 6. Consequences and scope

For a fixed nonnegative u with positive mass, normalize the limiting
measure to probability. For every integer base \(b\ge2\) and
nonzero integer j, (2) bounds the mean squared modulus of
\[
           \frac1n\sum_{l<n}\exp(2\pi\mathrm i j b^l g(z))
\]
by \(O(n^{-1/4})\). Indeed off the diagonal the logarithm of the
frequency is comparable to the larger index for large indices.
Apply Markov and Borel–Cantelli on \(n=k^8\), then interpolate
since consecutive such lengths have ratio tending to one. The Weyl
criterion and countable intersection give normality in every integer
base for \(g(z)\) almost surely.

For a first visit to m set u to zero on a miss and use
\(Z(x)=-\sum_{i<\tau_m(x)}c(T^i x)\) on a hit. These satisfy
(1) with \(B=m\). The sum is uniformly bounded by the dyadic
reciprocal estimate of Boundary §6, also for finite distinct
segments. The estimate there only needs distinct forward k-step
endpoints on the portion used, at a cost of at most k omitted
dates per shell. One can use any invariant weight on this domain.
For a fixed orbit minimum m one can retain just the starts with that
minimum, which is unaffected by the first step above m. Taking
\(g(z)=-z\) gives the stated correction sum. Taking
\(g(z)=m(1-e^z)\) gives the real intercept at the first visit,
since \(3^q2^{-k}x=m e^{Z(x)}\) there.

On an escaping component take
\(Z(x)=-\sum_{i\ge0}c(T^i x)\), convergent and uniformly bounded
by the same estimate, and the indicator of that component for u.
More generally one may use (1) for arbitrary bounded labels above
the cutoff. For example, when the cutoff grows with V, the label
can specify which integers in \([1,B]\) will ever be visited.

**Gap.** The Fourier and digit conclusions hold even if a
nontrivial component has positive mass. Normal points can be
supported by a singular measure. These arguments neither show
absolute continuity nor force the mass of any exceptional component
to vanish.

[source]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/bridge/SOURCE.md
[harmonic]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/HARMONIC.md
[terminal]: https://rstation.ai/problems/collatz/papers/175/v1
[leen]: https://doi.org/10.5281/zenodo.23268751
[pt]: https://arxiv.org/pdf/2611.39424v1
[j5]: https://rstation.ai/problems/collatz/papers/5/v1
[j6]: https://rstation.ai/problems/collatz/papers/6/v1
