# The Maxwell law at a prescribed ordinary trit address

**PROPOSED.** We combine [Threshold](THRESHOLD.md), [PR 246, Diagonal][diag] and the clock tightness of [PR 248, Renewal §3.1][renew]. Unlike the ambient theorem [Collisions](COLLISIONS.md), this result concerns a slice of Haar measure zero. We average over the word length. There is no uniformity in the address.

## 1. A row of exact experiments

Fix any positive integer $b$. At time $m$ and real gap $t>0$, let
$$
  x_k=1+\lfloor 2^m t/3^k\rfloor,\qquad
  K_m^b(t)=\#\{0\le k\le m:\tau_b(x_k)=m,\ Q_m(x_k)=k\}.
$$
Here $\tau_b$ is first shortcut visit to $b$. This counts explanations on the exact trit slice $z_3=b$ of the output from the uniform box in Collisions, at real coordinate $b-t$, restricted to first visits. Indeed an inverse integer launch on that trit address is forced by the congruence. The inverse real coordinate must lie in $(0,1]$, so this launch equals $x_k$. Conversely every successful $x_k$ gives such a word. In particular $K_m^b$ vanishes outside $[0,b]$. For nonperiodic $b$ the first-visit restriction is automatic.

Let $g\ge0$ be continuous on $[0,b]$. Write $p_g$ for the ordinary mean over positive $X$ of $1_{\tau_b<\infty}g(a(X))$, with $a(X)=3^{Q_m(X)}2^{-m}X$ at the first visit. For every bounded continuous $\psi$ on $[0,\infty)$,
$$
 \boxed{\displaystyle
 \lim_{M\to\infty}{1\over M}\sum_{m=1}^M
       \int_0^b g(t)K_m^b(t)
                  \psi\left(\frac{K_m^b(t)}{\sqrt m}\right)\,dt
    =\nu p_{a g(a)}
           \int_0^\infty\psi(z)\frac{4z^2 e^{-z^2}}{\sqrt\pi}\,dz .} \tag{1}
$$
Here $\nu=\log(2/\sqrt3)$ and the subscript denotes the test $a\mapsto a g(a)$. In particular for nonperiodic $b$ the first factor is $\int g(b-B)\,d\mathcal F^b(B)$ by Diagonal (7). Formula (1) controls the typical local multiplicity independently of the gap and of the chosen target under the indicated sampling. It is a weak limit, with no uniform integrability of arbitrary unbounded tests asserted.

The **harmonic** test $g(t)=1/t$ is allowed if the rows with $x_k=1$ are removed. Indeed for $x\ge2$ the gap $t$ is at least $a(x)/2$, bounded away from zero by the simple-path estimate in Diagonal (6). It suffices to extend the test continuously below that range. This removal affects at most one date and can equally be done for bounded tests. In particular $b=4$ gives total mass $\nu p$, where $p$ is the natural density reaching 1. As a consequence
$$
 \lim_{M\to\infty}{1\over M}
 \sum_{m=1}^M\sqrt m\int_{\{K_m^4>0\}}
            \frac{\psi(K_m^4(t)/\sqrt m)}{t}\,dt
     =\nu p\int_0^\infty\psi(z)\frac{4z e^{-z^2}}{\sqrt\pi}\,dz      \tag{2}
$$
for continuous $\psi$ supported in any compact subinterval of $(0,\infty)$. This counts **distinct gaps** at a prescribed multiplicity, without weighting by the number of witnesses. An error at multiplicities $o(\sqrt m)$ could affect extension of (2) to $\psi=1$.

## 2. A random witness and its rank

Mark one of the $K_m^b(t)$ explanations and give each marked pair measure $g(t)\,dt/M$ for $1\le m\le M$. In other coordinates choose a start $X$ with first visit $m$, put $q=Q_m(X)$, $A=3^q2^{-m}$ and take $t=A(X-v)$ with $v$ uniform in $(0,1]$. The measure becomes
$$
            \frac1M A\,g(A(X-v))\,dv .
$$
The coefficient is at most $b\|g\|_\infty/(MX)$. As $X\to\infty$ it can be replaced by $a(X)g(a(X))/(MX)$ at uniform cost $o(1)/(MX)$. All contributing $X$ satisfy $X\le b2^M$.

