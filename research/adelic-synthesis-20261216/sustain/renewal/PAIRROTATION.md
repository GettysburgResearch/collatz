# Averaged rotation of two ordinary orbit labels

**PROPOSED, with the inputs of [Pair window](PAIRWINDOW.md) and [Harmonic](../dual/HARMONIC.md).** We work with bounded real labels $f(Tx)=f(x)$ on the positive integers, where T is the shortcut map. The estimates use Leen's pair bound, joint trit and clock mixing (J), and Matveev's theorem in the forms specified there. We also use positive predecessor density for the application to nonconstant labels in §4. None of these outside results is certified here.

Write $\alpha=\log_2 3$, $d=2-\alpha$, $F(s)=f(\lfloor2^s\rfloor)$ and $p_f$ for the mean from Harmonic. Use $[t]_d$ for reduction to $[0,d)$. Labels in this note take values in $[-1,1]$. For real R let $G_R(t)=F(R+[t]_d)$ on the circle of length d, with normalized Lebesgue measure.

**Related work.** [Lean Assurance Lab, rStation 355 v1, C1357–C1358](https://rstation.ai/problems/collatz/papers/355) already gives a square-root-scale two-point law for a fixed eventual Boolean label with natural density and a sharper pointwise boundary asymptotic. [Square-root rotation](SQRTROTATION.md) and [Arcsine](ARCSINE.md) explain the comparison and stronger conclusions of the stopped-mask argument.

## 1. Three conclusions

For any fixed $\eta>0$ and $U\ge R^{3/4+\eta}$ an integer,
$$
 \boxed{\quad
 \frac1U\sum_{u=U}^{2U-1}\int G_{1,R}(t)G_{2,R}(t+u)\,\frac{dt}d
                    =p_{f_1}p_{f_2}+o(1)\qquad(R\to\infty).
 \quad}                                                        \tag{1}
$$
The integral uses one period. Equivalently the shifts compare an integer with the integer part of a rational multiple of its underlying real coordinate. All multipliers are products of powers of two and three. A product law at a particular ratio is not claimed.

For each $0<\theta<2/3$ and $2^{-N^\theta}\le\delta\le1$,
$$
 \boxed{\quad \int_N^{N+1}
      \left|\frac1\delta\int_s^{s+\delta}F(v)\,dv-p_f\right|^2 ds=o(1).
 \quad}                                                        \tag{2}
$$
This holds uniformly over the labels and the indicated choices of $\delta$. It means in particular that for $X=2^N$ and $\delta=2^{-N^\theta}$, the fraction with any fixed invariant label on the integers in $[x,2^\delta x)$ tends to the global fraction in probability for uniform $x\in[X,2X]$. Indeed the linear and logarithmic samplings of x have bounded density ratios, and on a vanishing relative width the difference between the two interval means is $O(\delta+1/(X\delta))$. The exceptional intervals may move with the scale.

Finally, for every nonconstant Boolean invariant f and the adjacent-change proportions $b_j$ of [Boundary](BOUNDARY.md),
$$
 \boxed{\quad
  \liminf_{K\to\infty}\sum_{K^\theta\le j\le K}\frac{b_j}{\sqrt j}>0
                \qquad(0<\theta<2/3).
 \quad}                                                        \tag{3}
$$
In particular $\sum_{j\le K} b_j/\sqrt j\gg_f\log\log K$ for large K, by using disjoint windows with any two fixed exponents $0<\theta'<\theta<2/3$ and updating K to $K^{\theta'}$. Thus a bound $b_j=o(1/(\sqrt j\log j))$ for the indicator of reaching 1 would suffice for Collatz. The known upper bound $O(1/\sqrt j)$ leaves this unresolved.

## 2. Repeated independent comparisons

It suffices to prove (1) with $0<\eta<1/8$. Use the notation of Pair window (1). Start the two arguments at $a=b=R$ and fix a large lower cutoff L. The reference ranks r evolve deterministically by
$$
 n=\left\lfloor c\min\{U,r/\log r\}\right\rfloor,\qquad
 r' =r-d n,
$$
from $r=R$ until the first $r\le 2L$. The last rank lies in $[L,2L]$. This sequence is independent of u. At a step with arguments a and b choose $n_1,n_2$ nearest to
$$
                 n+(a-r)/d,\qquad n+(b-r)/d .
$$
Use independent fresh geometric sums as in Pair window to replace the arguments by
$$
   a'=a-d n_1-(V_{n_1}-2n_1),\qquad
   b'=b-d n_2-(V'_{n_2}-2n_2).
$$
This is an auxiliary random sampling rule for the integrals. It is not an independence assumption about trajectories from two fixed integers.

