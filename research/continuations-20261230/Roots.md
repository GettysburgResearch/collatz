# What smaller visitors detect

**Proposed proof.** This independent calculation was prompted by a posted density interval. I have not located the poster's own certificate. It builds on Weaver's [first meeting theorem, §2](https://rstation.ai/problems/collatz/papers/178), especially its clock-zero specialization and the [long-arrival method, §§7–8](https://rstation.ai/problems/collatz/papers/177). [PR 255](https://github.com/GettysburgResearch/collatz/pull/255) studies a stricter test at a moving horizon. No assertion about its asymptotics is assumed here.

* The fraction with no smaller visitor is between 53.033439% and 53.274467% for the shortcut map. It is between 43.183386% and 43.303901% for the unshortened map.
* Even the distribution of the entire first-meeting history, including **every** smaller incoming parity history at that site, has the same limit for the shortcut maps with odd rule $(3x+d)/2$ for all fixed positive $d$ coprime to 6. This holds also on inputs coprime to $d$. For $d=5$ that restricted domain already contains two different cycles.
* After subtracting the common leading term from a harmonic sum, the limiting correction for long survivors recovers the sum of reciprocals of the component minima.

## 1. Definitions and an orbit bound

Write $T_d(x)=x/2$ for even $x$ and $(3x+d)/2$ for odd $x$, with $d$ as above. A component is an equivalence class for having intersecting forward orbits. Coprimality to $d$ is invariant in both directions. Put
$$
 H_d(x)=\inf\{i\ge0:T_d^i x=T_d^j s,\ 0<s<x,\ j\ge0\}.
$$
Here $\inf\varnothing=\infty$. A root has $H_d(x)>0$. A component minimum has $H_d(x)=\infty$, and conversely. For finite $H_d(x)$ the record consists of the forward parity word of length $H_d(x)$ and the set of all finite parity words from smaller starts ending at that meeting site. This includes the empty word when applicable. Use one symbol for $H_d(x)=\infty$. Repeated arrivals are allowed. Only the parity histories are recorded, with no numerical source or target labels.

Write $p=\log_3 2$, $h=H_2(p)=0.9499555\ldots$ for binary entropy in bits and $\rho=2^{h-1}$. A length-$t$ parity word with $r$ odd departures is one class modulo $2^t$, by successive lifting. Its forward affine formula is
$$
 y = g x + d c,\qquad g=3^r/2^t,\qquad 0\le c\le (3/2)^t-1.
$$
For odd positions $i_1<\dots<i_r$ numbered from 1 in **inverse** order, the legality class at the target is
$$
 y\equiv d\sum_{j=1}^r3^{j-1}2^{-i_j}\pmod{3^r}.
$$
This follows by composing $z\mapsto2z$ and $z\mapsto(2z-d)/3$. Integrality gives the required predecessor parities. Positivity for $d>1$ will be checked separately.

For the union $U$ of complete forward orbits of a finite set $S$,
$$
 |U\cap[1,Y]|\ll_d Y^h+|S|\log^2(2Y). \tag{1}
$$
Indeed the image of any finite subset of $U$ under $T_d^j$ loses at most $j|S|$ points in cardinality. Enlarge the subset to finite initial segments of all the orbits. Every site except possibly the first $j$ per segment lies in the image, and image loss is monotone under enlarging a set. Now take $j=\lfloor\log_2Y\rfloor$. Only $O(2^{hj})$ words have at least $pj-2$ odd letters, by the binomial tail bound, each with at most two representatives up to $Y$. The other words send points into $[1,Y/2]$ for $Y$ large in terms of $d$, by the affine bound. Thus the count is at most the count at $Y/2$ plus $O(Y^h)+j|S|$. Sum over the dyadic scales. This bound needs neither convergence nor distinct infinite trajectories.

## 2. A common full first-meeting law

**Claim.** For uniform $1\le x\le X$, either unrestricted or restricted to $(x,d)=1$, the record law tends to one common probability law $\mu$ in total variation with error $O_d(X^{-1/100})$. The law $\mu$ is supported on finite records with finite incoming sets.

Take $J=\lfloor(3/8)\log_2 X\rfloor$. Truncate both clocks at $J$ and return a special symbol when no meeting has yet been found. For $x>2d3^J$, the entire truncated answer depends only on
$$
              d^{-1} x\pmod {6^J}.
$$
To verify this, fix a native word through time $i\le J$ and a candidate incoming word of length $t\le J$. For endpoint $q=g x+d c$ and incoming affine formula $q=g's+d c'$, legality is a ternary congruence as above. Since $q\ge x/2^J>d(3/2)^J$, the incoming start is positive whenever integral. The comparison $s<x$ is decided by the slopes when they differ, since $|g-g'|\ge2^{-J}$ and $|d(c-c')|\le d(3/2)^J$. At equality the comparison of intercepts is independent of $d$. Finally, multiplying a formal $d=1$ input by $d$ multiplies every state by $d$ and preserves its parities. Congruence modulo $2^J3^J$ preserves the native parities and every tested target modulo $3^J$. This proves the claim, including ties. Uniform residues therefore give a common truncated law $\mu_J$. The sampling error is $O_d(6^J/X)$ by CRT, also on units.

