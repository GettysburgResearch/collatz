# A trit tile whose central intervals recover the ordinary integers

**PROPOSED.** This gives a geometric characterization of escape with a
finite identity at every depth. Its proof uses elementary mixed-radix
arithmetic. We use [Edge §2](EDGE.md) for the elementary reciprocal
bound on an escaping ordinary orbit. There is no assumption of a
stationary process along the orbit.

Choose **any** infinite sequence of positive integers $a_i$. Put
$$
 T_0=0,\quad T_{i+1}=T_i+a_i,\quad h_i=\frac{2^{T_i}}{3^i},
 \qquad \sum_{i\ge0} h_i<\infty.                                \tag{1}
$$
For the finite identities through date n no summability assumption
is needed. Use $G=\mathbb R\times\mathbb Z_2$, with ordinary length
times Haar probability, and write $\Delta m=(m,m)$.

Take all independent trit choices $d_i\in\{0,1,2\}$ and form the set
$$
 K=\left\{\sum_{i\ge0} d_i(h_{i+1},h_{i+1})\right\}\subset G.
$$
The displayed sum is read in the two indicated completions. Its
center of symmetry is
$$
            (C,Z)=\sum_{i\ge0}(h_{i+1},h_{i+1}),\qquad
            C_n=\sum_{i=1}^n h_i.                                \tag{2}
$$

* K has volume one. Its integer translates $K+\Delta m$ cover G
  with pairwise intersections of measure zero. The uniform trit
  law gives the restriction of volume to K.
* The fiber of K above its central binary point Z consists of the
  single real point C. The mean vertical width on the binary cylinder
  $Z+2^{T_n}\mathbb Z_2$ is exactly $3h_n$ for $n\ge1$.
* **There is a positive ordinary Collatz escape if and only if some
  clock (1) has its center on the positive real ray modulo the
  diagonal lattice**, that is,
  $$
               Z=m\in\mathbb Z,\qquad C-m>0.                     \tag{3}
  $$
  Equivalently one can require just $Z\in\mathbb Z_{<0}$.

For a center satisfying (3), the launch can be taken at the first
odd state $x_1=-m/2^{a_0}$. At each date $n\ge1$ the central interval
of the finite tile, shifted by $-\Delta m$, is
$$
      [C_{n-1}-m,\ C_{n-1}-m+3h_n)
                  =3h_n [x_n,x_n+1).                            \tag{4}
$$
Thus **left endpoint divided by width** is the actual odd state.
In particular the test retains the auxiliary primes as well as the
real rotation and both small-prime orders. The main missing step is
to rule out (3) in the class of clocks (1).

## 1. A finite identity of signed point masses

Write $[s]$ for a point mass at the diagonal value s, with
$[s][t]=[s+t]$ under convolution. Use the finite trit and binary sums
$$
       A(d)=\sum_{i<n}d_i h_{i+1},\qquad
       B(b)=\sum_{i<n}b_i h_i,\qquad 0\le b_i<2^{a_i}.
$$
The choices of $b_i$ are integer blocks. There is a single equality
$$
 \boxed{\quad ([0]-[h_n])\sum_d [A(d)]
          =([0]-[1])\sum_b[B(b)].\quad}                          \tag{5}
$$
Indeed $3h_{i+1}=2^{a_i}h_i$. Multiply the geometric sums on each
side and cancel the intervening factors. All computations may first
be made in the polynomial ring with variable $[3^{-n}]$.

For any $z\in\mathbb Z_2$ there is exactly one b with
$B(b)\equiv z\bmod 2^{T_n}$. At each successive step $h_i/2^{T_i}$
is a dyadic unit, so the next $a_i$ binary digits determine $b_i$.
Write $f_n(z)=B(b)$, using its real value. Restrict (5) to the binary
class of z modulo $2^{T_n}$, then take cumulative masses on the
real line through s. Since $h_n$ vanishes in that binary quotient,
$$
 \sum_{d:\,A(d)\equiv z\bmod 2^{T_n}}
       \mathbf1_{[A(d),A(d)+h_n)}(s)
  =\mathbf1_{s\ge f_n(z)}-\mathbf1_{s\ge 1+f_n(z-1)} .           \tag{6}
