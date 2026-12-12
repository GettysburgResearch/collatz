# Finite imitation of a quadratic schedule

**PROPOSED.** This gives a length bound for actual positive inputs
following certain growing parity schedules. It also strengthens the
[stack period 237 proof](https://github.com/GettysburgResearch/collatz/blob/dd245a712f985909f541590e3f6c179b7ba011e4/research/stack-combined-moments/TWO_PRIMES.md)
to **381**. We use the idea there of a row cancellation followed
by a geometric grid. Here the height uses full minors, the centering
is asymmetric, and a moving minimum at the prime 2 allows arbitrary
periodic changes of the coefficients in one version. All series
evaluations below are separate in the real and dyadic fields.

## 1. The estimate

Let $D=2^L<P=3^H$, with L and H positive integers. Put
$T=D/P$, $\rho=\log_P D$, $\delta=1-\rho$. Take
$$
 f_j=q_j 2^{U_j}3^{-V_j},\qquad
 U_j=L(Aj^2/2+Bj)+u_j,\quad V_j=H(Aj^2/2+Cj)+v_j,\qquad j\ge0.
$$
Here $A>0$, the exponents are integers, and $q_j\in\mathbb Q^\times$,
$u_j,v_j$ are periodic with common period r. The constants in the
estimates may depend on this entire fixed template. Let
$F(Y)=\sum_{j\ge0} f_jY^j$ and write $F_2,F_\infty$ for the two
values at 1. For a rational $\xi=a/b$ in lowest terms write
$h=\log_P\max(2,|a|,|b|)$.

Use parameters $d>1$, $0\le t\le1$ rational, $0<l<b_1$, and set
$$
 u=\frac{t^2+(1-t)^2}{2}+\frac1{6(d-1)},\quad
 v_0=\frac{\rho t^2+(1-t)^2}{2},\quad v=u-v_0.
$$
If $t<1$, require the successive differences of $-v_3(f_j)$
to be eventually strictly increasing. For $t=1$ there is no such
hypothesis. Require the following strict inequalities.
$$
\begin{aligned}
 p(x)&=\rho x+\rho/2-\delta td-\delta(x+d)^2/2-u>0
                                      &&(x=l,b_1),\\
 \delta(l+1)^2/2&>v,\qquad
 \delta(b_1-l)((b_1+l)/2+t)> r v.                    \tag{1}
\end{aligned}
$$
Then $F_2$ is irrational. Quantitatively, for every rational $\xi$,
$$
 v_2(\xi-F_2)\ll 1+h^2.
$$
On any set with $|\xi-F_\infty|\ge P^{-C_0(1+h)}$ in the real
embedding for a fixed constant $C_0$, this strengthens to
$$
                 v_2(\xi-F_2)\ll_{C_0} 1+h.                    \tag{2}
$$
In particular the second estimate applies with a fixed positive
real separation.

For $T=64/81$ use the following rows. The bounds in (1) use only
$0.94639<\rho<0.94640$, verified by powering.

| d | t | l | $b_1$ | r through | extra hypothesis |
|---:|---:|---:|---:|---:|---|
| 5.4 | 0.11 | 1.27 | 23.25 | 381 | strict differences at 3 |
| 4.34 | 1 | 1.2 | 25.43 | 242 | none |

More generally for all sufficiently small positive $\delta$, (1)
holds through $1.60/\delta^2$ with the extra hypothesis and
$0.92/\delta^2$ without it. To see this take $d\sim c/\delta$,
$(c,t)=(11/40,0)$ or $(1/5,1)$ respectively. Let $\delta l$ and
$\delta b_1$ be just inside the two positive roots
$1-c\pm\sqrt{1-2c}$ of $x-(x+c)^2/2=0$. The latter polynomial
is the limit of $\delta p(x/\delta)$. As the interior margins
shrink, the last bound of (1), scaled by $\delta^2$, tends to
$$
 \frac{2(1-c)\sqrt{1-2c}}{t^2/2+1/(6c)},
$$
strictly above the two indicated constants. Fix small positive
margins before taking $\delta$ small. No uniformity in the length
constant of (2) across different templates is claimed.

## 2. A short relation from the minors

Deleting any fixed initial segment preserves the estimates being
proved. Indeed this adds a fixed rational, and starting at a later
index preserves the hypotheses with new linear and periodic terms.
We may suppose that the extra hypothesis, when used, holds from
index zero. Take n large through multiples of a common denominator,
$M=dn$, $\mu=M+tn$, $g_k=\lfloor A(\mu k-k^2/2)\rfloor$ for
$0\le k\le M$. Form the n rows
$$
              R_{ik}=T^{g_k} f_{M+i-k},\qquad 0\le i<n.
$$
There exists a nonzero integer vector c in their common kernel with
$$
             \log_P\max_k |c_k|\le An^2(u+o(1)).                 \tag{3}
$$

Here are details including the rank issue. If rows are dependent,
keep a basis chosen from them and replace each unused row by a
single-coordinate row, retaining just one nonzero entry of that
row. At each step some coordinate direction lies outside the
current span since $M+1>n$. This produces full row rank with the
same upper bounds on all determinant terms. Its kernel suffices.

Let $m_I$ be the full minors of this new rational matrix. The
covolume of the integer kernel in its span equals the Euclidean
norm of the *primitive* integer vector proportional to the list of
minors. Indeed a basis of the saturated integer kernel extends to
a unimodular basis of the ambient integer lattice. Its exterior
product is primitive, as is its Hodge dual, which spans the same
line as the row exterior product. The dual preserves Euclidean
norm. Thus the covolume is
$$
       \left(\sum_I m_I^2\right)^{1/2}
                \prod_{\text{primes }p}\max_I|m_I|_p .
$$
At primes outside 2 and 3 the product contributes at most $P^{O(n)}$
since the $q_j$ range over a fixed finite set of rationals.

For each nonzero determinant term take its injective assignment
$i\mapsto k_i$. Its log absolute values to base P at 2, 3 and
infinity are respectively $-\rho,1,-\delta$ times
$$
             A\sum_i[(M+i)^2/2+(tn-i)k_i]
$$
up to $O(n^2)$. The permutation count and the number of minors
cost $O(n\log n)$ in the archimedean logarithm. Therefore the log
covolume is at most A times the width of the assignment sums
$\sum_i(tn-i)k_i$, plus $O(n^2)$. Use the width over **all**
injections, allowing even the terms suppressed by the rank repair.

In the maximum the positive weights in decreasing order take
$M,M-1,\ldots$, and the negative weights in decreasing order of
absolute value take $0,1,\ldots$. Interchanging these choices
gives the minimum. The lists do not collide. The width divided
by $n^3$ tends to
$$
 \sum_{z=t,1-t}\int_0^z(z-x)(d-2x)\,dx
   =\frac d2[t^2+(1-t)^2]-\frac{t^3+(1-t)^3}{3}=(d-1)u ,
$$
where both contributions count even for $t=1/2$.
Minkowski's convex body theorem in dimension $M+1-n$ now gives
(3), since a ball of radius $O(\sqrt{M+1})$ times the covolume to
the power $1/(M+1-n)$ suffices.

## 3. The leftmost coefficient

Write $k_0$ for the first nonzero index. We need
$$
           \log_P|c_{k_0}|\ge An^2 v_0-O(n).                    \tag{4}
$$

**At 2, even with arbitrary periodic perturbations.** Put
$E_j=v_2(f_j)/L=Aj^2/2+Bj+O(1)$. Choose a real slope $\lambda$
such that $E_j-\lambda j$ has a unique minimum at an integer
$J=M-k_0+O(1)$ with $J\ge M-k_0$. To do so take $\lambda$
within one of $A(M-k_0+C_1)+B$ for a sufficiently large fixed
$C_1$, avoiding ties. The quadratic confines every minimizer to a
fixed distance of the indicated center, uniformly in $k_0$.

For $t>0$ choose $b'=k_0+tn-C_2$ with $C_2$ a fixed integer
large enough that $M\le J+w<M+n$ whenever $k_0\le w\le b'$.
The upper cutoff may exceed M. Minimize
$$
 H_k=v_2(c_k)/L+g_k-\lambda k
$$
over nonzero columns through $b'$, obtaining w. In row $J+w$
(indexed by the argument before subtracting k), after subtraction
of $\lambda(J+w)$ the normalized cost is
$H_k+E_{J+w-k}-\lambda(J+w-k)$. Among the restricted columns w
is the unique minimum. Since the row cancels, some nonzero
$k>b'$ has cost no greater. In particular such a column must exist.
Put $x=k-k_0$ and $y=w-k_0$. For this competitor, using
$v_2(c_k)\ge0$, the excess over
$g_{k_0}-\lambda k_0+E_J-\lambda J$ is at least
$$
 A[tnx-x^2/2+(x-y)^2/2]-O(n)
 =A[(tn-y)x+y^2/2]-O(n)
 \ \ge\ A t^2n^2/2-O(n).
$$
Here $0\le y\le tn-C_2$, $x\ge tn-C_2$, and all indices
are $O(n)$. Comparing first with w and then with $k_0$ gives
$v_2(c_{k_0})/L\ge A t^2n^2/2-O(n)$. At $t=0$ this is automatic.

**At 3.** If $t<1$, put $E'_j=-v_3(f_j)/H$. Use row costs
$v_3(c_k)/H-g_k-E'_{j-k}$, in order $j=M+n-1,M+n-2,\ldots$
down to $\mu$. The change from j to $j-1$ is strictly decreasing
in k by the hypothesis. Every row has two or more minimizers,
and the largest minimizer of one row is at most the smallest of
the next. With w the current largest minimizer and z the previous
largest, starting with $z=k_0$, we have $w-z\ge1$ and
$$
 [v_3(c_z)-v_3(c_w)]/H
           \ge A(j-\mu)(w-z)-O(w-z+1).
$$
This is direct subtraction using $E'_j=Aj^2/2+Cj+O(1)$.
The errors telescope to $O(n)$ in total. Thus
$v_3(c_{k_0})/H\ge A(1-t)^2n^2/2-O(n)$, also trivial at $t=1$.
Combining the two divisibilities proves (4).

## 4. From precision to identities

Write $V(Y)=\sum c_k T^{g_k}Y^k$ and U for the terms of $VF$
of degree below M. The rows ensure that $VF-U$ starts at degree
at least $M+n$. For s a nonnegative multiple of r, put
$$
 P_s=\sum_{j<s}f_j,\quad
 R_s=2^{L(As^2/2+Bs)}3^{-H(As^2/2+Cs)},\quad y_s=T^{As}.
$$
These are rational, since in each exponent the constant and
linear coefficients of the shift difference are integral by
evaluation at $j=0,1$. In either field
$$
               F(1)=P_s+R_s F(y_s).
$$

There are constants $\eta>0$ small and $C_3$ large such that for
all sufficiently large admissible n no rational $\xi$ satisfies
all three conditions
$$
 h\le\eta An^2,\qquad |\xi-F_\infty|\ge P^{-\eta An^2},
                 \qquad v_2(\xi-F_2)\ge C_3 n^2 .                \tag{5}
$$
We prove this uniformly over $\xi$. Use all multiples s of r with
$\sigma=s/n\in[l,b_1]$. Write
$$
 L_*=(\sigma+d+1)^2/2-(1-t)d,\qquad K_*=(\sigma+d)^2/2+td.
$$
The rational
$$
           J_s=(\xi-P_s)V(y_s)-R_s U(y_s)
$$
equals $(\xi-F_2)V(y_s)+R_s(VF-U)(y_s)$ at 2. Its valuation is
at least $LAn^2 L_*-O(n)$. Indeed the first summand suffices
by the choice of $C_3$ and $v_2(V(y_s))\ge0$. In the series for
the second summand a term at degree j arising from column k,
before $c_k$, has normalized 2-valuation
$$
         A[(s+j)^2/2+(\mu-j)k]+O(n+j).                         \tag{6}
$$
Its negative 3-valuation divided by H has the same form, and
its real log to base P has the main term multiplied by
$-\delta$. For $j\ge M+n$ take $k=M$ for a lower bound on the
bracket. This lower bound increases at rate at least n in j,
so its minimum even with the linear error occurs at the initial
degree for a consistent lower envelope.

A fixed integer times $|b|P^{\lceil An^2 K_*+O(n)\rceil}$
clears $J_s$. The fixed factor absorbs all negative initial
exponents at 2 and periodic denominators. For (6) with $j<M$
use $k\le j$ and
$(s+j)^2/2+(M-j)k\le(s+M)^2/2$. For $P_s V(y_s)$ combine
the largest negative 3-valuation in the prefix with
$g_M+AsM$, which gives the same bound. At infinity $P_s$ is
bounded, $R_s$ is bounded, $y_s\le1$, and the sum of absolute
values of the $f_j$ converges. After clearing, the absolute value
is at most $P^{An^2(K_*+u+\eta+o(1))}$ by (3), using the numerator
and denominator height just once. A nonzero integer divisible
by the indicated power of two is larger, since
$\rho L_*-K_*-u=p(\sigma)$ and this concave quadratic has strictly
positive minimum on the grid interval. Choose $\eta$ below the
minimum. Thus $J_s=0$ as a rational for every grid point.

## 5. At the real embedding

Subtract the real series identity. Using (5) and summing the
tail as in (6), including (3), gives
$$
      |V(y_s)|\le P^{An^2(u+\eta-\delta L_*+o(1))}.             \tag{7}
$$
Factor $V(Y)=T^{g_{k_0}}Y^{k_0} W(Y)$. On the circle of radius
$R=T^{-Atn}$ every term of W has modulus at most
$T^{-1}\max|c_k|$, since
$$
 g_k-g_{k_0}-Atn(k-k_0)=A[M-(k+k_0)/2](k-k_0)+O(1)
$$
with floor error at least $-1$. Jensen's formula and (4) give
$$
 \sum_{W(\zeta)=0}\log_P^+(R/|\zeta|)\le An^2(v+o(1)).
$$
Choose $1<\alpha<T^{-Ar/2}$. If each disjoint interval
$[y_s/\alpha,\alpha y_s]$ contained a root modulus, the sum would
be at least
$$
    An^2\delta(b_1-l)((b_1+l)/2+t)/r-O(n),
$$
contrary to (1). At a remaining point, every root satisfies
$|y_s-\zeta|\ge (1-1/\alpha)|\zeta|$. Multiplication yields
$$
   |V(y_s)|\ge (1-1/\alpha)^M |c_{k_0}|T^{g_M+AsM}.
$$
Since $L_*-(d^2/2+td+\sigma d)=(\sigma+1)^2/2$, this contradicts
(7) with $\eta$ also below the second strict margin of (1).
This proves the assertion about (5).

For (2) choose n a sufficiently large admissible integer of size
$\asymp\sqrt{1+h}$ so that the first two conditions hold. For the
unrestricted estimate choose an integer $j\asymp 1+h$ sufficiently
large that the terms from j onward have strictly increasing
2-valuation, the real tail is $O(2^{U_j}3^{-V_j})$, and
$$
        3^{V_j-V_{j-1}} \gg P^h
$$
with an arbitrarily large fixed factor. This is possible since
$V_j-V_{j-1}=HAj+O(1)$. If $v_2(\xi-F_2)\le v_2(f_j)$ the
claimed quadratic bound already holds. Otherwise
$v_2(\xi-P_j)=U_j+O(1)$ with $\xi-P_j\ne0$. After multiplying
by a fixed integer times $|b|3^{V_{j-1}}$ this is an ordinary
nonzero integer divisible by $2^{U_j-O(1)}$. Consequently
$$
  |\xi-P_j|\gg 2^{U_j}3^{-V_{j-1}}P^{-h},
$$
more than twice the real tail. Hence
$|\xi-F_\infty|\ge P^{-O((1+h)^2)}$. Now take n sufficiently large
of size $\asymp 1+h$ in (5). This also precludes $\xi=F_2$,
including the case of possible coincidence with the real value.

## 6. Ordinary finite schedules

For the centered chart $64X_{i+1}=81X_i-17e_i$, $e_i\in\{0,1\}$,
suppose $X_0\ge2$ is an ordinary integer and the first m digits
are the indicator of the dates $E_j$ lying in $[0,m)$. Let
$E_j=Aj^2/2+Bj+u_j$ be a strictly increasing nonnegative integral
sequence with periodic $u_j$. Use $f_j=(64/81)^{E_j}$.
Iteration gives
$$
              v_2((81/17)X_0-F_2)\ge6m .
$$
The separation at infinity is at least $81/17$ since
$0\le F_\infty\le81/17$. Therefore $m\ll1+\log X_0$ through
period 242, or through 381 with strictly increasing gaps.
In particular this works for the
[stack schedule](https://github.com/GettysburgResearch/collatz/blob/dd245a712f985909f541590e3f6c179b7ba011e4/research/stack-combined-moments/PROOF.md)
$E_0=0$, $E_j-E_{j-1}=9(m_0+\sum_{i=1}^j d_i)+1$
with positive periodic increments $d_i$ and $m_0\ge0$. Here
$A=9\sum_{i=1}^r d_i/r$ by taking the r-step difference.
The irrationality conclusion for the associated dyadic series
survives any fixed rational affine change of nonzero slope,
including finite steering before a tail at its updated height.

For ordinary Collatz let $T_c(2x)=x$, $T_c(2x+1)=3x+2$.
Fix a length-L word with H odd steps and carry c, so its branch is
$x\mapsto(Px+c)/D$. At dates $E_j$ replace this word by another
word of the same length and grade with carry $c_j\ne c$, chosen
periodically in j with common period r including $u_j$. Use
$f_j=(c_j-c)T^{E_j}$. If a positive integer x follows m blocks
of this tape, then
$$
  v_2\!\left(-Px-\frac{c}{1-T}-F_2\right)\ge Lm.
$$
Indeed the inverse recurrence multiplied by P gives the series
of the negative carries with powers $T^i$, and the ordinary
remaining endpoint is integral. In the real embedding the distance
is at least $Px$ since every actual carry is nonnegative.
Thus (1) gives **$m\ll 1+\log x$**. The extra hypothesis at 3 is
automatic for a fixed replacement and strictly increasing gaps.
The version at $t=1$ allows any periodic choice of replacements.
These are finite constraints on every positive input, with no
assumption that the schedule continues after the tested blocks.

**Open step.** An arbitrary escaping orbit need not have such a
schedule. Even a chart survivor with completely irregular dates
is outside the argument. The constants depend on the fixed
template, so varying the template with x does not give a global
stopping bound.

## Checks

[Minors.lean](Minors.lean) proves the finite assignment bound on
each side of the zero weight and the shifted minimum lemma, given
the exposed diagonal, row cancellation and quadratic cost bound.
[check_minors.py](check_minors.py) verifies the parameter margins
by rational arithmetic and compares the exact width to enumeration
for 129 small rectangles and choices of center. The lattice,
valuation and analytic arguments are written.
