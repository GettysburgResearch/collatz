# Which readings of the two clocks become uniform?

**PROPOSED written theorem.** Use [CLOCK](CLOCK.md) with
$Y\to\infty$, $B=\log_2(X/Y)\to\infty$. Recall that t is the
first shortcut date at or below Y, q counts the odd departures
through the step arriving there, and y is the integer reached.
Introduce an arbitrary finite-index sublattice
$\Lambda\subset\mathbb Z^2$, allowed to vary with X and Y.
The observed clock is $c=(t,q)\bmod\Lambda$ in the finite
abelian group $G=\mathbb Z^2/\Lambda$. Use subprobabilities
on hits, dropping the $o(1)$ probability of no hit.

Define the scaled lattice and the length of the shortest
nonzero vector of its dual by
$$
   D_B(t,q)=(t/\sqrt B,t-\gamma q),\qquad
   \mathcal L=D_B\Lambda,\qquad
   l=\min_{0\ne(u,v)\in\mathcal L^*}\sqrt{u^2+v^2},
           \qquad \gamma=\log_2 3 .
$$
The dual consists of vectors with integer pairing against
the whole lattice. The following are equivalent.

1. $l\to\infty$.
2. The law of c tends to uniform on G in sum norm.
3. The same holds in sum norm **jointly with the arrival
   integer**. More precisely, writing $p_y=\Pr(y\text{ reached
   at first entry})$ we have
   $$
         \sum_{y\le Y}\sum_{b\in G}
            |\Pr(y,c=b)-p_y/|G||\longrightarrow0 .               \tag{1}
   $$
4. For every fixed degree k, even the input phase can be
   tested. Uniformly over real polynomials of degree at most k,
   $$
    \sum_{y\le Y}\sum_{b\in G}
       \left|\mathbb E[\mathbf1_{\{y,c=b\}}e(P(x))]
                 -\frac{p_y}{|G|}\,\mathbb E e(P(x))\right|
                                 \longrightarrow0,               \tag{2}
   $$
   with $e(v)=\exp(2\pi i v)$. Here $\{y,c=b\}$ means first
   arrival at that y with residue b.

The necessity uses the absence of any real Fourier zero in
the limit law of CLOCK. The sufficient direction uses the
time comparison in [WEYL](WEYL.md), including its listed
inputs for (2). For (1) alone we need only
[TAO (1)](../harmonic/TAO.md). All the convergence statements
are along the supplied sequences of parameters.

## 1. Examples and a resonance below the diffusive scale

The equivalent explicit formula is
$$
        l=\min_{0\ne(r,s)\in\Lambda^*}
          \left(B(r+s/\gamma)^2+s^2/\gamma^2\right)^{1/2}.       \tag{3}
$$
Indeed $r=u/\sqrt B+v,\ s=-\gamma v$.
Consequently any fixed quotient works by irrationality.
Here are two moving examples.

* **Both clocks modulo m.** In (3) take $(r,s)=(a,b)/m$
  for arbitrary integers a,b. Equidistribution is equivalent to
  $$
       m=o\left(\min_{(a,b)\ne(0,0)}
          \sqrt{B(a+b/\gamma)^2+b^2/\gamma^2}\right).
  $$
  The minimum is $O(B^{1/4})$ by Dirichlet approximation
  and $\gg B^{1/(2(A+1))}$ under (2) of WEYL. Along
  $B=d^4$ with d any growing sequence of convergent
  denominators of $1/\gamma$, the minimum is
  $\asymp B^{1/4}$. Indeed $|b|\ge d$ suffices for
  the second term, and for $0<|b|<d$ one has
  $\|b/\gamma\|>1/(2d)$ by best approximation of the
  second kind at the preceding convergent. The case
  $b=0$ is immediate.
* **Only t modulo m.** Now $(r,s)=(a/m,b)$. The criterion
  is
  $$
    \frac{\sqrt B}m\longrightarrow\infty,\qquad
    \frac{\sqrt B}m\|mb/\gamma\|\longrightarrow\infty
                                 \quad(0\ne b\in\mathbb Z
                                         \text{ fixed}).         \tag{4}
  $$
  Indeed in testing for bounded length one can first
  restrict b to a bounded set. Take $m=d,\ B=d^4$ for
  the same convergent denominators. At $b=1$ the expression
  is bounded above by one. Thus even **the time alone**
  fails to be uniform modulo this $m=B^{1/4}$, despite
  having fluctuations on scale $\sqrt B$. One may take
  integer $Y=d$ and $X=d\,2^{d^4}$.

