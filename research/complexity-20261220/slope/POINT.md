# Exact critical counts on the ordinary octave

**PROPOSED, source-qualified.** This note concerns the **original** positive shortcut $T(2v)=v$, $T(2v+1)=3v+2$. Let $Q_t$ count odd departures strictly before date t. We give a local formula, including the coefficient at a single count, and calculate what happens when an arbitrarily slowly growing number of counts are combined. A loss of density to a small cycle can be amplified into a signal at least proportional to its entire period. This gives a quantitative obstruction to a cycle. We have no sharp upper bound excluding one.

The comparison extends [Clock averaging](../signed/AVERAGE.md) close to arrival. The inputs are [Renewal §§3.1, 6–7](../flip_audit/RENEWAL.md), [Balance, first row](../residue/BALANCE.md) and, only for the angular form of the point law, [PR 246, Gauge §1][gauge] with its named dependencies. They are written arguments requiring review. In particular the band limit below does **not** need the singularity or even the existence of the angular law.

## 1. A band whose width can grow arbitrarily slowly

Write
$$
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 X\sim[2^n,2^{n+1})\cap\mathbb Z\quad\text{uniformly},\qquad
 k=\lfloor n/\mu\rfloor,\quad D_n=k-2Q_k(X).
$$
For each primitive positive cycle C use
$$
 P_C=\text{shortcut period},\quad q_C=\text{number of odd departures},
 \quad A_C=P_C-\gamma q_C,\quad c_C=A_C/(\mu P_C).
$$
Denote the natural density of its basin by $p_C$. Thus $c_{1,2}=1$. Every other $c_C$ belongs to $(0,1/1600)$ by [Spectrum §1](../response/SPECTRUM.md). The sharper bound we need here on the **lap** is
$$
               0<A_C<1.                                        \tag{1}
$$
For $1,2$ compute it directly. Otherwise the inputs of a lap are distinct and exceed 1, so its correction product $2^{A_C}$ is at most 1.7 by Balance.

Let $E_n$ consist of $H_n\to\infty$ integers in arithmetic progression of common difference $2h$ for any fixed positive integer h. Require that all are at least 3, are congruent to k modulo two and have maximum $o(\sqrt k)$. Then in the extended reals
$$
   \boxed{\displaystyle
    \frac{\sqrt{\pi k/2}}{H_n}\Pr(D_n\in E_n)
                \longrightarrow \sum_C \frac{p_C}{c_C}.}           \tag{2}
$$
In particular take every attainable integer in $(b_n,2b_n]$, with $b_n\to\infty$ as slowly as desired and $b_n=o(\sqrt k)$. In the notation above,
$$
\begin{aligned}
  &\frac{\sqrt{2\pi k}}{b_n}\Pr(b_n<D_n\le 2b_n)
                       -2\Pr(D_n>2b_n) \\
  &\hspace{18mm}\longrightarrow
     \sum_{C\ne\{1,2\}}p_C(c_C^{-1}-1)
                 \ \gg\ \sum_{C\ne\{1,2\}} P_C .                   \tag{3}
\end{aligned}
$$
Here the subtraction uses the moving threshold law of [Spectrum §4](../response/SPECTRUM.md), with its one-input hypotheses. Equivalently that part follows by summing the fixed-component half-normal probabilities of Spectrum and truncating to a finite set of labels. Escape contributes zero. To see the lower bound, each odd state z on a nontrivial C has an off-cycle even partner $3z+1$ leading to the same next state. Their visit sets are disjoint and each has density $\gg1/(3z+1)$ by Renewal (13). Thus
$$
         p_C\gg\sum_{z\in C\text{ odd}}1/(3z+1)\asymp A_C .      \tag{4}
