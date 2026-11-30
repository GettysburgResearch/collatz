# Transporting the product to the square of a much smaller actual factor state

Take the consecutive-prime product tables of [the preceding theorem](CONSECUTIVE_PRIME_PRODUCT_TARGETS.md). Fix any $0<\gamma<1/4$, set $\beta=\gamma/10$, and write $L=\log P$, $\nu=\log 2-(\log 3)/2$. There is a fixed small absolute $0<\eta<10^{-3}$. For every fixed ternary-unit target $y$, both abundance statements of that theorem hold with the following additional properties. The constants may depend on $\gamma$ (and on fixed $m,S$ in the bounded-gap or factor-prefix version).

There is a common deterministic raw date $i+b_f$ at which **all the actual prime factors** in a selected pair or string have the same integer state $u$ and odd grade $j_f$. Uniformly on the supplied rows,
$$
 i=(1-\gamma)L/\nu+O(1),\qquad b_f=(\eta/\log2)\gamma L+O(\sqrt L),\qquad
 \log u=\gamma(1-\eta\nu/\log2)L+O(\sqrt L).                         \tag{1}
$$
The genuine square $u^2$ joins **all** the original products $p_ap_c$ at their common product endpoint and then visits $y$. It uses $2(i+b_f)$ fewer raw steps and $2j_f$ fewer odd departures. The counted factor merger at the earlier date in the preceding theorem can be retained as well. Formula (1) places the actual cut arbitrarily far down the native factor's logarithmic descent by choosing a small fixed $\gamma$. It does not assert an unconditioned probability for a fixed individual factor.

