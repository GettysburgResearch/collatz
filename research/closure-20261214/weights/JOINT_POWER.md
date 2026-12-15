# Joint smoothing at every strictly higher power

**PROPOSED written theorem.** At the biased parameters in
[LOOPS](LOOPS.md), including $p=1/3$, the pressure test at
an even power D has an implication for **every** real $d>D$.
Section 6 gives the sharp logarithmic weight threshold.
This sharpens the power range of [global/JOINT](../global/JOINT.md)
when a zero-pressure exponent is available. The proof uses
[BOOTSTRAP](BOOTSTRAP.md), [PACKETS](PACKETS.md) and their
dependencies. It does not show zero pressure at six.

Use the notation of LOOPS, $p\ne1/2$, even $D\ge4$, under
its condition (2) or (3). In particular $p\log_2 3<1$.
Suppose $A_D(p)=0$. Then the simultaneous transform of the
Bernoulli shortcut intercept satisfies
$$
         \boxed{\displaystyle
         \sum_{\xi\in\mathbb Z[1/3]/\mathbb Z}
          \int_{\mathbb R} |\chi(s,\xi)|^d\,ds <\infty
                           \qquad (d>D).}                         \tag{1}
$$
Conversely, (1) for every $d>D$ implies $A_D=0$. Indeed
by Hölder on each box in LOOPS (8) of volume $2^n$,
$A_D\le 1-D/d$ under the indicated integrability at d.
Let $d\downarrow D$. The result does not assert integrability
at the endpoint D.

The main issue is interpolation between sampling a polynomial
at the dyadic grid and integrating it on the circle. The
integer frequencies of the polynomial can be much larger than
the grid size. Our argument cuts at several randomly selected
dates near the end, then uses the discrete moment theorem on
the pieces. All cuts in the proof refer to chronological
parity words.

## 1. A graded integral

Set $e(t)=\exp(2\pi i t)$ and for $x\in\mathbb R/\mathbb Z$
use
$$
  W_{n,q}(x)=\mathbb E[1_{Q_w=q}e(xD_w)],\qquad
  J_n(d)=2^n\sum_q\int_0^1 |W_{n,q}(x)|^d\,dx,\qquad
                       a_d=(d-1)/2 .
$$
LOOPS gives $J_n(D)=B_n\le1$. We will prove
$$
                  J_n(d)\ll_{d,\epsilon} n^{-a_d+\epsilon}
                         \qquad(d>D,\ \epsilon>0).                \tag{2}
$$
Here and below constants can depend on p and D.

For a length l and the grade coefficients of ENERGY put
$$
            R_l(d)=\sum_{u\bmod 2^l}\sum_j|P_{l,j}(u)|^d .
$$
We have
$$
       R_l(D)\ll(1+l)^{D-1},\qquad
             R_l(d)\ll_d(1+l)^{-a_d}\quad(d>D).                  \tag{3}
$$
The first follows from BOOTSTRAP (3) and LOOPS (4).
For the second, at a character of exact order $2^s$,
the grade sequence is the primitive one of length s
convolved with the binomial law of length $l-s$.
Young's inequality bounds the sum of d-th powers by the
d-th power of the primitive absolute sum times
$O_d((1+l-s)^{-a_d})$, using the binomial maximum.
Sum over s using BOOTSTRAP and $a_d>1$. This includes
the trivial character by taking $s=0$.

## 2. Random dates with small phases

In a word of length n write $q_l$ for the number of ones among
its first l bits, with $q_n=q$. At an even cut l call the following
event good:
$$
              \|2^l 3^{q-q_l} x\|\le e^{-n^{3/5}} ,              \tag{4}
$$
where the norm is distance to the nearest integer. Thus
goodness at a cut depends on the **suffix grade only**.
Fix a positive integer b, to be taken as large as needed
but independent of n. Put $m_0=n^{4/5}$. Take b separated
intervals in $[n-2m_0,n-m_0]$, of lengths and mutual gaps
$\gg_b m_0$, and draw one even date uniformly in each,
independently.

Given any $B>0$, take b sufficiently large depending on B.
The polynomial restricted to words where **none** of these
cuts is good, averaged over the cuts, satisfies
$$
        \sup_{x,q}\left|\mathbb E_{\rm cuts}
             \mathbb E[1_{Q_w=q}1_{\rm none} e(xD_w)]\right|
                                                 \ll_B n^{-B}.   \tag{5}