At each stage discard a history if at entry to that stage either argument differs from its reference rank r by more than $(d/2)\sqrt r\log^2 r$, or the coefficient k in $b-a=k\alpha+h$ exceeds $U/2$ in absolute value. Include this test also at the last rank. For retained histories all the hypotheses of Pair window apply with R there replaced by r, including that $n_1,n_2$ do not depend on u. In particular $n_i=n+O(\sqrt r\log^2 r)$ and $n\gg_\eta r^{3/4+\eta}$. Each new argument differs from $r'$ by at most $d/2$ plus the absolute centered clock. Thus the total probability charge for rank deviations is $O_A(L^{-A})$ for every fixed A by the geometric Chernoff bounds and summation over decreasing ranks. Here $r'\asymp r$ and for large L a centered clock of size at most $\sqrt{n_i}\log r$ suffices.

The accumulated difference of centered clocks is a mean-zero martingale. Stop its increments on discarding a history. The total conditional variance is $O(R)$ since $\operatorname{Var}V_m=2m$, $n_i\ll n$ at retained entries and $\sum n\le R/d$. At any first violation of $|k|\le U/2$ with the rank deviations still allowed, $d|k|$ is bounded by the absolute martingale plus $|b-a|$, by summing the update. The latter is $O(\sqrt R\log^2 R)=o(U)$. Here k changes by $n_2-n_1$ at a step. The martingale maximum bound therefore charges $O(R/U^2)=o(1)$ for these violations.

Apply Pair window successively to the retained integrals and average the absolute errors over u. Every history weight is independent of u. The summed error is
$$
          \ll_\eta\sum_{r>2L}^* r^{-1/4+\eta/2}
                                        \ll_\eta L^{-\eta/2},   \tag{4}
$$
where the star means the deterministic sequence of ranks. There are $O_\eta(Y^{1/4-\eta})$ stages in $[Y,2Y]$, which proves the second inequality by summing geometrically. The omitted histories have total charge bounded as above.

At the final rank, with L fixed, the two translated real labels on $[0,d)$ have variation bounded in terms of L alone by counting the possible integer steps. Consequently averaging u from U through $2U-1$ gives the product of their two means with error $o_L(1)$ uniformly in these final positions. For example the translates of $u/d$ modulo one have interval discrepancy tending to zero by irrationality and the geometric sum for each Fourier mode. Apply this to the second label as a step function, uniformly in the first coordinate t. By Harmonic (1) for the fixed width d, both means equal their respective $p_f+o(1)$ as L increases, uniformly over the allowed labels and positions. Indeed choose a large fixed convergent first, then increase L. Taking the upper limit as R increases in (4) and then letting L increase proves (1).

The use of a fixed low rank is important. Branch errors of size $O(\tau/x)$ for a **varying** parameter $\tau$ need not be small by the time this argument reaches its final rank. There is no general approximate-invariance extension here.

## 3. Local means on the original real line

First (1) gives, whenever $R^{3/4+\eta}=o(U)$,
$$
      \left\|\frac1U\sum_{u=0}^{U-1}
                      (G_R(\cdot-u)-p_f)\right\|_2=o(1).        \tag{5}
$$
Indeed put $c(v)=\int (G_R(t)-p_f)(G_R(t+v)-p_f)\,dt/d$. By (1) its average on $[J,2J)$ is $o(1)$ uniformly for $J\ge R^{3/4+\eta}$, dividing the centered labels by two if necessary. Dyadically halving each integer endpoint gives
$$
    \sup_{1\le V\le U}\left|\sum_{v=1}^V c(v)\right|
                 \le o(1) U + O(R^{3/4+\eta}+\log(2U)).
$$
Endpoints of the integer halves cost at most a constant per step. Expand the square in (5) and sum the resulting triangular weights by parts.

For (2) it suffices to treat $1/2<\theta<2/3$, by enlarging $\theta$ when needed. Set $h=N^\theta$ and choose $\eta>0$, $\kappa$ and $\gamma$ such that
$$
      \theta(3/4+\eta)<\kappa<1/2<\gamma<\theta.
$$
Write $U=\lfloor N^\kappa\rfloor$, $J=\lfloor N^\gamma\rfloor$ and
$$
          n=\left\lfloor\frac{N-3h}d\right\rfloor,\qquad
          M=N-d n\in[3h,3h+d).
$$
For $A=A_\delta$ in Harmonic, let the current log width be $w=s+\log_2\delta$. We use two consequences of its approximate harmonic equation. For large w and every fixed $D>0$,
$$
 \begin{split}
 |A(s+d)-A(s)|&\ll w^{-1},\\
 A(s)&=\sum_{a\ge1}2^{-a} A(s+\alpha-a)+O_D(w^{-D}).           \tag{6}
 \end{split}
$$
Define A to be zero at negative arguments. For the first line apply the shortcut harmonic equation twice at $s+d$. The resulting average is $\frac14(A(s-\alpha)+2A(s)+A(s+\alpha))$. Use the second-difference bound of Harmonic (6). For the second line iterate the even branch of the shortcut equation through $\lfloor w/2\rfloor$ steps and sum the errors with their geometric weights. The omitted tail is exponentially small.