$$
The left side is nonnegative. Therefore the right side is a single
half-open interval, possibly empty. In particular all intervals on
the left are disjoint. Their union is
$$
 I_n(z)=[f_n(z),1+f_n(z-1)),\qquad
 W_n(z)=1+f_n(z-1)-f_n(z)\ge0.                                   \tag{7}
$$
Equivalently each of the $3^n$ trit words contributes one rectangle
of volume $h_n 2^{-T_n}=3^{-n}$. Each section $I_n(z)$ is their
exact union at that z.

## 2. The limiting tile and the frequency identity

The functions $f_n$ converge uniformly to a continuous f on
$\mathbb Z_2$ since
$$
 \sum_{i\ge n} (2^{a_i}-1)h_i
       =\sum_{i\ge n}(3h_{i+1}-h_i)\longrightarrow0.
$$
Thus $W_n$ converges uniformly to $W(z)=1+f(z-1)-f(z)\ge0$.
The volume restrictions to (7) converge in total variation to
the density
$$
        \mathbf1_{f(z)<s<1+f(z-1)}\,ds\,dz.                      \tag{8}
$$
In fact, on each fiber the symmetric difference in length is at
most twice the uniform error in f. On the other hand the finite
measures are the laws of uniform trit words plus independent
uniform errors on $[0,h_n)\times2^{T_n}\mathbb Z_2$. These errors
go to zero, so (8) is the law of the infinite sum. Its support is
K since every finite trit cylinder has positive mass and the series
converges uniformly in both coordinates. In particular K contains
all the strict interiors in (8), and is contained between their
two closed bounding graphs. Those graphs have measure zero.

For fixed z the translated intervals have consecutive endpoints
$r+f(z-r)$, $r\in\mathbb Z$. The endpoints increase weakly from
$-\infty$ to $+\infty$ since f is bounded. Their open interiors
are disjoint. Every endpoint is a limit of at least one nonempty
interval since consecutive identical endpoints have finite runs.
The translates of K thus cover G, proving the fundamental domain
assertion including points on the boundary.

Here is the Fourier version. For $s\in\mathbb R$, $\xi\in\mathbb Z[1/2]$
write $\chi(t)=e(st-\{\xi t\}_2)$ on diagonal values,
where $e(v)=\exp(2\pi i v)$. Evaluating (5) and dividing by $2^{T_n}$
gives
$$
 \frac{1-\chi(h_n)}{h_n}\prod_{i<n}
         \frac{1+\chi(h_{i+1})+\chi(2h_{i+1})}{3}
 = (1-\chi(1))\prod_{i<n}
        \frac{\sum_{b<2^{a_i}}\chi(bh_i)}{2^{a_i}},                \tag{9}
$$
where the inner sum begins at zero. The first prefactor tends to
$-2\pi i s$ since $\xi h_n$ is eventually integral at two.
Whenever $s-\xi\in\mathbb Z$ and $s\ne0$, the trit product vanishes
**exactly at every sufficiently late finite depth**. This tests every
nontrivial character of the quotient by the diagonal integers. For
the individual diagonal terms, $\chi(t)=e(\{st\}_3)$ under this
condition whenever $t\in\mathbb Z[1/3]$. The equality follows from
$st-\{st\}_2-\{st\}_3\in\mathbb Z$ and
$(s-\xi)t\in\mathbb Z_2$.

## 3. The center has zero width

For a trit address of a point in K the condition that its binary
coordinate belong to $Z+2^{T_n}\mathbb Z_2$ is exactly
$$
                  d_0=\cdots=d_{n-2}=1.                         \tag{10}
