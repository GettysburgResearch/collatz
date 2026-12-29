# Subpower distances with the cap of three

**Explore · PROPOSED, source-qualified.** Inputs are the finite
[three-multiplication certificate](Three.md), a two-logarithm lower
bound, and a uniform Vinogradov mean value estimate specified below.
All logarithms in this note are natural.

**Claim.** For $1\le x,y\le X$, $3\nmid y$, the directed distance
in raw operations using only slots $U^kD$, $0\le k\le3$, is at most
$$
                 \exp\big(O((\log(2X))^{2/3})\big).
$$
The implied constant is absolute. This bounds the total number of
violations too. In binary length $n$ the bound is subexponential, and
the intermediate states may have far more than $n$ bits. Paths may
leave $[1,X]$. A lower bound of order $\log X$ is immediate for
$x$ large and $y=1$ since no slot decreases by more than a factor two.

Direct irrational rotation into a fixed endpoint requires resolution
of order $1/x$ for large $x$. The key here is to allow an entire
arithmetic progression of intermediate endpoints. Reaching one such
endpoint requires only a fixed **absolute** precision modulo the
progression. We do this separately at the two ends.

## 1. A short list of ratios

Write $e(z)=\exp(2\pi i z)$. Given any fixed arc length $\eta>0$,
and large real $Z$, we can choose positive integers $a,b$ with
$$
 a,b\le\exp(O_\eta((\log Z)^{2/3})),\qquad
 R=2^b/3^a\in[512,2048]
$$
so that $ZR$ modulo 1 hits any prescribed open arc of length $\eta$.
The same holds with $Z/R$. The exponents can be taken tending to
infinity. The list of tested pairs can be shared for all arcs at the
given $Z$.

**Proof.** Put $L=\log Z$, $H=A L^{2/3}$ for a sufficiently large
fixed $A$. By Dirichlet approximation choose positive integers $q,p$
with $q\le\lceil\exp H\rceil$,
$$
  0<|\delta|=|q\log3-p\log2|\le e^{-H},\qquad
  H\le B=-\log|\delta|\ll H.
$$
The last inequality is the standard lower bound for two rational
logarithms, for instance [Lemma 2.1 here][logs] with fixed 2 and 3.
Set $P=\lfloor\exp(B/4)\rfloor$. For $1\le s,t\le P$ take
$$
      a=qst,\qquad b=10+pst,\qquad R=1024\exp(-\delta st).
$$
These ratios are uniformly $1024+o(1)$ and the clocks have the
required sizes.

We show that for any fixed positive integer $h$, the average of
$e(hZR)$ or $e(hZ/R)$ has limsup in absolute value at most
$\exp(-c A^3)$ with an absolute $c>0$. This suffices. For instance
take a fixed nonnegative continuous tent supported strictly in the
arc, with positive integral, approximate uniformly within a quarter
of its integral by a trigonometric polynomial, and translate the same
polynomial to any arc center. Make $A$ large compared with the finite
sum of absolute Fourier coefficients divided by the integral.

Put $m=L/B$ and $k=\lceil 2m\rceil$. We have $m\to\infty$.
Up to a constant the phase is
$$
       \sum_{j=1}^k \xi_j (st)^j+o(1),\qquad
       \xi_j=c_h Z(\pm\delta)^j/j!,
$$
where $c_h$ is $1024h$ or $h/1024$. The error is uniform since
$|\delta|P^2\le\exp(-B/2)$ and $L-(k+1)B/2\le-B/2$.

We give the double-sum argument to keep track of growing degree.
It is a version of the Korobov method in [Kerr, Mérai and Shparlinski,
§2.5][kerr]. Use only their Lemma 2.4 (Ford's explicit mean value
bound) as the analytic input here. For $k\ge129$ there is an integer
$2k^2\le r\le4k^2$ such that the number of pairs of $r$-tuples
in $[1,P]$ with equal sums of powers of every degree $1$ through $k$
is at most
$$
              k^{3k^3}P^{2r-k(k+1)/2+k^2/1000}.
$$

Let $\mu$ be the law of the vector of differences of the power sums
of two independent uniform $r$-tuples. By Cauchy-Schwarz its largest
atom is at zero. Thus
$$
    \|\mu\|_2^2\le\mu(0)\le
         k^{3k^3}P^{-k(k+1)/2+k^2/1000}.
