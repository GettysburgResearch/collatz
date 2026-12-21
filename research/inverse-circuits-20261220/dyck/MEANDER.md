# A barrier at distance one

**PROPOSED, SOURCE-QUALIFIED.** We use [Grid](GRID.md), including its arithmetic input [PR 248, Erase §1][erase]. Use either map, score and cutoff there. Here is the barrier estimate needed when the initial height is much smaller than the diffusive scale.

Put $p_v(d)=2^{-v}\binom v{(v+d)/2}$ on the appropriate parity and range, zero otherwise. Let $h,k$ be positive integers, $1\le h\le C\sqrt t$. Write $D_i=h-b_i$, where $b_i=2Q_i-i$. The initial distance is h. All asymptotics below are uniform at fixed C.

1. On a uniform ordinary interval satisfying Grid (2), the probability of first reaching $b_i=h$ at date t, for $t\equiv h\bmod2$, is
$$
                (1+o(1))\,\frac ht\,p_t(h).                     \tag{1}
$$
2. For the incoming measures of Grid §3 let $L^y_t(h,k)$ be the mass with $D_i>0$ throughout $0\le i\le t$ and $D_t=k$, so $j=(t+h-k)/2$. Uniformly in $y>L$ and $\epsilon\sqrt t\le k\le C'\sqrt t$ of the correct parity,
$$
   L^y_t(h,k)= yH(y)[p_t(k-h)-p_t(k+h)]+o(h/t).                  \tag{2}
$$
For all $k\ge 1$ and every fixed B we have the upper estimate
$$
             L^y_t(h,k)\ll_{C,B}\frac ht(1+k/\sqrt t)^{-B}.       \tag{3}
$$
3. On a full octave, put $K=\lceil t^{.08}\rceil$ as in Grid. With the condition $J\ge t$ of Grid §2, the probability of a first hit at t is
$$
                        \ll_C h K^2 t^{-3/2}.                   \tag{4}
$$

Using a deterministic grid from the first step and allowing a barrier error larger than h could entirely lose the answer. We stop the initial word where the distance is large relative to the standard deviation in the following unobserved gap.

## 1. Elementary walk estimates

For a fair walk started at distance a, its probability of staying positive for v steps and ending at distance b is
$$
              P_v(a,b)=p_v(b-a)-p_v(b+a)\quad(a,b\ge1)            \tag{5}
$$
by reflection. For $v\asymp t$ and $a\le C_1\sqrt t$,
$$
          P_v(a,b)\ll_{B,C_1} ab\,t^{-3/2}(1+b/\sqrt t)^{-B}.
                                                                    \tag{6}
$$
Indeed telescope the binomial differences at spacing two from $|b-a|$ to $b+a$. The adjacent difference at a nonnegative index d is $2(d+1)p_v(d)/(v+d+2)$ on its parity. Apply the Gaussian binomial upper bound and use $\min(a,b)(a+b)\le2ab$. When $a,b\le C_2\sqrt t$ and $v=t+o(t)$, on the matching parity,
$$
 P_v(a,b)=(1+o(1))\frac{4ab}{\sqrt{2\pi}\,t^{3/2}}
       F(a/\sqrt t,b/\sqrt t),\qquad
 F(u,z)=e^{-(u^2+z^2)/2}\frac{\sinh(uz)}{uz}.                    \tag{7}
$$
Use the continuous value at zero. To see the **relative** assertion even for small a or b, in the telescoping sum replace $p_v(d)$ by $\sqrt{2/(\pi v)}e^{-d^2/(2v)}(1+o(1))$ by Stirling. The adjacent difference is then uniformly within a factor $1+o(1)$ of the corresponding Gaussian difference since $1-e^{-2(d+1)/v}\sim 2(d+1)/v$. Sum the positive terms and use continuity and positivity of F. Also $\Pr_a(\text{first zero at }v)=a p_v(a)/v$ by the same reflection argument.

## 2. An initial stopping rule

All calculations in this section are under the **fair** law. Write $\rho$ for the first zero of D and fix a large number R. Inspect dates starting at $\lceil t^{.01}\rceil$ and successively doubling while they are at most $t^{.03}$. Stop at the first such date s with $D_s\ge R\sqrt{s}$, or the last date if none. We keep only paths with $\rho>s$. The stopped martingale gives
$$
                       \mathbb E[D_s;\rho>s]=h.                  \tag{8}
$$
For fixed R, the paths on which the threshold was never attained and $\rho>s$ satisfy
$$
         \mathbb E[D_s+\sqrt{s};\ \text{these paths}]=o_R(h).     \tag{9}
$$
In fact at a dyadic inspection date u and distance $1\le a<R\sqrt u$, a fraction bounded below by a positive constant depending on R of the **distance-weighted mass** reaches the threshold at $2u$, surviving the intervening steps. Sum $bP_u(a,b)$ over $R\sqrt{2u}\le b\le (R+1)\sqrt{2u}$ using (7) with scale u. The result is at least $c_R a$ uniformly. Thus after the growing number of inspections the surviving distance-weighted mass on never attaining the threshold is $o_R(h)$. To include $\sqrt{s}$, on $D_s\ge\delta\sqrt{s}$ use this last result. On the rest use (6) at the deterministic final inspection date to get $O_R(\delta^2 h)$, by symmetry in (5), applying (6) with the small final distance as its first argument. Let $\delta$ tend to zero.