$$
Indeed the first unequal trit contributes $\pm h_{i+1}$ to the
difference, of strictly lower binary order than all later terms.
For $n=1$ the condition is empty. This proves uniqueness at Z.
Since K carries full volume in every strict vertical interval in
(8), this also forces $W(Z)=0$. The cylinder has volume under
the trit law equal to $3^{-(n-1)}$, and Haar probability
$2^{-T_n}$ on the binary coordinate alone. Thus
$$
       \frac{\int_{Z+2^{T_n}\mathbb Z_2} W(z)\,dz}{2^{-T_n}}
                          =3h_n.                                 \tag{11}
$$
At the same depth (6) on this class uses exactly three choices
for the last trit. Their intervals begin at
$C_{n-1},C_{n-1}+h_n,C_{n-1}+2h_n$, proving the finite width
and the left side of (4). This finite section need not be nested
in the preceding one. Its width agrees with the *mean* (11).

## 4. The real ray detects ordinary escape

For a positive escaping orbit take its odd states $x_0,x_1,\ldots$,
with $2^{a_i}x_{i+1}=3x_i+1$. Then
$$
 h_i x_i=x_0+\tfrac13\sum_{j<i}h_j.
$$
By [Edge §2](EDGE.md) the left side converges in the reals to the
finite positive corrected height $H(x_0)$, so (1) holds. In the
binary completion it tends to zero. The two readings give
$$
                  Z=-3x_0-1,\qquad C-Z=3H(x_0)>0.
$$

Conversely assume $Z=m\in\mathbb Z$. For $n\ge1$ define
$$
                x_n=\frac{3^{n-1}(C_{n-1}-m)}{2^{T_n}}.           \tag{12}
$$
The numerator is an integer. Its binary order is exactly $T_n$,
since $m-C_{n-1}=\sum_{i\ge n}h_i$ in $\mathbb Z_2$ and only the
first summand has that order. Thus $x_n$ is odd.
Subtracting at consecutive n gives
$2^{a_n}x_{n+1}=3x_n+1$, so these are the precise next-odd steps.
The starting value is $x_1=-m/2^{a_0}$. It cannot be zero.
If $m<0$ the states are positive and $C-m>0$. If $m>0$ the states
remain negative, so $C-m=\lim 3h_n x_n\le0$. This proves the
equivalence of the two center tests in (3). In the positive case
$h_n\to0$ and (12) gives $x_n\to\infty$, as required. We do not
need to impose a residue of m at three or assume an integer
predecessor of $x_1$.

For $m<0$ formula (12) gives (4). Once $n\ge2$ the state is also
a trit unit, so the displacement $L_n=C_{n-1}-m$ has
$$
 v_2(L_n)=T_n,\quad v_3(L_n)=1-n,\quad
 v_p(L_n)=v_p(x_n)\ \ (p>3).
$$
Its real value tends to $C-m>0$, and
$$
 \log_2 x_n=(n-1)\log_2 3-T_n+\log_2(C-m)+o(1).                  \tag{13}
$$
No choice of a different launch at each n is made.

## 5. Boundary checks and the unresolved step

For $a_i=1$ throughout one has $C=Z=2$ and displacement zero.
In general an eventually periodic clock satisfying (1) gives the
same rational sum in the reals and at two, by a geometric series
over periods. Thus an integer center for such a clock has displacement
zero. On the other hand every finite positive clock prefix admits
negative integers m in its binary center class, just by choosing a
negative representative modulo $2^{T_n}$. The trit tile, the Fourier
zeros in (9), and all the finite width identities coexist with these
finite readings. The open step is to exclude **a fixed negative
integer** in all of the central binary cylinders for a clock with
summable $h_i$. The volume-one conclusion alone cannot do that.

[check_tile.py](check_tile.py) verifies the finite tilings, the central
sections, the signed representative calculations and the character
identities on bounded lists.