$$
Let $S$ be the **normalized** double sum of the polynomial phases.
Apply Jensen with power $2r$ first to the average over $s$, expanding
the inner absolute moment over $t$. The result is an average over
$w\sim\mu$ of $\mathbb E_s e(\sum_j\xi_j s^j w_j)$. Apply Jensen
again to this outer average with the same power, then expand in $s$.
This gives
$$
 |S|^{4r^2}\le\sum_{v,w}\mu(v)\mu(w)e\left(\sum_j\xi_jv_jw_j\right)
 \le\|\mu\|_2^2\prod_{j=1}^k\|M_j\|_{2\to2},
$$
where $M_j=(e(\xi_j v w))_{|v|,|w|\le rP^j}$. The last inequality
uses the tensor product of the matrices, with $\mu$ extended by zero.

The trivial norm bound is $N_j=2rP^j+1$. For
$1.2m\le j\le1.4m$, put $\lambda=|\xi_j|$.
Then $\log N_j=jB/4+o(L)$ and
$\log\lambda=L-jB+o(L)$ uniformly. In particular
$$
 \frac1{N_j}+\lambda+\frac1{N_j^2\lambda}\le e^{-0.18L}
$$
for large $Z$. To bound the norm squared use the maximum absolute
row sum of $M_j M_j^*$. The geometric progression bound gives at most
$$
 C(1+N_j\lambda)\big(N_j+\lambda^{-1}\log(2N_j)\big).
$$
Indeed group differences $v-v'$ by the nearest integer to
$\lambda(v-v')$. In each group the closest terms cost $O(N_j)$
and the others are bounded by the harmonic sum with spacing
$\lambda$. After taking the square root this saves at least
$\exp(0.08L)$ over the trivial norm for each such $j$.

There are at least $0.19m$ such indices for large $Z$. Combining,
$$
 \log |S|^{4r^2}
 \le 3k^3\log k+O(k\log(3r))
       +(k^2/1000)\log P-0.0152mL
 \le -0.01mL.
$$
Here $k^3\log k=o(mL)$ and $(k^2/1000)\log P\sim0.001mL$.
Since $r\ll m^2$, the saving after taking roots is
$\gg L/m^3=B^3/L^2\ge A^3$ in the negative logarithm. This proves
the claimed limsup and the ratio assertion.

## 2. Descent to 1

For each source residue modulo 64 fix the midpoint $u_0$ of a
successful entrance cell from [Three](Three.md). Choose $\tau>0$
smaller than half the narrowest such cell. For large clocks,
$$
          |2Ry-2x-1-u_0|<\tau,\qquad 3\nmid y
$$
suffices for a path with the prescribed $a,b$. Indeed
$v=u/(2R)<1/16$ for $R\in[512,2048]$, so a bounded number of
terminal divisions can be set aside to put $v$ in the entrance octave.
This uses only the finite check and induction.

For large $x$ apply the reciprocal ratio assertion with
$Z=(2x+1+u_0)/6$. Require $Z/R$ within $\tau/(6\cdot2048)$
of $1/3$ modulo one. We obtain an integer $y\equiv1\pmod3$
satisfying the last display and $1\le y<x/2$. Iterate until the
source is bounded and use the qualitative theorem for the finitely
many remaining inputs. Summing over $O(\log X)$ stages preserves
the claimed form.

## 3. From 1 to a prescribed unit

To work backwards from large $y$, prepend eight $B_2$ slots to the
segment under construction. There is an arithmetic progression
$w=w_0+256t$ on which they are legal. Indeed the numerator of
$B_2^8(w)$ over denominator $256$ has odd slope $9^8$, so exactly
one residue gives integrality. Nonintegral intermediates cannot be
repaired. Its image is $x=x_0+9^8 t$. Choose $t$ in a fixed residue
class modulo $3\cdot64$ making $w\equiv1\pmod3$. Then $x$ lies in
a fixed progression $x\equiv c\pmod M$, $M=9^8\cdot3\cdot64$,
and $u_0$ is fixed by this progression.

Apply the direct ratio assertion to $Z=y/M$, demanding that $ZR$
lie within $\tau/(2M)$ of $(c+(1+u_0)/2)/M$ modulo one. It supplies
an $x$ in this progression with the same entrance inequality.
Moreover $x\le2048y$ and $x\to\infty$, so
$1\le w\le x/(9/2)^8<y/2$ for large $y$. This builds a directed
path from the smaller unit $w$ to $y$. Repeating backwards to a
bounded target and using the qualitative theorem there gives the
claim after concatenation through 1.

The statement gives a bound for paths in the controlled graph only.
In particular the proof chooses many nonordinary continuations in
the finite table. The short list of ratios does not confer that
freedom on a prescribed ordinary trajectory.

[logs]: https://uwaterloo.ca/pure-mathematics/sites/default/files/uploads/documents/well-spaced-integers.pdf
[kerr]: https://ems.press/content/serial-article-files/25418#page=6