## 2. The obstruction

Suppose l stays bounded on a subsequence, and choose shortest
dual vectors converging to a finite vector $(u_0,v_0)$
after further extraction. The corresponding characters
of G via (3) are eventually nontrivial. Otherwise along an
infinite subsequence both r and s are integers, with s
bounded and $r+s/\gamma\to0$. Irrationality then forces
both zero, a contradiction. By CLOCK (1) and §3 the
absolute value of the expectation of this character on
hits tends to
$$
       e^{-2\pi^2\sigma^2 u_0^2}
                       \left|\int_{\mathbb R}e(v_0 z)g(z)\,dz\right|>0.
$$
Subtracting the deterministic centers of the coordinates
only rotates the expectation. The varying frequencies
are permitted by tightness. This contradicts condition 2.

## 3. A comparison with an arbitrary translated clock

Write $\rho$ for the Euclidean covering radius of
$\mathcal L$. We have $\rho\asymp1/l$. Here is a direct
plane proof. A shortest dual vector has relatively prime
coordinates in a dual lattice basis, so its pairing
on the lattice attains all integers. The parallel lines
of points have normal spacing $1/l$, proving the lower
bound. On each line consecutive points have spacing
$d=l\,\det\mathcal L$. Indeed a primitive kernel generator
and a lattice point of pairing one form a basis. A second
dual basis vector takes value one on the kernel generator
and after reduction has normal component of magnitude
at most $l/2$. Its length is at least l, so $1/d\ge
\sqrt3\,l/2$. Approximating on the nearest line proves
the upper bound.

Assume condition 1. To see (1), for any test
$|F(y,c)|\le1$ let $f_z(x)$ evaluate it at the actual
arrival state and clock plus $z\in G$, and use zero if
no hit. It obeys
$$
          f_z(x)=f_{z+(1,x\bmod2)}(Tx) \quad(x>Y).
$$
Use the notation
$$
  A_z(W,R)=\frac1W\sum_{1\le x\le W} f_z(x)e(R(x/W)).
$$
For now take $R=0$, $j=\lfloor B/10\rfloor$. The proof
of WEYL (3) gives, uniformly for $0\le i\le 2j$,
$$
    A_z(X,0)=\sum_q\pi_i(q)
            A_{z+(i,q)}(X3^q2^{-i},0)+O_D(B^{-D}) .              \tag{5}
$$
The only change is updating the clock additions at each
step. In the extra-trit comparison $f_z$ is readable
after m steps from the count and state at that point
except on $x\le2^mY$, exactly as in CLOCK §1. All
widths in (5) are at least $X2^{-B/5}$, so the accumulated
errors are still smaller than every inverse power of B.

For any shift $s\in G$ take a representative $(h,d)$ with
$$
             |h|\le\rho\sqrt B,\qquad |h-\gamma d|\le\rho .
$$
Indeed translate any representative by a lattice element
approximating its negative in the scaled plane.
Compare (5) at $z=0,i=j+h$ with $z=s,i=j$, matching q
in the latter with $q+d$ in the former. The binomial laws
cost $O((1+|h|+|d|)/\sqrt j)$ in sum norm by convolution
at the smaller date and unimodality, including negative
shifts. The test labels are identical. Their widths
differ by a factor $2^{\gamma d-h}$, costing $O(\rho)$
up to exponentially small rounding. Thus the change in
any test is $O(\rho+B^{-1/2})$. Averaging over s
uniformizes the clock without changing the arrival state.
This proves (1) quantitatively, also valid with bounded
Y since we restricted to arrivals.

## 4. Polynomial tests

We use the same f with its extra index z. Write
$d_X=\mathbb E f_0(x)$ over $1\le x\le X$ and replace every
$f_z$ by $g_z=(f_z-d_X)/2$, including a common value on
nonarrival. The update rule remains exact above Y. For
$R(v)=\sum_{i=1}^k r_i v^i$ put $U=\max_i|r_i|$ and
use $A_z$ for the averages of $g_z$ from now on.
Let
$$
      \delta=\max(\rho,B^{-1/4}),\quad
      H=\lfloor2^{\delta B}\rfloor,\quad
      j=\lfloor\delta B/20\rfloor .
