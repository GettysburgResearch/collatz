# Adjacent ordinary launches and the lowest bit

**PROPOSED, SOURCE-QUALIFIED.** This derives an ordinary integer version of the rare-pair argument of [PR 250, Window][W]. It is a criterion for full convergence. The bound deciding that criterion for the target 1 is **OPEN**.

## 1. Statement

Use the shortcut $T(2u)=u,\ T(2u+1)=3u+2$. Let $X$ be uniform among the $2^n$ integers $[2^n,2^{n+1})$. Use the same integer deadline $d_n$ for all starts in a comparison. One may take $d_n=5n$, or more generally
$$
            (d_n-n/\mu)/\sqrt n\longrightarrow+\infty,
       \qquad \gamma=\log_2 3,\qquad \mu=1-\gamma/2.
$$
Include date zero. For a fixed positive target $b$ put $f(x)=1_{\tau_b(x)<\infty}$ and $g_n(x)=1_{\tau_b(x)\le d_n}$, where $\tau_b$ is the first visit date. Write
$$
 D_n(b)=\Pr[g_n(X)\ne g_n(X+1)],\qquad
 M_n=\Pr[\{T^i X:0\le i\le d_n\}\cap
          \{T^j(X+1):0\le j\le d_n\}=\varnothing].
$$
The meeting clocks are free. The neighbor of the largest input is included without wrapping.

Under the inputs below $M_n,D_n(b)=O(1/\sqrt n)$. Let $p_b$ denote the natural mean of $f$. If $0<p_b<1$, then $\liminf\sqrt n D_n(b)>0$. If $p_b\in\{0,1\}$ then $\sqrt n D_n(b)\to0$. In particular the following are equivalent.

1. Every positive integer reaches 1.
2. $\liminf\sqrt n D_n(1)=0$.
3. $\liminf\sqrt n M_n=0$.
4. For **one fixed** free bit $a\ge0$, $\sqrt n\Pr[g_n(X)\ne g_n(X\mathbin{\mathrm{xor}}2^a)]\to0$ for target 1.

In 2 and 3 one can equivalently require a full limit of zero. In 4 one can equivalently require this for **every fixed** bit. The proof of 4 uses a full limit. For target 5 the adjacent liminf is positive and no fixed bit has a vanishing scaled limit, even if Collatz holds.

These are finite experiments at each n. Unlike [PR 248, Single][S], the fixed-bit test has no averaging over digit positions and needs a rate. Unlike [Window][W], there are no rational launches, extra rows in the test or post-landing clocks. A useful part of the argument is that replacing the two eventual labels by their deadline versions changes their **disagreement indicator** with probability $o(1/\sqrt n)$, despite an input giving only $o(1)$ for one label.

### Dependencies

* From [PR 250, Ties §§1–4][T] use (1), moving-gap survival, and negligibility of three distinct classes. Sections 3–5 adapt the proof of [Window §§2–6][W] to changing alignment dates, negative as well as positive residuals, and ordinary launches. We need no two-address terminal law.
* From [PR 248, Renewal (1),(2)][R] use the late-hit estimate and natural means, and from [Angular (1)][A] use the low-rotation-frequency bound for the true label. These are proposed inputs with their own dependencies. [Single §1][S] records alternative sources.
* For the connection with an individual counterexample use [PR 237, Tao (2)][P] as in [PR 248, Binary §5][B]. It gives positive lower logarithmic density for the basin of each fixed target at least three coprime to three. The success component contains the basin of 5. Any failure gives a failing target of this form after stripping twos and taking one odd departure. The natural mean, when it exists, equals the logarithmic density by partial summation. Thus $0<p_1<1$ under failure. The visits to 5 and 85 are mutually exclusive, and this gives $0<p_5<1$.

These external PR inputs are pinned, without a claim of independent verification. Sections 2 and 6 use the angular input only for a positive lower bound. The upper transfer in §§3–5 only needs Ties and an unscaled late-hit bound.

## 2. A rotation forces nearest-neighbor differences

