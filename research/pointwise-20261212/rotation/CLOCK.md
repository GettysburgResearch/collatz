# A clock on a single high path cannot track a sum of two lists

**PROPOSED written theorem.** Use consecutive positive odd Collatz states
$2^{a_j}x_{j+1}=3x_j+1$, $a_j\ge1$. For a height $S\ge2$ put
$$
 A_{i,h}=\sum_{i\le j<i+h}\frac{S}{x_j},\qquad
 C_{i,h}=3S\sum_{i\le j<i+h}\log\left(1+\frac1{3x_j}\right).
$$
Both are additive over adjacent intervals. The second is exactly the
correction to the binary and ternary clocks, in natural logarithms
multiplied by $3S$.

For every $\eta>0$ there is $\epsilon>0$ with the following property.
Take $M,H\ge S^\eta$ and any segment with
$x_j\ge S$ for $0\le j<M+H$. For **any two lists of real numbers**
$p_i$ and $f_h$, even ones chosen after seeing the whole segment, and
$D=A$ or $D=C$,
$$
 \boxed{\frac{1}{MH}\#\{(i,h):0\le i<M,\ 0\le h<H,\quad
   x_{i+h}\le S^{1+\epsilon},\quad
   |D_{i,h}-p_i-f_h|\le S^\epsilon\}
       \ll_\eta S^{-\epsilon}.}                                  \tag{1}
$$
There is no simplicity, closure, maximum height or bound on the
division counts. Constants can be very poor.

For a single segment of N odd states above S, $N\ge S^\eta$, (1) gives
for all real c and v, with a possibly smaller $\epsilon>0$,
$$
 \frac1N\#\{0\le t<N:x_t\le S^{1+\epsilon},\quad
     |D_{0,t}-vt-c|\le S^\epsilon\}\ll_\eta S^{-\epsilon}.         \tag{2}
$$
Indeed take $p_i=c+vi-D_{0,i}$, $f_h=vh$, $H=\lfloor\sqrt N\rfloor$,
$M=N-H$ and apply (1) with $\eta/3$. Every date outside two end pieces
of length H has H representations. Reduce the exponent to absorb
the ends. Another consequence, by taking $p_i=0$ and maximizing
over each $f_h$ separately, is that for most lengths h the interval sum
is spread out **over its starting positions** at near-floor endpoints.

[PR 229, DISCREPANCY](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/DISCREPANCY.md)
has larger explicit radii for several cycle regimes and also allows
smooth changes in the rational angle. Here we get power savings for
near-floor observations on **arbitrary** polynomially long high paths,
with no occupation assumption on the remaining dates, and arbitrary
separate changes of the two clocks in (1). The proof uses the local
[near-return estimate](ROTATION.md), hence only finite Diophantine
type of $\alpha=\log_2 3$. In particular the application to growing
primitive cycles with their actual minima uses no sharp irrationality
exponent. The length hypothesis for a full lap is explained in
[DIGITS §3](DIGITS.md).

The main issue is that an angular difference small enough to give
Fourier cancellation compares **two** integer endpoints. Two sets of
low residues, each of size $Q^{0.961}$, may have all Q possible
differences. We use 32 endpoints with one shared reference. Almost
all their 31 differences simultaneously test interior frequencies.
The 32 sets of low residues then cost less than 31 full coordinates.

## 1. Sparse residues supplied by the floor

Choose a sufficiently small fixed $b>0$ and $0<e<b/10000$.
Set $t=\lfloor b\log_2 S\rfloor$, $Q=2^t$,
$n=\lceil(1+e)\log_2 S\rceil$. Define
$$
 u_j=\{\log_2 x_j\},\quad y_j=2^{u_j},\quad Z_j=2^n y_j .
$$
When $x_j\le S^{1+e}$ this $Z_j$ is an integer. At all such dates with
at least t more odd transitions above the floor, the possible
residues of $Z_j\pmod Q$ form a set $\mathcal R$ with
$$
                   |\mathcal R|\le Q^{0.961+o(1)} .                \tag{3}