$$
This is the side-branch estimate in [Cycles §5](../signed/CYCLES.md). The constants are absolute and may be impractical. [Section 6](#6-calibration-by-a-finite-table) eliminates the unspecified factor by dividing by a positive finite table minimum. The normalized lower bound is then at least $1.998$ times the sum of the other periods.

**A point has a different behavior.** Along indices for which $k\equiv s\pmod2$, fix any integer $s\ge3$. The quantity
$$
                     \sqrt{\pi k/2}\Pr(D_n=s)                     \tag{5}
$$
diverges to infinity if there are infinitely many cycles. With finitely many cycles its set of subsequential limits is a nondegenerate compact interval, even if all positive inputs reach one. The oscillation statement uses the singularity input in Gauge. The divergence conclusion and a two-sided comparison with $\sum_C p_C/c_C$ when finite require only the other inputs. In contrast to the traveling interval of [Cycles](../signed/CYCLES.md), the ordinary octave retains the known cycle and a moving phase.

**Finite exclusion of transients.** If $D_n=s\ge3$, then
$$
           3^{Q_k}2^{-k}X<2^{1+\mu-3\gamma/2}=4/9.
$$
Indeed $1+\mu-3\gamma/2=2-2\gamma$. On a simple path above 1 the final integer would be at most 1.7 times this bound, less than one. Thus the path has repeated or visited 1, and $T^k X$ is on a cycle. This accounts for every input at each n, including those with arbitrarily slow escape if any exist.

## 2. The local formula at a fixed terminal state

Use a general date t, prescribed integer count j with $m=j-t/2=O(\sqrt t)$ and a real phase $\theta=O(\sqrt t)$. Take the uniform integer source
$$
                  [a,b)\,2^{t-\gamma j+\theta},\qquad 0<a<b
                                                                  \tag{6}
$$
with a and b fixed. Fix a periodic target y in C. Suppress C in $P,q,A,c$. For every x reaching y let $\tau=\tau_y(x)$ be the **first** visit and put
$$
         \alpha_y(x)=\log_2 y+\tau-\gamma Q_\tau(x)-\log_2 x .
$$
This is the base-two log of a correction product, hence in $[0,\log_2(1.7)]$. Use Balance up to the first visit. For target 2 the only exceptional start entering through 1 without first visiting 2 is 1 itself, whose correction is $4/3$. Let $\nu_y$ be the angular measure of $\alpha_y\bmod A$ from [Gauge §1][gauge], converting natural logarithms to bits. It has total mass $p_C$, has no atoms and is singular to arc length.

Suppose
$$
          \log_2 y-\theta-\log_2(1.7)\ge\log_2 b.                \tag{7}
$$
This ensures the interval is reached only by nonnegative numbers of laps in the calculation below. Define
$$
 \begin{aligned}
   G_y(\theta)
     &=\frac{\mu\ln 2}{b-a}
         \int\!\sum_{\substack{\log_2 a\le u<\log_2 b\\
              u\equiv\log_2 y-\theta-\alpha\ (\mathrm{mod}\ A)}}2^u
                                              \,d\nu_y(\alpha), \\
   r_y&=m+\theta\,(q-P/2)/A .
 \end{aligned}                                                    \tag{8}
$$
Then for X from (6),
$$
 \boxed{\displaystyle
    \sqrt{\pi t/2}\ \Pr(Q_t(X)=j,\ T^t X=y)
          =e^{-2r_y^2/t}\,G_y(\theta)+o_y(1).}                     \tag{9}
$$
The error tends to zero for each fixed y uniformly under fixed bounds on $|m|/\sqrt t$ and $|\theta|/\sqrt t$ and condition (7). There is no uniformity over all prospective cycles.

The periodic coefficient is continuous with mean $\mu p_C/A=p_C/(P c_C)$ over one period of $\theta$. To compute the mean integrate $2^u$ over the indicated interval, dividing by A. The interval (6) includes the test in [Cycles](../signed/CYCLES.md) at $t=2j$, $\theta=0$, $a=2.1$, $b=2.3$ for every nontrivial terminal y. In particular the normalized count there, $\sqrt j$ times the number of hits at y divided by $(4/3)^j$, has limit $(b-a)G_y(0)/\sqrt\pi$. See also the uniform lower argument in Cycles, which does not require an angular law.

On the ordinary octave put $t=k$, $j=(k-s)/2$, $a=1$, $b=2$ and
$$
             \theta=n-\mu k-\gamma s/2 .
$$
For $3\le s=O(\sqrt k)$ of the right parity, (7) holds and
$r_y=-s/(2c)+O_y(1)$. Consequently
$$
      \sqrt{\pi k/2}\Pr(D_n=s,\ T^k X=y)
                 = e^{-s^2/(2c^2 k)}G_y(\theta)+o_y(1).           \tag{10}
$$
The phase factor is present even when s is fixed. Replacing the point by the derivative of the weak limit alone would miss it.

## 3. Leaving a deterministic number of steps

Set $L=\lfloor t^{2/3}\rfloor$. Average the following calculation over $L\le d<2L$ integers. Write $s'=t-d$, $K_v(i)=2^{-v}\binom vi$, and
$$
         w_i=t-\gamma j+\theta-s'+\gamma i,\qquad
         I_i=[a,b)2^{w_i}.
$$
For any fixed F the probability in (9), before normalization, equals
$$
   \sum_{|i-s'/2|\le t^{7/12}}K_{s'}(i)\,
   \frac{\#\{x\in I_i: Q_d(x)=j-i,\ T^d x=y\}}{(b-a)2^{w_i}}
                           +O_F(t^{-F}) .                          \tag{11}
$$

We justify the long prefix since $s'$ can greatly exceed the initial bit length. As in [Clock averaging (1)](../signed/AVERAGE.md), unroll the remaining **joint count and endpoint test** one step at a time on the current uniform interval. At depth u with prefix count l its log scale is
$$
     t-\gamma j+\theta-u+\gamma l
          =\mu(t-u)+\theta-\gamma m+\gamma(l-u/2).
$$
Continue only while $|l-u/2|\le t^{7/12}$. On this range the scale, and that on either child, lies between $.1(t-u)$ and $.4(t-u)$ for large t since $t-u\ge L$. The even branch gives the uniform half-scale interval. The odd branch gives the class 2 modulo three in the $3/2$-scaled interval up to bounded endpoint changes. The test remaining on the child depends only on its count and state after $t-u-1$ steps. This is longer than one eighth the log of its interval length. Thus [Renewal (14)](../flip_audit/RENEWAL.md) replaces the class by the uniform law with error $O_B(L^{-B})$ for every B. Endpoint and branch-weight rounding errors are exponentially small in L. The accumulated comparison error is at most t times the one-step cost. Omitted branches have exponentially small fair-walk probability in $t^{1/6}$ by the maximal inequality. Restore those reaching the central range at the last cut at the same cost. This proves (11), including the harmless replacement of integer interval sizes by real lengths.

## 4. An exact sum over laps

For a given x and d the only index in (11) is $i=j-Q_d(x)$. At $T^d x=y$ there is an integer $l\ge0$ with $d=\tau+lP$ and $Q_d=Q_\tau+lq$. Hence
$$
      u=\log_2 x-w_i
          =\log_2 y-\theta-\alpha_y(x)-lA .                       \tag{12}
$$
Membership in $I_i$ means $\log_2 a\le u<\log_2 b$. The number of eligible laps at fixed x is bounded by $1+\log_2(b/a)/A$, independent of t. Under (7) every u in (8) gives a nonnegative l in (12), since $\alpha_y$ before reduction is at most $\log_2(1.7)$. Such l satisfy $l=-\theta/A+O_y(1)$.

After multiplying by $\sqrt{\pi t/2}$ and averaging over the L possible d, each term has weight
$$
      \frac{1}{(b-a)Lx}\ 2^u\sqrt{\pi t/2}\,K_{t-d}(j-Q_d(x)).
                                                                  \tag{13}
$$
Uniformly this is $O(1/(Lx))$ since $d=o(t)$. All contributing x have $\log_2 x\in[.1L,.8L]$ for large t, using the central range in (11) and the width formula there. This wider band contains $[\mu L,2\mu L]$ in its interior.

Except for a set of x in the basin of C of total reciprocal weight $o(L)$ in the wider band,
$$
    |\tau-\log_2 x/\mu|+|Q_\tau-\tau/2|\le t^{5/12}.             \tag{14}
$$
Indeed [Renewal §3.1](../flip_audit/RENEWAL.md) gives tightness on the square-root scale for both first-visit quantities on visits, in the unconditional exceptional-probability sense. Apply it to the individual octaves of bit scale comparable to L and use $\sqrt L=o(t^{5/12})$. A violation of uniformity would give a violating sequence of octaves. Each octave has bounded reciprocal weight.

At x satisfying (14), all candidate laps have
$$
  d=\log_2 x/\mu+O_y(\sqrt t),\qquad
  i-(t-d)/2=m-(Q_\tau-\tau/2)-l(q-P/2)
                       =r_y+O_y(t^{5/12}).
$$
The central constraint of (11) is automatic. Replacing the d constraint by $\log_2 x\in[\mu L,2\mu L)$ changes only strips of width $O_y(\sqrt t)$ at the two edges, also of reciprocal weight $o(L)$. By Stirling's formula the binomial factor in (13), including its square-root normalization, is $e^{-2r_y^2/t}+o_y(1)$ uniformly over the remaining terms. Their total weight before that factor is bounded. Thus (9) holds with $G_y(\theta)$ temporarily replaced by
$$
  \frac{1}{(b-a)L}
      \sum_{\substack{2^{\mu L}\le x<2^{2\mu L}\\ x\ \text{reaches}\ y}}
       \frac1x\!
       \sum_{\substack{\log_2 a\le u<\log_2 b\\
               u\equiv\log_2 y-\theta-\alpha_y(x)\ (\mathrm{mod}\ A)}}
          2^u .                                                   \tag{15}
$$
This finite comparison uses no angular law. The same uniform errors apply if $\theta$ varies within the stated bounds.

For the angular form, partition the x interval into unit natural-log bands plus a remainder. By Gauge §1 the angular measures on these bands with weights $1/x$ converge weakly to $\nu_y$. Thus the external sum with weights $1/(Lx)$ has limit $\mu\ln2$ times that measure. The integrand in (15) is a translate of a fixed bounded, piecewise smooth periodic function with finitely many jumps. Convergence of its integrals is uniform in the translation, since the limiting measure has no atoms. One can approximate by step functions and use uniform convergence of the distribution functions on a period. This proves (9) and continuity of (8).

## 5. Averaging counts and keeping one count

In (15) for the ordinary octave, $a=1,b=2$ and $|r_y|=o(\sqrt k)$ for the counts in (2). As the count s advances by $2h$, $\theta$ changes by $-h\gamma$. This rotation is irrational modulo $A=P-\gamma q$, by irrationality of $\gamma$. Uniformly in the initial phase the average of the inner sum in (15) tends to
$$
                   A^{-1}\int_0^1 2^u\,du=1/(A\ln 2).
$$
For example use geometric sums for trigonometric polynomials and squeeze the bounded Riemann-integrable function by continuous majorants and minorants with close integrals. The outer sum without its integrand tends to $\mu\ln2\,p_C$ by natural density and partial summation. Each fixed y therefore contributes $\mu p_C/A$ in (2). Sum over P states of C. With finitely many cycles this proves (2) by the finite exclusion of transients. With infinitely many, (4) gives divergence on the right and retaining any finite number of cycles proves divergence on the left.

For a fixed s the inner sum in (15) is between $1/(2A)$ and $4/A$ by (1). Thus the point conclusion for infinitely many cycles follows just as for (2). With finitely many cycles, use (10). The sum of their finitely many functions $G_y$ is continuous and everywhere positive. Each such function has ordinary derivative $-(\ln 2)G_y$ almost everywhere. Indeed the distributional derivative of the translated kernel in (8) is its negative $\ln2$ multiple plus point masses at the jumps. Convolution of those point masses with the singular angular measure up to translation and reflection gives a singular measure. The resulting continuous function has bounded variation locally, so its ordinary derivative almost everywhere is the density of the absolutely continuous part. The finite sum therefore cannot be constant on any interval. On the specified parity subsequence the numbers $n-\mu k$ are dense in $[0,\mu]$ by irrational rotation modulo $2\mu$. Hence (5) has precisely the nondegenerate interval of limits claimed in §1.

## 6. Calibration by a finite table

This gives an explicit comparison even when the uniform positivity constant in Renewal is unknown. For $d\ge0$, let $A_d(y)$ be the strict row of [Renewal §7](../flip_audit/RENEWAL.md). It sums $3^j2^{-d}$ over all length-d paths ending at y with j odd departures and with $11l-20q>0$ on every nonempty suffix of length l and odd count q. Define
$$
      b_0=1,\qquad
      b_d=\min_{1\le y<3^d,\ 3\nmid y} A_d(y)\quad(d\ge1).
$$
There is **no zero denominator**. The all-even inverse path gives $b_d\ge2^{-d}$ at every finite depth. Each word's validity on positive y depends only on y modulo $3^j$ by inverse integrality and positivity. Thus $b_d$ is the infimum over all positive ternary units. The uniform convergence and unit lower bound in Renewal §7 give
$$
             b_d\longrightarrow b_*=\inf_{3\nmid y}A(y)>0.
$$
In particular $d=\lfloor\log_2 n\rfloor$ works when $n\ge1$. Direct enumeration at this depth needs at most $6^d$ tests of inverse words with $O(d)$-bit arithmetic. The limit below allows **any** integer sequence $d_n\ge0$ tending to infinity.

Let $R_n$ be the difference on the left in (3), before taking the limit. Then
$$
 \boxed{\displaystyle
       \lim_n\frac{R_n}{b_{d_n}}
          \ \ge\ \frac{614016}{307225}
                \sum_{C\ne\{1,2\}}P_C
          \ \ge\ 1.998\sum_{C\ne\{1,2\}}P_C .}                     \tag{16}
$$
All inequalities are in the extended reals. No convergence rate or finite-time bound on the left follows here.

To prove it, fix a cycle C and an odd state z on C. Use $y=Tz$ **on** the cycle. Every nonempty strict row ending at y has an even last predecessor by the suffix condition. The unique cycle predecessor of y is odd. Thus every such path enters C for the first time at its last step. All these sets of positive starts are disjoint over row lengths and over odd z on C. This choice of target recovers a factor of two compared with using only the rows at $2y$.

For each fixed $\epsilon>0$ the weighted sum over grades $|j-t/2|\le\epsilon t$ at length t tends to $A(y)$. Indeed by [Cycles (2)](../signed/CYCLES.md) the sum even over $|j-t/2|\le t^{2/3}$ tends to $A(y)$, since its accumulated error is $O(t^{-1/3})$ and the fair binomial has vanishing tails there. The whole row has this same limit. For $V>y$ keep only these central grades and dates
$$
             1\le t\le\frac{\log_2(V/y)}{\mu+\gamma\epsilon}.
$$
Every retained input x satisfies $x\le2^t3^{-j}y\le V$ by the nonnegative intercept. It contributes at least $3^j2^{-t}/y$ to the reciprocal sum of starts in the basin up to V. Divide by $\ln V$, let V tend to infinity and then let $\epsilon$ decrease to zero. Since natural densities equal logarithmic densities when they exist, disjointness gives
$$
      p_C\ge\frac{b_*}{\mu\ln 2}\sum_{z\in C\text{ odd}}\frac1{Tz}
          =\frac{2b_*}{\mu\ln 2}\sum_{z\in C\text{ odd}}\frac1{3z+1}.
$$
For a nontrivial cycle $z>4096$ and
$$
        A_C\ln 2=\sum_{z\in C\text{ odd}}\ln(1+1/(3z))
          \le (1+1/12288)\sum_{z\in C\text{ odd}}1/(3z+1).
$$
Using $c_C=A_C/(\mu P_C)<1/1600$ gives
$$
       \frac{p_C(c_C^{-1}-1)}{b_*}
             \ge \frac{2(1-1/1600)}{1+1/12288}P_C .
$$
This is the rational constant in (16). Sum over the cycles by (3).

[Finite checks](check_point.py) replay the time, count, phase and weight conversions in (11)–(15), including a case in which dropping the negative-lap restriction too early gives a wrong answer. They also check the table minima through depth nine and disjointness at the known cycle. They do not certify the analytic inputs or any asymptotic estimate.

[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
