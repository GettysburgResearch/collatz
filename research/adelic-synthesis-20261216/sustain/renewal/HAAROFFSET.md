# Typical additive offsets in the binary pair experiment

**PROPOSED, conditional on the pair and mixed clock bounds [Two groups (2)–(3)](../dual/TWOGROUP.md) and the joint trit estimate used in [Prefix §3](PREFIX.md).** The clock bounds there are credited to [Weaver 124](https://rstation.ai/problems/collatz/papers/124/v1) and [Weaver 13](https://rstation.ai/problems/collatz/papers/13/v1), via [Lean Assurance Lab 372](https://rstation.ai/problems/collatz/papers/372). See also the related moving-offset synchronization work of [David Leen](https://doi.org/10.5281/zenodo.23268753) discussed in Weaver 13. We make no priority claim. We use a binary Haar source here. For the distinct question of a common state of two ordinary positive paths before a moving height cutoff see [Offsets](../dual/OFFSETS.md).

## 1. Counted merger and expected count separation

Use $T(x)=(3^u x+u)/2$ with $u=x\bmod2$ on binary integers. Let X have Haar law on $\mathbb Z_2$ and $p_t$ denote odd count through t shortcuts. For any fixed integer D put
$$
   \Delta_t=p_t(X+D)-p_t(X),\quad
   \sigma_D=\inf\{t\ge0:\ \Delta_t=0,\ T^t(X+D)=T^t(X)\},\quad
   K(D)=\lim_{t\to\infty}\mathbb E|\Delta_t|.
$$
The limit exists by §2. Put $d=2-\log_2 3$. For a positive integer H increasing to infinity and $N=2\log_2 H/d$ define
$$
    A(s)=\begin{cases}
           0,&0\le s\le1,\\
           (2/\pi)\arcsin\sqrt{1-1/s},&s>1 .
          \end{cases}
$$
We obtain
$$
  \boxed{\qquad\frac1H\sum_{D=1}^H
      \left(\sup_{s\ge0}|\Pr_X(\sigma_D\le sN)-A(s)|
        +\left|\frac{K(D)}{\sqrt N}-\frac1{\sqrt\pi}\right|\right)
               \longrightarrow0 .\qquad}                                      \tag{1}
$$
The same holds averaging over $D=P(k)$, $1\le k\le L$, for any fixed integer polynomial of degree j with positive leading coefficient and $H=L^j$. In particular these are results about the law at a typical individual displacement. Each of the two conclusions would be false if required for **every** sequence $D=H\to\infty$.

## 2. The initial count

Each next parity is a predictable permutation of one fresh binary digit, since an endpoint has odd slope in the unused quotient. Hence $\Delta_t$ is a martingale with increments bounded by one, permanently zero after $\sigma_D$. By Two groups (2) with gap zero, writing $L_D=\log_2(2+|D|)$,
$$
  \Pr(\sigma_D>t)\ll\sqrt{L_D/(1+t)},\qquad
  \mathbb E\Delta_t^2\le\sum_{u<t}\Pr(\sigma_D>u)\ll\sqrt{tL_D}.
$$
Cauchy–Schwarz gives $\mathbb E|\Delta_t|\ll\sqrt{L_D}$ uniformly in t. Monotonicity of these expectations gives existence and the same bound for K. We will also use $\mathbb E\Delta_t^2\le t$.

Put $t_-=\lfloor N-N^{4/5}\rfloor$ and $t_+=\lceil N+N^{4/5}\rceil$. We claim that in the averages of §1, for a proportion tending to one of the indicated D,
$$
             \frac{\Delta_{t_+}}{\sqrt{N/2}}
                       \ \Longrightarrow\ Z,                                \tag{2}
$$
where Z is standard normal. More precisely the distance of these probability laws to the normal law in any metric for weak convergence tends to zero in probability over the parameter D or k. The same holds at $t_-$, and it suffices to prove it there since
$\mathbb E|\Delta_{t_+}-\Delta_{t_-}|^2\le t_+-t_-=o(N)$ for every D.

Use $t=t_-$ and fixed real $\theta$. On integers modulo $2^t$ take
$$
 h(m)=\exp\big(i\theta(p_t(m)-t/2)/\sqrt t\big),\qquad
 f(m)=h(m)-\mathbb E h(X).
$$
Use normalized Fourier coefficients and frequencies $\xi\in2^{-t}\mathbb Z\cap(-1/2,1/2]$. For every fixed C we have
$$
       \sup_{|I|\le C/H}\sum_{\xi\in I}|\widehat f(\xi)|^2
                                  \ll_{\theta,C} t^{-1/2}                      \tag{3}
$$
for frequency intervals on the circle.

To see this, extend f by the floor to a real periodic function F. Then $\|F(2\cdot)-F\|_1\ll_\theta t^{-1/2}$. Indeed $p_t(2X)=p_{t-1}(X)$, and $\mathbb E|p_t(2X+1)-p_t(2X)|\ll1$ by the preceding bound for $D=1$ with cost two for conditioning on an even lower input. Thus [Prefix §2](PREFIX.md), using the squared norms for F and its doubled argument after interval averaging, bounds the energy of every dyadic band by $O_\theta(t^{-1/2})$. This holds also for complex F by the inequality $||a|^2-|b|^2|\le4|a-b|$ for $|a|,|b|\le2$. For $|\xi|\le1/2$ the Fourier coefficient of F equals $\widehat f(\xi)$ times the unit-cell factor $\int_0^1 e^{-2\pi i\xi x}\,dx$, whose absolute value is at least $2/\pi$.

To control the whole central interval, use $K_J$ averaging over $[-J,J]$ with $J=H/100$. Then $\|K_JF\|_1\ll_A t^{-A}$ for every fixed A. In fact on each count p with $|p-t/2|\le t^{2/3}$ we have $\log_2(3^p2^{-t}J)\gg N^{4/5}$. Use [Prefix (7)–(10)](PREFIX.md) with trit precision $\lfloor\sqrt t\rfloor$, as in [Order §4](ORDER.md). Its three errors in mean absolute value for the count indicator are at most
$$
 O\big(J^{-1}+(3^p2^{-t}J)^{-1/2}\big),\quad
 O_{A'}(t^{-1/2}(1+\lfloor\sqrt t\rfloor)^{-A'}),\quad
 O\big(3^{\lfloor\sqrt t\rfloor}/(3^p2^{-t}J)\big).