First work with the true label. Set $F_n(v)=f(\lfloor 2^{n+v}\rfloor)$, $0\le v<1$, with Lebesgue measure and $Rv=\{v+\gamma\}$. By partial summation the mean tends to $p_b$. Suppose $V=p_b(1-p_b)>0$. For a sufficiently large fixed $A$, [Angular (1)][A] puts at most $V/4$ total energy in the nonzero modes with $\|\ell\gamma\|\le1/(A\sqrt n)$ for large n. There is at least $V/2$ energy in the other nonzero modes. For $J=\lceil A\sqrt n\rceil$ on those modes,
$$
      \left|J^{-1}\sum_{j=1}^J e^{2\pi i j\ell\gamma}\right|
                     \le (2J\|\ell\gamma\|)^{-1}\le1/2 .
$$
By Parseval, the mean over j of the probability of disagreement of $F_n$ with $F_n\circ R^j$ is bounded below by $V/2$. By a union bound over successive rotations the single-rotation disagreement is $\gg_b n^{-1/2}$.

Let $z=2^{n+v}$ and $y=2^{n+Rv}=3z/2^a$, $a=1$ or 2. Choose $u\equiv1\bmod4$ among the four integers beginning at $\lfloor z\rfloor$. Then $T^a u=(3u+1)/2^a$ for either a. The true labels at these two points coincide for large n. The paths along consecutive integers from $\lfloor z\rfloor$ to $u$ and from $\lfloor y\rfloor$ to $T^a u$ have bounded length. Except on a set of measure $O(2^{-n})$ near the octave endpoints both paths lie inside the octave. Both $z$ and $y$ have density bounded by $C2^{-n}$ there. Thus the probability of one rotation disagreement is at most
$$
                C\Pr[f(X)\ne f(X+1)]+O(2^{-n}).
$$
This proves the true-label lower bound. For $b=1$ a disagreement of true labels rules out a meeting at any dates because $1,2$ lie on the same cycle. This gives the stated lower bound for $M_n$ under failure. A finite-probe version of the rotation argument is also possible using oriented disagreements, but the transfer below gives more.

## 3. Ordinary columns on a common binary tape

For the upper bounds use uniform $v$ on the circle. Its integer-start distribution has density ratio bounded above and below by absolute constants relative to uniform integers in the octave. Write
$$
 U=2^{n+v},\quad p_i=\lfloor v+\gamma i\rfloor,\quad
 X_i=\lfloor3^i U/2^{p_i}\rfloor,\quad i=0,\ldots,H,
                  \qquad H=O(\sqrt n).
$$
There are two rows $X_i+l$, $l=0,1$. The sequence of columns is stationary, by rotation. At common date $s\ge p_i$ we have run $s-p_i$ own steps and give the arm grade $i+Q_{s-p_i}$ where $Q$ counts its odd departures. Fusion means equality of **both** grade and actual state, and persists. Use $N=\lfloor n/2\rfloor$. No arm has yet visited any fixed target by N for large n, since each step at worst halves a number.

Here is a precise tape comparison up through N. Partition the circle according to the list of $p_i$, at most $H+2$ pieces. Conditional on the piece use a fair binary tape $\xi$ for the integer part of U and a uniform independent fractional part $\theta$. The total variation error for the joint data of piece, first N bits and fractional part, averaged over pieces, is $O((H+2)2^{N-n})$. Indeed for each fractional part and residue the density is a sum of $1/(u\log 2)$ over points $u$ spaced by $2^N$ in the corresponding interval, differing from $2^{-N}$ times its integral by $O(2^{-n})$ by monotonicity. Integrate and sum. All future use of this approximation is for prefix events or class counts bounded by a polynomial in n.

At date $p_i$ write $U=2^{p_i}\xi'+r+\theta$ using the exposed low digits $r$. The starting state has the form
$$
              3^i\xi'+\lfloor3^i(r+\theta)/2^{p_i}\rfloor+l.
$$
At common date s all started arms have charts $3^q\xi_s+c$ with one fresh tape and integer intercepts. Equal grades cancel the unknown part in any fusion test. Thus fusion through N is read exactly from the specified finite data even for the original integers. For each arm own parities are marginally independent fair bits from its activation, since the slope is odd. Relative to the common real reference $3^q U/2^s$ its residual starts at $l-\{3^i(r+\theta)/2^{p_i}\}$ and updates by $E\mapsto(3^e E+e)/2$ for parity e. The real reference for a tape can be interpreted at any sufficiently long truncation, since the residual is independent of higher digits. We have
$$
         \sup_{i,l,s\ge p_i}\mathbb E\sqrt{|E_{i,l}(s)|}\le C
