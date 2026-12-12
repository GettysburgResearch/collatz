# The full grade and landing point in every smooth progression, at the entropy threshold

**PROPOSED. Written consequence of [FLOW](FLOW.md), including its cited assumptions.** The comparison is in total variation of the **entire pair**, without smoothing the grade or the terminal integer. It includes arbitrarily large fixed powers of three relative to the cofactor length, every individual starting residue, arbitrary translated windows, and a sharp threshold up to a fixed logarithmic margin.

Let \(S\supset\{2,3\}\) be a fixed finite set of primes. Put \(L=\log V\to\infty\). Take positive odd integers \(a\le V^C\) with the part outside \(S\) equal to \(V^{o(1)}\). For an arbitrary integer \(B\ge1\) and any \(0\le r<a\), let
\[
 X_r=B+a v+r,\qquad X_*=B+a v+u
\]
where \(v,u\) are independent uniform integers on \([0,V),[0,a)\) respectively. Thus \(X_*\) is uniform on the entire translated interval of length \(aV\). Write \(C_j(x)=(Q_j(x),T^j x)\) for the actual shortcut grade and endpoint, and \(\nu=\log 2-\frac12\log 3\). Then for each fixed \(\delta>0\),
\[
 d_{\rm TV}(\mathcal L(C_j(X_r)),\mathcal L(C_j(X_*)))
   \longrightarrow
       \begin{cases}
           0,&j\ge (\log a)/\nu+\delta L,\\
           1,&0\le j\le (\log a)/\nu-\delta L .
       \end{cases}                                                       \tag{1}
\]
The convention is maximum TV distance one. Any sequence of the indicated parameters is allowed. No convergence or divergence hypothesis is imposed on the integer trajectories.

For comparison, PR229's [source-residue transfer](https://github.com/GettysburgResearch/collatz/blob/de94a9c561bf97849b3d829653ceb452f476a406/research/pursuit-20261211/symbolic/Symbolic63Transfer.md) treats the sharp observation threshold on **average** through the binary horizon and a smaller pointwise range with an inverse-logarithmic rate. The timing constants agree since \(\nu=(1/\log_2 3-1/2)\log3\). [PR225, local progression laws](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) treats every odd modulus sufficiently small depending on the logarithmic accuracy. Our time can exceed the entire binary horizon, at the price of a qualitative limit and the smoothness restriction.

## Late comparison

Pass to any subsequence with \(\log a/L\to A\). Fix \(0<\beta<\min(1/2,\nu\delta/4)\) and set
\[
 s=(A+\beta)/\nu,\quad n=\lfloor sL\rfloor,\qquad
 Z(x)=(Q_n(x)-n/2)/\sqrt L .
\]
Both populations have the same \(N(0,s/4)\) limit and satisfy
\[
             0\le T^n x-3^{Q_n(x)}2^{-n}x\le L^D                       \tag{2}
\]
with probability tending to one for some finite \(D\), by FLOW §§3–4. This is direct for \(X_r\). For \(X_*\) use unit spacing, log length \((1+A+o(1))L\) and time fraction tending to \(s/(1+A)<1/\nu\). The bound on the affine residual there uses the finite partition and polynomial residual estimate alone, without any upper or lower assumption on \(B\).

Fix a bounded grade bin \(I=[u_0,u_0+\epsilon)\), \(0<\epsilon<1\), and write
\[
   k=\lceil n/2+u_0\sqrt L\rceil,\quad D_0=3^k2^{-n},\quad
   b(x)=\lfloor D_0 x\rfloor,\quad
   Y=D_0 aV=V^{1-\beta+o(1)}.
\]
For either population the base \(b\) is within \(o(1)\) in TV of the **same** uniform integer population on \([D_0 B,D_0 B+Y)\). Indeed each full cell contains \(1/(D_0 a)+O(1)=V^{\beta+o(1)}\) consecutive cofactor positions for \(X_r\), and \(1/D_0+O(1)\) consecutive integers for \(X_*\). There are at most two clipped cells.

