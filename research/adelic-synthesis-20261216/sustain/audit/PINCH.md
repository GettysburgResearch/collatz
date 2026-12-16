# Escape forces many complex zeros close to positive clock parameters

**PROPOSED necessary condition.** Use the count polynomial of
[Time](../dual/TIME.md),
$$
 R_q(z,t)=(1-t)^{q-1}(1-t^{2\cdot3^{q-1}})A_q(z,t),\qquad
 A_q(z,t)=\sum_{j\ge0}a_{q,j}(z)t^j.
$$
For an odd positive integer z, $a_{q,j}(z)$ counts positive odd
launches reaching z in q odd steps with $q+j$ total halvings.
Write $I=[1/2,17/25]$. Count complex zeros with multiplicity.

**Theorem.** Suppose a fixed positive odd y escapes and set
$z_q=S^q y$. For every sufficiently small fixed $\rho>0$,
the number of zeros of $R_q(z_q,t)$ at distance at most $\rho$
from I is $\asymp_{y,\rho} q$. For every $0<\epsilon<1$ there
is a constant $C_{y,\epsilon}$ such that for all sufficiently
large q,
$$
 \boxed{\quad
 \#\{t:R_q(z_q,t)=0,\ \operatorname{dist}(t,I)
              \le C_{y,\epsilon}/\log q\}\ \ge\ q^{1-\epsilon}.
 \quad}                                                         \tag{1}
$$
These zeros are nonreal. The exponent q in the lower bound for a
fixed neighborhood is linear even though the degree of $R_q$ can
be exponential in q. All logarithms without a subscript are natural.

The proof uses a small, exact finite transfer estimate and a
harmonic argument given below. The variant in §4 near the single
point $1/2$ additionally uses a prior joint clock estimate. We
do not know an upper bound contradicting either statement.

## 1. A small left value and an exponentially large right value

Let $k=T_q(y)-q$ be the actual excess, with $T_q$ the total halving
count. Put $z=z_q$, $H_q(y)=2^{q+k}z/3^q$. On escape
$H_q(y)\le H(y)<\infty$ by [Edge §2](../rigid/EDGE.md). Define
$$
             F(w)= (2e^{-w})^k A_q(z,e^w/2).
$$
It is analytic on $\Re w<\log2$ and a sum of exponentials
$2^{-j}a_{q,k+j}(z)e^{jw}$ for integers $j\ge-k$. All coefficients
are nonnegative and the one at $j=0$ is at least one. For real x
in this domain, $f(x)=\log F(x)$ is nonnegative and convex, and
$|F(x+iv)|\le F(x)$.