$$
These are summable over the central counts with arbitrary polynomial savings by increasing $A'$. The omitted mass is bounded by the binomial tail. Since $\|K_JF\|_\infty\le2$, Parseval bounds total energy on $|\xi|\le2/H$ by $O_A(t^{-A})$ as the multiplier is bounded away from zero there. Outside that interval, a frequency interval of length $C/H$ meets only a bounded number of dyadic bands, splitting at a wrap if necessary. This proves (3).

For $C_f(D)=\mathbb E_X f(X+D)\overline{f(X)}$ the Fourier series in D has coefficients $z_\xi=|\widehat f(\xi)|^2$ with sum at most one. For consecutive D a triangular majorant gives
$$
 \frac1H\sum_{D=1}^H|C_f(D)|^2
      \ll\sum_{\xi,\zeta} z_\xi z_\zeta
           (1+H\|\xi-\zeta\|_{\mathbb R/\mathbb Z})^{-2}
      \ll_\theta t^{-1/2}.
$$
Indeed use weights $2(1-|D|/(2H))_+/H$, then partition the frequencies for fixed $\xi$ into intervals of length $1/H$. For $P(k)$ the average square is $o(1)$ by (3) and the elementary polynomial phase estimate [Offsets (6)](../dual/OFFSETS.md). For fixed $\eta>0$, all frequency pairs with polynomial exponential average exceeding $\eta$ in modulus have, at fixed first frequency, the second in a bounded number of intervals of size $O_{P,\eta}(1/H)$. They cost $o_{P,\eta}(1)$ by (3). The rest cost at most $\eta$.