$$
by contraction $(1+\sqrt3)/(2\sqrt2)<1$. At a common date the normalized displacement V of [Ties][T] for any two arms is at most the sum of the absolute residuals, by cancellation.

Rebasing at i replaces $v$ by $R^i v$ and subsequent activation dates by $p_{i+j}-p_i$. All subsequent grades decrease by i. Fusion tests are unchanged after shifting the common deadline to $N-p_i$. We use this **on the actual integers** and can discard extra dates to get an upper bound on nonfusion. In particular, by Ties (1), each adjacent row pair is unfused after N own dates with probability $O(1/\sqrt N)$. This already gives the unconditional order upper bounds on $D_n$ and $M_n$ using that input.

## 4. Two estimates on prefix fusion

In this and the next section constants are independent of block size. For an event $E_i$ defined intrinsically on the two starts in column i assume it implies nonfusion of that pair by N **own** dates. Use the same event rule at every i. In particular $E_i$ implies nonfusion at the earlier common date N.

**Two columns.** There is a summable sequence $a_j$ with
$$
               \limsup_n\sqrt N\Pr(E_0\cap E_j)\le a_j,\qquad j\ge1.       \tag{1}
$$
Here j is fixed in the n limit. We can bound by the two nonfusions at common date N and work on the tape. Put $k=p_j=\gamma j+O(1)$ and $L=\lfloor j^{3/2}\rfloor$, taking j large enough for $L>2k$. Condition on the piece for these two columns.

* Survival through the first k **own** steps in each column costs $O(1/k)$ jointly. Column zero uses the first k digits. Given these digits and $\theta$, column j uses a fresh tape multiplied by $3^j$ and translated, with its second row one larger. It has the same two-row survival probability $O(1/\sqrt k)$ by Ties. Both tests are determined at common date $2k$.
* At $2k$ the grade gap in column zero is $O(\sqrt j\log j)$ except on a set of probability $O_A(j^{-A})$ for every fixed A, by marginal binomial tails. The residuals are at most $j^{100}$ in absolute value with exception $O(j^{-50})$. Given this prefix, on the good event apply the uniform fusion bound of Ties to column zero for $L-2k$ further dates. This gives another factor $O(j^{-1/4}\log j)$. Joint survival to L therefore costs $O(j^{-5/4}\log j)$.
* At L all column-zero grades are strictly lower than all column-j grades except with probability $O(\exp(-c\sqrt j))$. Indeed their centers differ by $j-k/2=\mu j+O(1)$. Residuals again exceed $j^{100}$ with probability $O(j^{-50})$. Exceptional prefixes at L contribute $O(j^{-40}/\sqrt N)$ to joint survival to N, by restarting a single pair there with deterministic grade gaps and logarithms of residual bounds $O(L+j)$.

For fixed j the four charts at common k range over a finite set even as $\theta$ varies. By Ties §4 the probability of three or more distinct classes at $\lfloor N/2\rfloor$ is $o_j(1/\sqrt N)$. With only two classes and both pairs surviving to N, both columns occupy both classes. Pick a column-zero arm in the higher class at $\lfloor N/2\rfloor$ and a column-j arm in the lower, breaking equal-grade ties arbitrarily. On the good L prefixes those two grades have tied by $\lfloor N/2\rfloor$ because their difference moves by at most one. The two arms have not fused by N. Take a union bound over all four cross pairs. For each, conditional only on the prefix at L, the cost of such a tie followed by nonfusion is at most
$$
                 C(1+\sqrt{\log(2+V_L)})/\sqrt N
                          \ll \sqrt{\log j}/\sqrt N .
$$
Indeed restart at the first tie using Ties (1), then use its square-root moment there and Jensen's inequality. Multiplication by the joint survival cost to L proves (1) with $a_j=Cj^{-5/4}(1+\log j)^{3/2}$, increasing C at small j.

**One block.** Include both rows in every column 0 through r. Write $C_r$ for their number of distinct classes at N, $\kappa=2/\sqrt\pi$. Then
$$
             \limsup_n\sqrt N\,\mathbb E(C_r-1)
                               \le\kappa\mu r+o(r)\quad(r\to\infty).       \tag{2}
