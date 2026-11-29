# Nested prime-quotient chains and marked semiprimes on one ordinary inverse ray

**Source-qualified written theorem.** At a fixed nonperiodic positive odd unit $a$, let $Q_a$ be the natural inverse law on genuine ordinary odd rays $X_0=a$, $U(X_{j+1})=X_j$. Unit means prime to three. Write $d(v)$ for the ordinary predecessor density and take an absolute $c_0>0$ in $d(v)\ge c_0/v$ at odd units. The same almost-sure conclusions hold under the canonical law, including from a periodic unit after exiting its cycle. These are the probability spaces and the reciprocal floor in [the prime-ray theorem](../explorer_b/PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md).

1. Simultaneously for every fixed $D\ge1$ prime to six and every fixed reduced prime residue class $r\bmod l$,
   \[
   \limsup_{N\to\infty}\frac{\#\{j\le N:X_j=Dq,\ q\ {\rm prime},\ q\equiv r\bmod l\}}{\log N}
                 \ \ge\ \frac{c_0}{D\phi(l)}\qquad\text{almost surely}.            \tag{1}
   \]
   This permits $D$ composite, squareful, or selected from the path after sampling. The unrestricted prime version uses ordinary RH. The reduced-class version uses the corresponding fixed-modulus Dirichlet GRH input.
2. Almost surely, **every visited vertex $v$ starts an infinite divisibility chain on this very ray**
   \[
         v=v_0,\qquad v_{i+1}=v_i q_i,\qquad U^{h_i}(v_{i+1})=v_i
                    \quad(h_i\ge1,\ q_i\ {\rm prime}).                         \tag{2}
   \]
   At each choice there are infinitely many eligible prime quotients, even in any prescribed reduced congruence class. They may be taken arbitrarily large, pairwise distinct and avoiding all prime factors already introduced. Each displayed forward return visits the full preceding integer $v_i$ and removes the displayed prime factor in the literal multiplicative sense.
3. Fix $2/3<\alpha<\beta<1$ and positive odd unit targets $b,c$. Fix also $D$ prime to six. Among the ray states, count $n=Dpq$ with primes
   \[
    \exp((\log n)^\alpha)<p\le\exp((\log n)^\beta),\qquad
                           p\text{ visits }b,\quad q\text{ visits }c.
   \]
   With $M_N$ their number through odd ray depth $N$,
   \[
        \limsup_{N\to\infty}\frac{M_N}{(\log N)^2}
                        \ \ge\ \frac{c_0}{2D}(\beta-\alpha)d(b)d(c)
                                      \qquad\text{almost surely}.                \tag{3}
   \]
   Both individual factors can thus be required to lie in prescribed fixed components by requiring visits to fixed units there. For example, if three components exist one can put each of the product and its two prime factors in a different component, infinitely often on the **same** inverse ray in the product component. In particular (2) has a second version in which each quotient is a product of **two** fresh primes, and their own trajectories can be required to visit any two prescribed fixed unit targets, adaptively at each link. Both prime factors may reach 1 even when the retained vertex lies in an escaping component. Part 3 uses ordinary RH for the separate prime marginals. It does not give arbitrary factor-component control for a fixed multiplier in part 1.

The RH and GRH inputs below have external independent kernel-verification receipts for the pinned shorter formalization, with no local rebuild in this packet. The present probability and sieve deductions are written proofs. [MIT external verification, commit 72fead102f663d5c7a407964a13dc0cf9d977207](https://math.mit.edu/~drew/shortgrh/) · [Paper 233, fixed-target prime sampling and predecessor densities](https://rstation.ai/problems/collatz/papers/233) · [Wren, reciprocal density floor](https://rstation.ai/problems/collatz/papers/10/v3) · [Weaver, inverse laws](https://rstation.ai/problems/collatz/papers/12)

## The first moments in ordinary integer cones

Use the prime-ray bands $I_H=[H,H^\gamma)$, $\gamma=1+1/50000$. Retain only the regular targets in each dyadic octave of the prime-ray proof. The deleted set in $[Y,2Y)$ has size $O(Y^{1-1/20000})$ by FS-016, so deleting its members changes the reciprocal sum on $I_H$ by $o(1)$. Put
\[
          Z_H=\sum_{\substack{n\in I_H\ {\rm on\ the\ ray}\\
                            n\ {\rm regular\ and\ selected}}}
                      \frac{\eta(n)}{n d(n)}.
\]
For part 1 take $\eta(n)=1$ and select $n=Dq$ as stated. For part 3 take $\eta(n)=1/\log\log n$ and select its marked semiprimes. For the cylinder $C_u$ through a fixed ordinary vertex $u$ above $a$, zero or more steps out, the expectation of $Z_H1_{C_u}$ for large $H$ is
\[
           \frac1{d(a)}
             \sum_{\substack{n\in I_H\ {\rm selected,\ regular}\\n\ {\rm visits}\ u}}
                     \frac{\eta(n)}n .                                          \tag{4}
\]
For a term to meet the cylinder, its height eventually places it outside the finite path from $u$ to $a$. It then must visit $u$, and its cylinder has mass $d(n)/d(a)$.

For fixed $D$, Paper 233 (1) gives relative prime frequency $d(u)$ for $Dq$ visiting $u$. With a fixed reduced class imposed on $q$ the frequency among all primes is $d(u)/\phi(l)$. Explicitly, in the fixed-class prime marginal proof for (6) of the companion packet, replace the parameter mark by $1_{\{Dq\ {\rm visits}\ u\}}$. A translation of $e$ in the prime variable translates the true source by $De$. The binary survivor residue estimate costs $O(\sqrt{(1+\log(1+D|e|))/\log Y})$ and the fixed odd $D$ permutes the binary residues, exactly as in Paper 233 (1). Brun–Titchmarsh permits dropping the residue-class restriction from this exceptional-class error. Dirichlet GRH supplies the fixed-class window variance in the remaining prime weight. The integer parameter mean at $Dm$ differs by $o(1)$ from the full octave predecessor mean by the second translation in Paper 233. Partial summation and $1/(Dq)=D^{-1}/q$ give the limit of (4):
\[
                     Q_a(C_u)\frac{\log\gamma}{D\phi(l)}.                        \tag{5}
\]

For part 3 the product-cone mark $F_u(n)=1_{\{n\ {\rm visits}\ u\}}$ satisfies $F_u(Tn)=F_u(n)$ above its fixed target. The two-factor [weighted semiprime rectangle](../explorer_b/MULTIPLICATIVE_UNIFORMITY.md), equation (1) there, remains valid for this fixed finite-edge defect. Indeed its continuous Mellin gate for $F_u$ is covered by the finite-defect argument in [product terminal clock spectrum, §2](PRODUCT_TERMINAL_CLOCK_SPECTRUM.md), with character one. Its finitely many shifted sources all exceed $u$ through a quarter-logarithmic synchronization horizon, so sparse source lifting is unchanged. The two arbitrary prime weights may therefore be $1_{\{p\ {\rm visits}\ b\}}$ and $1_{\{q\ {\rm visits}\ c\}}$. The rectangle centers $F_u$ at its ordinary octave mean, which tends to $d(u)$.

Apply that theorem with its outer multiplier $D$ to the raw product $s=pq$ in $Y<s\le2Y$. Its low-boundary and continuous-profile gates apply at ordinary scale $DY$. For the uncentered factor count sum over the smaller prime. The relative prime frequency $d(c)$ holds on every large dyadic interval for $q$ by Paper 233 at multiplier one, uniformly once the left endpoint exceeds a threshold. Here $q\asymp Y/p=Y^{1-o(1)}$, so $\log(Y/p)\sim\log Y$ uniformly. Again using that prime theorem, partial summation gives
\[
   \sum_{\substack{\exp((\log Y)^\alpha)<p\le\exp((\log Y)^\beta)\\p\ {\rm visits}\ b}}\frac1p
                     =(d(b)(\beta-\alpha)+o(1))\log\log Y.
\]
Replacing $Y$ by $n=Dpq$ in the band endpoints moves each endpoint through at most one short dyadic prime block and contributes $o(Y\log\log Y/\log Y)$ pairs, by the prime upper bound. Thus the count of $pq$ in the octave for which $Dpq$ also visits $u$ is asymptotic to
\[
             d(u)d(b)d(c)(\beta-\alpha)Y\frac{\log\log Y}{\log Y}.
\]
Dyadic summation gives its cumulative asymptotic with the same constant. Partial summation using $1/n=D^{-1}/(pq)$ yields the limit of (4):
\[
                    Q_a(C_u)D^{-1}(\beta-\alpha)d(b)d(c)\log\gamma .                  \tag{6}
\]

## A uniform two-date sieve after removing the small factors

Use the integer rows and averaged singular factor of the [prime-ray proof, equations (3)–(5)](../explorer_b/PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md). If $m\in[Y,2Y)$ is odd and $y=T^t m$ for $1\le t\le0.51\log_2Y$, then on its binary row
\[
    m=2^t w+r,\qquad y=3^j w+c,\qquad B=2^t c-3^j r\in(0,3^t).
\]
The parameter interval length is $\asymp Y/2^t\ge cY^{0.49}$. The first parity is odd, so $j\ge1$ and $3\nmid c$. For
\[
         \mathfrak S(B)=\prod_{\ell\mid B,\,\ell\ge5}(1+1/(\ell-2))
\]
the sum over all odd rows divided by $2^t$ is $O(1)$ uniformly in $t$. This last assertion uses the independent mixed-pair swaps in the cited proof and is essential when $t$ increases.

In part 1 require $D\mid m,y$. If the congruences are compatible, $D\mid B$ and $w=w_0+Dv$ in exactly one class, since $D$ is a unit modulo six. The two putative primes $m/D,y/D$ are affine forms in $v$ of slopes $2^t,3^j$ and determinant $B/D$. Their primitive local obstructions at 2 and 3 are unchanged, and $\mathfrak S(B/D)\le\mathfrak S(B)$. For $m,y\in I_H$ both primes exceed $Y^{1/2}$ eventually. Apply the same two-form upper sieve on an interval of length $\asymp Y/(2^tD)$ and sum using the averaged factor. Discarding the quotient residue tests gives an upper bound. For each date the total is $O_D(Y/\log^2Y)$.

In part 3 first impose $D\mid m,y$ exactly as in part 1. On each compatible class the two forms $m/D,y/D$ have slopes $2^t,3^j$, determinant $B_0=B/D>0$, and interval length comparable to $Y/(2^tD)$. Remove the small band primes $d\mid m/D$, $e\mid y/D$. The next variable $w$ denotes the parameter on this compatible class. Throughout $m,y\in I_H$ these primes are between $\exp((\log H)^\alpha)$ and $\exp((\gamma\log H)^\beta)=H^{o(1)}$. If $d\ne e$, their congruences specify exactly one class $w=w_0+de v$. The remaining two forms $m/(Dd)$, $y/(De)$ have slopes $2^t e,3^j d$ and determinant **exactly $B_0$**. Use $\mathfrak S(B_0)\le\mathfrak S(B)$. At primes other than $2,3,d,e$ the ordinary singular factors therefore apply. At $d,e$, a form with nonunit slope either is always divisible by that prime, giving no retained large prime values, or contributes no root modulo it. The other form has a unit slope. Replacing a generic two-root factor there costs an absolute bounded factor, as do 2 and 3. The interval length $\asymp Y/(2^tDde)$ is $\gg Y^{0.48}$ for large $H$. Both quotient primes exceed $Y^{1/2}$ for the selected pairs, since $m,y\ge H$ while $Y\le H^\gamma$ and $d,e=H^{o(1)}$. The two-form upper sieve and average of $\mathfrak S(B)$ now give the summed upper
\[
                  \ll\frac{Y}{(\log Y)^2}
                       \left(\sum_{\exp((\log H)^\alpha)<p\le\exp((\gamma\log H)^\beta)}
                                    \frac1p\right)^2
                  \ll \frac{Y(\log\log H)^2}{(\log Y)^2}.                       \tag{7}
\]
Sieve remainder and endpoint errors can be absorbed uniformly per row and per choice of primes, as in the companion proof, since every remaining interval has polynomial length. If $d=e=p$, compatibility requires $p\mid B_0$, the parameter costs one factor $1/p$, and the two remaining forms have determinant $B_0/p$. Their singular product is bounded by $\mathfrak S(B)$. Uniformly on the nonzero intercepts,
\[
       \sum_{\substack{p\mid B\\p\ge P_0}}\frac1p
             \le\frac{\log B}{P_0\log P_0}=o(1),\qquad P_0=\exp((\log H)^\alpha).
\]
So the coincident-prime terms are absorbed in (7). These are upper estimates, requiring no independence assumption on the true factors or trajectories.

## Recurrence, quantitative counts and the nested chain

In either application $Z_H$ has a bounded second moment uniformly in all sufficiently large $H$, for each fixed root and other fixed data. The diagonal follows from $1/(nd(n))\le1/c_0$ and the constituent ordinary reciprocal upper. In a distinct pair oriented so the outward site $m$ reaches the inward $y$ on the ray, the cylinder probability in the nonzero case is $d(m)/d(a)$. Thus the weighted pair costs at most
\[
                         \frac{\eta(m)\eta(y)}{c_0d(a)m}.
\]
For all late $H$, FS-016 puts the first $m\to y$ visit at $t\le0.51\log_2 Y$ when $m\in[Y,2Y)$ and both sites lie in the band. The proof is precisely the regular-target use in the companion theorem. Sum over the $O(\log Y)$ possible dates with the fixed-$D$ bound or with (7). In (7) the two factors $\eta$ cancel $(\log\log H)^2$. Each outward octave costs $O_{D,a}(1/\log Y)$ or $O_{D,a,\alpha,\beta}(1/\log Y)$ respectively. The sum over the $O(\log H)$ octaves is bounded.

The cylinder limits (5), (6) and the uniform second moment imply weak $L^2(Q_a)$ convergence of $Z_H$ to the respective constant, by density of finite linear combinations of cylinder indicators. Set $H_i=\exp(\gamma^i)$. In part 1 the averages $k^{-1}\sum_{i=1}^k Z_{H_i}$ have the same weak limit. In part 3 use $\sum_{i\le k} i Z_{H_i}/\sum_{i\le k}i$ instead. The limsup of either average is at least its constant almost surely. Indeed a strict deficit on a positive-probability event contradicts the weak event-tested limit by first truncating the averages at a fixed height (uniform $L^2$ makes the $L^1$ truncation error uniformly small) and applying reverse Fatou.

In part 1 the number of selected states through height $H_{k+1}$ is at least $c_0\sum_{i\le k}Z_{H_i}$. In part 3 it is at least $c_0(\log\gamma)\sum_{i\le k}iZ_{H_i}$, since $\log\log n\ge i\log\gamma$ on $I_{H_i}$. Divide by $\log\log H_{k+1}$ or its square, respectively. The factor $1/2$ in (3) is $\lim k^{-2}\sum_{i\le k}i$. The last odd ray depth of a visit at height at most $H$ is asymptotic to $\log H/\log(4/3)$ almost surely by the [ordinary inverse-shell law, PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md). Taking these depths proves (1) and (3). Bounded equivalence of the two fixed-root path laws transfers the assertions to the canonical law; the periodic-root exit follows exactly as in the companion proof.

Intersect (1) over countably many fixed $D,l,r$. On this *single* full-probability event choose any visited $v$, then apply (1) at $D=v$. There are infinitely many later visits to $vq$ with a fresh prime $q$ in the specified class. The native odd maps on the intervening actual segment send $vq$ to $v$. Repeat at the new vertex, remaining on the same path and in the same probability-one event. This proves (2) even for path-dependent choices of the congruence data at each finite stage. Every positive component contains a nonperiodic unit (including a cyclic component, by taking an off-cycle unit parent). Thus the existence of such a chain holds in every component. Intersect (3) also over fixed $D,b,c$ (fix any one pair of band exponents). For each already visited $v$ apply it with $D=v$ and the desired two quotient targets. Repetition proves the marked two-prime version of (2) on the same path. The argument supplies no upper bound for the first eligible quotient from a moving $v$, and (2) by itself makes no assertion about the component of that quotient.