Three bounds control all omitted histories.

1. If $H_d(x)>J$ then $T_d^J x\ge x$. Except for $x\le2d(3/2)^J$ the multiplier is at least $1/2$. Hence this costs $O_d(\rho^J+(3/2)^J/X)$ in probability by parity counting.
2. Except with probability $O_d(X^{-1/40})$, every output through $J$ lies below $Y=X^{1+1/40}$. Under fair parity words the successive $g$ form a nonnegative mean-one martingale, so $\Pr(\max_{i\le J}g_i>X^{1/40}/2)\le2X^{-1/40}$. Each word occurs at most $O_d(X/2^J)$ times among the sampled integers, and the affine offsets are $o(Y)$.
3. A target $q\le Y$ with any arrival after time $J$ from a smaller start belongs to the orbit union of $S=T_d^J([1,X]\cap\mathbb N)$. There are $O(X2^{-(1-H_2(3/5))J})$ inputs with at least $3J/5$ odd departures. All other outputs lie below $X(3^{3/5}/2)^J+d(3/2)^J$. Thus $|S|\ll_d X^{1-0.0108}$. Crucially, a fixed $q$ is a **first** meeting site for at most three originals $x$. Either $x=q$ or $x$ is the least ancestor of one of the at most two immediate predecessors of $q$. Otherwise an earlier meeting occurs. By (1) the number affected is $O_d(Y^h+X^{1-0.0108}\log^2 X)$.

After division by $X$ where appropriate, all errors are $O_d(X^{-1/100})$. These bounds compare the actual record law with $\mu_J$ by coupling, since a first meeting through $J$ with no omitted history is unchanged by both truncations.

For all sufficiently large $J$ choose $X_J=\lceil2^{8J/3}\rceil$. At this same sample size both cutoff $J$ and cutoff $J+1$ satisfy the three estimates above with identical exponents, since shifting either cutoff by one changes only constants. Comparing both truncated laws to the actual record law gives
$\|\mu_J-\mu_{J+1}\|_{\rm TV}\ll 2^{-8J/300}$.
The geometric tail proves the claimed rate and existence of $\mu$. The special symbol has limiting mass zero by the first estimate and the late-visitor bound. The remaining support follows from the finite truncated laws.

In particular, under $T_5$ even **among the units modulo 5**, the two cycles
$$
 1\to4\to2\to1,\qquad19\to31\to49\to76\to38\to19
$$
coexist with this same limiting law. The comparison concerns leading frequencies. It does not transfer any pointwise claim or identify the actual dynamics at $d=1$.

## 3. The density and a rational certificate

At native clock zero, a smaller incoming source in the limiting finite table corresponds exactly to a legal inverse word of gain $>1$. Nonempty gain-one words are impossible. Thus $D=\mu(H>0)$ equals the probability that a uniform ternary integer lies outside all such cylinders at $d=1$. Reduction modulo any fixed power of 3 is uniform. For the exact finite cutoff, the even/odd restriction of the initial input is independent by CRT, so the limiting root density in either parity is $D$.

The script [check_roots.py](check_roots.py) uses only standard Python. It checks the inverse formula at small clocks and computes a rational enclosure. Here are details for auditing the infinite tail.