$$
We first show that $A_0(X,R)=o(1)$ uniformly for
$U\le XH^{-1/2}$.

For bounded U this follows by partial summation. Indeed
on every fixed proportional initial interval $[1,cX]$
with $0<c\le1$, (1) applies with the same quotient since
$B$ changes by a fixed additive constant. Thus before
centering the mean differs by $o(1)$ from that of the
mark averaged over all clock shifts. The latter is
invariant above Y and has the same mean up to $o(1)$
at $cX$ and X by WEYL (6). This proves the assertion
about $A_0$ on bounded U by step approximation, uniformly
in F.

Suppose then $U\to\infty$. The proof of WEYL (3)
continues to apply to the marked comparison (5)
with the new j and the weight R for all $i\le2j$.
Use the same pieces of length $\lfloor H^{1/8}\rfloor$.
Their log length is at least a fixed positive power of B,
and $W\ge X2^{-2j}$. Consequently the variation and
extra-trit errors still sum to $O_D(B^{-D})$ for every D.

Fix any positive integer M. For each $b=1,\ldots,M$
choose $(h_b,d_b)\in\Lambda$ with
$$
      |h_b|\le\rho\sqrt B,\qquad
              |\gamma d_b-h_b-b/M|\le\rho .
$$
This time we approximate $(0,-b/M)$ in the scaled
lattice. The shift of the clock index **vanishes** in G.
Use $i=j+h_b$ and match q as in §3. The binomial
comparison now costs $O((1+\rho\sqrt B)/\sqrt j)=o(1)$.
For $W_q=X3^q2^{-j}$ this gives
$$
       A_0(X,R)=\sum_q\pi_j(q)
          A_{(j,q)}(W_q\,2^{\gamma d_b-h_b},R)+o(1).
$$
Average over b. On each channel use the Cauchy–Schwarz
argument of WEYL §2 up to $3W_q$ to allow the largest
dilation. The function $g_{(j,q)}$ on that
channel is common to all b. The log dilations at distinct
b are separated by at least $1/(2M)$ eventually. Every
off-diagonal integral is $O_{k,M}(U^{-1/k})$ and all
Riemann sum errors tend to zero since $U/W_q\to0$
uniformly in q. The diagonal contributes $O(1/M)$ to
the squared bound. Let M grow after taking upper limits.
This proves the assertion on smooth phases.

For completeness, at every integer $0\le h\le H$,
$$
        X^{-1}\sum_{x\le X}|g_0(x+h)-g_0(x)|\ll\sqrt\delta .
$$
Use WEYL (10) at depth $\lfloor B/2\rfloor$. On agreement
of state **and** grade the clock indices match, and the
same exceptional sets work. If a correlation stayed
bounded away from zero, the averaging and differencing
proof in WEYL §4 would now give a period bounded in terms
of that lower bound and k alone. In detail (9) there for
$D=H$ gives higher coefficients rational up to
$O_k(1/(HX^{i-1}))$, with constants here also depending
on that lower bound. Averaging over period multiples up
to $H^{2/3}$ gives the linear coefficient rational to
$O_k(H^{-2/3})$ at that denominator. Averaging over the
period itself removes the rational phase with a bounded
scalar factor and $o(1)$ error. The smooth case just
proved rules out this correlation. Taking the supremum
over all tests F and replacing $d_X$ by the clock-uniform
comparison from (1) proves (2).

## 5. After a further descent

The uniformity in (1)–(2) survives adding to the clock
any function of the arrival state, changing the label
by a function of that state, or discarding any subset
of arrival states. The resulting law is compared with
uniform measure times the corresponding **subprobability**
of the retained labels. Indeed these are contractions
in sum norm preserving the comparison measure's product
form. For example one can continue from y all the way to
one and record the total two clocks there, discarding
any inputs that do not get there. To decide which quotients
of these total clocks are forced to be uniform on arrivals
by the sufficient direction, take $Y=\lfloor\sqrt X\rfloor$.
Then in the definition of l one can equivalently use
$B=\log_2 X$ since this only changes the scale by bounded
factors. We do not assert necessity after arbitrary further
descent.

The [finite checks](check_clock.py) cover 4,094 raw words
and 40,940 fixed-word crossing widths for CLOCK (3), the
running-maximum identity through eleven steps, and 126
oblique quotient lattices. For first arrival followed by
arrival at one they check 756 projected laws and 20,286
dual pairings. These do not address the analytic limits.
