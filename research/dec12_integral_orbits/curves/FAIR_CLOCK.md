# Descent from a moving real polynomial, controlled by one coefficient

**Proposed theorem using the ordinary inverse Weyl inequality.** Let
\(T(2b)=b,\ T(2b+1)=3b+2\), \(Q_j(x)\) the odd count before date j,
\(\gamma=\log_2 3,\ \nu=1-\gamma/2>0\). Use \(M\) integral and
\(L=\log_2 M\). Let \(1\le r\le d\) be fixed.

Fix \(\rho\in(0,r]\), a horizon \(U<\rho/\nu\), and any
\(\epsilon>0\). There are \(\delta,\sigma>0\) such that for every
sufficiently large M and **every real polynomial**
\[
 P(v)=\sum_{i=0}^d a_i v^i,\qquad
      M^{\rho-r-\delta}\le |a_r|\le M^{\rho-r+\delta},             \tag{1}
\]
all but \(O(M^{1-\sigma})\) integers \(1\le v\le M\) satisfy
the following. Every positive integer x with \(|x-P(v)|\le M^\delta\)
has
\[
 \max_{0\le j\le UL}\left|Q_j(x)-\tfrac12 j\right|\le\epsilon L,
 \qquad
 \max_{0\le j\le UL}\left|\log_2(T^j x/x)+\nu j\right|
                                                    \le\epsilon L. \tag{2}
\]
**No bounds on any of the other coefficients** are needed. Even
coefficients of degrees above r can change arbitrarily with M.
The exponent \(\rho\) is the range of a single monomial on the
logarithmic scale. The size of the polynomial itself can be much
larger. In particular, at \(\rho=r\), for any fixed \(\tau>0\)
we have descent by a factor \(M^{r-\tau}\) within
\((r/\nu)\log_2 M\) steps on the stated complement, with adjusted
positive \(\delta,\sigma\).

The case \(0<\rho<r\) of the first assertion is related to
[Contact times §2](CONTACT_TIMES.md). At \(\rho=r\) that argument
alone allows a permanent ascent from the start. We treat this
endpoint by counting nonsingular preimages modulo a **varying**
denominator. The proof of (2) does not use the Subspace Theorem
or an estimate for perturbed rotations.

For comparison, [PR 230, polynomial inputs](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md)
and [PR 233, branches](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/BRANCHES.md)
give finer limit laws for fixed rational polynomials using additional
inputs. Here the coefficients are real, the approximation width and
the saving in the exceptional count are powers, and the assertion
is uniform. A consequence is simultaneous typical descent for
**every** allowed rounding at almost all parameters in any sample
of \(M^{1-o(1)}\) distinct parameters, including the primes up to M.

## 1. The uniform polynomial residue bound

The following statement is on a sequence of M tending to infinity.
Fix a positive gap h. Suppose a degree at most d real polynomial
\(G(v)=\sum b_jv^j\) has
\[
                  M^{-r+h}\le |b_r|\le M^{o(1)}.                 \tag{3}
\]
Take \(n=(s+o(1))L\), \(Q=2^n\), where \(0<s<s_0(d,h)\).
For **any** \(M^{1-o(1)}\) parameters, attach an arbitrary
integer \(z_v\) within \(M^{o(1)}\) of \(G(v)\). Then the number of
residues \(z_v\bmod Q\) represented is
\[
                            Q M^{-o(1)}.                          \tag{4}
\]
Uniformity of the small errors across the selected sample is understood.

Suppose instead that only \(Q^{1-c}\) residues occur for fixed
\(c>0\). As in [Contact times §3](CONTACT_TIMES.md), the sequence
\(G(v)/Q\bmod1\) on **all** M parameters fails
\(M^{-3s}\)-equidistribution. Indeed on the selected parameters it
lies in at most \(Q^{1-c/2}\) arcs of length \(2/Q\) for large M.
Some such arc then has mass at least \(Q^{-1+c/2}M^{-o(1)}\)
in the full average. Use the tent majorant with shoulders
\(1/Q\) wide.

