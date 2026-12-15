# The exact density constant for permanent positive-surplus starts

**Proposed written theorem.** Let $T(2u)=u$, $T(2u+1)=3u+2$ and $q_j(x)$ count the odd departures in j steps. Set
$$
  H_j(x)=2q_j(x)-j,\qquad
  \mathcal A=\{x\ge1:H_j(x)>0\text{ for every }j>0\},
  \qquad a=\log(4/3),\quad b=\log 2 .
$$
These are the true anchors of [ANCHORS](ANCHORS.md). Membership in $\mathcal A$ is a finite test even without Collatz, since at a first return from an odd start the number n of odd steps satisfies $n<\log(2x)/a$ as shown below.

For any $|f|\le1$ on positive integers with
$$
                  |f(Tx)-f(x)|\le C/x,                              \tag{1}
$$
the ordinary mean $p_f=\lim_{X\to\infty}X^{-1}\sum_{x\le X} f(x)$ exists and
$$
 \boxed{\quad
   \frac{\sqrt{\log X}}X
   \sum_{\substack{x\le X\\x\in\mathcal A}} f(x)
        =\frac{\sqrt{a}}{2\sqrt\pi}\,p_f+o_C(1).
       \quad}                                                        \tag{2}
$$
Both limits are uniform over the indicated tests. In particular selecting the basin of any cycle, or any union of components, multiplies the leading term for anchors by precisely the ordinary density of that selection. Convergent orbits can have anchors. The formula does not presuppose any divergent or nontrivially periodic orbits.

The argument for smoothed tests gives an error one power of $\log X$ smaller than the main term. It uses [SWAPS](SWAPS.md) and [BALLOT](BALLOT.md), including SWAPS §4 for a growing trit depth. The density assertion alone has related predecessors for invariant sets. We include its short proof to fix the error term needed here.

## 1. Smooth averages

For a Schwartz function $\phi$ put
$$
             G_g(t)=\sum_{x\ge1}\frac{g(x)}x\phi(t-\log x).
$$
For any $|g|\le1$ this is bounded, with all derivatives rapidly decreasing as $t\to-\infty$. The mass with weights $1/x$ in each log interval of length one is bounded.

We need the following cancellation. If $|h|\le1$ on the trits, $\int h\,dm=0$ for Haar probability m and at depth k its oscillation on every cylinder is $\ll_B(1+k)^{-B}$ for every B, then
$$
                          G_{hf}(t)\ll_A (1+|t|)^{-A}                 \tag{3}
$$
for every A, and likewise for all derivatives. Constants can use C, the oscillation bounds and $\phi$. Restrict to $e^u\le x<e^{u+1}$ with integer $u\ge1$ and take $\ell=\lfloor u/(3b)\rfloor$. Truncate h by cylinder averages with $k=\lfloor\sqrt\ell\rfloor$ at large u. Replace $f(x)$ by $f(T^\ell x)$ at cost $O_C(2^\ell e^{-u})$ pointwise by (1). On every subinterval of this shell partition into complete pieces of $2^\ell$ integers and an incomplete one. Apply SWAPS (1) and §4 with vacuous barrier to each complete piece. The truncated sign times the terminal test has every such sum $\ll_A e^u(1+u)^{-A}$, including the remainder. Restoring the original functions preserves the estimate. Partial summation against $x^{-1}\phi(t-\log x)$ adds a factor $\ll_B e^{-u}(1+|t-u|)^{-B}$. Summing proves (3).

The same bound holds for $G_{hf{\bf1}_{\mathcal A}}$. In the complete pieces keep the first departure odd, then require surplus at least zero for the next $\ell$ steps starting from $y=Tx$. The tail of the anchor condition depends only on $(q_\ell(y),T^\ell y)$ since entry surplus at y is one. More precisely on an odd input $x=(2y-1)/3$ use the sign
$$
                       3{\bf1}_{y\equiv2\bmod3} h((2y-1)/3).