$$

To prove this, fill in the intervening shortcut steps $T(2z)=z$,
$T(2z+1)=3z+2$. All intermediate even states lie above the floor
because they halve down to the next odd state. Take one representative
x for each realized residue of $x_j$ modulo Q. If q of its first t
shortcut departures are odd, then
$$
 2^t S\le 2^t T^t x\le3^q x+3^t,\qquad
                  \sum_{x} 2^{q(x)}\le3^t.
$$
The last inequality follows by splitting representatives by parity.
Within each part the images have different residues modulo $2^{t-1}$,
and odd starts pay a factor two. This is the moment method of
[PR 229, OCCUPATION](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/OCCUPATION.md).

Since $2\cdot3^t\le2^t S$ and
$2\lceil S^e\rceil 3^{\lfloor5t/8\rfloor}\le2^t$ for large S,
$q\ge\lfloor5t/8\rfloor$. Here use $\log_2 3<1.586$ and $b<1$.
There are at most $3^t/2^{\lfloor5t/8\rfloor}$ representatives.
Multiplying by one of the $O(\log S)$ powers of two for normalization
proves (3). [Floor.lean](Floor.lean) checks the finite affine bound,
moment argument, sparse count and numerical margins directly for T.

## 2. Choosing offsets by angle

It suffices first to work with $H=\lfloor S^\nu\rfloor$ for
$0<\nu<\min(\eta/2,1/4)$. In this paragraph M still satisfies
$M\ge S^\eta$. Drop the last t offsets, costing $O(t/H)$ and
ensuring the continuations in §1. The phases
$w_h=\{h\alpha\}$ of the H offsets have interval discrepancy
$O(S^{-d_0})$ for some $d_0>0$ by finite type, as in
[ROTATION §1](ROTATION.md). Choose
$$
 0<d<\min(d_0,1/4),\qquad 0<a<d/4.
$$
Divide the unit interval into $B=\lceil S^a\rceil$ equal bins of
width $\Delta=1/B$. Each bin contains $O(H\Delta)$ offsets.

Put $k=32$. For ordered k-tuples of offsets in the same bin put
$r_l=2^{w_{h_l}-w_{h_0}}$ for $1\le l<k$. Call such a tuple good if
for every nonzero integer vector $m=(m_l)_{1\le l<k}$ with
$\max |m_l|\le Q$,
$$
              \left|\sum_l m_l(r_l-1)\right|\ge S^{-d}.           \tag{4}
$$
All but $O(H^k\Delta^{k-1}S^{-c_1})$ of the same-bin tuples are
good for some $c_1>0$, provided $31b<d-a$. Indeed fix a vector,
choose $l$ with $m_l\ne0$, and hold all other offsets fixed,
including the reference. The disallowed phases of $h_l$ form an
interval of length $O(S^{-d})$ by differentiation in $w_{h_l}$.
Thus there are $O(HS^{-d})$ possibilities by discrepancy. There
are at most $O(H^{k-1}\Delta^{k-2})$ choices of the others and
$O(Q^{31})$ vectors. This proves the count, including repetitions.

## 3. One tuple

Fix a good tuple. Write $y=y_{i+h_0}$. Outside $O(M(S^{-a}+S^{-a_0}))$
indices i, the angle of y is farther than $3\Delta$ from each
endpoint of the unit interval, by angular discrepancy on the M
consecutive states starting at $h_0$. Here $a_0>0$ is given by
[ROTATION (2)](ROTATION.md). Since $H/S=o(\Delta)$ there is no
wrap when passing to any of the k observations. In particular
$$
 Z_{i+h_l}=2^n y r_l\exp\left(\frac{C_{i,h_l}-C_{i,h_0}}{3S}\right).
