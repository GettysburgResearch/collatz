# Square-root rotation and a sharp necessary size of the adjacent boundary

**PROPOSED, conditional on the inputs of [Critical pair](CRITICALPAIR.md), [Pair rotation](PAIRROTATION.md) and [Harmonic](../dual/HARMONIC.md).** We use the pair bound of Leen, joint clock and trit mixing (J), and the real logarithmic-form bound as specified there. For the nonconstant-label conclusions we also use the positive predecessor lower density of [Boundary §2](BOUNDARY.md). These outside inputs are taken as stated.

**Prior result.** [Lean Assurance Lab, rStation 355 v1, C1357 and C1358](https://rstation.ai/problems/collatz/papers/355) already proves a comparable-height two-point limit for a fixed eventual Boolean label and a stronger sharp asymptotic for fixed affine disagreements. In particular its main theorem at $g=h=c_0=0$, $c=1$ gives the limit of $\sqrt j\,b_j$ with its exact constant, summing the two orientations. This includes the criterion (3) below. Our derivation of (2)–(3) is an alternative consequence of the stopped-mask estimates and does not identify that constant. We retain (1) for its direct error bound uniform over the labels. [Arcsine](ARCSINE.md) gives the corresponding power-window covariance when one has a diffusive limit.

Use the shortcut T and real invariant labels $f(Tx)=f(x)$ on the positive integers with $|f|\le1$. Write $\alpha=\log_2 3$, $d=2-\alpha$,
$$
 F(s)=f(\lfloor2^s\rfloor),\quad
 G_R(t)=F(R+[t]_d),\quad A_\delta(s)=\frac1\delta\int_s^{s+\delta}F(v)\,dv,
$$
where $[t]_d\in[0,d)$ represents t modulo d. Circle integrals have normalized measure. By Harmonic the ordinary mean $p_f$ exists, and log averages on fixed positive lengths tend uniformly to $p_f$.

## 1. Results

For large R and all integers $U\ge\sqrt R$,
$$
 \boxed{\quad
  \left|\frac1U\sum_{u=U}^{2U-1}\int G_{1,R}(t)G_{2,R}(t+u)\,\frac{dt}d
                   -p_{f_1}p_{f_2}\right|
                \le C\frac{\sqrt R}{U}+o(1).\quad}               \tag{1}
$$
Here the error tending to zero is uniform over U and all the labels. This gives a product limit whenever $U/\sqrt R\to\infty$. For $U=C'\sqrt R$ up to rounding, one can instead make the limiting error as small as desired by choosing the fixed $C'$ sufficiently large.

For Boolean f put
$$
     b_j=2^{-j}\sum_{2^j\le m<2^{j+1}}|f(m+1)-f(m)|.
$$
Every **nonconstant** Boolean invariant f satisfies
$$
             \boxed{\quad b_j\asymp_f j^{-1/2}
                   \quad\text{for all sufficiently large j}.\quad}         \tag{2}
$$
In particular, for $f(m)=\mathbf1_{\{m\text{ reaches }1\}}$,
$$
  \boxed{\quad \text{Collatz}\quad\Longleftrightarrow\quad
                      \liminf_{j\to\infty}\sqrt j\, b_j=0.\quad}              \tag{3}
$$
One may use instead the fraction in that octave of adjacent starts whose orbits never intersect, even at unequal times. This fraction dominates $b_j$ and vanishes under Collatz. The estimates here do not show that either lower limit vanishes.

Finally, for fixed $0<\epsilon<1/20$,
$$
 \boxed{\quad
 \limsup_{N\to\infty}\ \sup_{f,\ 2^{-\epsilon N}\le\delta\le1}
             \int_N^{N+1}|A_\delta(s)-p_f|^2\,ds
              \ll \sqrt\epsilon\log(2/\epsilon).\quad}                      \tag{4}
$$
In particular the integral is $o(1)$ at every width $\delta=2^{-o(N)}$. This tests ordinary windows of length $X^{1-o(1)}$ at $X=2^N$. For a fixed power loss the stated bound can be nonzero.

## 2. Descending ranks

We use $C_u(a,b)$ of Critical pair. Start $a=b=R$ at reference rank $r=R$. If $U>R^{9/10}$, (1) follows directly from Pair rotation (1), for example with $\eta=1/20$. Otherwise put $n=\lfloor U/100\rfloor$ and repeat the comparison of Critical pair while $r>U^{6/5}$, reducing the reference rank by $dn$ each time. At every such entry $\sqrt r\le U\le r^{9/10}$. The two arguments stay in $[r-1,r]$ by the overshoot bound. All random choices in the comparison are independent of u. We may omit any history at the first time the coefficient k of $\alpha$ in $b-a=k\alpha+h$ exceeds $U/4$ in absolute value, testing also after the last step.

At each step use fresh independent ideal counts $(\tau,Q),(\tau',Q')$ at the levels specified by the current arguments. The updates are
$$
       k\gets k+Q'-Q,\qquad
       b-a\gets b-a-d(Q'-Q)-(\tau'-2Q')+(\tau-2Q).
$$
Consequently $(b-a)+dk$ is a martingale starting at zero, by [Prefix (5)](PREFIX.md). Its total conditional variance up to the stopping rule is $O(R)$ since the variance per step is $O(n)$. The martingale maximum bound and $|b-a|\le1$ give an omitted probability $O(R/U^2)$. Summing the absolute errors in Critical pair (1) over the deterministic ranks costs
$$
                \ll \sum_r^* r^{-1/2}\ll\frac{\sqrt R}U ,
$$
because the step size is $dn\asymp U$. One can integrate the decreasing function $s^{-1/2}$ on each interval $[r-dn,r]$ for the second bound.

The last rank $r_*$ lies in $[U^{6/5}-dn,U^{6/5}]$ if the comparison was used, and equals R otherwise. In either case $r_*\to\infty$ and $U\ge r_*^{5/6}$. We recall explicitly why the continuation by [Pair rotation §2](PAIRROTATION.md) works even when $a,b$ differ there. At entry $a,b\in[r_*-1,r_*]$ and $|k|\le U/4$. Use [Pair window](PAIRWINDOW.md) with $\eta=1/20$, so $3/4+\eta<5/6$. Its hypotheses hold on the same recentered geometric-clock histories as in Pair rotation until $|k|>U/2$ or a rank deviation exceeds the tolerance there. The new centered-clock martingale has total conditional variance $O(r_*)$. Starting from $|k|\le U/4$ leaves a margin $U/4$, while the initial and permitted endpoint deviations are $O(\sqrt{r_*}\log^2 r_*)=o(U)$. Thus the charge for k is $O(r_*/U^2)=o(1)$. Rank deviations and summed comparison errors down to a large fixed cutoff are bounded exactly as in Pair rotation (4). All retained history weights remain independent of u. At the fixed cutoff the variation of each translated label is bounded in terms of the cutoff alone. Equidistribution of $u/d$ modulo one and Harmonic give the product of means by first taking R to infinity and then increasing that cutoff. This gives $p_{f_1}p_{f_2}+o(1)$ uniformly for the continuation. The previous omitted mass and comparison errors prove (1).

## 3. Every individual octave

Suppose f is Boolean and write $v=p_f(1-p_f)$. For a nonconstant label $v>0$ by the predecessor input, since both level sets contain a target coprime to three and all its predecessors. Set $R=j+1/4$. We claim
$$
                         \|G_R(\cdot+1)-G_R\|_1\le C_1 b_j.                 \tag{5}
$$
For $0\le t<d$ let $x=2^{R+t}$. Then $2^{R+[t+1]_d}=\lambda x$ with $\lambda=9/8$ or $27/32$, according to the wrap. For either choice fix a shortcut word with length and odd count $(3,2)$ or $(5,3)$ respectively. Choose an integer m within 32 of x realizing that word by the parity bijection. Its endpoint y satisfies $|y-\lambda x|\le C_2$ by the fixed affine formula and $f(y)=f(m)$. Thus the change of label between $\lfloor x\rfloor$ and $\lfloor\lambda x\rfloor$ is bounded by sums of adjacent changes within bounded distance of these two integers. Both real arguments range inside $[2^{j+1/4},2^{j+1/4+d}]$, so for large j all these changes occur strictly inside the j-th octave. Each argument has density $O(2^{-j})$ under the normalized integral over t. Summing over adjacent changes proves (5).

Telescoping by translation invariance of the circle and using (1) with the same f twice gives
$$
    2C_1 U b_j\ \ge\
          \frac1U\sum_{u=U}^{2U-1}\|G_R(\cdot+u)-G_R\|_1
                 \ \ge\ 2v-2C\frac{\sqrt R}U-o(1).
$$
Indeed the integral of $G_R$ tends to $p_f$, and for Boolean values $|x-y|=x+y-2xy$. Choose $U=\lceil(1+4C/v)\sqrt R\rceil$. For all sufficiently large j the right side is at least v. This yields a lower bound $c v^2/\sqrt j$ with an absolute c, once j is sufficiently large for f. The upper bound is the finite pair estimate. This proves (2) and (3). In particular $\sum_{j\le K} b_j/\sqrt j\asymp_f\log K$ for a nonconstant Boolean label.

## 4. Local averages

For real f in the original range put $H_R=G_R-p_f$ and
$c_R(u)=\int H_R(t)H_R(t+u)\,dt/d$. Apply (1) to the centered labels divided by two and sum over dyadic intervals, halving each integer upper endpoint and charging a bounded endpoint error per step. For every integer $V\ge1$ this gives
$$
 \left|\sum_{u=1}^V c_R(u)\right|
       \ll \sqrt R\big(1+\log^+(V/\sqrt R)\big)+o_R(1)V.                    \tag{6}
$$
Here $\log^+ x=\max(0,\log x)$, and the bottom interval of length $O(\sqrt R)$ is bounded trivially. All errors are uniform.

Use the transfer (6)–(8) of [Pair rotation §3](PAIRROTATION.md) with
$$
     h=\epsilon N,\quad J=\lfloor N^{2/3}\rfloor,\quad
     n=\lfloor(N-3h)/d\rfloor,\quad M=N-dn.
$$
The proof only requires $J/N\to0$, $\sqrt{N\log N}=o(h)$ and $\sqrt N=o(J)$, which hold here. In particular $n\asymp N$, $M\in[3h,3h+d)$ and $R=M+dj\sim3\epsilon N$ uniformly for $0\le j<J$ at fixed $\epsilon$. For $0\le t\le1$ the result is
$$
 A_\delta(N+t)-p_f
       =\frac1{J\delta}\sum_{j=0}^{J-1}
              \int_0^\delta \mathbb E H_{M+dj}(t+z-v)\,dz + o(1),            \tag{7}
$$
where $v=V_n-2n$ for a sum $V_n$ of n independent positive geometric letters with probabilities $2^{-a}$, $a\ge1$. The error tends to zero uniformly in the range of f and $\delta$ of (4) for fixed $\epsilon$.

Let $\rho(u)=\Pr(v-v'=u)$ for an independent copy $v'$. This is symmetric and nonincreasing on $u\ge0$, with $\rho(0)\ll N^{-1/2}$. For example, each single-letter difference has probability $2^{-|u|}/3$, and convolution preserves symmetric unimodality by decomposing each sequence into nonnegative sums of indicators of centered integer intervals. The point bound follows from the maximum negative binomial mass of $V_n$ by Stirling. The squared circle norm of $\mathbb E H_R(\cdot-v)$ is
$$
                        \rho(0)c_R(0)+2\sum_{u\ge1}\rho(u)c_R(u).
$$
Sum by parts with (6). The $o_R(1)V$ cost sums to $o_R(1)$ since
$\sum_{V\ge1}V(\rho(V)-\rho(V+1))\le1$. For the remaining part use
$$
     \log^+(V/\sqrt R)\le\log^+(\sqrt{N/R})+V/\sqrt N,\qquad
     \sum_{V\ge1}(\rho(V)-\rho(V+1))\ll N^{-1/2}.
$$
The resulting squared norm is $O(\sqrt\epsilon\log(2/\epsilon))+o(1)$. A unit t interval meets only a bounded number of circle periods. Use Jensen in (7) and invariance of the circle norm under translation to conclude (4).

The two directions of the scale restriction matter. A nonconstant Boolean label has variance bounded away from zero on the full octave. Averaging over physical distances $2^{o(N)}$ changes such a label by $o(1)$ in mean by the pair bound. The estimate (4) acts on much larger samples. It does not imply constancy of the label.

## Finite checks

[check_prefix.py](check_prefix.py) checks 16,382 shortcut cells, 455 reduced trit tables and 7,734 reversed suffixes in Prefix. It tests 180 doubling norm inequalities by exact integration and 10,752 stopped summation identities. For Critical pair it checks 2,244 binary cosets and 216 finite line grids, including nonzero mesh errors. It also checks 14,336 representatives for the two rotation slopes in §3. The checks are finite and do not certify the asymptotic estimates.
