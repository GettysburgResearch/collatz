# Linear optimizer clocks and a fixed ordinary core

Let \(U(n)=(3n+1)/2^{v_2(3n+1)}\) on positive odd integers and \(I_e(z)=(2^e z-1)/3\) when it is integral. A unit is an odd positive integer coprime to three. From a unit, some exponent at most two gives an ordinary odd parent and some exponent at most four gives a unit parent. For a legal outward word \(e_1,\ldots,e_m\) from \(z\) write \(E_i=e_1+\cdots+e_i\) and
\[
 \beta=\sum_{i=1}^m3^{i-1}2^{-E_i},
 \qquad v=2^{E_m}3^{-m}(z-\beta)
\]
for its normalized offset and its actual outer source.

**Finite theorem.** At every fixed positive unit terminal, for every \(m\ge1\), the unique maximum-offset word ending at any odd source has total raw clock at most \(4m-2\). The maximum with a unit outer source has total at most \(4m\). When passing from unit depth \(m-1\) to \(m\), either the maximizing leaf extends the previous winner by its smallest legal unit inverse, or the new total clock strictly decreases and the new physical source is less than one sixth of the previous one. This uses the actual integer leaves and holds for every positive terminal regardless of its fate.

**Escaping-component theorem.** In any escaping positive component there is a single fixed ordinary unit \(z\) whose true inverse tree contains *all* the sufficiently negative grade minimizers of the normalized ratio \(F(x)=x/H(x)\). At each such grade its all-odd minimizer is the maximum-offset leaf of the appropriate depth at \(z\); the corresponding unit minimizer is the unit-leaf maximum. A subsequence of these unit winners stabilizes at every fixed outward position to an infinite ordinary inverse ray from \(z\). Together with the true forward orbit of \(z\), that ray attains the maximum of the complete two-sided correction product in the component. No eventual stability of the entire sequence of winner words is assumed.

## The finite comparison

The supremum at each fixed depth and with either final-source restriction is attained. Start from a maximizing sequence. Pass to subsequences, fixing successive exponents if they recur infinitely often. If some first unfixed exponent tends to infinity after a fixed prefix, all the remaining contributions to the finite sum tend to zero. The limit would be the prefix reward, strictly less than the reward of every member of the chosen subsequence. Otherwise the word itself can be fixed and the maximum is attained. Equal rewards at an actual fixed positive terminal imply the odd outer sources differ by a power of two. They therefore coincide, and their deterministic forward paths to that depth coincide as well.

Fix \(z\). Let \(B_m\), \(s_m\), and \(v_m\) be the unit maximum, its clock, and its outer source, with \((B_0,s_0,v_0)=(0,0,z)\). From the previous winner, append a unit exponent at most four. Conversely the first \(m-1\) positions of *every* depth-\(m\) competitor have unit outer source when \(m\ge2\), and their reward is at most \(B_{m-1}\). The same comparison at \(m=1\) uses the empty prefix. Consequently
\[
 3^{m-1}2^{-s_{m-1}-4}
 \ \le B_m-B_{m-1}
 \ \le 3^{m-1}2^{-s_m}.                                             \tag{1}
\]
In particular \(s_m\le s_{m-1}+4\le4m\). For an unrestricted outer source the same argument appends an ordinary exponent at most two to the previous *unit* winner, giving \(s_m^{\rm all}\le s_{m-1}+2\le4m-2\).

Multiplying (1) by \(2^{s_m}/3^{m-1}\) and using the two exact affine identities gives
\[
       0<2^{s_m-s_{m-1}}v_{m-1}-3v_m\le1.                           \tag{2}
\]
If \(s_m\ge s_{m-1}\), the difference is an integer and must equal one. Since both sources are odd, \(s_m-s_{m-1}\ge1\) is the actual odd-step exponent from \(v_m\) to \(v_{m-1}\). At the last outward position a larger legal unit exponent would give a smaller reward, so this is precisely the least unit exponent. If \(s_m=s_{m-1}-b\) with \(b\ge1\), then
\[
 v_{m-1}=3\,2^b v_m+c,\qquad 1\le c<2^b,\quad c\text{ odd}.
\]
This gives \(v_m=\lfloor v_{m-1}/(3\,2^b)\rfloor<v_{m-1}/6\). The minimum of the two endpoint clocks in the first case refers to the two finite winners, independently of whether earlier winners were their prefixes.