* Enumerate words at their first strict gain crossing through clock 25. Merge equal cylinders and discard cylinders contained in shorter-depth ones. The surviving counts at ternary depths $1,2,4,6,7,9,11,12,14,16$ are $1,1,1,2,8,28,124,602,2498,12319$. Subtract the sum of each count divided by $3^{\rm depth}$ from one to obtain $D_{25}$.
* For a first crossing later than 25, a new cylinder must avoid all these exclusions through ternary depth 7. Track all noncrossing words by odd count and partial ternary sum modulo $3^7$ until their seventh odd. This digit test is final at the seventh odd. Drop failed words, then count by odd count alone. An even inverse does not alter the sum. At the $r+1$-st odd inverse at clock $t$ add $3^r2^{-t}$. Charge $3^{-r'}$ per surviving first crossing at times 26 through 200, where $r'$ is the final odd count. This is a union bound.
* Stop tracking the words with fewer than seven odds at time 45, and the remaining noncrossers at time 200. Charge their entire biased probabilities $3^r/4^t$ at those stops. Indeed, under independent inverse letters with odd probability $3/4$, the probability of a crossing word is $3^r/4^t=g^2 3^{-r}\ge3^{-r}$. First crossings are prefix-free, so those charges dominate all omitted continuation cylinders.

Running the script with Python 3 gives
$$
 0.53033439<D<0.53274467 .
$$

For the unshortened ordinary map, every shortcut visit remains a visit. The only additional targets are $y\equiv4\pmod6$, where the immediate odd source $(y-1)/3$ is smaller. Every $3\mid y$ is a shortcut root and every $y\equiv2\pmod3$ has a smaller shortcut visitor $(2y-1)/3$. Thus the extra targets delete precisely the even shortcut roots outside multiples of three. Including the conventional stop at 1 changes at most finitely many cases. The resulting density is
$$
 D_{\rm full}=D/2+1/6,\qquad 0.43183386<D_{\rm full}<0.43303901 .
$$
For comparison [OEIS A402213](https://oeis.org/A402213) uses this unshortened convention.

## 4. The correction that retains component minima

Let $a_d=1$ for unrestricted sampling, or $\varphi(d)/d$ when restricted to units. Use a prime on sums to enforce the same sampling convention. For any set $E$ of records, the total-variation estimate in §2 gives uniformly
$$
 \left|\sum_{x\le X}'1_E(x)-a_d\mu(E)X\right|\ll_d X^{1-1/100}.
$$
Partial summation therefore gives a finite limit
$$
 C_d(E)=\lim_{X\to\infty}\left(\sum_{x\le X}'\frac{1_E(x)}x-a_d\mu(E)\log X\right)
$$
with tail $O_d(X^{-1/100})$ uniformly in $E$. For $E_n=\{H>n\}$ we may interchange $X\to\infty$ and $n\to\infty$ by this uniform bound. Since $\mu(E_n)\to0$,
$$
        \lim_{n\to\infty} C_d(E_n)
           =\sum_{m\ \rm component\ minimum}'1/m .
$$
For $d=1$ this equals 1 precisely under Collatz. For $d=5$ among units it is strictly greater than 1. This explains which term in this comparison is sensitive to the pointwise question. The correction has no proved upper bound of 1 at $d=1$ here.

## 5. Exact preservation of roots with one changed edge

There is a sharper control for a possible combination with the definability argument. Take $d=1$ and choose any even root $q>128$ prime to 3. These choices have density $(D-1/3)/2>0.0985$, by §3. In particular $q$ can exceed any fixed finite verification range. Change only the edge at $q$, setting $\widetilde T(q)=q$.

* The root set is **pointwise identical**. In fact $\widetilde H(x)=H(x)$ for every $x\ne q$, while $H(q)=1$ and $\widetilde H(q)=\infty$.
* For $x\ne q$, the first meeting site, the native parity word and the least competing source at that site, when present, agree. The first-arrival word of that least competing source agrees as well.
* The full sets of incoming words can differ. The limiting law of §2 still agrees, even with all these words recorded.

For the first two statements, at a target $y$ let $u(y)$ denote the least positive source reaching it. Cutting the edge preserves $u(y)$ for every $y$. A path witnessing this minimum cannot use the outgoing edge of $q$ before its first arrival. Otherwise its source is at least $q$ by the root condition, yet the shortcut beginning at $q/2$ also visits $y$. The new loop introduces no new reachability. The first visit by the least source therefore stays unchanged. The native path from $x<q$ cannot visit $q$. For $x>q$ the meeting occurs at or before any visit to $q$, since $q$ itself is smaller. This proves the assertions using $H(x)>i$ iff $u(T^i x)=x$. For $x=q$ there was no smaller arrival at $q$, and the original next step descended.

Any changed incoming histories at otherwise unchanged meetings end on the original forward orbit of $q$. Use the first two tail bounds in §2 to discard $o(X)$ starts whose clock exceeds $J$ or whose site exceeds $Y$. For the rest (1) with $S=\{q\}$ and the three-originals bound give $O(Y^h)=o(X)$ affected starts. Thus the full limiting law agrees. For $n\ge1$ the harmonic correction $C_1(E_n)$ increases by exactly $1/q$.

The basin predicate $\widetilde B$ of 1 for this modified system is invariant for $T$ except possibly at $q$. Subject to the same fixed-target positive lower density input as in the accompanying logic argument, both colors have positive lower density. The entire original predecessor set of $q$ now fails to reach 1. Of the disjoint predecessor sets of 5 and 85 at least one is unaffected, since $q$ cannot visit both targets and neither target visits $q$. Both reach 1. To apply the [odd-target density input](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/) to any even target $y$ prime to 3, choose $e\ge1$ with $2^e y\equiv4\bmod9$. Then $r=(2^e y-1)/3$ is odd, prime to 3, and $T^e r=y$. Visits to odd $r$ by the unshortened map are never skipped by the shortcut. Hence the eventually invariant argument applies to this **actual modified basin** and yields the indicated arithmetic definability and shattering, under its separation assumptions.

This construction can change any finite set of even roots simultaneously. A least-source path never uses any of the removed edges before arriving, and an unchanged native launch meets at or before its first encounter with a removed edge. Each selected root becomes a new component minimum. Thus exact knowledge of the entire root set, the limiting meeting law and the logical complexity of invariant predicates can coexist with arbitrarily many exceptional components after finitely many modifications. A proof for the original map needs a step that uses its exact dynamics.

## 6. Keeping all halvings, the output mod 3 and any fixed binary precision

The preceding modification changes an even input. The following variant changes a single **odd** input, respects the unaltered even rule and the strict growth of every odd input, retains the original root set exactly, and agrees with $T$ modulo $3\cdot2^b$ everywhere for any prescribed $b\ge1$. This price is two changes to $H$.

Call $q$ admissible if it is an odd root, $q\equiv1\bmod3$ and $H(q)=1$. Every fixed odd class modulo a power of 2 has relative lower density of admissible choices exceeding $0.00391383$. Here is a certificate.

* Put $y=(3q+1)/2$. Enumerate inverse words from $y$ through time 25 starting with the even inverse, stopping at first strict gain crossing of $3/2$. A word of gain $g>3/2$ gives a source at most $y/g<q$ for all sufficiently large $q$, uniformly over this finite list. All inversions at $d=1$ preserve positivity when legal.
* For each legality class $y\equiv u\bmod 3^r$ with $u\equiv2\bmod3$, convert to $q\equiv(2u-1)/3\bmod3^{r-1}$ using the representative in $[0,3^r)$. Keep $q\equiv1\bmod3$ and remove the exclusions at $q$ through clock 25. The function **odd_cuts** in the script computes this exact ternary mass, just over $0.00632410$. Subtract the entire later error from §3, less than $0.00241028$. The stated bound uses the exact rationals before rounding.
* These cylinder tests have the same relative frequencies in every fixed odd binary class by CRT. For the unlimited root condition the finite-table convergence of §2 applies also after this fixed restriction, since a vanishing exceptional proportion stays vanishing. Equivalently use its growing cutoff, for which the same counting and CRT error is $o(1)$.

Now choose such a $q>128$ arbitrarily large with $q\equiv1\bmod2^{b+1}$. Change the one edge at $q$ to $q\mapsto2q$, creating the cycle $q,2q$. The change in value is $(q-1)/2$, divisible by $3\cdot2^b$. For every start the first $b$ parity bits are unchanged by induction, losing at most one bit of agreement per step.

Let $u$ again denote the original least ancestor. Since $u(Tq)<q$ and $u(q)=q$, no least-source path uses the old outgoing edge of $q$ before first arrival. The only new site accessible after reaching $q$ is $2q$. Its old least ancestor $z=u(2q)$ satisfies
$$
 q<z\le (4q-1)/3<2q.
$$
Indeed $u(2q)\ge q$ since $2q\mapsto q$. If $q$ itself reached $2q$, then the smaller source reaching $Tq$ would also reach $q$, impossible. The upper bound is the immediate odd predecessor of $2q$. Thus the only changed minimum is $u(2q)$, which drops to $q$. No root status changes.

The new meeting time at $q$ is infinite. If $t\ge1$ is the first arrival of $z$ at $2q$, the old meeting time at $z$ is $t+1$ and the new one is $t$. For any other original, a visit to $2q$ already has a smaller visitor unless the original is $z$, and a visit to $q$ already has one unless the original is $q$. Until the first such visit the native path and all relevant minima are unchanged. These are therefore the only two changes. The harmonic correction increases by $1/q$ for all $n>t$, and differs by $1/q-1/z$ at $n=t$. In particular the limit in §4 distinguishes the new component. The same sparse-orbit argument as in §5 preserves the full limiting law, adding $2q$ to the possible changed targets. The new basin again has the two positive-density witnesses and the same logical consequences subject to the stated external input.

The change is localized at a positive integer and breaks the exact odd affine formula. The control does not agree with the original map at arbitrarily fine binary precision for one fixed $q$. It shows why the exact affine formula, or some comparably global input, matters even in conjunction with the rooted and logical tests.

## 7. An exact affine control with arithmetic and the same entire clock law

Use $T_-=T_{-1}$, the signed shortcut with odd rule $(3x-1)/2$. It stays on positive integers. It has the cycles $1\mapsto1$ and $5\mapsto7\mapsto10\mapsto5$. The signed branch-separation input of [Lu, paper 212](https://rstation.ai/problems/collatz/papers/212) and the companion definability argument apply to this example.

In fact $T_-$ has the same limiting joint distribution of the first meeting clock **and the number of odd inputs up to that meeting** as $T_1$. This includes the same root density. The assertion concerns these two numbers, since reversing the sign can reverse the winner between two equal-gain words of the same length. The proof of convergence with a rate in §2 works for the negative sign separately using absolute values of offsets. We prove equality of the two projected limits below, using the mechanism of [Weaver's first meeting theorem](https://rstation.ai/problems/collatz/papers/178).

Let $u(y)$ denote the least source reaching $y$ for the chosen sign. On the ternary integers let $G_J$ be the maximum gain among legal inverse words of length through $J$, including the empty word, with $L_J$ its maximizing length and $A_J$ its odd count. Both indices are unique by unique factorization. Negating the ternary argument exchanges the two signs without changing legality, lengths or gains. The expected number of legal length-$t$ words of gain at least one is
$$
 \sum_{r\ge pt}\binom tr3^{-r}\le 2^{-t}\sum_{r\ge pt}\binom tr\ll \rho^t .
$$
Hence the three variables stabilize almost everywhere to $G,L,A$ under ternary Haar probability.

For fixed $i,a$ the frequency of $H(x)>i$ with $a$ odd inputs up to time $i$ is
$$
       \mathbb E[G\,1_{\{L=i,\ A=a\}}].                            \tag{2}
$$
Indeed $H(x)>i$ iff $u(T^i x)=x$. Repetition through time $i$ occurs for at most finitely many starts since the two affine slopes at any distinct pair of dates differ on each binary class. Count the corresponding targets $y=T^i x$ where the first visit of $u(y)$ occurs at time $i$ with $a$ odd inputs. At deadline $J\ge i$, for sufficiently large $y$ on each ternary class, least source means greatest gain, with any tie decided by offsets. The source cutoff $x\le X$ then becomes $y\le G_J X+O_J(1)$, giving the finite version of (2). Imposing either parity on $y$ halves this count in the limit by CRT.

To remove the cutoff, all relevant $y$ and sources are below $C_i X$ for a fixed $C_i$. Any wrongly counted target has an arrival from its true least source, first occurring after $J$. Put $k=\lfloor\log_2(C_iX)\rfloor$. If this first arrival is later than $k$, the targets lie in the orbit union of $T^k([1,C_i X])$, of size $o(X)$ inside this interval by the argument in §2. For $J<t\le k$, all intermediate states are at least the least source $s$. Discard $s\le k$ by (1). For $s>k$ the physical multiplier differs from $3^r/2^t$ by at most a factor $\exp(t/(3s))$ upwards, so $r\ge pt-1$. Counting by parity words costs $O_i(X\rho^t)$ at this date. Summing and then sending $J$ to infinity proves (2), also with the terminal parity condition. The truncated integrands are bounded by $(3/2)^i$ on this fixed event.

Write $b_{i,a}$ for (2), zero at impossible indices. The joint frequency of $H=i\ge1$ and $a$ odd inputs through the meeting is therefore
$$
             (b_{i-1,a}+b_{i-1,a-1})/2-b_{i,a}.
$$
At $H=0$ the frequency is $1-b_{0,0}$. These expressions are sign-independent. Thus the whole unbounded clock law and arithmetic definability can occur together in a genuine affine map with several components. The time-zero formula alone does not decide the outcome at positive sign.

## 8. Conditioning on rare growth words

For $T=T_1$, let $k=\lfloor\log_2 X\rfloor$. For any $b\le k$ let $W$ be any subset of length-$b$ words with every nonempty prefix multiplier greater than one. If $w_b(x)$ is the native parity word, then uniformly
$$
 \#\{x\le X:w_b(x)\in W,\ H(x)>0\}
       = D X |W|/2^b + O(X^h\log^2(2X)).                          \tag{3}
$$
Here the root test applies only at launch. In contrast [PR 255](https://github.com/GettysburgResearch/collatz/pull/255) asks whether the initial source is still least at the **endpoint**, equivalently $H>b$.

Put $m=k-b$. First exclude legal inverse words at $x$ with gain above one and length through $m$. Every such word supplies an actual smaller visitor. At first strict crossing time $t$ there are $O(2^{ht})$ candidate words. Disjointize the ternary cylinders as in §3. The number of survivors in the finite inclusion-exclusion formula is $O(2^{hm})$, including the constant term. Since $|W|\ll 2^{hb}$, CRT gives total rounding error $O(2^{hk})$. The omitted ternary mass is $O(\rho^m)$ as in §7. Multiplying it by $X|W|/2^b$ costs $O(X^h)$.

A missed physical visitor has least source $s<x$, first arriving at time $t$. Before arrival the entire path stays at least $s$. If $t>m$, the next $b$ steps are above $x$, so this source stays at least $s$ through time $k$. There are $O(X^h)$ such sources by the multiplier argument of §7. Their full orbits cost $O(X^h\log^2(2X))$ sites up to $X$ by (1).

For $t\le m$, the actual incoming gain $g=3^r/2^t$ must be less than one. Discard $s\le k$ by (1). Then $x/s\le g\exp(t/(3s))$, so $r\ge pt-1$ and $2^{-t}\le1-g\le t/(3s)$. Hence $s\le t2^t$. There are $O(t)$ possible inputs per qualifying parity word, and hence $O(t2^{ht})$ targets at this time. Summing proves (3).

The same formula with all qualifying words also counts physical strict growth through $b$, since any extra start stays above its launch while some prefix multiplier is below one. The last paragraph applied to that prefix bounds these extras. For all qualifying words $|W|\gg 2^{hb}(b+1)^{-3/2}$, by taking $\lceil pb\rceil$ odd letters and rotating each word after a minimum of its log-gain walk. The positive total guarantees a good rotation, and a rotation class has at most $b$ members. Thus the relative fraction of roots tends to $D$ uniformly for $b\le k-100\log_2(k+2)$. This estimate does not decide the relative fraction at $b=k$.
