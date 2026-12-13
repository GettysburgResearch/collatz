# Individual gaps on a random triadic grid

**PROPOSED written theorem, source-qualified.** Use
[TRIADIC](TRIADIC.md), [WINDOW](WINDOW.md),
[FLOW (2)](../flow/FLOW.md) and their inputs. We work
with the odd-to-odd map S of positive shortcut Collatz,
its elapsed time $L_j$, stationary odd landing law $\pi_*$
on the trit units, and circle densities $D_j$. We now
take **any** positive integers $h=o(\sqrt d)$, including
$h=1$, and observe every individual grade. The estimates
in WINDOW are not claimed uniform down to this scale.
Here we change the sampling measure first.

## 1. Result

On the units $a\bmod3^d$ define
$$
       A(a)=\sum_{j=1}^h D_{d+j}(a/3^d),\qquad
       m_h=\mathbb E A=\tfrac12\sum_y\pi_*(y)L_h(y).
$$
Write $\mathbb P^\dagger$ for the law which weights each
uniform sample by $A(a)/m_h$. Under this law there is a
coupling with a positive odd integer Y and integer I of
**exact** distribution
$$
       \Pr^\dagger(Y=y,I=i)=
        \frac{\pi_*(y)}{2m_h}\,1_{\{1\le i\le L_h(y)\}} .           \tag{1}
$$
There is a nonnegative random variable B on this coupling
such that
$$
 \boxed{\displaystyle
 \max_{|s|\le H}\sum_{j=1}^h
 \left|\frac{D_{d+j}(2^s a/3^d)}{\sqrt d}
   -B\,1_{\{L_{j-1}(Y)<I-s\le L_j(Y)\}}\right|
                     \longrightarrow 0 }                           \tag{2}
$$
in every fixed finite positive moment, for any $H=o(\sqrt d)$.
Here $2^s a$ is computed modulo $3^d$, also for negative s.
Thus as we shift through a range much shorter than $\sqrt d$
there is a single common height. The **durations at each grade**
are the actual successive ordinary odd gaps, in reverse order.

The height law converges to the Maxwell law
$$
                \Pr(B_\infty\in dz)=2 z^2\phi(z)\,dz
                                                    \quad(z>0),   \tag{3}
$$
where $\phi$ is the standard normal density. This holds
also conditionally at each fixed y with $\pi_*(y)>0$,
uniformly in the allowed i. In the construction B conditional
on Y is independent of I. The height convergence holds in
all fixed positive moments. Under **uniform** sampling,
for every fixed real $z>0$ and $p>1$ it follows that
$$
 \boxed{\displaystyle
 \frac{\sqrt d}{m_h}\Pr(A>z\sqrt d)\longrightarrow 2\phi(z),
       \qquad
 \frac{\mathbb E A^p}{m_h\,d^{(p-1)/2}}
               \longrightarrow\mathbb E B_\infty^{p-1}.}           \tag{4}
$$
For instance, even at a single grade the ordinary mean is
carried by values of order $\sqrt d$ on a set of order
$1/\sqrt d$. For $h\to\infty$ the extra coefficient $m_h/h$
tends to one under Collatz and stays bounded strictly
below one if any positive integer fails. This gives a
tail-count criterion, without proving the required lower
bound on that count.

## 2. Mark one term of the sum

Use $X_d(u)$ for the odd grid row of TRIADIC and
$\nu_d$ for the restriction of its stationary law
$\mu_d(x)=2f(x)/3^d$ to units, renormalized. Draw a
point x and a positive date offset I with law
$$
 \Pr^\dagger(x,I=i)=
      \frac{\nu_d(x)}{2m_h}1_{\{i\le L_h(S^d x)\}} .
$$
Write $u=3^d x\bmod3^d$, $t_0=L_d(x)$, $Y=S^d x$, and set
$$
                         a=2^{-t_0-I}u\bmod 3^d .
$$
By TRIADIC (2)–(3) this is exactly the required weighted law
and gives (1). Moreover the density of the marginal x
relative to $\nu_d$ is bounded by $2+\log_2 Y$, since
$2m_h\ge h$. This bound has bounded moments of all orders
uniformly in d, by the quadratic tail of $\pi_*$.

