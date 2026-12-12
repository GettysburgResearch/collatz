# The cost of adjoining extra orbits to a floor

**Proposed written theorem, source-qualified.** This concerns actual
positive integers. We obtain the sharp **exponential rate** when
an adversary may adjoin \(\lfloor Q(k)\rfloor\) complete orbits,
and more generally when the budget is changed by a subexponential
factor. The proof uses [PRELUDE](PRELUDE.md) for the lower bound.
It adapts the construction in
[Weaver, rStation paper 176 v1, §§5.4–5.5](https://rstation.ai/problems/collatz/papers/176)
and [AVOIDANCE](../avoidance/AVOIDANCE.md), with the source
discrepancy of [Weaver and Wren, paper 91 v1, (42)–(43)](https://rstation.ai/problems/collatz/papers/91),
also recorded as (38) in paper 176. All external inputs to PRELUDE
are inherited, including the complete clock and valuation bounds.

## 1. Statements

Write \(T(x)=(3^e x+e)/2,\ e=x\bmod2\), and for positive integer M
put
\[
 \mathcal D_M=\{T^i v:1\le v\le M,\ i\ge0\},\qquad
 k=\lfloor\log_2 M\rfloor .
\]
Let \(\mathcal U\) be \(\mathcal D_M\) enlarged by **at most B**
arbitrary complete forward orbits, with repetition allowed. Write
\[
 \tau(v)=\inf\{i\ge0:T^i v\in\mathcal U\},\quad
 H_m(\mathcal U)=\sum_{v\ {\rm odd}:\,\tau(v)>m} v^{-2},\quad
 P_{m+1}(\mathcal U)=\sum_{v\ {\rm odd}:\,\tau(v)=m+1} v^{-2}.
\]
All sums are on positive integers. Let \(\mathsf H_m(B)\) and
\(\mathsf P_{m+1}(B)\) denote the corresponding infima over all
choices of the extra orbits. Use the notation
\[
 \begin{split}
 \lambda&=\log_2 3,\quad \alpha=1/\lambda,\quad h=H_2(\alpha),\\
 \delta&=1-h,\quad \rho=2^{-\delta},\quad
 z_*=\alpha/(1-\alpha),\quad \theta=\log_3 z_*,\\
 \gamma&=\frac{1-\theta}{1+\theta},\quad
 Q(j)=M\rho^j(j+1)^{-3/2},\quad F(k)=(\log k)^2/\log\log k .
 \end{split}
\]
Here \(0<\theta<1\). For some absolute \(c>0\) use the window
\(m=k+s,\ 0\le s\le cF(k)\) of integer horizons.

**Theorem.** For each \(\epsilon>0\) there exists \(c_\epsilon>0\)
such that for sufficiently large M and uniformly over
\[
        0\le t\le c_\epsilon k,\qquad
        B=\lfloor Q(m)2^t\rfloor ,
\]
we have
\[
 2^{-(\gamma+\epsilon)t}
  \ll_\epsilon \frac{M^2\mathsf P_{m+1}(B)}{Q(m)}
  \le \frac{M^2\mathsf H_m(B)}{Q(m)}
  \ll (1+t)^{1+\gamma}2^{-\gamma t}.                              \tag{1}
\]
In particular the exponent in base two per unit t of either
normalized quantity tends to \(-\gamma\) along every sequence
\(t\to\infty,\ t=o(k)\). The upper bound is achieved as a bound
for a specific choice of the added orbits. The lower bound holds
for **every** choice.

At the full dyadic budget \(B=\lfloor Q(k)\rfloor\), for any
\(s\to\infty\) in the stated window, (1) gives
\[
 \frac{M^2\mathsf H_{k+s}(B)}{Q(k)}
       =2^{-2\delta s/(1+\theta)+o(s)},\qquad
 \frac{M^2\mathsf P_{k+s+1}(B)}{Q(k)}
       =2^{-2\delta s/(1+\theta)+o(s)} .                         \tag{2}
\]
Indeed \(t=\log_2(Q(k)/Q(m))=\delta s+o(1)\). Since
\(H_k(\mathcal U)\asymp Q(k)/M^2\) uniformly at this budget by
[AVOIDANCE](../avoidance/AVOIDANCE.md), (2) gives the same exponent
for the smallest possible conditional survival
\(H_{k+s}(\mathcal U)/H_k(\mathcal U)\).
In particular the uniform upper estimate \(O(\rho^s)\) in
paper 176 (37) cannot be matched by a lower bound of that
order for **all** choices at the full budget. Without extra
orbits the order is \(\rho^s\) by AVOIDANCE.

## 2. Two counting bounds for ordinary starts

The following estimates give the uniformity needed at horizons
slightly longer than one complete binary period. We use
[BALLOT, (3)](../path/BALLOT.md) and the discrepancy input stated
above. For a word of length j with prefix counts \(Q_i\), write
\(S_i=Q_i-\alpha i\). If \(U\ge0\), the number with
\(\min_{i\le j} S_i\ge-U\) is
\[
                 \ll 2^{hj}(j+1)^{-3/2}(1+U)z_*^U.               \tag{3}
\]
In fact the probability of each word under independent critical
bits is \(2^{-hj}z_*^{S_j}\), and the killed kernel from
\(U+1\) to \(U+1+S_j\) is bounded by
\(C(2+U)(2+U+S_j)(j+1)^{-3/2}\).
Sum the resulting counts on the unit-spaced height lattice.
When U is bounded by an absolute constant and we also require
\(S_j\ge E-1,\ E\ge0\), the factor
\((1+U)z_*^U\) in (3) can be replaced by
\(C(1+E)z_*^{-E}\).

First, in the shell
\(2^i M\le v<2^{i+1}M,\ i\ge0\) integer, the number of v
staying strictly above M through m is
\[
                     \ll Q(m)(1+i)2^{(1+\theta)i}.               \tag{4}
\]
Indeed every prefix satisfies \(S_j\ge-U\) for
\(U=\alpha(i+1)+1\), since through m dates the product of the
additive corrections is at most \(\exp(m/(3M))\).
When \(2^i M\ge2^m\) use (3) with at most \(2^{i+1}M/2^m\)
lifts per word. Here \(z_*^{\alpha i}=2^{\theta i}\).

When \(2^i M<2^m\), in particular \(i<s\), prepend a run of a
ones with a the smallest positive multiple of four satisfying
\(a(1-\alpha)>U\), and append one free letter. Consider the
padded length \(N=a+m+1\) and the ensemble \(E_N\) of words
with \(S_j>0\) for all \(0<j<N\). The given starts map injectively
to this ensemble. Their actual continuation supplies the free
letter. Their residues are distinct modulo \(2^{m+1}\);
prepending the prescribed word is an injective operation on
words. The event of the prescribed prefix is measurable in the
four-block count record of paper 91, since its blocks all have
count four. The number of such padded words in \(E_N\) is
bounded by (3) with \(j=m,\ U'=a(1-\alpha)=U+O(1)\), up to a
factor two. Indeed their last m tested letters obey the barrier
at the new height.

For normalized padded source fraction Y, the fraction of the
unpadded suffix is \(\{3^aY+C/2^N\}\), with C the integer offset
numerator for the prefix. Thus the shell condition pulls back
to \(O(3^a)\) intervals of total length \(2^i M/2^{m+1}\).
Apply the averaged conditional discrepancy to the padded event,
as in paper 176 (38). It bounds the count by that total length
times the padded word count, plus at most
\[
             C\,3^a 2^{hN}(1+N)^{-3/2}e^{-c_1F(N)} .
\]
Here \(|E_N|\ll 2^{hN}(N+1)^{-3/2}\) by (3) with one free letter.
Relative to \(Q(m)\) the error is \(O(\exp(O(s+1)-c_2F(k)))\),
since \(a=O(s+1)\). Choose the window constant c small enough.
This proves (4).

Second, for \(j\asymp k,\ j\le m\), the number of \(1\le w\le M\)
with
\(\min_{i\le j}S_i\ge-1,\ S_j\ge E-1,\ E\ge0\) is bounded by
\[
 \ll Q(j)(1+E)z_*^{-E}
       +1_{j>k}\,Q(m)e^{-c_3 F(k)}.                             \tag{5}
\]
For \(j\le k\) use the second form of (3) and the complete-period
bound. Otherwise repeat the padded argument with U fixed at one,
a fixed, and the terminal count condition on the j original
letters. This condition is recorded since the padded total
excluding the free letter is known, as is the prefix. Use the
source interval \([1,M+1)/2^{j+1}\) of length \(M/2^{j+1}\).
The additive error is bounded by
\(C2^{hj}(1+j)^{-3/2}e^{-c_4 F(j)}\), as in
[AVOIDANCE, §2](../avoidance/AVOIDANCE.md). Since
\(k<j\le m\) the stated error follows after decreasing c.
Both (4) and (5) use absolute constants in the ranges needed below.

## 3. A choice of extra orbits

For large t take
\[
       I=\left\lfloor\frac{t-\log_2(1+t)-C}{1+\theta}\right\rfloor
\]
with a sufficiently large absolute C. Adjoin the full forward
orbit of each odd v staying above M through m in shells \(0\le i<I\).
Their number by (4) is at most
\(C'Q(m)(1+I)2^{(1+\theta)I}\le B\) for large M.
Any v counted by \(H_m(\mathcal U)\) must stay above M through m,
and those in the covered shells have been eliminated.
Summing (4) times \(2^{-2i}M^{-2}\) over \(i\ge I\) gives
\[
 H_m(\mathcal U)\ll Q(m)M^{-2}(1+I)2^{-(1-\theta)I}.
\]
This is the upper bound in (1). For bounded t take no extra
orbits and \(I=0\). The middle inequality follows by inclusion.

## 4. Returning marks in excess of the budget

It suffices to prove the lower bound for t larger than a constant
depending on \(\epsilon\); monotonicity of the infimum in the
budget extends it to smaller t. Write
\[
      u=1-\lambda p,\qquad
      B_p=u+h(p)-h,\qquad h(p)=H_2(p).
\]
As \(p\uparrow\alpha\),
\[
        B_p/u\longrightarrow 1+\theta ,
\]
since \(h'(\alpha)=-\log_2 z_*\). Choose p as in PRELUDE and
a sufficiently large fixed L so
\[
           LB_p>1,\qquad
           Lu<\frac{1}{1+\theta}+\epsilon/4,\qquad
           \delta Lu<1.                                         \tag{6}
\]
These choices are possible by the displayed limit; we may
decrease \(\epsilon\) first. Constants in this section may depend
on these choices.

Fix D larger than \(2^A+2\) with A from PRELUDE. Let
\(l=\lceil\log_2(8D)\rceil\), and fix an integer \(g\ge l+20\).
Take
\[
    R=\lceil Lt\rceil,\qquad n=m-g-R,\quad
    r=\lceil\alpha n\rceil .
\]
Choose \(c_\epsilon\) small enough that \(n\ge k/2,\ R\le n\).
Use the family of initial words w of length R and grade d from
PRELUDE, and their selected n-letter bridges f. Put
\[
 a=R-\lambda d=uR+O(R^{2/3}),\qquad
 T_*=n+\lambda d=m-g-a .
\]
In particular \(a>0\) for sufficiently large t.
Use the full padded word \(1111\,w f\,0^l1\). For an initial
positive lift x, write
\[
        v=T^4 x,\qquad z=T^R v,\qquad y=T^n z
\]
and require
\[
                     DM2^a\le v< (3/2)DM2^a .                   \tag{7}
\]
We have \(v=(3/2)^4(x+1)-1\), so \(3\nmid v\), and v is odd
since w begins with 1. From the bounds on the two additive parts,
\[
 z=2^{-a}v+\beta_w\in[DM,2DM),\qquad
 y=2^{\lambda r-n}(z+V(f))\in[DM,7DM)
\]
for large M. The final padding gives \(\nu_2(y)=l\), so within l
more steps the mark y reaches a state below M by halving, with
the valuation strictly smaller at each of those steps.
By PRELUDE every positive path from w' to y with at most \(r+d\)
odd decisions satisfies
\[
                 y\le 2^A w'+(3/2)^{r+d}-1.                    \tag{8}
\]
Indeed deleting all even steps can only increase the affine
additive term. We have \(r+d\le \alpha m+1\), so this additive
term is \(o(M)\).

For each w count the pairs \((f,x)\) satisfying (7). The interval
for x has length \(8DM2^a/81\), and the binary period is
\(2^{m-g+l+5}\). The ratio of these lengths is
\[
               \mathcal L=\frac{D M2^a}{81\cdot2^{m-g+l+2}}
                          \asymp_{D,g} M2^{a-n-R}.
\]
For \(\mathcal L\ge1\) use complete periods and the positive
bridge fraction of PRELUDE. When \(\mathcal L<1\) we have
\(a<s\) by \(g\ge l+20\). Thus \(R=O_p(F(n))\), and (1) of
PRELUDE applies with the interval wrapped on the circle.
Its error is \(o(\mathcal L)\) uniformly for sufficiently small
absolute window constant c, since \(\mathcal L\gg 2^{-s}\) and
\(F(n)\sim F(k)\). All lifts in the interval are positive for
large M. We get
\[
             \gg |\mathcal B_n|\mathcal L
                \asymp_{D,g} 2^{hn}(n+1)^{-3/2}M 2^{a-n-R}
\]
pairs per w. The bridge cardinality follows from the central
binomial atom and rotation from a minimum, and the reverse
bound (3).

Distinct pairs including w give distinct v by the injectivity
of the four-one lift and uniqueness of the parity word.
Each y determines at most \(\lfloor C\rfloor+1\) possible z
because \(z=2^n3^{-r}y-V(f)\) with \(V(f)\in[0,C]\).
Each such z specifies \(C_w\bmod3^d\) since \(2^Rz\equiv C_w\).
There are at most \(2^{o(R)}\) possible w by PRELUDE, each
determining v uniquely from z. Consequently the number of
**distinct** marks is at least
\[
 \begin{split}
   &\gg 2^{Rh(p)-o(R)}2^{hn}(n+1)^{-3/2}M 2^{a-n-R}\\
   &\gg Q(m)\,2^{R(h(p)-h)+a-o(R)}
      =Q(m)\,2^{LB_p t-o(t)} .                                  \tag{9}
 \end{split}
\]
By (6) this exceeds \(Q(m)2^t\) by an exponentially growing
factor.

## 5. Last exits and the exact date

If a mark is in \(\mathcal D_M\), take an ordinary witness w'
which is the last state at most M before that mark on its path.
Let j denote the remaining number of steps to y and b the odd
count. We have \((2M-1)/3<w'\le M\), and \(b>r+d\) by (8).
For \(j<m\) the product of all additive corrections is bounded
by \(\exp(m/(3w'))=1+o(1)\), and every visited state is at least
w'. Hence the corresponding word satisfies the hypotheses of
(5) with
\[
                    E=\max(0,\alpha(T_*-j)).
\]
Indeed \(b>r+d\ge\alpha T_*\). Moreover \(j\ge b\gg k\).
For \(j\ge m\) it suffices to count the initial m letters of
the witness with (5) at \(E=0\), which costs \(O(Q(m))\).
Each such w' serves at most one distinct mark before the next
return to the floor, by the l-step halving property.

For the shorter exits the main terms of (5) sum to \(O(Q(T_*))\).
The factors \(\rho^j z_*^{-E}\) decay by
\(z_*^{-\alpha}/\rho=2(1-\alpha)<1\) per unit to the left of
\(T_*\), and by \(\rho<1\) per unit to the right. Rounding
and the linear factor \(1+E\) cost only a constant. The additive
errors in (5) sum to \(o(Q(m))\) since there are at most s
of them. Thus the total cost for \(\mathcal D_M\) is
\[
           O(Q(T_*))=O\big(Q(m)2^{\delta Lu t+o(t)}\big),
\]
smaller than the budget scale by (6). All remaining marks are
mutually unreachable. The l steps immediately after any one
have the wrong valuation, and from then on its orbit belongs to
\(\mathcal D_M\). Each added orbit removes at most one mark.
It follows that for every permitted enlargement at least
\(Q(m)2^t\) distinct marks remain for large t.

For each such y choose a corresponding v as in (7). Its path reaches
y at time \(m-g\). The first entrance from y into \(\mathcal U\)
occurs at some \(h_y\in[1,l]\). To obtain an odd start entering
at time \(m+1\), use the two-odd construction of paper 176 §5.4.
Put \(d'=g+1-h_y\). Since \(3\nmid v\), choose \(1\le i\le6\)
with \(2^i v\equiv1\bmod3\) and \(v_1=(2^i v-1)/3\) satisfying
\(2^{d'-i}v_1\equiv1\bmod3\). Indeed fixing the parity of i
leaves three lifts modulo nine, and the required residue of
\(v_1\) is fixed by that parity. Then the positive odd integer
\(v_0=(2^{d'-i}v_1-1)/3\) goes to v in \(d'\) steps, since
\(d'>6\). Forward invariance of \(\mathcal U\) excludes every
earlier entrance through y. Thus
\[
          \tau(v_0)=m+1,\qquad v_0\ll_{D,g} M2^a .
\]
The starts are distinct by mutual unreachability of the marks.
Taking one reciprocal square per mark gives
\[
 \frac{M^2 P_{m+1}(\mathcal U)}{Q(m)}
               \gg 2^{t-2a}=2^{(1-2Lu)t+o(t)}
               \gg_\epsilon 2^{-(\gamma+\epsilon)t}
\]
by (6), as required.

### Boundary

The exponential rate in (1) does not give a bounded-factor
estimate for growing budgets. The constants in the lower bound
can deteriorate as \(\epsilon\downarrow0\).
Every start used for the lower bound enters the enlarged set at
a specified finite time. Neither the estimate nor its extension
to budgets larger than the dyadic one implies a positive mass of
infinite survivors.

### Finite checks

[Budget.lean](Budget.lean) verifies the sufficient trit precision
for recovering the unresolved offset in PRELUDE, the exact quadratic
energy loss under a one-digit trit convolution, and existence of
an odd lift with the specified extra time via two inverse gaps.
It also verifies the first-entry time shift for forward-invariant
sets. Compile [TritTrace.lean](TritTrace.lean) to a local
\(\texttt{TritTrace.olean}\) first.
[check_budget.py](check_budget.py) checks the offset and source
phase formulae and compares the extended first-crossing tests with
exhaustive legal witnesses, including full-depth early merges. It
also checks the exact date adjustment on ordinary integers. The
entropy, discrepancy and asymptotic arguments are written proofs.