After s write $U=129s$ and $a=D_U$. Do not test survival in this intervening gap yet. The mean distance at U, with only $\rho>s$ imposed, equals h. Taking its positive part changes this by at most
$$
                       (O(e^{-c_1R^2})+o_R(1))h.                 \tag{10}
$$
We will need the stronger bound
$$
   \mathbb E[|D_U|+\sqrt U;\ s<\rho\le U]
                  \le (O(e^{-c_1R^2})+o_R(1))h .                 \tag{11}
$$
On a threshold hit at s use the fair maximal inequality on $128s$ steps, with cost at most $2e^{-D_s^2/(256s)}$, and Cauchy–Schwarz on $D_U$. Sum using (8). On the remaining paths use (9) and the standard deviation in the gap. This proves both estimates. We will also use $\mathbb E[\sqrt{s};\rho>s]\le h/R+o_R(h)$, by the same split. Every displayed $o_R$ first takes $t\to\infty$ at fixed R.

## 3. What the grid can test

Use Grid §1 with this s, leaving the gap up to U. At each inspected endpoint from U through $t-K$ require $D_i>0$. This is necessary if the path survives. The stronger condition $D_i>2g$ at all those endpoints is sufficient for survival between them because increments have magnitude one. Under the fair replacement, the former event is contained in staying above $-2g$ on the entire segment and the latter contains staying above $2g$ there. Thus both comparisons reduce to killed kernels with endpoint distances shifted together by at most $2g$. The lower comparison still requires subtracting violations during $(s,U]$, treated in §5. The prefix test $\rho>s$ is exact.

In all applications the endpoint distance a at U is within $O(t^{.03})$ of h deterministically. Moreover $g=o(\sqrt{s})$. By (8)–(10) the expected positive distance used as the first argument of (5), on the retained prefix histories, differs from h by at most $(O(e^{-c_1R^2})+o_R(1))h$ even with either grid shift. Here $(a-2g)_+$ accounts for deleting small a on the lower side. On the upper side we may use $a>0$ before shifting. All errors from Grid are rapid in t and negligible for the claimed probabilities.

For incoming paths, condition on the last K-step grade q under the replacement. The distance at the end of the fair part must be $b=k+2q-K$, within K of k. For $k\asymp\sqrt t$ the final stretch cannot touch zero, and (7) applies with $v=t-K-U$. Both arguments of F are within $o(1)$ after scaling of $h/\sqrt t,k/\sqrt t$. Thus the comparison gives (5) at length t, up to additive $(O(e^{-c_1R^2})+o_R(1))h/t$, multiplied by the sum of the remaining row masses, $yH(y)+O_A(K^{-A})$. We used that the parity in (5) is automatic for a feasible total. At arbitrary k the upper bound (6) and (4) of Grid give (3), since one can discard all survival tests on the unobserved last K steps. This also works when k is comparable to or below K, using $b\le k+K$. The rapid error is absorbed since possible k are $O(t)$.

For (4), a first hit at t implies $1\le D_{t-K}\le K$. Sum (6) with the upper shift over these distances using Grid §2. The bound is $O(hK^2 t^{-3/2})$ as asserted.

## 4. Landing at the very last step on a long interval

For (1) use the fair final K letters of Grid §2. For positive distance b at $t-K$ they give the factor $b p_K(b)/K$. Apply (7) to the preceding segment, with b shifted by at most $2g$, using only $1\le b\le K$ and the correct parity. When the lower shift makes the distance nonpositive use zero. The resulting sum of final factors times shifted distance is
$$
     \sum_{b>0}(b+O(g))\frac bK p_K(b)=\tfrac12+O(g/\sqrt K).
$$
Indeed the positive half of the second moment equals $K/2$. The arguments of F tend uniformly to the pair $(h/\sqrt t,0)$ in the sense of vanishing distance. Consequently the main term is
$$
               \frac{2h}{\sqrt{2\pi}\,t^{3/2}}e^{-h^2/(2t)},
$$
with relative error $O(e^{-c_1R^2})+o_R(1)$. This equals $(1+o(1))h p_t(h)/t$ on the matching parity.

## 5. Subtracting the hidden hit in the gap

On the lower side it remains possible that a true path hit zero in $(s,U]$ and returned before the tested grid. To bound this event, read the exact initial **U** letters, including that violation and the original stopping rule, in a separate application of Grid. Leave a new gap through $129U$ and ignore any restrictions within it. Here $U\le129t^{.03}$, so Grid still applies. To upper-bound the intersection we retain the fact that the original lower grid conditions imply actual survival from U through $t-K$. Thus we may test positivity on the new grid after $129U$. The same estimates (6) and §4 bound the contribution per initial word by a constant times
$$
           (|D_U|+\sqrt U+2g)\times
           \begin{cases}
                    1/t &\text{in (2)},\\
                    t^{-3/2} &\text{in (1)}
           \end{cases}
$$
times its fair word probability, plus the summed rapid error. Indeed the expected positive distance after the second gap is at most $|D_U|+\sqrt{128U}$. Use (11) to sum. This is the reason for permitting the initial stopping rule in Grid. It would be invalid to presume that the first unobserved gap has independent letters after conditioning on the endpoint. Let $t\to\infty$ and then $R\to\infty$ to finish (1)–(4).

[erase]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/ERASE.md