$$
First run to common $s=p_r+m$, $m=\lfloor r^{2/3}\rfloor$. On each piece the grade centers are $s/2+\mu i+O(1)$. Their expected range, including fluctuations, is bounded by $\mu r+O(\sqrt{r\log(2r)})$ by a union bound on binomial tails and integration. The expected class count at s is $O(1+r/\sqrt m)$. To see this use the spanning tree formed by each pair of rows and consecutive row-zero columns. Each link is active for at least m dates after the later endpoint starts. At that activation date the initial grade gap and residuals are bounded absolutely since adjacent activation dates differ by at most two. Use Ties (1) on each link.

Order the remaining classes by grade at s. The number at N minus one is bounded by the number of consecutive links in this list that have not fused by N. For fixed r there are finitely many charts, so use the sharp limsup in Ties (1) conditionally at s. In the $\sqrt N$ normalization the leading terms sum to $\kappa$ times the grade range. For residuals of absolute value at most $r^{100}$ the expected sum of the error terms is $O((1+r/\sqrt m)\sqrt{\log r})=o(r)$. On the complement the deterministic error per link is $O(\sqrt{r+m})$ and its contribution is negligible by a union bound and the residual moments. This proves (2). The same bound applies uniformly to expectations on shifted blocks through H, by rebasing and reducing the horizon to $N-\lceil\gamma H\rceil-1\sim N$ first.

## 5. Transferring a rare single-arm event to a rare pair

Use one of the following exceptional conditions on a start, with the hypothesis that it has probability $o(1)$ on ordinary uniform octaves. For the first condition assume this also at deadlines $d_n-O(\sqrt n)$, as follows from [Renewal (1)][R].

* A first hit occurs strictly after the deadline and is finite.
* The true label differs from a specified constant.

Let $E_i$ mean nonfusion by N own steps **and** an exceptional condition on at least one row of column i. We prove
$$
                     \Pr(E_0)=o(N^{-1/2}).                               \tag{3}
$$
Use fixed $c>0$, fixed r and $h=\lfloor c\sqrt N/r\rfloor$, $H=hr$. For the h consecutive blocks of length r, count classes including their right endpoints at common date N. Let F be the sum of those counts minus one per block. Let I indicate nonfusion of the row-zero extremes $0,H$ at N. Shared endpoints give $F\ge I$. From (2),
$$
     \limsup_n\mathbb E F\le c(\kappa\mu+o_r(1)).
$$
At common date $p_H$ the extremes have absolute grade gap $|H-\operatorname{Bin}(p_H,1/2)|$ in the tape model conditional on the piece. Its ratio to $\sqrt N$ tends in probability to $\mu c$. Ties §1 for moving gaps with $N-p_H\sim N$ gives
$$
                       \liminf_n\mathbb E I\ge\operatorname{erf}(\mu c)
$$
by retaining only the event of no grade tie.

Let $Z_b$ count the events $E_i$ in block b, omitting that block's right endpoint. If $F=I=0$ there are none. If $F=I=1$ only one block can have any. Moreover both of its classes are represented by the two extremes, by following the shared endpoints. An exceptional arm then agrees at N with an exceptional extreme, allowing the shorter deadline $d_n-p_H$ for the latter. Indeed no target has been visited through N. If the arm has a finite hit beyond its own $d_n$, its common hitting date is greater than $d_n+p_i$, and the corresponding extreme hits after its own $d_n-p_H$. The true-label condition transfers exactly. The probability of either extreme being exceptional with this allowance is $o(1)$ by stationarity and bounded density ratio. When $F>I$ the number of occupied blocks is at most $F\le 2(F-I)$. Hence
$$
      \limsup_n\sum_b\Pr(Z_b>0)
                   \le 2[c(\kappa\mu+o_r(1))-\operatorname{erf}(\mu c)].
$$
By stationarity and (1), for each fixed r the scaled second moment of any one block has $\limsup_n\sqrt N\,\mathbb E Z_b^2\le Cr$. Consequently $\limsup_n\sum_b\mathbb E Z_b^2\le Cc$. Cauchy–Schwarz gives
$$
   (H\Pr(E_0))^2=\left(\sum_b \mathbb E Z_b\right)^2
                 \le \left(\sum_b\mathbb E Z_b^2\right)
                        \left(\sum_b\Pr(Z_b>0)\right).
$$
First take n to infinity, then r to infinity and finally c down to zero. Since $\operatorname{erf}(\mu c)=\kappa\mu c+O(c^3)$, division by $c^2$ gives (3). This use of the sharp constant is why a coarse nonfusion bound alone would leave a gap.