$$
We justify the cancellation even after restricting the words.
For fixed x and q, reveal chronological pair grades $r_i$
with $R_i=\sum_{j<i} r_j$, also the final unmatched bit if
present. None of the restrictions changes when a mixed pair is
swapped. The uncentered phases at pair starts are
$z_i=4^i3^{q-R_i}x$. The mixed pair at i contributes a mask
$|\cos(\pi z_i/3)|$, since the two integer numerators
of that pair are one and two and the remaining grade is
$q-R_i-1$. Center $z_i$ modulo one as $x_i$. Then
$$
                    3^{r_i}x_{i+1}=4x_i+a_i,\qquad a_i\in\mathbb Z.
$$
When $|x_i|\ge1/18$ the mixed mask is at most
$\cos(\pi/54)$. Under iid pairs this test is known before
the pair is read, with q used as a fixed parameter. As in
EXCEPTIONAL §1, the expectation of the mask product times
the exponential of a small positive constant times the
number of active starts is at most one. The event that the
total grade equals q can just be imposed afterwards. Each
nonzero $a_i$ forces an active incident phase, allowing
the final phase as one extra. Thus more than $C_B\log n$
jumps cost $O_B(n^{-B})$ in the masked expectation.

Except on a set of iid probability smaller than every inverse
power, on every interval of $H=\lceil C n^{3/5}\rceil$ pairs
the product of $4/3^{r_i}$ is at least $e^{c H}$ for fixed
$c>0$, by concentration and positive mean log multiplier.
Choose C large enough. If the H pairs after a candidate cut
have zero labels, the centered phase there is at most
$e^{-n^{3/5}}$ in magnitude. On the paths left to consider,
at most $O_B(H\log n)$ dates can fail this test. Hence the
probability over the b independent choices that none is
good is $O_{B,b}((n^{-1/5}\log n)^b)$. This proves (5).

## 3. Estimating simultaneous good cuts

Fix any nonempty subset of the b dates and restrict to
words on which all dates of this subset are good. We
estimate the resulting graded integral of d-th powers.
The complementary conditions at unselected dates are **not**
imposed. In particular inclusion-exclusion on b dates
will apply.

During the proof the word of length N is either the original
word or the suffix after a selected cut. The parameter n
in the cutoff (4) stays unchanged. For a set of remaining
good cuts $\mathcal C$ use $W_{N,q}^{\mathcal C}$ for the
restricted sum and $J_N^{\mathcal C}(d)$ for its normalized
integral. Positions are relative to the new start and the
circle variable is the new x. We first note the crude estimate
$$
                    J_N^{\mathcal C}(D)\ll_b n^{O_D(b+1)} .      \tag{6}
$$
Indeed split by all grades in the consecutive blocks cut
out by $\mathcal C$, at most $(n+1)^{b+1}$ choices. On each
part the restriction is just a function of x and the grades,
which can be dropped after taking absolute values. The
unrestricted part at these block grades has D-th power
integral, normalized by $2^N$, at most $B_N\le1$ by the
integer collision formula, since the total grade is fixed.
Use the triangle inequality. The same crude bound holds
when imposing further restrictions on these grades alone.

