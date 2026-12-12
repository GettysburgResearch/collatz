# Dispersion within a ternary residue of the inverse word

**Proposed written theorem.** Use base-two entropy H and put
\[
 h_2(x)=-x\log_2 x-(1-x)\log_2(1-x),\qquad
 \gamma=\log_2 3,\quad 0<\theta<1/\gamma,\quad
 0<\delta<1-\gamma\theta .
\]
Use the bits b, clocks N,r and numerator C of
[PROJECTION](PROJECTION.md). For \(h\ge r\) and \(1-\gamma h/N\to\delta\),
let \(B=(r,C\bmod 3^h)\). Assume N fixed at each stage, (1) of
PROJECTION on the support and
\(H(b)=N h_2(\theta)+o(N)\).
Define
\[
 P(u)=2u(1-u),\qquad
 R(\theta,p)=p+(1-p)h_2\left(\frac{\theta-p/2}{1-p}\right).
\]
Then for every \(0<u\le\min(\theta,1-\theta)\)
\[
 \limsup \frac{H(b\mid B)}N
       \ \le\ W(\theta,\delta,u):=
       \max\left\{\delta h_2(u),
            \ \delta-h_2(\theta)+R(\theta,P(u))\right\}.             \tag{1}
\]
In particular the entropy still missing at a short distance \(\delta\)
from the full real length can be much smaller than \(\delta\).
For fixed \(\theta\ne1/2\) it is \(O_\theta(\delta^2\log(1/\delta))\)
as \(\delta\downarrow0\). This follows by taking \(u=C_\theta\delta\)
with C sufficiently large in (1), since the derivative of
\(R(\theta,p)\) at zero is
\(\log_2(2\sqrt{\theta(1-\theta)})<0\).

## Two independent words in the same observation

Draw b and b' independently **conditional on B**, with their original
conditional law. Thus \(p_i=\Pr(b_i=1\mid B)\) are random parameters.
Let \(p=N^{-1}\sum_i\mathbb E(2p_i(1-p_i))\) be their expected fraction
of differing dates. Then
\[
 \frac1N\sum_i H(b_i\mid B)
     \le h_2\left(\frac{1-\sqrt{1-2p}}2\right).
\]
In fact \(h_2((1-x)/2)=1-\sum_{n\ge1}x^{2n}/((2n-1)2n\ln 2)\)
by integration of its derivative and continuity. Substituting
\(x^2=1-2p\) proves concavity and monotonicity in p. If \(p\le P(u)\),
(2) of PROJECTION gives the first bound in (1) on this subsequence
on letting its \(\epsilon\downarrow0\).

## Encoding the difference and then one word

Let \(z=(C-C')/3^h\). Its entropy is at most \(\delta N+o(N)\)
by (4) of PROJECTION. The starting residues x and x' satisfy
\[
                  x'-x\equiv3^{h-r}z\pmod {2^N}.
\]
The word b together with r and z therefore determines b'. More
importantly, **before** giving bit \(b_i\), its preceding i bits,
r and z already determine whether \(b_i\ne b_i'\). Indeed those
preceding bits determine the residue of x modulo \(2^i\). Its two
lifts differ by \(2^i\), as do the corresponding lifts of x'.
In a given arm the two possible states at time i differ by an odd
number, by the odd numerator of the slope through i steps. This
flips both parities together. This argument is about predictability,
not the probabilities of the two lifts after conditioning on z.

Exchangeability gives expected total \(pN/2\) ones of b on differing
dates, and \((\theta-p/2)N+o(N)\) on matching dates. In particular
every limiting p is at most \(2\min(\theta,1-\theta)\). By the entropy
chain rule, charging one bit on differences and using concavity of
binary entropy on matches, we obtain
\[
 \begin{split}
 H(b)+H(b\mid B)&=H(b,b')\\
      &\le H(r,z)+H(b\mid r,z)\\
      &\le \delta N+N R(\theta,p)+o(N).                             \tag{2}
 \end{split}
\]
In the last expression one can always take subsequential limits
before evaluating R, using \(N^{-1}\mathbb E r\) for \(\theta\) at
finite N. The derivative in p of R at an interior parameter is
\(\log_2(2\sqrt{w(1-w)})\le0\), \(w=(\theta-p/2)/(1-p)\).
Thus if \(p>P(u)\) along the subsequence we have the second bound
in (1). This proves the claim.

## The geometric prefix

Let \(G_j\) be iid positive geometric variables with parameter
\(\theta\), \(D_j=\sum_{i=1}^jG_i\), and
\[
                         Y_r=\sum_{j=1}^r3^{j-1}2^{-D_j}.
\]
Read \(D_r=N\) raw bits in **reverse chronological** order, with ones
at the positions \(D_1,\ldots,D_r\) numbered from one. This gives
\(C=2^N Y_r\) and \(b_0=1\). Conditional on N, b is uniform among
the \(\binom{N-1}{r-1}\) words of weight r with this first bit. For
\[
                 c=\frac{1-\delta}{\gamma\theta}>1
\]
it follows that
\[
 \liminf_{r\to\infty} \frac1r H(Y_r\bmod 3^{\lfloor cr\rfloor}\mid D_r)
                   \ge \frac{h_2(\theta)-W(\theta,\delta,u)}{\theta}.
                                                                    \tag{3}
\]
Indeed restrict to \(|N-r/\theta|\le r^{2/3}\), of probability
tending to one by the variance bound. At each such N, all but
\(o(1)\) conditional mass satisfies (1) of PROJECTION with error
\(O_\theta(N^{3/4})\), by concentration for sampling without
replacement and a union bound. One may also apply the binary iid
bound at bias \((r-1)/(N-1)\) and divide by the probability of
the exact total, of order \(N^{-1/2}\). The restricted entropy is
\(Nh_2(\theta)+o(N)\) by the binomial formula. The observation is
equivalent to the residue of C since N is given. Apply (1) and then
concavity for the mixture with the discarded words. All estimates
are uniform by passing to arbitrary sequences of the displayed N.
For \(\delta=0\) the same (3) holds with \(W=0\), since on typical
words the size bound on C gives only \(2^{o(N)}\) possible integers
in its residue. This last case does not use the Subspace Theorem.

The result concerns the information at a finite depth, before adding
any independent tail. It requires [PROJECTION](PROJECTION.md) and
the indicated Subspace Theorem. The passage to the infinite law is
in [DENSITY](DENSITY.md).