At $s=N+t$, $0\le t\le1$, average the first line over the J successive d-translates, at cost $O(J/N)$. From each translate iterate the second line for n odd steps. The centered partial sums of the geometric letters have maximum at most $h/2$ with probability $1-o(1)$ by Chernoff and a union bound since $h\gg\sqrt{N\log N}$. On those paths all log widths are at least h, since $\delta\ge2^{-h}$. For rigor one may stop the expansion at the first width below h, charging the probability of that event twice, and pay $O_D(Nh^{-D})$ for the other errors. With $v=V_n-2n$ this gives
$$
     A(N+t)=\frac1J\sum_{j=0}^{J-1}
               \mathbb E A(M+dj+t-v)+o(1).                      \tag{7}
$$
The error is uniform.

Inside the integral defining A write $0\le z\le\delta$. Replace $t+z-v$ by $[t+z-v]_d$ and reindex the consecutive j's. The cost in (7) is $O((1+\mathbb E|v|)/J)=o(1)$, including possible zero-extended terms. Hence
$$
 A(N+t)=\frac1{J\delta}\sum_{j=0}^{J-1}
            \int_0^\delta\mathbb E G_{M+dj}(t+z-v)\,dz+o(1).    \tag{8}
$$
For $R=M+dj\asymp h$, $R^{3/4+\eta}=o(U)$ uniformly. The law of v is unimodal with maximum $O(N^{-1/2})$ by the negative binomial formula. Convolving it with the uniform law on $0,\ldots,U-1$ changes its $\ell^1$ norm of difference by $O(U/\sqrt N)=o(1)$. Inserting this extra rotation average in (8), then using (5) and translation invariance of the circle norm, gives (2). An interval of t of length one meets only a bounded number of d-periods. This completes the transfer to the same ordinary source windows, even though the later comparisons occurred far below them.

## 4. Adjacent changes on a shorter range of scales

Use the profiles $P_i$ and costs $e_i$ from [Boundary §5](BOUNDARY.md). In that notation $R_i=1.01^i$ and $I_i$ consists of the integer indices in $[R_i,R_{i+1})$. Choose i maximal with $3dR_i\le K$ and m minimal with $dR_m/2\ge K^\theta$. For a uniform $j\in I_m$ the triangle inequality and Boundary (11) give
$$
           \mathbb E_j\|G_{dj}-P_i\|_1
                     \le 2 e_m+\sum_{r=m+1}^i e_r .
$$
Take $U=\lfloor K^\kappa\rfloor$ with $\theta(3/4+\eta)<\kappa<1/2$. By Boundary (12), $\|P_i(\cdot+u)-P_i\|_1=o(1)$ uniformly for $U\le u<2U$. On the other hand (1), applied with $R=dj\asymp K^\theta$, gives
$$
          \mathbb E_u\|G_{dj}(\cdot+u)-G_{dj}\|_1
                       =2p_f(1-p_f)+o(1)
$$
uniformly in j. This uses Booleanity and the fixed-width mean from Harmonic. For nonconstant f the right side stays positive by the predecessor input of Boundary §2. Thus $\sum_{r=m}^i e_r$ is bounded below by a positive constant depending on f. In Boundary (10) the $r^{-3}$ tail tends to zero and the remaining windows have bounded multiplicity inside $[K^\theta,K]$. This proves (3).

**Limit.** The test (2) is averaged over the position in one octave. Its relative width may be much smaller than any power of $1/N$, but the corresponding number of ordinary integers is still $2^{N-o(N)}$. It cannot force descent from a single integer. The derivative condition in (3) supplies a necessary size for a nontrivial invariant boundary, with no contradiction to the available pair upper bound.

## 5. A countertest for varying approximate labels

The family $g_t$ of [Stopped §1](../dual/STOPPED.md) shows that replacing invariance by the bound $O((1+|t|)/x)$ with one fixed stopping exception does **not** suffice uniformly for (2). Use the target 5, $N=q^2$, $t=t_q$ and any fixed $0<\theta<2/3$, with $\delta=2^{-N^\theta}$. Apply the following argument to the complex label, or to both real coordinates. Write $B(s)=g_t(\lfloor 2^s\rfloor)$ and $B_\delta(s)=\delta^{-1}\int_0^\delta B(s+w)\,dw$.

If the $L^2$ error from a bounded constant on each unit interval in $[N,2N]$ tended uniformly to zero for $B_\delta$, then
$$
          \int_N^{2N} B_\delta(s) e^{-it(\log 2)s}\,ds=o(N).
$$
Even allowing a different constant on each unit interval, the constant terms cost $O(N/|t|)$. Replacing $B_\delta$ by B costs $O(N |t|\delta+\delta)$ by shifting the integral, also $o(N)$. In the remaining integral substitute $x=2^s$. Replacing each unit interval of x by the corresponding term of the logarithmically weighted sum costs $O((1+|t|)2^{-N})$ in total by the derivative of $x^{-1-it}$. This contradicts Stopped (2) with $a=1,b=2$ and its fixed-target positivity input. It illustrates why descent to a fixed low rank in §2 cannot be discarded.