By [Green and Tao, Proposition 4.3](https://arxiv.org/pdf/0709.3562#page=20)
and conversion from binomial to monomial coefficients,
\[
          G(v)/Q=b_0/Q+F(v)/D+R(v),\qquad
       F\in\mathbb Z[v],\quad R(0)=F(0)=0,                        \tag{5}
\]
where for a constant \(K\ge2\) depending only on d
\[
          1\le D\le M^{Ks},\qquad
          |[v^j]R|\le M^{-j+Ks}\quad (1\le j\le d).
\]
Remove any common factor of D and the coefficients of F.
Take \(2(K+1)s<h\) and \(4(K+1)s<1\). The order r coefficient
of F is nonzero by (3). Also
\[
             D^{-1}\le |b_r|/Q+M^{-r+Ks}\le M^{-s+o(1)}.          \tag{6}
\]
A small denominator could invalidate (4). This is where the upper
bound on \(|b_r|\), rather than a bound on the leading coefficient,
enters.

### Polynomial fibres modulo D

For any fixed \(\zeta>0\), except on a fraction
\(O(M^{-\zeta/\max(1,d-1)+o(1)})\) of residues v modulo D,
\[
                        \gcd(F'(v),D)\le M^\zeta.                 \tag{7}
\]
Moreover on this good set each residue of F has at most
\(M^{3\zeta+o(1)}\) preimages. All constants are independent of F.

For the first assertion the linear case is immediate. Otherwise
fix \(p^e\mid D\) with p prime and \(e>0\). The minimum valuation
\(h_p\) of the coefficients of \(F'\) is at most \(v_p(d!)\),
since some nonconstant coefficient of F is a p-unit.
For \(e>h_p\) the roots of \(F'\) modulo \(p^e\) occupy at most
\(d-1\) classes modulo \(p^l\), \(l=\lceil(e-h_p)/(d-1)\rceil\).
Otherwise interpolate the polynomial \(p^{-h_p}F'\) at d of the
roots distinct modulo \(p^l\). Each Lagrange denominator has
valuation at most \((d-1)(l-1)<e-h_p\). Every coefficient would
be divisible by p, impossible. Using the trivial bound for
\(e\le h_p\) and multiplying by the Chinese remainder theorem,
the fraction with \(b\mid F'(v)\), for any \(b\mid D\), is at most
\[
               d^{\omega(b)}(d!/b)^{1/(d-1)} .
\]
Sum over \(b>M^\zeta\). The elementary subpower divisor bound
gives (7) since D has polynomial size in M. For clarity,
\(\prod_{p^e\parallel D}(e+1)d\le M^{o(1)}\): for any fixed
\(\lambda>0\), large primes have \((e+1)d\le p^{\lambda e}\)
and the finitely many smaller primes cost a power of \(\log M\).

For the second assertion specify the divisor in (7), at a
subpower cost. Fix \(p^e\parallel D\), and let j be the exponent
of this prime in the divisor. For \(j=0\) there are at most d
solutions to \(F(v)=a\bmod p^e\) with derivative prime to p.
There are at most d roots modulo p, and two different lifts of
the same root would have
\(v_p(F(v)-F(w))=v_p(v-w)<e\) by polynomial expansion.
For \(1\le j<e\), in a fixed class modulo \(p^{j+1}\) two such
solutions must be congruent modulo \(p^{e-j}\). The first order
term in their difference has strictly smaller valuation than
all higher terms. Hence there are at most \(p^{j+1}p^j\le p^{3j}\)
solutions. For \(j=e\) the trivial bound suffices. Multiply these
bounds to get the claimed fibre estimate.

### Completing the residue argument

Split the parameter interval into consecutive groups of D, dropping
a final fragment of size \(<D\). On any such group R changes by
\(O_d(D M^{-1+Ks})=o(1/Q)\), by differentiating (5). Thus for each
target residue \(z_v\bmod Q\), the values \(F(v)/D\bmod1\) under
consideration lie on a translated arc of length \(M^{o(1)}/Q\)
on that group. It contains at most \(1+D M^{o(1)}/Q\) grid points
up to a constant factor. By (6)–(7), among the good parameters
the fraction per target is at most
\[
           O((D^{-1}+M^{o(1)}/Q) M^{3\zeta+o(1)})
                           \le Q^{-1}M^{3\zeta+o(1)} .
\]
Take \(3\zeta<cs/2\). The bad parameters, the last fragment and
the union for \(Q^{1-c}\) targets then total at most
\(M^{1-c'}\) for some \(c'>0\), contrary to the sample size.
This proves (4).

## 2. The deterministic clock argument

We prove (2) by contradiction. Failure of the uniform assertion gives
a sequence of polynomials with \(M\to\infty\),
\(|a_r|=M^{\rho-r+o(1)}\), at least \(M^{1-o(1)}\) violating parameters,
and a chosen launch at each violating parameter with
\(|x-P(v)|\le M^{o(1)}\).

We can require uniformly on this sample that
\(x\ge M^{\rho-o(1)}\), losing a negligible fraction. Indeed at most
\(O_d(M^{1-\xi/(2d)})\) parameters can have
\(|P(v)|<M^{\rho-\xi}\) for fixed \(0<\xi<\rho\).
Otherwise pick \(d+1\) such parameters mutually spaced by at least
\(M^{1-\xi/(2d)}\) by greedy deletion. Interpolating \(P(Mt)\)
at the normalized points in \([0,1]\) bounds the r-th coefficient
by \(O_d(M^{\rho-\xi/2})\), contradicting its size. Decrease \(\xi\)
slowly to zero.

By the finite net argument in [Contact times §5](CONTACT_TIMES.md),
we may pass to a subsequence and keep \(M^{1-o(1)}\) violating
parameters on which the following limit holds uniformly:
\[
 \frac{\gamma Q_{\lfloor tL\rfloor}(x)-\lfloor tL\rfloor}{L}
                   \longrightarrow f(t)\qquad(0\le t\le U).
\]
Write \(g(t)=(f(t)+t)/\gamma\).

Suppose t is a running minimum of f, \(t<U,\ f(t)>-\rho\).
Since \(f(0)=0\), we have \(f(t)\le0\). Freeze the value of
\(q=Q_{\lfloor tL\rfloor}(x)\), with \(O(L)\) choices. Then by
the exact affine equation, as in [Contact times §3](CONTACT_TIMES.md),
\[
     T^{\lfloor tL\rfloor}x=\lambda P(v)+O(M^{o(1)}),
              \qquad \lambda=3^q 2^{-\lfloor tL\rfloor}.
\]
The relevant coefficient of \(G=\lambda P\) has magnitude
\(M^{\rho+f(t)-r+o(1)}\), so (3) holds with any fixed
\(0<h<\rho+f(t)\), **even at \(t=0,\ \rho=r\)**.
By (4), any sufficiently short fixed interval of length \(s>0\)
in the limiting time scale beginning here must have
\[
                         g(t+s)-g(t)=s/2 .
\]
Otherwise all these parameters would have shortcut words in
the interval with limiting odd fraction different from one half.
By the binomial entropy bound there would be exponentially fewer
than \(2^{\lfloor sL\rfloor}\) words, contradicting (4) by the
bijection between words and residues. This applies for each
sufficiently small fixed s with \(t+s\le U\).

Starting at zero, extend the line \(f(t)=-\nu t\) to the right.
An endpoint before U is a running minimum above \(-\rho\), so the
preceding conclusion extends the line farther. Thus this line
holds throughout. Since the affine corrections are nonnegative,
every state up to that time is at least
\(M^{\rho-\nu U-o(1)}\), by the launch bound and the homogeneous
multiplier. Hence the total log correction is \(o(1)\) by summing
\(O(L)\) terms. Both errors in (2) are now \(o(L)\), a contradiction.

## 3. A word version

Fix any binary word w of length k. In (2) one can require in addition
that in **every** interval inside the same horizon, the number of
copies of w in the shortcut parity word differs from
\(2^{-k}\) times the number of possible positions by at most
\(\epsilon L\), changing \(\delta,\sigma\) if needed.
Overlaps are counted. Indeed a contrary sequence gives the same
limiting line by the proof just given. All times on that line
are running minima, with the common choice
\(h=(\rho-\nu U)/2>0\). Cut the horizon into a fixed mesh of
equal positive length below \(s_0(d,h)\), chosen sufficiently
small in terms of \(\epsilon\). Two partial boundary cells have
negligible cost relative to the required violation, and the lost
positions between cells contribute \(O(1)\) for fixed k and mesh.
Thus on \(M^{1-o(1)}\) parameters the frequency deviates by a
fixed positive amount on one common cell. There are only
\(2^{(1-c)n}\) such words of length n for some \(c>0\):
split the positions by their class modulo k. In each class
a uniform random word gives independent indicators of mean
\(2^{-k}\), so the binomial tail estimate and a union bound apply.
Freeze q at that cell's left endpoint and apply (4) once more.

There is also a stronger support statement. For a sample of
\(M^{1-o(1)}\) parameters with a chosen admissible start at each,
under the asymptotic version of (1) with \(\delta=o(1)\),
every fixed interval of limiting length \(s<s_0(d,h)\) inside
\([0,U]\) has \(2^{sL-o(L)}\) distinct words if \(s>0\).
Take a common limiting profile on a subfamily as above and use
(4). This conclusion allows the sample to be selected by
looking at the entire future.

The restrictions on \(\rho\) are important. For \(\rho>r\)
a prefix of length near \((\rho-r)L\) can be prescribed by a
multiple of a power of two, as in [Contact times](CONTACT_TIMES.md).
Even for \(\rho=r\), the power saving does not control a single
exceptional positive integer through arbitrarily many departures.
