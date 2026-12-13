# One exact clock, a moving cutoff and a change of sign

**PROPOSED written theorem, source-qualified.** We sharpen the average
in [COCYCLE](COCYCLE.md) to **each** sufficiently large integer clock
and to intervals with both endpoints specified to diffusive precision.
A single signed sum of tests on bounded numbers of odd departures has
opposite limiting signs far enough into one tail according as all
positive starts visit 1 or some start fails to do so.

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ on positive integers.
Fix a finite nonempty set B of positive odd integers prime to three.
Let $q(x)$ count odd departures before first visiting B, with
$q(x)=\infty$ for a miss. Write d for the natural density of starts
visiting B. Use the constants
$$
  \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
  v=\frac1{4\mu^3},\qquad c=\frac{\sqrt2\,\mu}{\sqrt\pi}.
$$
Let $\phi_v$ be the centered normal density with variance v and let
$L<U$ have joint probability density
$$
          \sqrt{\pi/v}\,(u-l)\phi_v(l)\phi_v(u)\,{\bf1}_{l<u}.
                                                                    \tag{1}
$$
Write $F_L,F_U$ for their distribution functions and set
$$
        P_d(z)=d F_L(z)-d(1-d)F_U(z)
              =d^2 F_U(z)+d\sqrt{\pi v}\,\phi_v(z).                \tag{2}
$$
For $h\ge1$, $z\in\mathbb R$ put
$$
        K_h(z)=\left\lfloor 2\mu h-(2\mu)^{3/2}z\sqrt h\right\rfloor.
$$
We always take h sufficiently large that cutoffs are positive. With
$\infty$ ordered last and ties contributing zero define
$$
 J_h(x)=\operatorname{sgn}\big(q(2x+1)-q(x)\big)
             {\bf1}_{\min(q(x),q(2x+1))=h},\qquad
 w_x=\log_2\!\left(\frac{2x+2}{2x+1}\right).
$$
Both clocks can be cut off after $h+1$ odd departures to compute
this integer $J_h(x)$. For every fixed $a<b$,
$$
 \boxed{\displaystyle
   \lim_{h\to\infty}\sqrt h
       \sum_{2^{K_h(b)}\le x<2^{K_h(a)}} w_x J_h(x)
                           = c\,[P_d(b)-P_d(a)].}                  \tag{3}
$$
Only finite sums occur. One may replace $w_x$ by $1/(2x\log2)$ with
exponentially small cost since the error is $O(x^{-2})$. Thus in the
sign test of §1 one may use the rational weights $1/x$. The two
cutoffs can also be replaced by computable integers within two of
the indicated values, by the general limit below. More generally for positive integers K with
$K/h\to2\mu$ and $(h-K/(2\mu))/\sqrt K\to z$ in the extended reals,
$$
 \boxed{\displaystyle
    \sqrt h\sum_{x\ge2^K}w_x J_h(x)\ \longrightarrow\ c P_d(z).}     \tag{4}
$$
The sum can be truncated at $x<2^{16(h+1)}$ with exponentially small
error for large h. In particular $K=\lfloor2\mu h-h^{2/3}\rfloor$
gives the limit $c d^2$ at each successive h. We retain the lower
cutoff, which avoids any requirement on unusually late visits from
much smaller starts.

## 1. A finite sign test for universal convergence

Take $B=\{1\}$. Then d is positive and $d=1$ is equivalent to
universal convergence by the positivity statement in COCYCLE.
The two marginal densities in (1) are
$$
 \begin{aligned}
 f_L(z)&=\sqrt{\pi/v}\,\phi_v(z)
          \left[v\phi_v(z)-z\int_z^\infty \phi_v(u)\,du\right],\\
 f_U(z)&=\sqrt{\pi/v}\,\phi_v(z)
          \left[v\phi_v(z)+z\int_{-\infty}^z\phi_v(l)\,dl\right].
 \end{aligned}
$$
This proves (2) by integration and gives $f_L/f_U\to0$ as
$z\to+\infty$. Both densities are positive everywhere. Thus the
following conclusions have strict signs.

* If every start visits 1, the sum in (3) is positive for every
  fixed $a<b$ and all sufficiently large h.
* If some start misses 1, then for **every sufficiently large
  integer a** the sum in (3) with $b=a+1$ is negative for all
  sufficiently large h depending on a.

Consequently it would suffice to show nonnegativity for arbitrarily
large integers a, each with infinitely many h. This sign assertion is
**open**. The thresholds are not uniform in the tail parameter a.
There is no conclusion from inspecting a finite initial range.