The argument of FLOW (11) gives, for every moving test \(|H|\le1\),
\[
   \mathbb E[H(b(x)){\bf1}_{Z(x)\in I}]
     = p_I\,\mathbb E_{\rm unif} H(b)+o(1),\qquad
     p_I=\Pr(N(0,s/4)\in I),                                             \tag{3}
\]
where the right side uses that same uniform base law. In detail, back off the observed time to \(n'=\lfloor(s-\sigma)L\rfloor\), \(0<\sigma<s\). Inside each full cell the available ordinary log width is \((A+\beta+o(1))L\) for either population, while the cofactor log length in the restricted population is \((\beta+o(1))L\). The backed-off time is strictly precritical for both. FLOW's normal limit on each cell therefore applies with the same normalization, uniformly by the subsequence criterion. On each full source population the centered grade change over the removed time, divided by \(\sqrt L\), converges to \(N(0,\sigma/4)\). Excluding a small neighborhood of the bin endpoints and then letting \(\sigma\downarrow0\) restores (3).

On that bin and (2) the pair at time \(n\) lies among
\[
      (k+e,\ 3^e b+c),\qquad
  0\le e\le \epsilon\sqrt L+1,\qquad 0\le c\le 3^{\epsilon\sqrt L+1}+L^D+1 .  \tag{4}
\]
Choose \(h=\lfloor c_0 L\rfloor\) with \(0<c_0<\min(\delta/2,(1-\beta)/(2\log2))\), so \(j\ge n+h\). With failure probability \(O(\epsilon)+o(1)\) under the common uniform base law, all arms of (4) have **the same grade and state at date** \(n+h\), counting the indicated initial grades. This is the [PR222 mixed-family estimate](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate) exactly as in FLOW §5. Its failure is a binary-prefix event, so an arbitrary translated base interval costs just \(O(2^h/Y)\) extra. If a possible base is zero, discard that one base at cost \(O(1/Y)\).

Apply (3) to the bad-base indicator. The error for that bin in each true population is \(O(\epsilon)p_I+o(1)\). On the other bases, any test of the final pair is read by continuing the single reference pair \((k,b)\) from (4) for \(j-n\) steps, adding its grade to \(k\). Apply (3) again to this test, which is identical in the two populations. Thus the expectation difference restricted to the bin is \(O(\epsilon)p_I+o(1)\) for bounded tests, including tests chosen after seeing the parameters. Sum over finitely many bins on a fixed bounded window. Let \(\epsilon\downarrow0\) and then enlarge the window by the normal tail. This proves the first line of (1).

## Early separation

Again pass to a subsequence, this time with \(j/L\to s'\ge0\) and \(\log a/L\to A\). Under the **unrestricted** population we have \(Q_j=j/2+o_{\Pr}(L)\) and (2) at time \(j\), by the same precritical argument. If \(s'=0\) use the native binary horizon directly. Hence with probability tending to one,
\[
                   2^j3^{-Q_j}\le a V^{-\nu\delta/2}.
\]
For each fixed output pair \((g,y)\) in that event, (2) confines all contributing ordinary inputs to a real interval of length at most \(L^D2^j3^{-g}\). The restricted population has at most \(V\) possible output pairs. Their union therefore has unrestricted probability at most
\[
           o(1)+\frac{V(1+L^D aV^{-\nu\delta/2})}{aV}=o(1),
\]
since this range of times requires \(a\ge V^{\nu\delta}\). The second line follows.

## Retaining high input digits

The first line remains true jointly with the index of the cofactor block of length \(\lfloor V^\alpha\rfloor\) containing \(v\), for every fixed \(0<\alpha\le1\). Apply it separately in each full block, translating \(B\) by its starting cofactor times \(a\). The modulus is still at most a fixed power of the new cofactor length, and the part outside \(S\) is still subpolynomial in that length. The timing inequality still holds. The last clipped block costs \(o(1)\) when \(\alpha<1\). This improvement uses the uniformity in the translated interval and says nothing about a single cofactor with no averaging.