$$
It is Haar-centered and of the same regularity with a shift of one trit. Run the partition and SWAPS on the corresponding y interval, dividing by three. The approximation of f uses $\ell+1$ steps. This proves the marked assertion.

Put $d=\log(3/2)=b-a$. Splitting $G_f$ according to the first step gives
$$
    G_f(t)-\tfrac12 G_f(t-b)-\tfrac12 G_f(t+d)
                           \quad\text{Schwartz in }t.                \tag{4}
$$
For even inputs replace $f(2y)$ by $f(y)$. For odd ones with $Tx=y\equiv2\bmod3$ replace $x=(2y-1)/3$ by $2y/3$ in the reciprocal and the log, and again transfer f to y. Errors are bounded on each shell by $O_B((1+|t-u|)^{-B}e^{-u})$ including for derivatives. The leftover sign $3{\bf1}_{y\equiv2\bmod3}-1$ is covered by (3).

Take $\phi$ with smooth compactly supported Fourier transform. Then $G_f$ is a tempered distribution with Fourier support in that compact set by convolution with $\sum f(x)x^{-1}\delta_{\log x}$. For the residual in (4), its transform is smooth and the multiplier on $\widehat G_f$ is
$$
               M(\xi)=1-\tfrac12 e^{-ib\xi}-\tfrac12 e^{id\xi}.
$$
It has just a simple zero at zero on the real line, since $d/b$ is irrational and $b-d=a>0$. Multiplying the residual transform by $i\xi/M(\xi)$, filled in at zero, therefore gives a smooth compactly supported transform of $G_f'$. All bounds are uniform for fixed $\phi,C$. Thus
$$
              G_f(t)=p_f\int\phi+O_A((1+t)^{-A})\qquad(t\ge0).        \tag{5}
$$
Here first define $p_f$ by the limit for one such test $\phi_0$ of integral one. For other tests convolve both ways using $G_f^{\phi}*\phi_0=G_f^{\phi_0}*\phi$ and take limits. The passage to ordinary density is included in §4.

## 2. The first forward return

For an odd x outside $\mathcal A$, let $2n$ be its first nonpositive surplus time. The surplus then equals zero, and $y=T^{2n}x$ has
$$
                   y=\lambda x+\beta,\qquad \lambda=(3/4)^n .
$$
If the j-th odd departure, indexed from zero, is at time $t_j$, then $t_0=0$ and $t_j\le2j-1$ for $j\ge1$. Hence
$$
   \beta=\lambda\sum_{j=0}^{n-1}\frac{2^{t_j}}{3^{j+1}}
          \le \lambda/6+(1-\lambda)/2 < 1/2.                         \tag{6}
$$
In particular $\lambda x>1/2$. During this segment the slope after i bits is $(3/4)^{q_i}2^{H_i}$. At fixed $q_i=j$, the nonnegative heights $H_i$ are distinct. Therefore
$$
          \sum_{i<2n}\frac1{T^i x}
                   \le\frac2x\sum_{j=0}^n (4/3)^j<16/y .
$$
Thus the entire replacement $f(x)\to f(y)$ costs $O_C(1/y)$ per source.

Write $D,K_t$ as in BALLOT and set
$$
      h_n(y)=D K_{2n-1}1(y),\qquad
      \ell_n=\int h_n\,dm=\operatorname{Cat}_{n-1}/4^n .
$$
By BALLOT §5, the first-return sources at y of duration $2n$ all have weight $\lambda$, with total $h_n(y)$. The comparison $h_n\ll\ell_n\asymp n^{-3/2}$ holds uniformly. In addition $h_n/\ell_n$ has the oscillation bounds used in (3), uniformly in n. To see this, use BALLOT (3),(5) at $t=2n-2$. At depth k all terms $I_u$ with $u<k$ agree. The remaining terms with $u\le t/2$ have coefficients $\ll d'(1+t)^{-3/2}$ at deficit $d'$ by the binomial difference formula. For larger u use coefficients bounded by one. The rapid decay of BALLOT (4) absorbs every power of $1+k$ as well as $(1+t)^{3/2}$ in the latter range. This includes the separate term $I_t(0)$ by the same bound. Small times change only constants.
## 3. Removing exactly the nonanchors

