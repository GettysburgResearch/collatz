# Programming the parities after a complete period

**Explore · PROPOSED, elementary constructions.** For the shortcut map
$T(x)=(3^b x+b)/2$, $b=x\bmod2$, use binary logs and put
$$
 \gamma=\log_2 3,\quad \alpha=1/\gamma,\quad
 \kappa=1-H_2(\alpha)=.050044\ldots,\quad \mu=1-\gamma/2.
$$
Smoothness in the progression results matters. Allowing **all**
odd strides polynomial in the number of terms gives the following
obstructions.

* For the zero-deficit prefix barrier the saving exponent cannot
  exceed $\kappa$, on any fixed linear horizon at least one bit-length.
  This contrasts with $.09110$ in [Sixteen](Sixteen.md) for fixed
  prime support.
* The $1/H$ pre-descent peak law of [Peak](../excursions/Peak.md)
  cannot extend uniformly above threshold exponent $\kappa$ to
  all these strides. See [Worst](../excursions/Worst.md) for the
  sharper transition.
* Even at ordinary, non-rare probabilities, the path comparison
  used in [Progressions §3](../excursions/Progressions.md) fails
  for some moduli. This says nothing against uniformity of
  invariant labels themselves.

The constructions use changing finite launches. They do not supply
any orbit with infinite stopping time.

## 1. A common continuation for a large rare event

Let $k\ge1$ and $m\ge0$. Prescribe any binary word $w$ of
length $m$. There is a progression $x=u+D z$, $0\le z<2^k$,
with positive $u$ and odd $1\le D<2^{k+m}$, on which
$$
 \gg k^{-5/2}2^{(1-\kappa)k}                                      \tag{1}
$$
starts have **both** of the following properties.

1. Writing $J_j$ for odd departures before date $j$ and
   $\Delta(j)=\gamma J_j-j$, we have $\Delta(j)>0$ for
   $1\le j\le k$ and $J_k=\lceil k/\gamma\rceil$.
2. The next $m$ departures have parity word $w$.

The implicit constant is absolute. More generally, for the
following choice of $D$ a **single** large set of indices $z$
works for all $w$ by changing only $u$. It also works after
adding any nonnegative multiple of $2^{k+m}$ to $u$.

Take $q=\lceil k/\gamma\rceil$ and use the modular inverse
$$
                        D=[3^{-q}]_{2^{k+m}}.
$$
Brackets indicate least nonnegative residue. Among words $b$
of length $k$ and weight $q$, at least $\binom{k}q/k$ have
the strict prefix property. Indeed cyclically shift to just
after the minimum of $\Delta$ over dates $0,\ldots,k-1$.
There are no ties by irrationality and the total is positive.
This proves the bound by rotation classes. By Stirling it is
$\gg k^{-3/2}2^{(1-\kappa)k}$.

For each such word set
$$
 Z=Z(b)=\sum_{j<k} b_j2^j3^{q-J_{j+1}},\qquad
                 z=[-Z]_{2^k}.
$$
Here $J_{j+1}$ is read from the word. The corresponding launch
$Dz$ has precisely this prefix since
$3^qDz+Z\equiv0\bmod 2^k$. To see sufficiency, reduce at two
to determine the first letter, apply the shortcut map, divide
the congruence by two and continue with the shorter word.
This also gives injectivity in $z$ for fixed $q$.

In the affine identity $2^kT^k(Dz)=3^qDz+Z$, reduce first
modulo $2^{k+m}$ and divide to obtain
$$
                     T^k(Dz)\equiv h(b)=\frac{z+Z}{2^k}
                                               \pmod{2^m}.        \tag{2}
$$
This quotient is an integer. Each nonzero summand in $Z$
is $2^{k+\Delta(k)-1-\Delta(j+1)}<3\cdot 2^{k-1}$, so
$0<h(b)<1+3k/2$. Fixing one common value of $h(b)$ by
pigeonhole gives (1). Any sharper subfamily count with $h$
in a fixed bounded range can use the same argument with
only a constant loss.

Let $r$ be the starting residue modulo $2^m$ corresponding
to $w$, again by the parity bijection. Choose a positive $a$
with $3^q a\equiv r-h\bmod 2^m$ and put $u=2^k a$.
The first $k$ parities are unchanged and the state at date
$k$ has increased by $3^q a$. This proves the prescription.