A launch u counted at $k+j$ satisfies
$u\le H_q(u)=2^j H_q(y)$. Thus $j\ge-\log_2 H(y)$ for every
nonzero term, and every coefficient is at most $H(y)$.
Also $k\le q\log_2(3/2)+O_y(1)$. On any fixed real interval
$[-b_0,b_0]$ with $0<b_0<\log2$ there is a constant D such that
the terms with $j>Dq$ have sum at most $e^{-q}$ in modulus for
large q. To see this choose $e^{b_0}/2<t'<1$. The unnormalized
series at $t'$ is bounded above by $(1-t')^{-q}$ by counting
all compositions. The ratio of the arguments in the tail gives
a factor at most $(e^{b_0}/(2t'))^{Dq}$, absorbing that bound
and the exponential prefactor. Consequently
$$
       0\le f(x)\le C_y+\log q+Dq\max(x,0)
                     \qquad (|x|\le b_0).                       \tag{2}
$$
Constants may depend on the chosen interval. In particular all
zeros in a small fixed neighborhood of I have imaginary part
$\gg_y 1/q$ in absolute value. For $|\Im w|\le c/q$ the real
parts of the terms through $Dq$ are at least half their values at
$\Re w$, by decreasing c, and the tail cannot cancel them.

For the other bound, there are fixed $t_0<17/25$, $t_0>1/2$ and
$\lambda>1$ with
$$
                 A_q(z,t_0)\gg\lambda^q                        \tag{3}
$$
for **every ternary unit** z. Here is the finite certificate,
with [check_pinch.py](check_pinch.py) providing the complete
integer computation. Let $L=3^5$ and start with $v_0$ the
indicator of the units modulo L. Define $v_{j+1}(z)$ as the
minimum, over the three lifts x of z modulo $3L$, of
$$
 \sum_{\substack{0\le i\le25\\2^{i+1}x\equiv1\bmod3}}
           17^i25^{25-i}\,v_j((2^{i+1}x-1)/3).
$$
On all 162 units, $v_{15}>0$ and
$1000v_{16}\ge1002\cdot25^{25}v_{15}$. The two vectors vanish
on nonunits. This means the truncated transfer at $t=17/25$,
acting on the function $v_{15}$ extended periodically, is at
least $1.002v_{15}$ at every depth. By continuity on the finitely
many lifts the lower bound $\lambda v_{15}$ with $\lambda=1.001$
holds at some fixed $t_0$ as above. The full transfer dominates
the truncation. Iterate it from $1\ge v_{15}/\max v_{15}$ using
[Reciprocity §2](../dual/RECIPROCITY.md) to obtain (3).

In particular $f(b)\ge c q$ with $b=\log(2t_0)>0$. The
normalizing factor $t_0^{-k}$ is at least one. Only a positive
interval on the left where f is small and one point on the right
where f is large will be needed.

## 2. Counting zeros by harmonic reflection

This lemma uses the comparison of a harmonic function with its
reflection in a horizontal line. See [Michelen and Sahasrabudhe,
§4](https://ems.press/content/serial-article-files/52506) for
the related sector argument with probability generating functions.
We include the proof here since we need a lower bound on the
number of zeros, allowing them within the comparison region.

Fix $b,d,c,C>0$. Let $0<r<r_0$ be sufficiently small in terms of
these constants and let F be analytic on a neighborhood of
$$
          \mathcal R=[-r,b+3d+r]+i[-r,r].
$$
Suppose $F(x)>0$ for real x, $|F(x+iv)|\le F(x)$ there and
$f(x)=\log F(x)$ is convex. Assume
$$
 0\le f\le CM,\quad f(b)\ge cM,\quad
                    f(x)\le B\quad(-r\le x\le0)
$$
for $M>0,\ B\ge1$. If n counts zeros in $\mathcal R$, then
$$
 \boxed{\qquad n+rB\ \ge\ c_1 M r^2 e^{-C_1/r}.\qquad}           \tag{4}
$$
All new constants in this lemma depend only on the four fixed ones.

Take D greater than twice the diameter of the rectangle, with
$D>2$ independent of r. Write $\ell=\log(1000D/r)$. We may assume
$B+n\ell\le\eta Mr$ with $\eta>0$ sufficiently small. Otherwise
(4) follows directly since $r\ell$ is bounded. Remove all zeros
in the rectangle by setting
$$
         U(w)=\log|F(w)|+\sum_\xi\log\frac D{|w-\xi|}.
$$
The singularities cancel, giving a harmonic function symmetric
about the real line. For $-r/2\le x\le b+2d$ and $|v|\le r/1000$,
$$
 |U(x+iv)|+r|\nabla U(x+iv)|\ll M+n\ell .
$$
For $-r/2\le x\le-r/8$ we can replace M on the right by B.
Indeed an upper bound on a disk of radius $r/32$ about each x
follows by taking circle means of radius $r/64$ at every point
of the disk. Each removed zero costs at most $\ell$ in such a mean,
by the circle average of log distance. Now $U(x)\ge0$. Harnack's
inequality applied to the upper bound minus U and the interior
gradient estimate give the claimed bounds.

Choose a smooth cutoff $0\le\chi\le1$ supported in $[-r/4,b+d]$
and equal to one on $[-r/8,b]$. Use fixed smooth transitions
rescaled to the two end intervals. Then
$$
       J(v)=\int \chi(x)(U(x)-U(x+iv))\,dx,\qquad
       J''(v)=\int\chi''(x)U(x+iv)\,dx .
$$
The second identity is harmonicity and integration by parts.
For $0\le v\le r/1000$,
$$
 \left|J''(v)-\int\chi(x)f''(x)\,dx\right|
 \ll \frac{B+n\ell}{r}+(M+n\ell)\frac vr+n.
$$
On the left transition use the negative-side bound on U and
$\|\chi''\|_1\ll1/r$ there. On the right transition use the
gradient bound to compare with $U(x)$ and then use the bounded
integral of each log-distance term on that fixed interval.
By convexity,
$$
 \int\chi f''\ge f'(b)-f'(-r/8)
                  \ge (cM-B)/b-8B/r .
$$
Choose $\eta$ small, then $a=c_2 r$ with $c_2>0$ sufficiently
small. We get $J''(v)\gg M$ for $0\le v\le2a$. As $J(0)=J'(0)=0$,
$$
                           J(2a)\gg M a^2.                      \tag{5}
$$

Use the rectangle $L=-r/2<x<R=b+2d$, $0<v<a$, and the function
$$
           V(x,v)=U(x+iv)-U(x+i(2a-v)).
$$
It is harmonic and zero on top. Its bottom values $g(x)=V(x,0)$
satisfy
$$
          \int\chi g\gg M a^2,\qquad
          \int_L^R g_-(x)\,dx\ll n .                            \tag{6}
$$
The first follows from (5). For the second, the original log
modulus has nonnegative bottom difference. The possible negative
part is bounded, almost everywhere, by the log-distance terms at
$x+2ia$. Each has bounded integral.

For clarity, compare V with the harmonic function
$$
 H(x,v)=\int_L^R
       \big(P_a(x-s,v)-P_a(x+s-2L,v)\big)g(s)\,ds ,
 \quad
 P_a(t,v)=\frac{\sin(\pi v/a)}
          {2a(\cosh(\pi t/a)-\cos(\pi v/a))}.
$$
This is the strip Poisson kernel with the bottom data reflected
oddly in the left side and extended by zero elsewhere. The kernel
follows by mapping the strip to the upper half-plane by the
exponential. H vanishes on the left and top, has bottom data g
and satisfies $|H|\ll M$ since $|g|\ll M$. The same upper bound
in absolute value holds for V on the right, and $|V|\ll B+n\ell$
on the left. Choose a fixed $\alpha<\pi$ with
$\alpha(b+2d)>\pi(b+d)$. By the maximum principle
$$
 V(x,v)\ \ge\ H(x,v)-C_2(B+n\ell)
       -C_3 M e^{-\alpha(R-x)/a}
                         \cos(\alpha(v-a/2)/a).
$$
The final harmonic term has a cosine bounded below by a positive
constant. The bounded functions may have exceptional corner
values, harmless by adding arbitrarily small positive log-distance
barriers at the corners.

Evaluate at $x_*=-3r/8,\ v=a/2$. Here $|V|\ll B+n\ell$. For
$s\ge-r/4$ the reflected kernel is at most half the direct one
because $x_*-L=r/8$ and $a=c_2r$ with $c_2$ small. The direct
kernel is $1/(2a\cosh(\pi(x_*-s)/a))$. Thus (6) gives
$$
 H(x_*,a/2)\ \ge\
       c_3 M a e^{-\pi(b+d-x_*)/a}-C_4 n/a .
$$
Indeed the kernel difference is nonnegative on the entire bottom
edge, and the positive part of g on the support of $\chi$ has
integral at least the first quantity in (6). By the choice of
$\alpha$ the right-edge correction is negligible compared with
the displayed positive term when $r_0$ is small. It follows that
$M a e^{-\pi(b+d-x_*)/a}\ll B+n\ell+n/a$. This proves (4).

## 3. Applying the lemma

In §1 choose $d>0$ with $b+3d<\log(34/25)$, and choose
$b_0>\log(34/25)$ still below $\log2$. We have the hypotheses
of §2 with $M=q$ and $B=C_y+\log q$. The map $w\mapsto e^w/2$
takes the comparison rectangle injectively to a neighborhood of
I of radius $O(r)$. It preserves multiplicities. All zeros here
are zeros of $R_q$, since the two denominator factors in §1 do
not vanish in the open unit disk. For fixed r, (4) gives the
linear lower bound. Taking $r=K/\log q$ gives (1) upon choosing
$K$ large in terms of $\epsilon$ and the fixed constants.

For the linear upper bound, cover a small fixed neighborhood of
I in log coordinates by finitely many disks with real centers
whose doubled disks lie in $|\Re w|\le b_0$. By (2) the log
maximum on each larger disk is $O_y(q)$ while the log at its
center is nonnegative. Jensen's formula gives $O_y(q)$ zeros
in each smaller disk.

## 4. Slow endpoints force zeros close to a single point

Here we additionally use the joint central-clock lower bound
in [Fourier Wren 10 v3, Theorem 2](https://rstation.ai/problems/collatz/papers/10/v3),
including its external mixing input. We have not independently
certified that input. At the central halving count $2q$, the
bound and Stirling's estimate give
$$
                    a_{q,q}(z)\gg (4/3)^q/\sqrt q
$$
on all units, since the joint atom is $2^{-2q}a_{q,q}(z)$.
At the moving endpoint of §1 this gives, for small positive u,
$$
 f(u)\ge(q-k)u-\log z-\tfrac12\log q-O(1)
$$
by $2^{k-q}(4/3)^q=H_q(y)/z$ and $H_q(y)\ge1$. As
$q-k\ge(1-\log_2(3/2))q-O_y(1)$, this is a positive linear
lower bound in $qu$ once $qu$ exceeds a large enough multiple
of $\log z+\log q$.

On any subsequence with $\log z_q=o(q)$ there are constants
$C_y,\rho_0>0$ such that uniformly for
$C_y(\log z_q+\log q)/q\le\rho\le\rho_0$,
$$
 \boxed{\quad
     \#\{t:R_q(z_q,t)=0,\ |t-1/2|\le\rho\}\asymp_y q\rho .
 \quad}                                                         \tag{7}
$$
Indeed use §2 on $w\mapsto F(uw)$ with $u=\rho/4$, $b=1$,
$d=1/8$, $M=qu$ and $B=O_y(1+\log q)$. At a small fixed r
the term $rB$ in (4) is absorbed by increasing $C_y$. The image
under $e^{uw}/2$ lies within the indicated disk. Conversely its
logarithmic preimage near zero lies in $|w|\le4\rho$ in the
unscaled variable, so Jensen's formula at zero and (2) on the
disk of radius $8\rho$ give the upper bound.

## 5. A control and the remaining question

An estimate uniform over **all** ternary units cannot exclude
(1). For $z\equiv-1\bmod3^q$ the all-ones history gives
$a_{q,0}=1$. At excess j the real displacement of any history
is strictly less than $2^j$ by [Pressure §1](../dual/PRESSURE.md).
The cylinder fixes its numerator modulo $3^q$, and that numerator
and the clock identify the history. Thus $a_{q,j}\le2^j$.
The proof of (1) now applies verbatim with $k=0$. This residue
has first positive odd representative $2\cdot3^q-1$.

In contrast, on the fixed positive escape we always have
$z_q+1\le (y+1)(3/2)^q$. The needed new information would be an
upper bound on zeros restricted to such moving positive
representatives. We do not have that bound or a converse to (1).