Take the first remaining cut at l, leaving $m=N-l$ letters,
and let $\mathcal C'$ denote the later cuts relocated in the
suffix. Write $x=(a+y)/2^l$ with $0\le a<2^l$ integral and
$0\le y<1$. Thus $2^Ndx$ is counting measure in a times
$2^m dy$. For prefix grade j put $k=q-j$. By LOOPS (6)
the suffix factor is $W_{m,k}^{\mathcal C'}(y)$, and the
first cut requires $\|3^k y\|\le e^{-n^{3/5}}$. We may
restrict both j and k to within $\sqrt l\log n$ and
$\sqrt m\log n$ of their respective means. The error in
supremum norm is smaller than every inverse power by the
binomial tail. Its D-th integral is at most polynomial by
(6), so its d-th integral is also smaller than every
inverse power when $d>D$.

For the allowed j, the prefix factor is
$$
       \mathbb E[1_{Q_l=j}e(3^k(a+y)D_{\rm pre}/2^l)] .
$$
Replace $3^k y$ by its nearest integer $u_k$ in this
factor. The error in supremum norm is $O(e^{-c n^{3/5}})$
even after summing the grades, since $D_{\rm pre}/2^l$
has a bounded positive fractional moment as in ENERGY §4.
The new prefix factor is
$$
                P_{l,j}(U),\qquad U=-3^q a-3^j u_k .
$$
Crucially, U is **the same for every allowed j** at fixed
$q,a,y$. Indeed the allowed k have diameter
$O(\sqrt n\log n)$, so for $k'\ge k$ in this list,
$3^{k'-k}u_k=u_{k'}$ by (4). For each q and y with
nonempty list, U permutes the residues modulo $2^l$ as
a varies.

Consequently after summing over a and q at fixed y,
the d-th powers of the new expression are bounded by
$$
 \begin{split}
 \sum_{U\bmod2^l}\sum_q
    \left(\sum_{j+k=q} |P_{l,j}(U)|
                 |W_{m,k}^{\mathcal C'}(y)|1_{|k-pm|\le\sqrt m\log n}
                           \right)^d
 &\le R_l(d)\left(\sum_{|k-pm|\le\sqrt m\log n}
                     |W_{m,k}^{\mathcal C'}(y)|\right)^d\\
 &\ll_d R_l(d)(\sqrt m\log n)^{d-1}
                        \sum_k |W_{m,k}^{\mathcal C'}(y)|^d .
 \end{split}                                                       \tag{7}
$$
This is Young's inequality in grade, followed by Hölder.
At $d=D$, (3), (6) and (7) show that the approximating
expression has polynomial normalized D-th integral. Thus
the same is true for the replacement error by subtraction.
Its supremum bound justifies discarding the error for
every $d>D$.

Use (3) for $d>D$ in (7) and integrate. At the first cut
$l\asymp n$ and $m\asymp_b m_0$. At every later cut both
lengths are comparable to $m_0$ with constants depending on b.
After all cuts the last suffix has length in $[m_0,2m_0]$.
For every $A>0$ this gives uniformly
$$
 J_n^{\mathcal C}(d)\ll_{b,d,A}
   (\log n)^{b(d-1)}\left(\frac{m_0}{n}\right)^{a_d}
      \max_{m_0\le m\le2m_0} J_m(d)+n^{-A}.                      \tag{8}
$$

## 4. Closing the integral estimate

Fix $D<d_0<d$. For every subset in (8) its normalized
$d_0$-th integral is bounded by a constant, since
$J_m(d_0)\le J_m(D)\le1$ for unrestricted sums.
The same bound holds for the uncut expression. By inclusion-
exclusion, triangle inequality and averaging, the residual
in (5) therefore has bounded normalized $d_0$-th integral.
This use of an intermediate power avoids any dependence
of the polynomial exponent in (6) on the number of cuts
when applying (5). Given $A>0$, choose $B>A/(d-d_0)$
there and then fix b accordingly. The residual d-th
integral is $O(n^{-A})$. Apply inclusion-exclusion again
and (8) to get
$$
 J_n(d)\ll_{A,d}
    (\log n)^{b(d-1)}\left(\frac{m_0}{n}\right)^{a_d}
       \max_{m_0\le m\le2m_0} J_m(d)+n^{-A}.                      \tag{9}
$$
Take $A>a_d$. For $0<\epsilon<a_d$ induct with
$J_m(d)\le C m^{-a_d+\epsilon}$. The ratio of the main
bound to $C n^{-a_d+\epsilon}$ is at most a constant
times $(\log n)^{b(d-1)}n^{-\epsilon/5}$, tending to
zero. Enlarge C for finitely many smaller n. This proves (2).

## 5. From the graded polynomials to the simultaneous transform

Write $\xi$ of exact order $3^K$ and
$2^N\le |s|<2^{N+1}$, $K,N\ge0$. Take
$n=N+\lfloor\gamma K\rfloor+3$.
The affine prefix formula in LOOPS §3 gives
$$
 \chi(s,\xi)=\sum_q W_{n,q}(x)\,
                \chi(3^q2^{-n}s,3^q 2^{-n}\xi),\qquad
    x=2^{-n}s+2^{-n}\xi\bmod1 .                                 \tag{10}
$$
Here $2^{-n}\xi$ is division in the trit character group.
Uniformly on this shell the last factor is
$$
              O_A((1+|q-K|)^{-A})\qquad(A>0).                    \tag{11}
$$
Indeed the real argument is $3^{q-K}$ times a number
of absolute value in $[1/8,1/2]$, and the trit character
is trivial for $q\ge K$ or primitive of order $3^{K-q}$
otherwise. Apply PACKETS (5) for the limiting transform
$f_p$ at exponent $q-K$. Its compact base interval may be
extended from $|b|\ge1/4$ to $|b|\ge1/8$ here. The positive
tail proof there still has initial magnitude greater than
one for sufficiently large positive exponent, with the same
first crossing test. The negative tail only uses an upper
bound on the base magnitude and trit primitivity.
To separate real and trit inputs, approximate the negative
of the real base by dyadics $b=m/2^\ell$ with $3\nmid m$
and with the prescribed trit residue modulo
$3^{\max(1,K-q)}$. Such approximations exist by stepping
through a fixed residue class of numerators at each large
$\ell$, and converge in the real character by bounded
convergence. This proves (11).

For each sign and fixed K the x intervals of (10)
have disjoint interiors over the characters on the shell,
since the spacing is at least $3^{-K}$ and each interval
has length $2^{N-n}\le3^{-K}$. By (11), weighted convexity
bounds the d-th integral on this shell, summed over the
characters, by
$$
         C_d 2^n\sum_q (1+|q-K|)^{-2}
                            \int_0^1 |W_{n,q}(x)|^d\,dx .
$$
For fixed n there is at most one N at each K. Summing in
K gives $O_d(J_n(d))$. Sum (2) over n since $a_d>1$.

For $|s|<1$ take $n=\lfloor\gamma K\rfloor+3$.
For $q\le \theta n$ with $p<\theta<1/\gamma$ we have
$K-q\gg n$ for large n, so the negative tail of (11)
still applies. To allow the small real base, change it
to one of absolute value $1/4$ at cost $O(3^{-c(K-q)})$
in the transform by the finite fractional moment.
For $q>\theta n$, the sum of $|W_{n,q}|$ is at most
$e^{-c n}$ by the binomial tail. Its normalized D-th
integral is at most $(n+1)^{D-1}J_n(D)$ by Hölder, so its
normalized d-th integral is exponentially small. The same
spacing works on $|s|<1$. These bounds are summable in K,
proving (1).

The endpoint equivalence concerns a Fourier integrability
threshold and the sign of the pressure, with no assertion
of integrability at D. In particular no conclusion is made
about all individual conditional laws on trit fibres.

[check_joint_power.py](check_joint_power.py) checks the
common-frequency rule, the exact cuts, the grid tiling and the packet centers
on finite data.

## 6. Sharp logarithmic weights

Write
$$
             L(s,\xi)=1+\log(2+|s|)+\log\operatorname{ord}(\xi).
$$
Under the same assumptions and $A_D(p)=0$, for every $d>D$
and every real a,
$$
  \boxed{\displaystyle
    \sum_\xi\int_{\mathbb R} L(s,\xi)^a|\chi(s,\xi)|^d\,ds
             <\infty\quad\Longleftrightarrow\quad a<(d-3)/2 .}     \tag{12}
$$
The upper estimate follows from (2) and §5 because on the
shells there $L(s,\xi)\asymp n$. Choose $\epsilon>0$ with
$a+\epsilon-a_d<-1$.

The divergence direction in fact needs only
$0<p<1/\gamma,\ p\ne1/2$, and holds for every real $d>0$.
Use PACKETS §5 to choose a fixed signed m prime to six with
$C_p(m)\ne0$. For positive integers n, k with
$|k-pn|\le\sqrt n$ consider the character and real interval
$$
       \xi=2^n 3^{-k} m\bmod1,\qquad
             s=-2^n 3^{-k}m+u,\qquad |u|\le1 .
$$
Let $h(u)=\mathbb E e(uY)$. Uniformly on this set we claim
$$
      \sqrt n\,\chi(s,\xi)=
           \phi((k-pn)/\sqrt n)\, h(u) C_p(m)+o(1),                \tag{13}
$$
where $\phi$ is the Gaussian in ENERGY. In (10) take the
displayed n. Then $x=2^{-n}u\bmod1$ exactly, so the grade
factor is $\Pr(Q_n=q)$ times the conditional expectation
of $e(uD_w/2^n)$. For $q/n\to p$ the latter tends to $h(u)$
uniformly in $|u|\le1$, by the fixed-window truncation in
PACKETS §2 using just the real coordinate.

Restrict to $|q-pn|\le\sqrt n\log n$, at cost smaller than
every inverse polynomial by the binomial tail. In the last factor
of (10) the real perturbation $3^q2^{-n}u$ costs
$O(e^{-cn})$ by the positive fractional moment. What remains
is exactly $f_p(3^{q-k}m)$ by the opposite real sign in
the convention of PACKETS. Put $j=q-k$. After multiplication
by $\sqrt n$ the binomial bound and PACKETS (5) dominate
the summands by a summable sequence in j. For each fixed j
the Gaussian approximation by Stirling is uniform in k
in the stated range. Summing yields (13).

By continuity $|h(u)|\ge1/2$ on a fixed interval around
zero. Thus each indicated pair $(n,k)$ supplies real length
bounded below on which $|\chi|\gg n^{-1/2}$ and
$L(s,\xi)\asymp n$. For all sufficiently large n these pieces
are disjoint in the product frequency space. Distinct k give
distinct character orders $3^k$. At equal k the center
magnitudes double with n and tend uniformly to infinity in
the displayed regime. There are $\gg\sqrt n$ choices at each
n. Consequently the weighted integral is bounded below by
a positive constant times
$\sum_{n\ {\rm large}} n^{a-(d-1)/2}$, proving the asserted
divergence, including the borderline.