$$
The differences of A and C over at most H steps are $O(H/S)$.
If all k pairs are counted by (1) with radius $S^e$ and height
$S^{1+e}$ then $F_l=f_{h_l}-f_{h_0}$ is of size $O(H+S^e)$ and
$C_{i,h_l}-C_{i,h_0}=F_l+O(S^e)$. If any $F_l$ is too large
there are no such pairs. Choose $e<\nu$. Taylor expansion gives
$$
 |Z_{i+h_l}-Z_{i+h_0}-y\Omega_l|\ll S^{2e},\qquad
 \Omega_l=2^n\left(r_l-1+\frac{r_l F_l}{3S}\right).               \tag{5}
$$
The quadratic remainder costs $O(S^e H^2/S)$. Notice that $p_i$
has canceled, and the $\Omega_l$ are fixed when averaging over i.

By (4), provided $b+\nu+d<1$ and $b,e<a/4$, for all those same
nonzero m,
$$
 S^{1/2}\le |Q^{-1}\textstyle\sum_l m_l\Omega_l|\le S^{1-a/2}
$$
for large S. The perturbation in the sum inside the parentheses of
(5) is at most $O(QH/S)=o(S^{-d})$ and $|r_l-1|\ll\Delta$.
Thus [ROTATION (1)](ROTATION.md) bounds each corresponding normalized
Fourier coefficient of $(y\Omega_l/Q)_l$ by $O(S^{-c_2})$ over
**all** M choices of i. The exponent $c_2>0$ can be fixed using only
$a,\eta$ before taking b and e small.

For a prescribed vector of k residues from $\mathcal R$, equation
(5) places each circle coordinate within $O(S^{2e}/Q)$ of a specified
point. A product of 31 translated polynomials
$$
         \left|J^{-1}\sum_{j=0}^{J-1}\exp(2\pi i j z)\right|^2,
 \qquad J=\lfloor c Q/S^{2e}\rfloor
$$
with c sufficiently small is bounded below by a positive constant
on this box. Its constant term is $J^{-31}$, and its Fourier
coefficients have sum of absolute values one. Averaging the product
and summing over residue vectors bounds the fraction of simultaneous
hits for this tuple by
$$
 O(S^{-a}+S^{-a_0})+
 O\left(Q^{32\cdot0.961+o(1)}
    \big[(S^{2e}/Q)^{31}+S^{-c_2}\big]\right)
          \ll S^{-c_3}                                             \tag{6}
$$
for some $c_3>0$. Choose b satisfying the preceding restrictions
and $32b<c_2/2$, then $0<e<\min(b/10000,\nu)$.
The margin $31-32\cdot0.961=0.248$ absorbs the enlargement by
$S^{62e}$. Choices of the lists have no effect on these estimates.

## 4. From tuples to individual observations

If $R_{ij}$ is the number of hit offsets in bin j for start i and
$P=(MH)^{-1}\sum_{ij}R_{ij}$, convexity gives
$$
 M H^k\Delta^{k-1}P^k\le\sum_{ij}R_{ij}^k .
$$
Count the ordered tuples on the right by §2 and (6). The result is
$O(M H^k\Delta^{k-1}(S^{-c_1}+S^{-c_3}))$. Taking the k-th root
and restoring the discarded offsets proves a power saving. Decrease
$\epsilon$ below e and below all resulting savings.

Finally, for general $H\ge S^\eta$ split the columns into consecutive
groups of $\lfloor S^\nu\rfloor$ offsets and a remainder. For a group
starting at g shift the underlying trajectory by g, use the list
$p_i-D_{i,g}$ and use $f_{g+h}$ as the second list. This works
because $D_{i,g+h}=D_{i,g}+D_{i+g,h}$. The remainder costs
$O(S^{\nu-\eta})$. This proves (1).

## What remains open

For a putative cycle of minimum S, the total correction over one lap
is fixed by its two integer clocks. The argument excludes high local
concentration about linear interpolation at near-floor dates. It gives
no upper bound on the actual fluctuations. A cycle could have large
fluctuations or spend most of its time far above the floor. An escape
can avoid near-floor dates almost entirely.
