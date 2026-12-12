# The scalar rate is the moment threshold for the ordinary clock

**Proposed written theorem.** Use either row of [EXPONENTS](EXPONENTS.md)
with population P, scalar comparison L and exponent \(\alpha\).
Let \(X\ge2\), \(h=\log X\), and take a uniform integer
\(x\in[1,X]\). Write
\[
    Z_X=\frac{s(x)-h/\nu}{\sqrt h},\qquad
    \sigma^2=\frac{(\log3)^2}{4\nu^3}.
\]
We only use \(Z_X\) on P. A positive infinite time gives an
infinite moment. Let \(d\) be the natural density of P, positive
by the visiting bound. For the usual basin its existence follows
for example from [PR213, relative landing (1) at threshold 1](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/linear/renewal_landing.md)
by summing the octaves below X.

* For every \(0<p<\alpha\), with \(G\) standard normal,
  \[
        \lim_{X\to\infty}\mathbb E[|Z_X|^p\,;\,x\in P]
                         =d\,\sigma^p\mathbb E|G|^p .              \tag{1}
  \]
* For every \(p>\alpha\) the positive-part moments cannot even
  satisfy a bound by a fixed power of \(\log X\), uniformly in X.

Thus the supremum of the positive orders with bounded normalized
moments equals the decay exponent at 4. The assertion at the
supremum itself is left open. This is a rate-to-moments statement.
Weak Gaussian limits alone do not imply it. It does not establish
that the threshold is positive.

## A uniform clock bound

For any \(0<a<\alpha\) we claim, uniformly in X and \(R\ge1\),
\[
 \begin{split}
 \Pr\{x\in P,\ s(x)>h/\nu+R\}
    &\ll_a \exp(-c_0 R^2/(h+R))+R^{-a},\\
 \Pr\{s(x)<h/\nu-R\}
    &\ll_a \exp(-c_0 R^2/h)+R^{-a}.                               \tag{2}
 \end{split}
\]
The second estimate also holds with any fixed power in the
remainder, independently of \(\alpha\). Use
[PR215, stopped native transfer (1)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md).
It replaces the actual endpoint at time t by an endpoint from
a fresh uniform start m through \(\exp(W_J)\), continued for
\(t-J\) genuine steps. Here
\[
 W_i=h-\nu i+(\log3)(B_i-i/2),\qquad
 J=(t-l)\wedge\inf\{i:W_i\le H\},
\]
with \(B_i\) fair binomial partial sums, \(h>H\ge2,\ t\ge l\ge2\).
The total variation cost is \(O_B(H^{-B}+l^{-B})\) for every B.
Both membership in P and survival beyond t are tests of the
terminal value, because P is invariant and the pair is absorbing.

For the first bound take \(t=\lfloor h/\nu+R\rfloor\),
\(l=\lfloor R/3\rfloor,\ H=\sqrt R\). Bounded R can be absorbed.
By [LATE (1)](LATE.md), using \(\theta=3/4\) and
\(N=\lfloor l/2\rfloor\),
\[
       \sup_{2\le Y\le e^{\sqrt R}}\Pr_{m\le Y}
             \{m\in P,\ s(m)>l\}\ll_a R^{-a}.                     \tag{3}
\]
Indeed the maximum octave mass there is \(O_a(R^{-a})\)
by the one-sided deficit assumption. Multiplying each octave's
reciprocal mass by its upper endpoint and summing geometrically
gives (3), including at a partially filled last octave.
If \(h\le H\), apply (3) directly. Otherwise a height crossing
by \(t-l\) leaves at least l dates, with \(\exp(W_J)\le e^H\),
so (3) applies. Absence of a crossing requires \(W_{t-l}>H\),
which has the stated exponentially small bound by Hoeffding's
inequality.

For the second bound take \(t=\lfloor h/\nu-R\rfloor\),
again ignoring bounded R. If \(t<0\) the event is empty.
When \(0\le t\le\sqrt R\) the bound follows from
\(x\le2^{t+1}\) for each start visiting the pair by t,
since \(h\ge\nu R\). Otherwise take \(l=\lfloor\sqrt R\rfloor\),
\(H=\sqrt R\). For sufficiently large R, \(h>H\). Outside
probability \(O(\exp(-c_0 R^2/h))\), all \(W_j\) through t
exceed \(\nu R/2\), by the maximal bounded-increment estimate
for \(B_j-j/2\). In this event there is no height crossing.
A fresh uniform integer through \(\exp(W_{t-l})\) that
finishes within l steps is at most \(2^{l+1}\), with probability
\(O(\exp(-c_1R))\). This proves the second bound.

## Weak limit and moments

Here is a direct check of the weak limit in the case
\(\alpha>0\) needed in (1). Take \(t=\lfloor h/\nu+z\sqrt h\rfloor\)
for fixed real z, with \(H=h^{1/8},\ l=\lfloor h^{1/4}\rfloor\).
The stopped law again has vanishing error. In (3) one can take
\(R=3l\), so on a height crossing the probability of finishing
by t is \(d+o(1)\), uniformly over crossing histories. Indeed the
fresh source scale lies between \(e^H/2\) and \(e^H\). In the
all-positive row \(\alpha>0\) already implies universal convergence
by [FOUR](FOUR.md). In the basin row no source outside P can finish.

For this walk,
\(\min_{j\le t-l}W_j=W_{t-l}+O_{\Pr}(1)\). To see this, reverse
the independent increments for the difference between the final
value and the past minimum. Its law is that of the maximum of a
negative-drift walk started at zero up to \(t-l\), tight by the
strong law. The binomial central limit theorem then gives crossing
probability \(\Phi(z/\sigma)+o(1)\). On no crossing,
\(W_{t-l}>2l\) apart from probability \(o(1)\) by the same
continuous limiting law. Then the probability of finishing within
l dates is \(O(2^l e^{-2l})\). This proves the weak conditional
limit. For any \(p<a<\alpha\), (2) with
\(R=r\sqrt h\) gives a uniform integrable upper bound for
\(r^{p-1}\Pr\{|Z_X|>r,\ x\in P\}\) on \(r\ge1\), by exponential
decay in r and \(O_a(r^{p-1-a})\). Integrating gives (1).

Conversely suppose
\(\mathbb E[(Z_X)_+^p\,;\,x\in P]\ll(1+\log X)^D\)
for some finite \(D\ge0\). Use [EXPONENTS (2)](EXPONENTS.md)
with \(Y=\lfloor\exp(n^\theta)\rfloor\) and \(0<\theta<1\).
At \(X=2Y\), a selected start with \(s(x)>n\) has
\(Z_X\gg n^{1-\theta/2}\). Its octave reciprocal mass is
\(O(n^{\theta D-p(1-\theta/2)})\) by the moment bound. The
error in the scalar inequality is smaller than any inverse power
of n for fixed \(\theta\). Letting \(\theta\downarrow0\) gives
\(\alpha\ge p\), as required.