In fact for each fixed set of parameters there are $c,\xi>0$ and $P_0$ such that the counts are $\ge cP/(yL)$ in the consecutive logarithmic-gap case and $\ge cP/(yL^{k(m)})$ for bounded-diameter strings, simultaneously for every $P\ge P_0$ and $3\nmid y\le P^\xi$. A certified visit from each original product $x$ to $y$ has raw clock $\log(x/y)/\nu+O(\sqrt L)$ and odd grade equal to half that raw clock up to $O(\sqrt L)$. The moving-target floor used for this upgrade is due to parallel PR225, which already proves the corresponding uniform square and linear prime predecessor bounds. [PR225 moving target and clock theorem, pin effd0e1a71c3d34f39ef8698316e0d3778ad483b](https://github.com/GettysburgResearch/collatz/blob/effd0e1a71c3d34f39ef8698316e0d3778ad483b/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md)

PR224 already gives a native product descent which keeps a subpower prime $p$ fixed, advances a much larger cofactor to a power-smaller true iterate, and joins $pq$ to $pT^s(q)$ at a common product endpoint before the original binary budget is exhausted. It also identifies why iteration is not justified by reusing the same fresh digits. Here both balanced factors advance well beyond that initial binary budget, the final factor is an actual common integer, its square has both accumulated credits, and the transport is retained even on the specified rare product target by counting inside each parameter fibre. [PR224, native product descent and its iteration boundary](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/PRODUCT_ORBIT_DESCENT.md)

## First calibrate the factor inside every linear parameter cell

Put $i=\lfloor(1-\gamma)L/\nu\rfloor$, $k_1=\lfloor i/2-R_1\sqrt L\rfloor$, $\alpha_1=3^{k_1}2^{-i}$, $U=\alpha_1 P$. Thus $\log U=\gamma L+O_{R_1}(\sqrt L)$. Use entire intervals
$$
                             J_w=\{n:w\le\alpha_1 n<w+1\},\qquad w\asymp U.
$$
Their length is $M_1=1/\alpha_1=P^{1-\gamma+o(1)}$. The Alweiss–Luo fixed-rough-tuple lower count or the short-interval PNT followed by the short-gap count applies uniformly to every such full interval around $P$ as in the preceding proof, giving $c_m M_1/L^k$ or $c M_1/L$. We only use cells whose $n$ lie in the parameter octave. The upper source sieve on $n$ is exactly that of the preceding proof, including the summable $S_d$ for even $d\le O(L)$.

For every factor $n+a$ in the fixed finite shift list (or the two shifts at a particular $d$) we can retain, uniformly on every $J_w$, its actual grade window $\sup_{s\le i}|J_s(n+a)-s/2|\le(R_1/2)\sqrt L$ and intercept $E_i\le\exp(C_1\sqrt L)$ after removing an arbitrarily small fixed upper fraction. In the variable-gap calculation the removals are summed over $d$ with weights $S_d$, before taking the positive count of consecutive pairs. Here are the details for this use of a **linear** cell. The first $\lfloor L/4\rfloor$ raw bits of $n+a$ are fair on a complete binary Haar block by translation and the parity bijection. The initial maximal-grade and intercept tests transfer by the elementary binary-class upper sieve. At an intermediate cut $s\ge L/5$ and $|k-s/2|\le3R_1\sqrt L/4$ write $\alpha=3^k2^{-s}$ and $V=\alpha/\alpha_1$. We have $\alpha\le P^{-c_1}$ and $\log V\ge\nu(i-s)+(R_1\log3)\sqrt L/4-O(1)$. For the test $\lfloor\alpha(n+a)\rfloor\bmod 2^h\in E$ with $h\le c_2\min(L,i-s)$, the relative discrepancy from $|E|/2^h$ on every odd residue class of modulus $q\le P^{c_3}$ is
$$
                          O(2^h/V+q(1+V)/M_1).
$$
Indeed the continuous image is a translated interval of length exactly $V$, and the preimage of the allowed residues is a union of $O(1+V)$ intervals. The bound is $O(\exp(-c_{R_1}\sqrt L))$ for sufficiently small $c_2,c_3$. Expanding the same upper-square sieve gives constant Haar domination on the correct $M_1/L^k$ scale. The shrinking-block grade scan and intercept reset of the preceding proof now apply verbatim to $t'=i$ with $R_1$ chosen sufficiently large. This is also the dated linear-cell mechanism of PR225, here tested on the rough or two-prime population in the **individual** cell. [PR225 ordinary linear cell calculation](https://github.com/GettysburgResearch/collatz/blob/effd0e1a71c3d34f39ef8698316e0d3778ad483b/research/astra-open-range-20261130/explorer_c/POWER_LENGTH_INTERVALS_AND_COMPONENTS.md)

At least half the stated candidate lower count in each $J_w$ therefore has every required factor state at date $i$ of the form
$$
       T^i(n+a)=3^e w+d_0,\qquad e=J_i(n+a)-k_1,\quad
                 0\le e\le A\sqrt{\log U},\quad 0\le d_0\le\exp(A\sqrt{\log U}) .    \tag{2}
$$
Indeed $0\le\alpha_1(n+a)-w\le1+o(1)$ and $d_0$ is the actual integral difference. Fix $R_1,C_1,A$ at this point, independent of every future product tolerance. We can include the preceding theorem's early factor fusion test in the same per-cell subtraction.

## Forgetting the earlier factor history at a real state

Set $b_f=\lfloor\eta\log_2 U\rfloor$, with $\eta$ fixed small below. By PR225's unmarked binary all-arm fusion theorem, a proportion $\ge p_0(A,\eta)>0$ of all residues $r\bmod 2^{b_f}$ certify common state and effective grade of the whole rectangle in (2) at date $b_f$. This event is independent of the unread binary digits of $w$. On an unweighted binary Haar input write $g=J_{b_f}(w)$, $a_0=3^g2^{-b_f}$, $E_f=T^{b_f}w-a_0w$. Further retain $|g-b_f/2|\le K\sqrt{\log U}$ and $0\le E_f\le(\log U)^3$. These lose less than $p_0/2$ for large $U$, using a fixed large $K$, the binomial bound and $\mathbb E E_f=b_f/4$. Both quantities are determined by the same finite residue. Every lift on such a prefix has
$$
 u=T^{b_f}w=a_0 w+E_f,\qquad
 T^{i+b_f}(n+a)=u,\qquad J_{i+b_f}(n+a)=k_1+g                           \tag{3}
$$
for each of its factors satisfying (2). The last equality uses $e+J_{b_f}(3^e w+d_0)=g$. The incomplete knowledge of $J_i(n+a),d_0$ has disappeared. Along the retained prefix $a_0=U^{-\eta\nu/\log2+o(1)}$ with a log error $O(\sqrt{\log U})$. This proves the size claims in (1) for every such lift. [PR225 unmarked prefix supply, equation (3)](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md)

## Putting the square of that true state in a common quadratic fibre

Use $t=\lfloor(2-\beta)L/\nu\rfloor$, $k_2=\lfloor t/2-R_2\sqrt L\rfloor$, $\alpha_2=3^{k_2}2^{-t}$, $Y=\alpha_2P^2$. The original parameter fibre is $I_v=\{n:v+1/4\le\alpha_2 n^2<v+3/4\}$ for $Y\le v<2Y$. The product band constant $R_2$ can be made arbitrarily large after the choices in (2) and (3). For this $v$ use the inner interval of real $w$ defined by
$$
         v+3/8< (\alpha_2/\alpha_1^2)w^2<v+5/8.                         \tag{4}
$$
Its length $M_w\asymp U/Y=U^{.9+o(1)}$, since $\beta/\gamma=1/10$. It lies at $w\asymp U$. For every integer $w$ in it the *entire* $J_w$ lies in $I_v$ for large $P$, since $\alpha_2 n^2-(\alpha_2/\alpha_1^2)w^2=O(Y/U)=o(1)$ on $J_w$. The eligible $r$ of (3) occupy a positive fraction of (4), uniformly in $v$, because $2^{b_f}\le U^\eta=o(M_w)$. On each such class the remaining coordinate $z=(w-r)/2^{b_f}$ ranges over one integer interval of length $M'=M_w/2^{b_f}+O(1)$. The selected true factor state is the integer $u=3^g z+T^{b_f}r$.

For $u^2$ take the adjusted raw terminal date $t'=t-2i-2b_f$ and base odd grade $k'=k_2-2k_1-2g$. Then $t'\asymp\log U$ with an absolute positive comparison for our choices, and
$$
     3^{k'}2^{-t'}=\alpha_2/(\alpha_1^2a_0^2),\qquad
     3^{k'}2^{-t'}u^2=(\alpha_2/\alpha_1^2)w^2+O\left(\frac{Y E_f}{a_0 U}+\frac{Y E_f^2}{a_0^2 U^2}\right).
$$
The error is $o(1)$ on all selected classes by (3), $Y=U^{.1+o(1)}$ and small $\eta$. Thus this terminal base is again $v$. The grade deficit relative to $t'/2$ equals
$$
               t'/2-k'=(R_2-2R_1)\sqrt L+2(g-b_f/2)+O(1).              \tag{5}
$$
It is uniformly between, for example, $.8R_2\sqrt L$ and $1.2R_2\sqrt L$ once $R_2$ dominates $R_1$ and $K$. This leaves the same positive endpoint margin as in the original grade induction.

Here $r$ has a growing modulus, so a fixed-coefficient quotation for quadratic sampling would not prove the claim. We check the ordinary $z$-sample inside **each** eligible cylinder in (4). Write $L_U=\log U$. Initially $u=3^g z+T^{b_f}r$ preserves the fair binary law since $3^g$ is odd. For $u^2$ the derivative with respect to $z$ is $2\cdot3^g u$, giving the uniform geometric critical valuation bound; the fixed-low-bits argument of the preceding proof applies. The first $\lfloor L_U/4\rfloor$ bits fit in the interval of length $M'=U^{.9-\eta+o(1)}$. At a later prospective cut $s\ge L_U/5$ set $\alpha=3^k2^{-s}$ in the grade band $|k-s/2|\le .6R_2\sqrt L$. Write $Y'=\alpha a_0^2 U^2$. In the high regime $Y'\ge U^{.75}$ the second-derivative frequency in the **unread** $z$ variable is $\alpha 3^{2g}$. For sufficiently small fixed $\eta$ and fixed $\delta>0$,
$$
              \alpha3^{2g}\le U^{-\delta},\qquad (M')^2\alpha3^{2g}\gg Y'/Y^2\ge U^\delta .
$$
The first bound uses $2g\log3\le (\eta\log3/\log2)L_U+O_K(\sqrt{L_U})$, below $\nu L_U/5$ by a fixed margin. Both bounds are uniform in the eligible $r,g$, with all width constants fixed before taking $P\to\infty$. The Erdős–Turán and second-derivative grid estimate from the previous proof therefore applies with a power saving. No prime factor estimate is needed on $z$.

In the low regime $Y'<U^{.75}$ the continuous image on each $z$ interval has length $V\asymp Y'/Y$ and relative inverse Jacobian variation $O(1/Y)$, up to negligible endpoint rounding handled by the mesh estimate. This follows by using the continuous parameter $w$ on the exact interval (4), and the affine expression $a_0w+E_f$ there before restricting $w\equiv r\bmod 2^{b_f}$. From (5),
$$
                        \log(Y'/Y)\ge\nu(t'-s)+.1R_2(\log3)\sqrt L-O(1).
$$
For $h\le c\min(L_U,t'-s)$ the incomplete binary periods cost $O(2^h/V)$, and the discrete progression mesh costs $O((1+V)/M')=O(1/M'+2^{b_f}Y'/U)$, saving a power in the latter term. Thus every arbitrary binary test of $\lfloor\alpha u^2\rfloor\bmod 2^h$ has the same constant Haar domination inside each such class. Apply the shrinking-block scan and intercept reset, now on the $L_U$ scale, with the grades in (5). The tolerated budget costs $O((1+\sqrt{\log(2+R_2/\sqrt\gamma)})\sqrt{L_U})$ for fixed tolerances, so it fits well inside $.5R_2\sqrt L$ on taking $R_2$ sufficiently large. We can retain at least half the $w$ in every eligible class with
$$
     T^{t'}(u^2)=3^{e'}v+d',\qquad e'=J_{t'}(u^2)-k'\ge0,\quad
                          e'=O(\sqrt L),\quad 0\le d'\le\exp(O(\sqrt L)).       \tag{6}
$$
Future enlargements of the fixed $R_2$ preserve this lower guarantee, with a new sufficiently-large onset permitted. Consequently at least a fixed multiple of $p_0 M_w$ integer $w$ in **every** (4) satisfy (3) and (6). No selected prime is sampled as though its own past were Haar after a landing.

## Reconciling the prime and square populations

Each selected $w$ now contributes at least a fixed multiple of $M_1/L$ eligible consecutive pairs or of $M_1/L^k$ eligible bounded-gap centers, all with (2) and (3). There is no overlap between their parameter cells. Since $M_w M_1\asymp P/Y\asymp |I_v|$, the nested tests have furnished at least $c'|I_v|/L$ or $c'|I_v|/L^k$ candidates inside **every** outer $I_v$. Here $c'>0$ can be fixed in terms of the factor and cluster choices, independently of the eventual $R_2$. This uses the fixed lower probability $p_0/2$ of (3), the half-population estimate for (6), and the fixed proportion in (2). All cell-length comparisons are by absolute constants for large $P$, even if their endpoints vary with the fixed band parameters.

Finally require the original product table and its specified fixed factor-prefix rows to satisfy the grade and intercept conditions of the preceding proof at the terminal $v$. Their combined upper exceptional count on $I_v$ is at most $\epsilon |I_v|/L$ or $\epsilon |I_v|/L^k$, with arbitrary fixed $\epsilon$ once $R_2$ is sufficiently large. Choose $\epsilon<c'/2$. This subtraction is legal without any independence between these tests and the nested tests. The parameters may be fixed in the order $\gamma,\eta$, prime tuple and early factor deadline, $R_1,A$, $p_0,K,c'$, the small original product tolerance, and lastly one sufficiently large $R_2$. The proof of (6) uses only a constant-size loss in each successful inner residue class. Each realization fixes $R_2$ before letting the parameter scale grow.

The original products and $u^2$ now occupy the same rectangle on $v$ used in the preceding theorem. Invoke PR225's target-uniform common-state supply with $3\nmid y\le Y^\lambda$, giving $\ge c_A Y/y$ bases $v$. It includes the near-central common endpoint and the uniform ordinary inverse-word continuation with near-typical clocks. Taking any sufficiently small fixed $\xi<\beta\lambda$ gives the advertised moving-target range. At the fusion after (6), add the credits $2(k_1+g)$ to the square's odd count and $2(i+b_f)$ to its raw clock. The equalities $k'+2(k_1+g)=k_2$ and $t'+2(i+b_f)=t$ give exactly the same native labels as for the original pair products. The imported central continuation is shared by all rows. Its total-clock calculation applies with $\log(p_ap_c)=2L+O(1)$ and with the given $k_2,t,Y$, giving the stated clock estimates for the original product. Disjoint cell counting and the bounded multiplicity of fixed-diameter strings finish the proof.

For a fixed target choose $\gamma_j\downarrow0$ and successively large scales satisfying each fixed theorem. This yields genuine product transfers after which the common factor state has $\log u=o(\log P)$. The counting constants, onsets and the permissible moving-target exponent can all deteriorate in this diagonal limit. It does not give one fixed positive relative density at subpower height. In the moving-target proof $Y=U^{.1+o(1)}$ and $y\le Y^\lambda$ with $\lambda<1$. Taking $y=m^2$ for a least hypothetical bad-square root $m$ therefore leaves $u$ much larger than $m$: $\log u=(1-\eta\nu/\log2+o(1))\log U$, while $\log m\le(.05\lambda+o(1))\log U$. The supplied physical reduction cannot produce a smaller bad square in that induction. Moving the calibrated base across the remaining scale, or proving a different terminal merger, remains open.