## 2. Survival and high peaks

Taking $w$ all ones gives strict survival through $k+m$
in the coefficient barrier and hence in the ordinary orbit.
For $m=O(k)$ the stride is polynomial in the number of terms.
Conversely, on any odd progression of this cardinality the
first $k$ parities run through a complete period. Already
$J_k\ge\alpha k$ costs $2^{-\kappa k+o(k)}$ in probability.
Thus $\kappa$ is the sharp **exponential** saving for the
zero-deficit barrier in this class of strides.

For any fixed $v>\kappa$ take
$m=\lceil vk/(\gamma-1)\rceil$. On the chosen indices
$\Delta(k+m)\ge vk$ before any descent and the peak ratio
relative to launch is at least $H=2^{vk}$. The probability
is $\gg k^{-5/2}2^{-\kappa k}$, much larger than $H^{-1}$.
Even $\log D\le(1+v/(\gamma-1))k+1$ suffices for this failure.
The proof allows arbitrarily large translates, as in §1.

## 3. A failure of the Brownian path comparison

This time let $n=3k+1$, $q=\lfloor k/2-k^{3/5}\rfloor$ for
large $k$, and take
$$
               D=2^{2k}+[3^{-q}]_{2^{2k}},\qquad x=Dz
$$
with $z$ uniform on $2^k$ consecutive integers starting at
$\lceil2^n/D\rceil$. These are precisely the multiples of
$D$ in $[2^n,2^n+D2^k)$, a macroscopic subinterval of the
octave since $2^{n-1}<D2^k<2^n$. In particular the odd stride
is at most $2^{(1-\delta)n}$ for some fixed $\delta>0$.
The size conditions [Progressions (2)](../excursions/Progressions.md)
hold at $S=2/3$ with e.g. $\rho=1/4$.

On these samples the process
$$
                  \frac{J_{\lfloor nt\rfloor}
                            -\lfloor nt\rfloor/2}{\sqrt n}
                      \qquad(0\le t\le 2/3)
$$
cannot converge to Brownian motion of variance rate $1/4$.
Even the three fixed dates $1/3,1/2,2/3$ do not have the
asserted joint limit.

Indeed by fairness of the first $k$ letters and Hoeffding's
inequality, with probability tending to one
$|J_j-j/2|\le k^{3/5}$ for every $j\le k$. Put $J=J_k$
and now use the numerator $Z$ of the actual prefix with
$q$ replaced by $J$ in its formula. On this event
$0\le J-q\le 2k^{3/5}+1$. The same calculation as in (2)
gives
$$
              T^k x\equiv y=\frac{3^{J-q}z+Z}{2^k}
                                                  \pmod{2^k}.
$$
Here $1\le y\le 2^{O(k^{3/5})}$. Indeed $z=O(2^k)$ and
$\Delta(k)-\Delta(j+1)\le-\mu(k-j-1)+2\gamma k^{3/5}$
bounds each term of $Z/2^k$. Thus the **next** $k$ parities
of the large state agree with the first $k$ parities of
an actual positive $y$ having log size $o(k)$.

Put $r=\lfloor n/2\rfloor-k=k/2+O(1)$. Under the claimed
joint limit $J_{k+r}-J_k=r/2+o_{\Pr}(k)$. But if $y$ avoids
one through these $r$ steps, then
$$
 0\le\log_2 T^r y
 \le\log_2 y+\gamma(J_{k+r}-J_k)-r+r\log_2(10/9).
$$
This uses that an odd departure from any $s\ge3$ contributes
additive log correction at most $\log_2(1+1/(3s))\le\log_2(10/9)$.
Since $\log_2(10/9)<\mu$, avoidance has probability tending
to zero. After hitting one, the small trajectory alternates
between one and two. Hence with probability tending to one
$$
                 |J_{2k}-J_{k+r}-(k-r)/2|\le1.
$$
This contradicts the required nondegenerate Gaussian increment
between $1/2$ and $2/3$, since $\lfloor2n/3\rfloor=2k$.

The argument needs no convergence theorem for the small starts.
If many avoid one they already violate the first increment
estimate. Whether the invariant-label conclusion can hold
on every modulus despite this obstruction is a separate question.