For the ordinary-source comparison in the [protected-tower criterion](PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md), any strict offset improvement at depth \(m\) therefore has a witness with at most \(4m-2\) raw steps. Only compositions of length \(m\) and total at most \(4m-2\) ever need inspection. Each word determines one legal terminal residue modulo \(3^m\), with one additional trit testing a unit outer source. The clock cap does not bound the required odd depth at a given native positive integer.

## One physically fixed tree for all sufficiently negative minima

Use the [ordinary grade minima theorem](FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md) in a hypothetical escaping component. The homogeneous height satisfies \(n\le H(n)\le K n\), the signed grade rises by one under \(U\), and the normalized ratio \(F=n/H\) obeys
\[
 F(Uv)-F(v)=1/(3H(v)).
\]
Let \(u_i\) and \(a_i\) be the unit and all-odd minimizers at each signed grade \(i\), and \(f_i=F(u_i)\). The unit minima strictly increase, and every \(F(v)<1\).

More generally, for every \(c<1\) all positive odd sources in the component with \(F(v)\le c\) have a single fixed common odd future \(z_c\). Indeed, the simple positive path reciprocal estimate gives \(F(v)>c\) if its whole future stays above a sufficiently large physical \(M=M(c)\). This follows by multiplying the factors \(3w/(3w+1)\) over its odd departures and bounding \(\sum 1/w\) above \(M\). Thus each source with \(F(v)\le c\) passes through the same finite *set* of possible small states. The ordinary members of that set in the component have a common future by finite iteration of the pairwise common-future property. Continue to an odd unit to obtain \(z_c\). [Elementary simple-path reciprocal tail](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md).

Fix any grade \(i_0\), take \(c=f_{i_0}<1\), and let \(z=z_c\) have grade \(G\). For every \(i\le i_0\), both \(F(a_i)\le f_i\le c\) and \(F(u_i)\le c\). Thus their true paths reach \(z\) after exactly \(G-i\) odd steps. Every odd-depth-\(m\) inverse word from \(z\) has grade \(G-m\) and normalized ratio \((z-\beta)/H(z)\). The unique global minimizer of that grade is therefore exactly the corresponding unique fixed-root maximizer. In particular
\[
      f_{G-m}=F(z)-B_m(z)/H(z)\qquad(m\ge G-i_0).                  \tag{3}
\]

## A two-sided maximizing ordinary path

Let \(f_-=\inf_i f_i\); it is positive since \(H(v)\le K v\). For negative grade cutoff \(J\to-\infty\), every state of grade \(\le J\) tends uniformly to infinity in physical size. Otherwise a bounded positive integer would occur at unboundedly negative grades. On any simple path the sum of the normalized odd tolls at grades \(\le J\) therefore tends to zero uniformly across all paths in the component: use \(1/(3H(v))\le1/(3v)\) and the octave estimate above on just the high-state portion. Equivalently, truncate the path to those negative grades, which form one segment and stay above the physical threshold.

Now take unit maximizing paths of depths \(m\to\infty\) from the fixed \(z\). Beyond the fixed onset they end at \(u_{G-m}\), so their outer \(F\)-values tend to \(f_-\) by (3). Suppose after a fixed outward prefix ending at \(w\) a subsequence of the next inverse exponents tends to infinity. The next parent then tends to infinity, and so do the next fixed number of its further parents, since \(I_e(v)\ge(2v-1)/3\). Those fixed-position normalized tolls all tend to zero. The remaining tail can be made uniformly negligible using the negative-grade cutoff. Therefore the limiting outer ratio is exactly \(F(w)\). But any genuine unit parent of \(w\) has strictly smaller ratio, so \(f_-<F(w)\), a contradiction. Successive subsequence extraction now yields an infinite ordinary unit ray from \(z\) on which every fixed outward prefix stabilizes. The same uniform tail gives limiting past ratio exactly \(f_-\).

Append the actual forward odd orbit of \(z\). Along this doubly infinite unit path the positive-end ratio tends to one, by the high-positive-grade estimate in the ordinary grade minima theorem. On any doubly infinite unit path in this component the negative-end ratio is at least \(f_-\), and its positive-end ratio is one. Since \(F(Uv)/F(v)=1+1/(3v)\), the complete positive correction product is at most \(1/f_-\) and equals \(1/f_-\) on the selected ordinary path.

The compactness result supplies subsequential stabilization at a fixed terminal. Equation (2) permits decreases in the total clock and changes of winner, and (3) alone does not establish a common native successor chain for the positive-grade minima. A proof of the universal larger-offset assertion at finite depth for every odd \(x>1\) remains open.