Consequently the characteristic function of $\Delta_t/\sqrt t$ at $\theta$ equals $|\mathbb E h(X)|^2+o(1)$ in probability over the parameter. This tends to $\exp(-\theta^2/4)$ by the binomial law. To justify (2), use a countable dense set of frequencies. From any sequence one can retain sets of parameters of proportion tending to one on which successively longer finite lists of the estimates hold with errors tending to zero, by diagonalization. Along any choice from those sets we have convergence at all real frequencies by the uniform second moment bound. The continuity theorem gives (2).

## 3. Evolution after the initial count

At date u the two endpoint expressions in the original X have form
$$
             2^{-u}3^{p_u}X+B_u,
$$
using each arm's own count. Their offsets consist of the intrinsic shortcut correction and, on the translated arm, $2^{-u}3^{p_u}D$. They are dyadic rationals determined by the current prefix and measured here in ordinary absolute value. For $|D|\le CH$, uniformly at every $u\ge t_+$,
$$
           \Pr(\max_{\rm arms}|B_u|>u^5)\ll_C u^{-4}.                        \tag{4}
$$
Indeed the intrinsic correction has mean $O(u)$, since each new multiplicative factor has conditional mean one and the increment is bounded by one. Outside a binomial exceptional set of probability $O(\exp(-c u^{3/5}))$, $p_u\le u/2+c_1 u^{4/5}$ for a sufficiently small fixed $c_1$. Here $u-N\gg u^{4/5}$, so the translated part has absolute value at most one for large N. When the absolute count gap is g the higher endpoint equals $3^g$ times the lower plus an integer intercept c with $|c|/3^g\le|B_{u,1}|+|B_{u,2}|$. This follows by subtracting the two expressions. The intercept is simultaneously dyadic rational and binary integral.

At $t_+$ condition on the prefix and put $g=|\Delta_{t_+}|$. Let $\rho_1$ be the first date at or after $t_+$ when the gap is at most one. For each fixed $s>1$ and uniformly in the entry gap $0\le g\le t_+$ the conditional probability of $\rho_1\le sN$ is
$$
                 \operatorname{erfc}\left(\frac{g}{\sqrt{(s-1)N}}\right)
                    +o_s(1).                                                    \tag{5}
$$
For $g\le1$ this follows directly. If $g\ge2$, orient the difference so the initial gap is positive. At each step with unequal parities this difference makes a fair sign jump and otherwise it holds. Unequal parities are known before the step, because the two parities are predictable permutations of one fair bit. Thus until $\rho_1$ the embedded path is a simple symmetric walk, which can be continued independently after stopping.

Here are details of the time comparison. The stopped mixed clock bound Two groups (3) applies to every entry intercept and $K=t_++2$. For a fixed $0<\epsilon<(s-1)/4$ put $l_\pm=\lfloor((s-1)/2\pm\epsilon)N\rfloor$. Except for $o_s(1)$ probability, if $l_-$ jumps are completed by the stop then their completion takes less than $\lfloor sN\rfloor-t_+$ steps. Likewise completion of $l_+$ by the stop requires more than this number of steps, outside probability $o_s(1)$. This uses (3) at just these two indices with a fixed small relative tolerance. To obtain the lower bound when the walk hits before $l_-$, also test the multiples of $\lfloor N/\log^2 N\rfloor$ up to $l_-$ under (3), whose power saving absorbs the number of tests. Between these mixed indices the extra waiting times sum to $O_s(N/\log N)$ with probability tending to one. Indeed a run of l shared steps at positive gap j needs $(3^j-1)y+c\equiv0\bmod 2^l$ for a fresh Haar lower input y, hence has probability at most $2^{2+\log_2 j-l}$ by repeated squaring. A union bound over the first $l_-$ mixed indices while active excludes waits longer than $C_s\log N$, since $j\le t_++l_-$. It also ensures each next mixed step occurs almost surely when needed. The same argument covers the first incomplete block. This sandwiches the probability of interest between walk hitting probabilities at $l_-$ and $l_+$ up to $o_s(1)$, with errors allowed to depend on $\epsilon$. Reflection and the binomial central limit theorem give (5) by sending $\epsilon$ to zero. Uniformity follows by taking subsequences with $g/\sqrt N$ converging in $[0,\infty]$.

