# A fixed power can separate own-height first arrival from full cone density

**Source-qualified written theorem.** Use the definitions in [First landing versus the full cone](FIRST_LANDING_VERSUS_FULL_CONE.md). There are absolute constants \(\tau,\delta>0\) such that, in every sufficiently large octave \([Y,2Y]\), at least \(cY^{1-\delta}\) odd ternary units \(y\) have a verified ordinary route to one in the construction and satisfy
\[
                  \ell(y)\le C y^{-\tau}d(y).                         \tag{1}
\]
Here \(d(y)\) is the ordinary full predecessor density, and \(\ell(y)\) is the limiting odd-source probability of the first odd landing at or below \(y\) being exactly \(y\), with unrestricted visiting date. The earlier result in the linked note proves any fixed inverse logarithmic loss for this limiting ratio and a power loss at specified finite source scales. The present argument proves a power loss in the limiting ratio itself. The targets in (1) subsequently descend to one.

## A fresh source with two useful scales

Write \(A=30\). For every sufficiently large \(W\), outside an \(O((\log W)^{-A})\) fraction of the odd sources \(x\in[W,2W)\), some shortcut iterate by date \(C\log W\) is at most \((\log W)^G\) for an absolute fixed \(G=G(A)\). This is the ordinary linear arm of [Physical root-square cross-clocks, (2)](PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md#one-arm-controls-used-at-selected-dates). The single-arm estimate was also proved earlier in Shaik's fixed-exponent polylogarithmic descent theorem. Its shortcut clock and exceptional count refer to the same original source. Starting at an odd source, if the first small iterate happens to be even, stripping its powers of two then takes at most \(O(\log\log W)\) additional dates. [Shaik, Corollary 1.2 and the passage-clock proof](https://shaikidris.github.io/polylog/paper/)

Take \(\eta>0\) sufficiently small that \(\eta G<1/2\), and set \(\delta=10\eta\). Also require \(\delta<\min(1/20000,\theta)\), using the exponent \(\theta>0\) in the [class-uniform integer row floor](TARGET_UNIFORM_PRIME_PREDECESSORS.md). Work with integer \(Y\), put \(M=2Y\), and choose
\[
       W=\exp(Y^\eta),\qquad k=\lfloor\delta\log_3 Y\rfloor-1 .
\]
Then \(3^{k+1}\asymp Y^\delta\). From the [standard ramp construction and FS-016 selection](FIRST_LANDING_VERSUS_FULL_CONE.md#a-family-of-high-density-standard-roots) there is a set \(S\subset[1.05Y,1.95Y]\) of \(\asymp Y^{1-\delta}\) actual odd-unit predecessors of one with
\[
    d(y)\gg (3/2)^k/Y\gg Y^{-1+\delta\log_3(3/2)}\quad(y\in S).     \tag{2}
\]
We have removed \(O(Y^{1-1/20000})=o(|S|)\) possible targets so that **every** \(v\le M\) reaching any selected \(y\) first does so within \(J_0=\lfloor(\log_2Y)/2\rfloor\) shortcut dates. This step concerns all actual paths including long excursions. [FS-016, uniform incoming regularity](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/QUANTITATIVE_PRESSURE.md)

For odd \(v\le M\), let \(G_S(v)\) count \(y\in S\) whose first odd entry at or below \(y\) from \(v\) is \(y\). Use zero at failed passage. The removal gives \(0\le G_S\le J_0+1\). For an odd start above \(M\), the number of these own-height arrival events is exactly \(G_S(\operatorname{Pass}_M)\) by nested first passage.

At the fresh octave \(W\), the odd first \(M\)-landing occurs by \(C_1Y^\eta\) shortcut dates outside probability \(O(Y^{-30\eta})\), by the quoted linear estimate. On its good event every selected subsequent own-height arrival has occurred by \(J=C_1Y^\eta+J_0\ll Y^\eta\). For each \(y\in S\), the [short-date strip count, (2)](FIRST_LANDING_VERSUS_FULL_CONE.md#a-short-clock-counting-upper-bound) on the original \(W\)-octave bounds this probability by \(O(J^2/y+(1+J)/W)\). It applies because \(J\le y/10\); the odd-source normalization costs an absolute factor. The clock exceptions collectively pay at most \(J_0+1\) each. Thus
\[
  \mathbf E_W G_S(\operatorname{Pass}_M)
       \ll |S|Y^{-1+2\eta}+(1+\log Y)Y^{-30\eta}
       \ll |S|Y^{-1+2\eta}.                                          \tag{3}
\]
The final main term is \(\asymp Y^{-8\eta}\), as \(\delta=10\eta\).

## Transport at a much higher intermediate cutoff

Use \(\alpha=1001/1000\) and \(r=\lfloor W^{1/\alpha}\rfloor\). For large \(Y\), \(M<r\). For every odd landing state \(v\le r\), define the single test
\[
        b(v)=G_S(\operatorname{Pass}_M(v))/(J_0+1),
\]
where an eligible initial state is its own first landing and failure has value zero. Then \(0\le b\le1\). From every source above \(r\), its unconditional value \(G_S(\operatorname{Pass}_M)/(J_0+1)\) is exactly its successful first-\(r\)-landing test \(b\), or zero on a failed \(r\)-passage. No sequence of independent samples is involved.

Every octave source \(W'\ge W\) obeys \(W'\ge r^\alpha\). Apply Weaver's relative first-landing law at cutoff \(r\) to this same test at \(W\) and at \(W'\). The primary law has multiplicative error \(O((\log r)^{-c})\) and additive error \(O_B((\log r)^{-B})\) for each fixed \(B\), uniformly over tests. Positivity and elimination of its common functional give
\[
 \mathbf E_{W'}G_S(\operatorname{Pass}_M)
       \le 2\mathbf E_WG_S(\operatorname{Pass}_M)
                                  +O_B((J_0+1)(\log r)^{-B}).
\]
Here \(\log r\asymp\log W=Y^\eta\). Taking \(B=30\) makes the last term harmless in (3). This high-cutoff transfer is also the finite-boundary case of PR213's sparse-label estimate. [Weaver 12, §6, (15)](https://rstation.ai/problems/collatz/papers/12) · [PR213, relative sparse passage, (2) and (5)](https://github.com/GettysburgResearch/collatz/blob/de6384b4a232b996add4f5c620929d06a1982e90/research/astra-diagonal-frontier-20261127/mass/RELATIVE_SPARSE_PASSAGE.md)

For each fixed \(Y\) the set \(S\) is finite. Letting \(W'\to\infty\) yields \(\sum_{y\in S}\ell(y)\ll |S|Y^{-1+2\eta}\). At least half the targets therefore satisfy \(\ell(y)\ll Y^{-1+2\eta}\). Divide by (2). One may take \(\tau=(10\log_3(3/2)-2)\eta>0\). The cropped margins allow the same theorem, after integer rounding, for arbitrary real large octave endpoints.

## Future minima of a divergent trajectory

At an odd unit \(y\) which is a minimum of its entire forward trajectory, the own-height first-landing atom is precisely the limiting odd-source probability that the global minimum equals \(y\). Indeed every trajectory first arriving there stays at or above it afterward, and every trajectory with minimum \(y\) necessarily first enters \([1,y]\) there. The [fixed-barrier power tail and its source status](../coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md) therefore bound this atom by \(O(y^{-c_0})\) for one \(c_0>0\). On the future minima of one escaping ray the full cone density is bounded below by that of a fixed earlier ordinary unit. Hence a lower comparison \(\ell(y)\ge d(y)y^{-o(1)}\) even along some unbounded subsequence of those actual minima would exclude that ray. The known examples for (1) belong to the later-descending case. No argument here proves the comparison on the future minima, excludes divergent trajectories, or treats additional cycles.

## A growing uninterrupted climb after the selected root

The same power loss holds on roots which initially do behave as future minima for a positive multiple of \(\log y\) physical dates. More precisely, after further reducing the fixed \(\eta\), in every large octave there are \(\gg Y^{1-11\eta}\) such standard roots, still with the same exponent \(\tau=(10\log_3(3/2)-2)\eta\) in (1), for which
\[
          y<Ty<\dots<T^h y,\qquad
          h=\lfloor\eta\log_2Y\rfloor,\qquad
          T^h y\gg y^{1+\eta\log_2(3/2)}.                           \tag{4}
\]
To construct them, fix the old \(k\) and take the class \(z_0\bmod3^{k+1}\) such that \(2^h z_0-1\equiv-2^{-1}\bmod3^{k+1}\). At scale \(Y'=(3/2)^hY\), apply the cropped target-one floor to the class
\[
            y'\equiv 3^h z_0-1\pmod{3^{h+k+1}} .
\]
It is a ternary unit class since \(h\ge1\). Its modulus is \(O(Y^{(10+\log_2 3)\eta})\), so it lies below \((Y')^\theta\) on further reducing \(\eta\). For example, use the fixed cropped interval \([1.1Y',1.9Y']\) in the row-floor proof; its fixed ratio leaves positive margins in the same irrational-rotation count. The number of distinct odd \(y'\) there reaching one is \(\gg Y'/3^{h+k+1}\). Set \(z=(y'+1)/3^h\), which is an even positive integer, and \(y=2^hz-1\). For all large \(Y\), \(1.05Y<y<1.95Y\), by the exact identity \(y=(2/3)^h(y'+1)-1\). The map is injective and yields \(\gg Y/(2^h3^{k+1})\asymp Y^{1-11\eta}\) roots; their number is also \(O(Y^{1-11\eta})\) by the two fixed residue classes. The ternary class yields the same smaller standard predecessor and full-cone lower (2). Direct evaluation gives \(T^i y=3^i2^{h-i}z-1\) for \(0\le i\le h\); every departure up to the last has odd input, both endpoints are positive, and (4) follows. The endpoint is \(y'\), so every such root eventually reaches one.

Choose \(11\eta<1/20000\) and remove the same FS-016 exceptions. Repeat (3) and its single-test transfer at the higher cutoff. The main term \(|S|Y^{-1+2\eta}\asymp Y^{-9\eta}\) again absorbs both error contributions. This proves (1) and (4) together. Testing the absence of a future dip throughout these actual growing climbs therefore cannot substitute for the all-time minimum hypothesis.