For each integer k and $x'\in X_d(2^k u)$ put
$$
     \Delta=t_0+k-L_d(x'),\qquad Y'=S^d x',\qquad
     B=\frac1{\sqrt d}\sum_{k\in\mathbb Z}
            \sum_{x'\in X_d(2^k u)} f(x')1_{\{\Delta=0,\ Y'=Y\}}.    \tag{5}
$$
Here the summands use the $\Delta,Y'$ attached to k and
$x'$. Indeed to observe the shifted sample $2^s a$ use
the dates $t=t_0+I+k-s$ in TRIADIC (2). The weight f at
$x'$ enters grade $d+j$ exactly when
$$
                     L_{j-1}(Y')<I-s+\Delta\le L_j(Y').              \tag{6}
$$
This implies $t>L_d(x')$ so the lower limit on t is
automatic. All terms in B therefore contribute exactly
as on the right in (2).

### Discarding distant and unrelated terms

We give the estimates also for the height in (5). Each
k contributes at most a constant before normalization,
by the envelope for f. Under $\nu_d$ the residue u has
bounded density relative to uniform, since
$\sum_{x\in X_d(u)}f(x)$ is bounded. For $|k|>R\sqrt d$
with $R>1$ fixed, any contribution to (5) or to (6)
at an allowed s and j requires at least one of
$$
 |t_0-2d|,\quad |L_d(x')-2d|,\quad
 \log_2 Y,\quad\log_2 Y'
                   \qquad\text{to exceed }|k|/10,
$$
for large d, by $L_h(y)\le 2h+\log_2 y$ and $h+H=o(\sqrt d)$.
The first and third are tested on x. For the others sum
with weight f over the row at $2^k u$, using the bounded
density of u. TRIADIC (5) and the log tail bound give,
for every q, expected weight $O_q((\sqrt d/|k|)^q)$
under $\nu_d$. By boundedness and Hölder this gives
an arbitrarily high power also in every fixed finite
norm under the tilted law, by increasing q. Thus the
tail $|k|>R\sqrt d$ divided by $\sqrt d$ is uniformly
negligible as R increases. This proves finiteness and
the needed moment bounds. For (2) it suffices to
bound the sum of contributions that are possible for
**any** allowed s. At any one s a term contributes to
at most one j, so there is no factor H or h in this estimate.

For $|k|\le R\sqrt d$ we can truncate x and $x'$ to
bounded translates of their odd representatives,
at arbitrarily small cost by the same density bounds,
the quadratic tail and Hölder. In this range a contribution
to (6) requires $|\Delta|/\sqrt d=o(1)$ in probability
on these weighted terms, by tightness of Y and $Y'$ and
$h+H=o(\sqrt d)$. But by FLOW, along every subsequence
$k/\sqrt d\to v$ the scaled difference converges in law
and the exact equality flag converges jointly to the
equality flag for the two limiting particles. Those
with equal positions have equal labels. Thus the
weighted contribution from nonzero $\Delta$ tending
to zero after scaling, or exact equality with different
labels, is $o(1)$ per k uniformly in this range. More
explicitly, use a fixed tolerance about zero, subtract
the probability of exact equality with equal labels,
then let the tolerance decrease. The bounded initial
density comparison with uniform u suffices for each
fixed translate, and Hölder transfers the conclusion
to the tilted law. Summation and truncation prove (2).

## 3. Length of a class seen from a marked input

Use the coalescing map W at time two from WINDOW and set
$$
                   C=\operatorname{Leb}\{v: W(v)=W(0)\}.
$$
Under $\nu_d$, jointly with the label Y, (5) converges
to $C/2$ with an independent label of law $\pi_*$.
Here are details concerning the weight at the marked
input, which is different from a uniform choice of u.

First take uniform u and the base representatives
$x_0(u),x_0(2^k u)\in(0,2)$ in all equality flags.
Use a fixed cutoff $|k|\le R\sqrt d$. As in WINDOW §2,
any bounded list of translates at either end of a
flag agrees in both clock and label with its representative
except with vanishing probability, uniformly in k by the
one-input comparison. Sum the quadratic envelope for the
remaining translates using a large fixed cutoff. Therefore
for the initial x we can use the representative with
density $2F_d(u)$ relative to uniform, where $F_d$ is
as in TRIADIC §3. For the other input we have factor
$F_d(2^k u)$ in the summand. These replacements in a
bounded sum after normalization cost $o(1)$ in mean,
including any fixed bounded test on Y.

At uniform u the exact equal-clock and equal-label
indicator at k changes with probability $o(1)$ on moving
k by any fixed integer. The two comparison positions
have the same limiting starting point in FLOW and
the shifted-clock flags converge. This argument is
uniform on bounded scaled intervals by compactness.
Consequently the inner weight $F_d(2^k u)$ can be
replaced by $1/2$ by averaging over a fixed number
of neighboring k and then increasing that number as
in WINDOW §2. The resulting normalized count together
with the base label is also unchanged up to $o(1)$
in probability on replacing u by $2^i u$ for fixed i.
In fact the two base labels and shifted clocks agree
with probability tending to one by FLOW. On that
event the two truncated counts are reindexings of
one another, with at most $2|i|$ boundary terms.
Thus the initial density $2F_d(u)$ can be removed by
the same fixed-shift averaging for any bounded continuous
test of the truncated count and fixed label indicator.

Now use the integral moment proof of WINDOW §2 with the
exact coincidence flags of FLOW, including the input at
zero and its label. This gives the stated limit with
the length restricted to $[-R,R]$, since the Brownian
label at zero is independent of the paths. Remove
R by the bounds in §2 above and the Gaussian meeting
estimate for the limiting paths. This proves the
joint assertion. Conditional on $Y=y$ the law of x
under the tilt, even given I, is just its law under
$\nu_d$ conditional on that label. The label probabilities
in (1) have uniformly small tails by the log moment.
Therefore B converges to $C/2$ also under the tilt,
and all required moment convergences follow from §2.

## 4. Evaluating the height law

For each distinct terminal value z put
$m_z=\operatorname{Leb}\{v:W(v)=z\}$. For $r>0$ and bounded
continuous g, translation invariance of the Brownian
system and Fubini give
$$
     \mathbb E\sum_{z\in(0,r]} m_z g(m_z/2)
                       =r\,\mathbb E g(C/2).
$$
Indeed integrate the contribution from each initial v,
using that its class length and $W(v)-v$ have the law
of $(C,W(0))$. The count N of these terminal values
has $\mathbb E N=r/\sqrt{2\pi}$. To see this divide
$(0,r]$ into $2^l$ equal subintervals and count those
of positive preimage length. This count increases to
N since the step map is taken right-continuous and has
finitely many values on the interval of interest.
By WINDOW §3 its mean is
$2^l[2\Phi(r/2^{l+1})-1]$, giving the formula.

Thus $\Pr(N\ge2)\le\mathbb E N-\Pr(N\ge1)=O(r^3)$
as $r\downarrow0$. In the preceding expectation we
can replace the sum by $M(r)g(M(r)/2)$ from WINDOW,
at cost $o(r)$ by Cauchy–Schwarz, since
$\mathbb E M(r)^2=O(r)$ by the killed Brownian law.
Now $M(r)/2$ has density $\phi(z-r/2)-\phi(z+r/2)$
on positive z. Dividing by r and taking the limit gives
$$
                  \mathbb E g(C/2)=
                     \int_0^\infty 2z^2\phi(z)g(z)\,dz .
$$
Differentiation here is justified by a Gaussian envelope
times a polynomial for $0<r\le1$. This proves (3).

Under the tilt, $A/\sqrt d$ tends to this same law by
(2) at $s=0$. To obtain (4) undo the tilt using the
function $1_{\{x>z\}}/x$ for the first assertion and
$x^{p-1}$ for the second, with zero value at zero.
The former is bounded with no discontinuity of positive
limiting mass, and the latter uses the higher moment
bounds. As a concrete consequence,
$$
       \frac{\sqrt d}{h}\Pr(A>\sqrt d)\to 2\phi(1)
                           \qquad(h\to\infty,\ h=o(\sqrt d))
$$
under universal convergence. With any failure the upper
limit is strictly smaller by TRIADIC. We do not have an
unconditional estimate attaining this coefficient.