Write $\rho=\nu/\log 2$ and use octaves $2^n\le X<2^{n+1}$. In this measure we can replace the time cutoff $m\le M$ by $n\le\rho M$ up to $o(1)$ total variation. Indeed by [Renewal §3.1][renew] the fraction of the octave with a hit and
$$
           |m-n/\rho|+|q-n/(2\rho)|>C\sqrt n
$$
is arbitrarily small for large enough fixed $C$ and all large $n$. Use the weight bound on each octave and discard the $O_C(\sqrt M+1)$ boundary octaves. The same argument gives tightness of $(q-m/2)/\sqrt m$ on the marked sample. By ordinary density and partial summation the total mass tends to $\rho\log 2\,p_{a g(a)}$. If zero we are done, so normalize to a probability.

Count the other successful grades strictly **below** the marked grade $q$. Write $R$ for this rank starting from zero. The test for $q-d$ with $1\le d\le q$ is exactly the match of Threshold with first visit required, since
$$
       x_{q-d}=1+\lfloor3^d(X-v)\rfloor=3^d X-\lfloor3^d v\rfloor
$$
except on a null set of $v$. The tests for $d>q$ automatically fail in the grade formulation. Hence
$$
                     R/\sqrt m\Longrightarrow |N(0,1/2)|.         \tag{3}
$$
Here is the limiting argument. Restrict the rank to $1\le d\le B\sqrt{n/\rho}$ at a fixed $B$. In each octave apply Threshold (2) with $w(u)=1/u$ and the continuous weight $a g(a)$. All joint moments of the restricted rank divided by $\sqrt{n/\rho}$ tend to the corresponding moments of $\min(B,|N(0,1/2)|)$: for moment $j$ the Riemann sum integrates $H(\max_i z_i)$ on $[0,B]^j$. Convergence along every sequence of the scaled indices gives uniformity on the compact cube by subsequences. Sum over octaves and use bounded moment determinacy. Replacing $\sqrt{n/\rho}$ by $\sqrt m$ in both cutoff and denominator costs $o_{\Pr}(1)$ by clock tightness and at most one witness per grade.

We explain why sufficiently distant witnesses are negligible for this distributional limit. Conditional on $(m,t)$ the mark is **uniform** among the successful grades. Call witnesses central if $|q-m/2|\le C\sqrt m$. The unconditional probability of a noncentral mark can be made arbitrarily small by increasing $C$. For $D>C$ the expected number of witnesses outside $D\sqrt m$ of the center divided by $\sqrt m$, on the event that the mark is central, is at most
$$
           (2C+1)\Pr(|q-m/2|>D\sqrt m).
$$
This follows by conditioning on $(m,t)$ and bounding the number of central marks by $(2C+1)\sqrt m$. All witnesses within $D\sqrt m$ of the center and below a central mark are counted with cutoff $(D+C)\sqrt m$. Take $C$ first then $D$ and use Markov's inequality. This proves (3).

## 3. From rank to total size

Conditional on the row and gap, $R$ is discrete uniform from $0$ to $K-1$ with $K=K_m^b(t)$. Add an independent uniform $[0,1]$ variable to $R$ and divide by $\sqrt m$. This changes (3) negligibly and gives the law of $U K/\sqrt m$ for $U$ independent uniform $[0,1]$. Tightness of (3) implies tightness of $K/\sqrt m$ by taking $U>1/2$. Every subsequential limit $Z$ therefore satisfies $UZ\sim |N(0,1/2)|$. There is no atom at zero. The density of $UZ$ on the positive axis is the decreasing function $\int_{(x,\infty)}z^{-1}\,dP_Z(z)$ up to endpoint versions. It must equal $2e^{-x^2}/\sqrt\pi$ by right continuity. Taking its negative distributional derivative and multiplying by $x$ gives exactly the density in (1). This also proves (2).

A potential trap is now explicit. The normalized shape in (1) is the same for 4 and, for example, for an unrelated fixed first target. By itself it imposes no universal value on the coefficient $\nu p$. The test of [PR 248, Bridge][bridge] asks for that coefficient.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[bridge]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/BRIDGE.md
