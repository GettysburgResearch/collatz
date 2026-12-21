# Exact parity coding forces a size threshold for perturbations

**PROPOSED.** These elementary obstructions delimit [the finite-state construction](MACHINE.md). They apply to ordinary positive integer maps. No complexity assumption is used.

Let $W$ halve evens. Write $W(x)=T(x)+e(x)$ on odds, where $T(x)=(3x+1)/2$. Assume positive integer values. Say $W$ has exact parity coding if for every $d\ge1$ its first $d$ departure parities are well-defined on residues modulo $2^d$ and biject those residues with binary words of length $d$.

## 1. Locality and ordinary size

Exact parity coding is equivalent to
$$
          v_2(e(x)-e(y))\ge v_2(x-y)\qquad(x,y\text{ odd}),              \tag{1}
$$
using $v_2(0)=\infty$. In fact if $x,y$ first differ at bit $k\ge1$, their parity words must first differ at index $k$. After one step their words first differ at $k-1$, so $v_2(W(x)-W(y))=k-1$. On odds the same holds for $T$, and subtracting gives (1). Conversely (1) implies the valuation drops by exactly one on each equal-parity pair until the first different departure. This proves the coding property.

Suppose all $e(x)$ are in one class modulo an odd positive integer $m$. In particular $m=1$ always works. If every odd image is $2\bmod3$, one can take $m=3$. Then
$$
   \limsup_{\substack{x\to\infty\\x\ {\rm odd}}}
     \frac{|e(x)|}{x}<\frac m3
   \quad\Longrightarrow\quad
   e(x)\text{ depends only on }x\bmod2^J\text{ for some fixed }J.        \tag{2}
$$
Choose $r<m/3$ and $B$ so that $|e(x)|\le r x+B$. For each $k$ and odd $0<u<2^k$, the difference $e(u+2^k)-e(u)$ is divisible by $m2^k$ by (1), yet has magnitude at most $3r2^k+2B$. Thus it vanishes for all $k\ge J$ with $J$ sufficiently large. Removing the high bits one at a time proves (2). For corrections of one sign the same argument replaces $3r$ by $2r$.

In particular a sublinear correction with exact parity coding gives only a finite residue table. Conversely any nonzero correction obeying (1) must change a full residue class. Take $x$ with $e(x)\ne0$ and reduce modulo $2^{1+v_2(e(x))}$. Thus no density-zero perturbation retains this coding.

## 2. Sharpness with exact predecessor counts

For an integer $j\ge1$ define
$$
       d_j=\sum_{i=0}^{j-1}(-2)^i=\frac{1-(-2)^j}{3}.
$$
On odd $y$ put $j=v_2(y+1)$ and $P(y)=y+2d_j$. This permutes positive odds. For each $j$ the input class is $y=2^j-1\bmod2^{j+1}$. Its least positive representative goes to
$$
       \frac{2^j-1}{3}\quad(j\text{ even}),\qquad
       \frac{5\cdot2^j-1}{3}\quad(j\text{ odd}).
$$
Both are positive and smaller than $2^{j+1}$. Each entire progression therefore maps onto the positive progression with that first term and the same step. The target class is exactly $v_2(3P(y)+1)=j$ since
$$
                     3P(y)+1=3(y+1)-2(-2)^j.
$$
These classes partition positive odds. The valuation of a difference on the same class is unchanged by translation. Between two classes it is the smaller $j$ before and after applying $P$, by the class formulas. This proves isometry.

Fix $A\ge2$. On $x=2^A y-1$ with odd $y$, put $\pi(x)=2^A P(y)-1$, and set $\pi(x)=x$ otherwise. This permutes positive integers isometrically and preserves $v_2(x+1)$, including across the boundary of the class. For $W=T\circ\pi$ the correction is $3\cdot2^A d_j$ there and zero elsewhere. All predecessor counts and the initial lengths of odd runs agree with the ordinary ones. The correction is unbounded, with
$$
       \limsup_{x\to\infty}|e(x)|/x=1.
$$
Indeed $|3d_j|\le 2^j+1$ and $y\ge2^j-1$, with equality in the lower bound for arbitrarily large $j$. Bounded $j$ contribute zero in the limit. This attains the threshold in (2) for $m=3$.

For $m=1$, use $e(x)=d_{v_2(x+1)}$ on odd $x$. It satisfies (1) since $d_{j'}-d_j$ is divisible by $2^j$ for $j'>j$. The new odd images are positive and the same calculation gives limsup $1/3$. These examples concern the rigidity bound alone. They make no hardness claim.

## 3. A remaining intermediate problem

A table as in (2) still permits nontrivial isometric permutations of odd arguments, for instance exchanging $1$ and $5$ modulo 8 by translations and fixing the other classes. Such a table uses only a fixed number of low bits. Whether there is a P-hard first descent problem even in this more restrictive family is open here. An unrestricted finite-state scan can change digits arbitrarily far from the low end. This is precisely the freedom used in [Machine §4](MACHINE.md#4-programming-one-scan-per-gate).