A second consequence is a direct density formula from exact-clock
slices. By (4), the limits at $z=+\infty$ and at $z=0$ separate d
and $d^2$ by a linear system since the second coefficient in (2)
at zero is positive. For a finite target set one can likewise retain
the target i of the smaller clock, replacing the two coefficients
$d,d(1-d)$ in the first expression of (2) by $d_i,d_i(1-d)$,
where $d_i$ is the density of first visits to B at i.

## 2. From a single coefficient to one horizontal edge

Use exactly the ordinary estimates and fixed references in
[COCYCLE, Inputs](COCYCLE.md#inputs), including the proof of the
ordered-clock assertion in §3 there. We use the notation of that
note, recalling it here. For t uniform on $[0,1)$ put
$$
   Y_k=q(\lfloor 2^{k+t}\rfloor),\qquad
   Z_k=1+q(\lfloor 2^{k+\{t+\gamma\}}\rfloor).
$$
For two clocks $r,s$ use the vector edge
$J(r,s)=\operatorname{sgn}(s-r)e_{\min(r,s)}$ in $\ell^1(\mathbb N_0)$,
zero on ties. Let $S e_h=e_{h+1}$. Set
$$
 \begin{aligned}
  j_k&=\mathbb E J(Y_k,Y_{k+1}),\quad C_k=\mathbb E J(Y_k,Z_k),\\
  D_k&=\mathbb E\,[J(Y_k,Y_{k+1})+J(Y_{k+1},Z_{k+1})
                   +J(Z_{k+1},Z_k)+J(Z_k,Y_k)].
 \end{aligned}
$$
Rotation invariance gives
$D_k=(I-S)j_k+C_{k+1}-C_k$.
Write $V[0,h]=\sum_{l=0}^h V(l)$ for the sum of initial coefficients.
By COCYCLE §§1–2,
$$
     \|C_k\|_1\ll_B k^{-1/2},\qquad \|D_k\|_1\ll_B k^{-3/2},
     \qquad j_k(h)=\sum_{2^k\le x<2^{k+1}}w_xJ_h(x).
$$
In particular we have the exact identity
$$
      \sum_{k\ge K} j_k(h)= C_K[0,h]+\sum_{k\ge K}D_k[0,h].          \tag{5}
$$
Indeed summing $(I-S)j_k$ through h gives just $j_k(h)$.
The left series is absolutely convergent by the parity bound of
COCYCLE §2, which also supplies the stated truncation.

We need the strengthened estimate, for every fixed $\delta>0$,
$$
       D_k[0,h]=o_\delta(k^{-3/2})
                 \quad\text{if }h\le (1/(2\mu)-\delta) k .         \tag{6}
$$
Use the finite list of affine arms $3^{e_i}w+b_i$ from COCYCLE §1
at the common base $w=\lfloor2^{k-2+t}\rfloor$. A nonzero square
requires a triple of distinct vertices. Their three arms have
not yet had any counted merger by $m=\lfloor k/4\rfloor$ further
steps. As in COCYCLE §1, take a union over the fixed possibilities
and use the whole uniform octave in w as an upper bound up to a
constant. VANDERMONDE bounds these surviving prefixes by
$O(k^{-3/2})$. Discard prefixes with any of the four grades outside
$m/2\pm2\sqrt k\log k$ or an additive intercept above $k^5$.
This costs $o(k^{-3/2})$ by the binomial tails and the first
moment $m/4$ for each intercept.

On each remaining prefix the state in **each** arm is a progression
$3^g v'+c'$ at log size $M=k-m+\gamma g+O(1)$ with the quotient
$v'$ uniform on a consecutive interval of log size $k-m+O(1)$.
Here g is its current grade including the fixed input shift. The
one-arm landing estimate of COCYCLE §3 applies, with a positive
limiting ratio of quotient log size to M. Thus a finite final clock
outside $k/(2\mu)+o_{\Pr}(k)$ has vanishing probability uniformly
in the prefix, since $g+M/(2\mu)=k/(2\mu)+O(\sqrt k\log k)$.
In particular the conditional probability of any finite clock
at most h tends to zero in (6). This holds also for the fourth arm,
whether or not it belongs to the chosen triple. Multiply by the
surviving-prefix bound. This proves (6).

For $h/K\to1/(2\mu)$, use $\|D_k\|_1$ on
$K\le k<(1+\epsilon)K$, at cost $O_B(\epsilon/\sqrt K)+O_B(K^{-3/2})$.
On the remaining tail apply (6) with a fixed positive $\delta$
depending on $\epsilon$. Send $\epsilon$ down to zero. We have proved
$$
             \sum_{k\ge K}j_k(h)=C_K[0,h]+o(K^{-1/2}).              \tag{7}
$$
In this step it matters that the three-vertex estimate is summable
with the sharp exponent. A two-arm estimate would not localize
one exact clock in this way.

## 3. The signed entrance law for fixed affine pairs

Let w be uniform on a fixed proportional interval
$[A2^K,B'2^K)$, $0<A<B'$. Take two fixed affine starts
$x_i=3^{e_i}w+b_i$ with $e_i\ge0$ integers and integral $b_i$.
Write $r_i=e_i+q(x_i)$. We claim that along the sequences in (4),
$$
  \lim_{K\to\infty}\sqrt K\,\mathbb E J(r_1,r_2)[0,h]
   =\frac{2\sqrt\mu}{\sqrt\pi}(e_2-e_1)P_d(z).                     \tag{8}
$$
Here $J(r_1,r_2)[0,h]$ means its signed sum through level h.
The target refinement described in §1 obeys the same formula.

### Surviving grades

Use $m=\lfloor\epsilon K\rfloor$ with fixed $0<\epsilon<1/4$.
As in COCYCLE §4, the first m bits can be replaced by Haar bits with
exponentially small error in bounded tests. Let $G_i(l)$ be the
cumulative grades including $e_i$ and $\tau$ the first counted
merger. Then
$$
 \mathbb E(G_2(m)-G_1(m))=e_2-e_1,\qquad
 \Pr(\tau>m)\ll(m+1)^{-1/2}.
$$
We will also need, for each i,
$$
     \mathbb E\,[{\bf1}_{\tau>m}(G_i(m)-m/2)^2]\ll\sqrt{m+1}.      \tag{9}
$$
For this, write the centered grade as its initial value and the
centered increments over $[0,1]$, $[1,2]$, $[2,4]$, and so on,
stopping the last one at m. Over an interval $[l,u]$ the increment
conditional on the low l bits is centered binomial with variance
$(u-l)/4$ since the new slope is odd. Its second norm after
multiplication by ${\bf1}_{\tau>m}$ is at most
$\sqrt{(u-l)\Pr(\tau>l)/4}$. Sum these norms by the triangle
inequality, getting $O((m+1)^{1/4})$. This proves (9).

Absorbed prefixes contribute zero. Discard the prefixes with a grade
outside $m/2\pm2\sqrt K\log K$ or an additive intercept above $K^5$
at negligible cost as in §2. We can also restrict to
$|G_i(m)-m/2|\le C\sqrt K$ on the survivors at cost
$O(\sqrt{m+1}/(C^2 K))$ by (9), and let C grow after K. As in
COCYCLE §4, the two remaining inputs form a smooth progression
pair with the smaller grade $g=\min G_i(m)$,
$$
       M=K-m+\gamma g+O(1),\qquad
       s_i=G_i(m)-g,\qquad
       \log_2\#\{\text{quotients}\}=K-m+O(1).
$$
In detail, after writing $w=2^m v'+l$, the two affine expressions
in $v'$ have slopes $3^{G_i(m)}$. Subtract $3^{s_i}$ times the
smaller-grade expression and the unread variable and l cancel.
The remaining offsets have log size $O_C(\sqrt K+\log K)$ by the
intercept and initial-offset bounds. The log-scale ratio required
in GRIDS tends to $(1-\epsilon)/(1-\mu\epsilon)>0$.

### Retaining the threshold in the reflection formula

Use
$$
 a_i=\frac{G_i(m)-m/2}{\mu\sqrt K},\qquad
 V=(1-\mu\epsilon)v .
$$
On these prefixes the conditional expectation in (8) differs by
$o(1)$ from
$$
 \begin{aligned}
 \mathcal I_V(a_1,a_2;z)
 &=\int_{l<u}\big[\phi_V(l-a_1)\phi_V(u-a_2)
                 -\phi_V(l-a_2)\phi_V(u-a_1)\big]\,W_z(l,u)\,dl\,du,\\
 W_z(l,u)&=d\,{\bf1}_{l\le z}-d(1-d)\,{\bf1}_{u\le z}.
 \end{aligned}                                                     \tag{10}
$$
We justify this conditional statement, which includes two ways of
having only one finite clock. By the same landing argument as in
COCYCLE §3, finite clocks with $K/(2\mu)$ subtracted and divided
by $\sqrt K$ have the ordered coalescing Brownian limits on those
particles, with their independent colors. In the independent system before imposing the no-meeting event,
the terminal positions are independent normals with means given by the $a_i$
and variance V at the terminal time. Indeed adding back g gives
$$
    g+M/(2\mu)-K/(2\mu)=(g-m/2)/\mu+O(1),
$$
while the relative starting displacement contributes $s_i/\mu$.
The variance rate $1/4$, time $1/\mu$, division by $\mu$ on the
grades and the scale ratio $M/K\to1-\mu\epsilon$ give V.
As there, coalesced particles have **exactly equal** final clocks
apart from negligible error. For distinct particles the color
assignment also holds jointly with the terminal positions. The box
argument of GRIDS §3 and COALESCENCE §4 allows one to keep each
box of positions in the test. After refining the boxes and taking
the final short time to zero, finite threshold boundaries have
probability zero by the continuous marginals. Infinite thresholds
are allowed by tightness. All these assertions are uniform on the
retained prefixes by taking subsequences with both $a_i$ convergent.

On the ordered region $l<u$ the reflection principle gives the
difference of products in (10) as the surviving density, with
orientation sign if the initial order is reversed. For distinct
particles, if both hit, the smaller clock is l in the limit, giving
$d^2{\bf1}_{l\le z}$. If only the particle at l hits the sign agrees
with this orientation and gives $d(1-d){\bf1}_{l\le z}$. If only
the particle at u hits, the finite clock is now smaller than the
miss, giving $-d(1-d){\bf1}_{u\le z}$. This is (10). The same
calculation gives the smaller-target version. In particular one
cannot cancel the two single-hit terms before imposing the cutoff.

### Averaging the first derivative

Let $P_{d,V}$ be (2) with variance V replacing v in (1). Expanding
the translated products of normal densities at zero in first norm
gives
$$
    \mathcal I_V(a_1,a_2;z)
       =\frac{a_2-a_1}{\sqrt{\pi V}}P_{d,V}(z)+O(a_1^2+a_2^2).
                                                                    \tag{11}
$$
Indeed the linear density is
$(a_2-a_1)(u-l)\phi_V(l)\phi_V(u)/V$ on $l<u$, and
$\int_{l<u}(u-l)\phi_V(l)\phi_V(u)\,dl\,du=\sqrt{V/\pi}$.
The second derivatives have bounded first norms uniformly in the
translation and $\epsilon$, so the error estimate holds without
any growth of the constant with C or z.

Multiply the $o(1)$ conditional error by the survivor probability.
We may restore discarded prefixes in (10) using boundedness of the
integral and then let C grow. Formula (10) is zero on absorbed
prefixes since $a_1=a_2$ there. Thus (9) bounds the error from
(11), after multiplication by $\sqrt K$, by $O(\sqrt\epsilon)+o(1)$.
The difference in the linear term vanishes on absorption, so its
mean is exactly $(e_2-e_1)/(\mu\sqrt K)$. This gives (8) by letting
$\epsilon$ decrease, since $1/(\mu\sqrt{\pi v})=2\sqrt{\mu/\pi}$.

## 4. Reading the horizontal connector

For $\ell=\lfloor t+\gamma\rfloor$ write
$2^{K-\ell+t}=w+f$ with w integral and $0\le f<1$. Then
$$
 Y_K=q(2^\ell w+\lfloor2^\ell f\rfloor),\qquad
 Z_K=1+q(3w+\lfloor3f\rfloor).
$$
Take $\ell$ steps on the first arm. For large K these steps cannot
reach B and yield the pair in (8) with
$e_1=Q_\ell(\lfloor 2^\ell f\rfloor)$ and $e_2=1$.
There are only finitely many offsets and choices of these grades.
On either interval of t with fixed $\ell$ use
$dt=df/((w+f)\log 2)$. The two incomplete end cells cost $O(2^{-K})$
and replacing $w+f$ by w has the same total cost. The smooth weight
in w can be approximated by step functions on fixed proportional
intervals as in COCYCLE §5, since the total expected absolute edge
norm is $O(K^{-1/2})$ for each fixed affine pair. Hence we may use
(8) and average over uniform f. The mean of $e_1$ is $\ell/2$ by
the parity bijection. Integrating $1-\ell/2$ over t gives
$(2-\gamma)/2=\mu$. We conclude
$$
      \sqrt K\,C_K[0,h]\longrightarrow
                       \frac{2\mu\sqrt\mu}{\sqrt\pi}P_d(z).
$$
Combining this with (7) and $h/K\to1/(2\mu)$ proves (4).
Subtraction at the two stated thresholds yields (3).

This argument concerns every fixed target set and every fixed
threshold pair. It supplies no estimate uniform over changing
unknown targets. The ordinary asymptotics are written proofs.