The even starts contribute $\tfrac12 G_f(t-b)$ up to a Schwartz error. At each odd first return, use (6) and the estimate following it to replace the summand in $G_f(t)$ by
$$
                   \frac{\lambda}{y}f(y)\phi(t-na-\log y).
$$
The error is $\ll_B \lambda y^{-2}(1+|t-na-\log y|)^{-B}$. Summing first at fixed n over y gives $\ll_B \ell_n(1+|t-na|)^{-B}$ by the uniform bound for $h_n$ and the finite log moments of $y^{-2}$. Now apply (3) to $h_n/\ell_n-1$ at $t-na$, which costs the same order. Since
$$
          \sum_{n\ge1}\ell_n(1+|t-na|)^{-B}\ll(1+t)^{-3/2}
          \qquad(B\ge3,\ t\ge0)
$$
by splitting at $n=t/(2a)$, we have
$$
     G_{f{\bf1}_{\mathcal A}}(t)
         =G_f(t)-\tfrac12 G_f(t-b)
              -\sum_{n\ge1}\ell_n G_f(t-na)+O((1+t)^{-3/2}).         \tag{7}
$$
The same convolution bound allows (5) for the bandlimited tests to replace $G_f(v)$ everywhere by $p_f{\bf1}_{v\ge0}\int\phi$ at the same cost. Finally $\sum_{n\ge1}\ell_n=1/2$ by the Catalan generating function and $\ell_n=(4\sqrt\pi\, n^{3/2})^{-1}(1+O(n^{-1}))$. For large t this gives
$$
        G_{f{\bf1}_{\mathcal A}}(t)
                    =\frac{\sqrt a}{2\sqrt{\pi t}}\,p_f\int\phi
                        +O_{\phi,C}(t^{-3/2}).                       \tag{8}
$$

## 4. From log smoothing to ordinary counts

In a unit log interval $[u,u+1]$, $u\ge0$, the mass of anchors with weight $1/x$ is $\ll(1+u)^{-1/2}$. Indeed test strict positivity only through $\lfloor u/(3b)\rfloor$ bits. On whole binary periods the fair walk meets the test with probability $\ll(1+u)^{-1/2}$ by reflection, and one incomplete period is harmless. Thus for $t\ge1$ the functionals $\phi\mapsto\sqrt t\,G_{f{\bf1}_{\mathcal A}}(t)$ are uniformly bounded on Schwartz space, for example by a constant times $\sup_v(1+|v|)^3|\phi(v)|$ using $\sqrt{t/(1+u)}\le\sqrt{1+|t-u|}$. Likewise for $G_f(t)$ without the prefactor. Bandlimited Schwartz tests are dense by smooth Fourier cutoffs. Hence the leading limits in (5) and (8) hold for every Schwartz test. The kernel $\phi(v)=e^{-v}{\bf1}_{v\ge0}$ gives ordinary counts divided by $X=e^t$. Approximate it off $(-\epsilon,\epsilon)$ by a smooth interpolation across that interval. Bound the error using a fixed smooth majorant there of integral $O(\epsilon)$ with $f=1$. For this f the limit in (5) has $p_1=1$ directly by the integral test. Send $\epsilon$ to zero to get the ordinary density and (2), with the same uniformity.

The marked estimate in §1 also shows that any fixed continuous trit test on the anchors in (2) multiplies the limit by its Haar mean. First truncate to a fixed number of digits, apply (3) with the anchor mark and the same smoothing argument, then approximate uniformly. No independence assumption on successive anchors is used.
## Replay

[density.py](density.py) checks (6), the reciprocal estimate and the lifted first-return identity on all primitive returning cylinders through ten odd steps. It compares the finite anchor test with 201 steps through 100,000 starts. The analytic limits are written arguments.