If the two rows in column zero fused by N, their two true labels coincide and so do their two deadline labels. Otherwise a change in disagreement requires an eventual hit after deadline on at least one arm. Apply (3) and return to ordinary uniform integers using the bounded density ratio. This proves the disagreement transfer. If $p_b=0$ or 1, use the second condition to bound true disagreements, since the exceptional fraction tends to zero by natural density. If all integers reach 1, a pair failing to meet by the deadline cannot have fused by N and has at least one late finite hit to 1. Thus (3) also proves the required upper bound for $M_n$ under convergence.

## 6. Fixed bits and the remaining problem

Write $A_n$ for the true adjacent disagreement and $B_n$ for the true low-bit toggle probability. For n large enough $f(2u)=f(u)$ throughout the required intervals. Split adjacent comparisons according to the parity of the lower endpoint. At an odd endpoint $2u+1$ take the path through $2u$. This gives
$$
                A_n\le B_n+\tfrac12 A_{n-1}.                              \tag{4}
$$
If $\sqrt n B_n\to0$ then $\sqrt n A_n\to0$ by iteration, or by taking limsup using the already bounded $\sqrt n A_n$. The finite-deadline and true versions of $B_n$ differ by $o(1/\sqrt n)$ by restricting the adjacent comparison to even lower endpoints at cost two.

For bit a fixed, restrict the finite comparison to $X=2^a u$ at probability $2^{-a}$. The reduced pair is exactly the low-bit pair at scale $n-a$ and deadline $d_n-a$ for all large n. This sequence of deadlines still has the required margin, and no early hit is possible in the stripped prefix. Thus vanishing at any fixed bit implies vanishing for true low bits. Conversely each bit-a comparison uses at most $2^a$ consecutive edges, with bounded multiplicity for fixed a. The finite adjacent upper bound in the zero-variance case therefore suffices. This completes the equivalences.

There is even a bounded-gap conclusion in the positive-variance case. If $\liminf\sqrt n A_n>l>0$ and $\limsup\sqrt n A_n<U$, choose K with $2^{-K}U<l/2$. Iterating (4) over K octaves forces some scaled low-bit probability in each sufficiently late K-octave window to exceed a fixed positive constant. The deadline transfer and the divisibility restriction give the corresponding assertion at each fixed bit. This does not give a positive liminf for every individual bit.

**Open.** A proof of $D_n(1)=o(n^{-1/2})$ even along a subsequence would suffice. The aligned-prefix bound alone has exactly the critical order. A proposed cancellation using only invariance above a finite cutoff should also be tested on target 5, where it must fail at that order under the same inputs. A direct proof of the free-clock meeting bound would bypass the need to distinguish fixed targets in the upper-bound argument.

[T]: https://github.com/GettysburgResearch/collatz/blob/1a502e7693f7783b56fdfd5b3653688060bfedb8/research/tate-20261220/adjacent/TIES.md
[W]: https://github.com/GettysburgResearch/collatz/blob/1a502e7693f7783b56fdfd5b3653688060bfedb8/research/tate-20261220/adjacent/WINDOW.md
[A]: https://github.com/GettysburgResearch/collatz/blob/b6340f3ad37a8c43cca75526ef0cd37284bd189e/research/complexity-20261220/flip_audit/ANGULAR.md
[R]: https://github.com/GettysburgResearch/collatz/blob/b6340f3ad37a8c43cca75526ef0cd37284bd189e/research/complexity-20261220/flip_audit/RENEWAL.md
[S]: https://github.com/GettysburgResearch/collatz/blob/b6340f3ad37a8c43cca75526ef0cd37284bd189e/research/complexity-20261220/flip_audit/SINGLE.md
[B]: https://github.com/GettysburgResearch/collatz/blob/b6340f3ad37a8c43cca75526ef0cd37284bd189e/research/complexity-20261220/landing/BINARY.md
[P]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md

## Update and replay

[Local law](LOCAL_LAW.md) subsequently gives the full proposed leading constant, including at an individual fixed bit, with a stronger angular input. The proof here retains its weaker hypotheses. Run **python3 -B octave.py** for 65,408 adjacent tests through octave 14 and 6,146 exact window checks including the common clock, tape truncation and occupied-block inequality. These are finite checks, with no claim that these short deadlines already exhibit the asymptotic regime.