A counted merger by $sN$ implies $\rho_1\le sN$ even for mergers before $t_+$. Conversely a contact by $(s-\epsilon)N$ gives counted merger by $sN$ up to $o(1)$ probability, by the fresh pair bound Two groups (2) and (4) summed over possible dates. The latter controls the normalized intercept at contact. The chance of failing the subsequent merger test on good histories is $O_\epsilon(\sqrt{\log N/N})$. Averaging (5), using (2) and then decreasing $\epsilon$ to zero gives for typical D
$$
       \Pr_X(\sigma_D\le sN)\longrightarrow
       \mathbb E\operatorname{erfc}(|Z|/\sqrt{2(s-1)})=A(s).
$$
The last equality follows by the uniform angle of two independent standard normals. Values $0\le s\le1$ and uniformity in s follow by monotonicity and continuity, using a finite grid with arbitrarily small increments of A and a terminal grid point with A arbitrarily close to one. This proves the distribution part of (1).

## 4. Recovering K

For every $|D|\le CH$,
$$
                0\le K(D)-\mathbb E|\Delta_{t_+}|
                     \ll_C\sqrt{\log(2+N)} .                                 \tag{6}
$$
Indeed let $\rho$ be the first date at or after $t_+$ of an exact count tie. Before this tie the sign is constant, and $\rho\le\max(t_+,\sigma_D)$ almost surely. At the tie the input difference $c_\rho$ is an integer intercept. By optional stopping at a bounded horizon, then conditioning on the tie if already reached, the increase in mean absolute gap up to that horizon is at most $\mathbb E K(c_\rho)$. Here the lower variable at the tie is Haar conditionally on the exposed prefix, by its odd slope. Use §2 to bound this expectation by a constant times $\mathbb E\sqrt{\log_2(2+|c_\rho|)}$.

On the good event of (4) at the tie the latter integrand is $O(\sqrt{\log(2+\rho)})$. Its expectation is $O(\sqrt{\log(2+N)})$ by the tail $\Pr(\rho>2^j t_+)\ll_C 2^{-j/2}$ from §2. On bad events use the deterministic bound $\log(2+|c_u|)=O_C(u)$ at ties with $u\ge t_+$, from the unrestricted offset recurrence. The total cost is at most $O_C(\sum_{u\ge t_+}u^{1/2}u^{-4})$. This proves (6). By (2) and the uniform second moment bound, $\mathbb E|\Delta_{t_+}|/\sqrt N$ tends to $1/\sqrt\pi$ for typical D. Uniform boundedness of the normalized K and the distribution error yields the averaged conclusion (1).

## 5. An exact obstruction to uniformity

For $D=2^m$ the first m steps have identical parities and distinct endpoints. The new displacement is $3^J$ where $J=p_m(X)\sim\operatorname{Bin}(m,1/2)$. The lower input is conditionally Haar after those steps. Thus
$$
       K(2^m)=\mathbb E K(3^J),\qquad
       \sigma_{2^m}\ \overset{\rm law}=\ m+\sigma_{3^J},
$$
with the second term sampled conditionally at the displayed displacement. If $K(D)\sim c\sqrt{\log_2 D}$ for every sequence $D\to\infty$ and some $c>0$, division by $c\sqrt m$ in the first identity would give $1=\sqrt{(\log_2 3)/2}$ by binomial concentration and the uniform bound in §2. If the first distribution in (1) held along every sequence with $H=D$, use the second identity at any fixed $s>1$. It would give
$$
              A(s)=A\big((s-d/2)/((\log_2 3)/2)\big),
$$
contradicting strict increase on $(1,\infty)$. Thus both typical laws allow genuine arithmetic exceptions, and [Sharp](SHARP.md) identifies powers of two as explicit exceptions.
