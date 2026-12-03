# Two distinct primes and their two exact square trajectories merge in pairs

**Proposed, conditional on the analytic inputs below.** The terminal rational argument and the paired binary mask have been independently reviewed. The named-target extension still requires separate review.

Use the shortcut map \(T\), its odd count \(Q\), and \(\nu=\log 2-(\log3)/2\). Fix \(0<\beta<1/20\) and let \(L=\log P\). There exist integers
\[
 t=\lfloor(1-\beta)L/\nu\rfloor,\quad j_*=\lfloor t/2-R\sqrt L\rfloor,
 \quad V=3^{j_*}2^{-t}P=P^{\beta+o(1)}
\]
with a fixed constant \(R\), and native dates \(b_1,b_2=O(\log V)\), such that the following holds on every sufficiently large octave. At least \(cV/\log V\) primes \(v\in[V,3V/2]\) each have at least \(cP/(V^2\log P)\) distinct prime lifts \(p\in[P,2P]\) satisfying
\[
 \begin{split}
 T^{t+b_1}(p)&=T^{b_1}(v),&
 Q_{t+b_1}(p)&=j_*+Q_{b_1}(v),\\
 T^{2t+b_2}(p^2)&=T^{b_2}(v^2),&
 Q_{2t+b_2}(p^2)&=2j_*+Q_{b_2}(v^2).                         \tag{1}
 \end{split}
\]
The prime sets for different \(v\) are disjoint. Both equalities are verified by finite paths. One can require the two coordinates' global minima to be preserved as well. Thus on each octave there are \(\gg P/(V\log V\log P)\) pairs of distinct primes that actually merge, with their exact squares also actually merging at the displayed relative clocks and grades.

Here \(v\) is a smaller *prime chosen on a separate physical grid*; it need not be a state of \(p\). Earlier [actual-descendant transfer](SQUARES_TO_SUBPOWER_ROOT_HEIGHTS.md) specifies a square target and many actual root dates, without requiring another prime or a counted merger of two independently based roots. The fixed simultaneous cell with both primes and both squares in the component of one remains open. The argument below imports the stated analytic theorems, including the ineffective subspace theorem.

## Native mask for a root and its square on the same odd binary input

For any fixed \(A>0\) and \(0<\eta<1/100\), consider all arms \(3^e x+d\) with \(0\le e\le A\sqrt{\log V}\) and \(0\le d\le\exp(A\sqrt{\log V})\), including \(x\) itself. There exist \(b_1=b_0=\lfloor\eta\log_2 V\rfloor\), \(b_2=2b_0+1\), and a mask of odd residue classes modulo \(2^{b_2}\) of density bounded below, on which all arms at \(x=v\) counted-fuse to the base by \(b_1\) and all arms at \(x=v^2\) counted-fuse to their base by \(b_2\). Counted fusion includes equality of effective grades, where the starting power \(e\) contributes to the effective grade.

Use the [binary all-arm supply](https://github.com/GettysburgResearch/collatz/blob/effd0e1a71c3d34f39ef8698316e0d3778ad483b/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md) on the linear base through \(b_0\). It applies also with the first bit prescribed odd: after one tick each arm is an odd power of three times the unread cofactor plus a nonnegative intercept in the same rectangle with enlarged fixed constant. The base is among those arms. This gives an odd-input mask of some fixed positive probability \(p_0\).

On odd \(v\), the input \(v^2\) has bounded Haar upper density for binary tests, by the four-root calculation. The [simultaneous subgaussian grade scan](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) over every square arm through \(B=b_0+1\) costs at most \(p_0/2\) if its tolerance is a sufficiently large fixed multiple of \(\sqrt{\log V}\). For an exponent range wider than \(\sqrt B\), split it into a fixed number of groups of width \(\sqrt B\), applying the same Haar test to the odd multiple of the base at each group origin. All prefix grades of all square arms on the remaining set are within \(C\sqrt{\log V}\) of half the raw time. Their internal additive intercepts are then bounded by \(\exp(C'\sqrt{\log V})\), by multiplying along each suffix and summing the positive affine recurrence. Both the linear mask and this square test depend on the first \(b_0\) bits of odd \(v\), since those determine \(v^2\bmod2^{b_0+1}\).

Fix a surviving prefix and let \(v^2=2^B w+r\), \(0\le r<2^B\). A square arm after \(B\) dates has slope \(3^{a_i}\) in \(w\), with \(a_i=e_i+Q_B(3^{e_i}v^2+d_i)\) in an interval of length \(O(\sqrt{\log V})\). Put \(a_0=\min_i a_i\) and \(w'=3^{a_0} w+\lfloor3^{a_0}r/2^B\rfloor\). Each current state has the form \(3^{a_i-a_0}w'+D_i\), with \(0\le D_i\le\exp(C''\sqrt{\log V})\). Indeed the rounding loss is at most \(3^{a_i-a_0}\), the internal intercept was just bounded, and the initial \(d_i\) gets multiplied by \(3^{Q_B}2^{-B}\le\exp(-\nu B+O(\sqrt{\log V}))\). The residual \(D_i\) is an integer fixed on this prefix.

Conditional on \(v=v_0+2^{b_0}u\), \(w=v_0u+2^{b_0-1}u^2+\text{constant}\) permutes all dyadic residues of \(u\), by its odd divided differences. The same is true of \(w'\). A second use of the binary all-arm supply for the next \(b_0\) dates now fuses the full residual square rectangle, including the continued base. Its conditional lower probability is fixed uniformly over the retained prefixes. Adding back \(a_0\) gives equality of original effective grades. This proves the paired mask. The extra bit in the stated modulus accommodates both clocks.

## Narrow positive prime fibres

Write \(A_*=3^{j_*}2^{-t}\). For each \(V\le v\le3V/2\) take
\[
       I_v=\{p:v\le A_*p<v+1/(4V)\},\qquad
       M=|I_v|=P/(4V^2).
\]
These disjoint intervals lie in the large octave. Every such fibre contains \((1+o(1))M/L\) primes uniformly by short-interval PNT; partition lengths above \(P^{.99}\) into equal subintervals of order \(P^{.97}\) first. On it \(0\le A_*^2p^2-v^2<1\). The square-base interval is a fixed positive fraction of the corresponding unit square-coordinate fibre. [PR225's individual-fibre square grade and intercept proof, §§1–4](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) therefore gives on each \(I_v\), except at most \(\rho M/L\) primes for any prescribed fixed \(\rho>0\) by enlarging \(R\),
\[
 T^{2t}(p^2)=3^f v^2+D,\quad f=Q_{2t}(p^2)-2j_*\in[0,C_R\sqrt L],
 \quad 0\le D\le e^{C_R\sqrt L}.                              \tag{2}
\]
Here the physical terminal exponent of that one-arm proof is \(2\beta\), the baseline grade is \(2j_*\), and its initial and later test constants are uniform for \(v\) in the indicated interval. Decreasing \(2\beta\) below \(.1\) only improves its high-grid margins. The pre-cut square states are \(\gg P^{2\beta-o(1)}\).

For the linear arm, its phase in one narrow fibre stops varying even by one once its projected root size falls below order \(V^2\). We estimate the remaining tests over the *prime sites* \(v\), separately in every specified odd binary residue class \(r\bmod 2^b\), \(b\le .04\log_2 V\). Denote by \(W\asymp V/2^b\) its ordinary population and normalize counts of pairs \((v,p)\) by \((W/\log V)(M/L)\). The denominator is of this order, with absolute lower constant, by Thorner–Zaman (3.2) at bounded radical 2, a fixed proportion interval and \(2^b\le V^{.04}\), and the individual-fibre count for \(p\). The fixed small moduli follow from the ordinary progression PNT. [Thorner–Zaman, Corollary 3.1 and (3.2)](https://arxiv.org/pdf/2108.10878)

## The sparse linear grids

At root date \(s\ge L/5\), let \(g\) be a prospective grade, \(m=j_*-g>0\), \(w=t-s\), \(\theta=2^w/3^m\). We will use only \(|g-s/2|\le R\sqrt L/2\), \(m\ge\tfrac12L^{1/5}\), \(w\ge c_R\sqrt L\), all with fixed \(R\). Then
\[
 \log\theta=\nu w+(g-s/2+t/2-j_*)\log3\ge\nu w+(R/2)(\log3)\sqrt L.
\]
For any set of density \(d\) modulo \(2^h\), where \(h\le c\min(L,w,m)\), the normalized pair count for the linear test \(\lfloor3^g2^{-s}p\rfloor\) is
\[
 \ll_\beta {L\over\min(L,m)}d+O_{N,R,\beta}(L^{-N})                   \tag{3}
\]
for every fixed \(N\). All multiplicative constants, the allowable \(c>0\), and the lower denominator constant are independent of \(R,r,b\).

Partition the relative coordinate \(A_*p-v\in[0,1/(4V)]\) into \(H=\max(1,\lceil\theta/V\rceil)\) equal bins. Each bin at each \(v\) contains at most \(C M/(HL)\) primes by Brun–Titchmarsh on an ordinary interval. In fact \(M/H\gg\min(M,2^s3^{-g})\gg P^{c_\beta}\) since \(s\ge L/5\). Within a bin the test is covered by two translates of the same residue set for \(\lfloor\theta v+u\rfloor\), with a fixed real \(u\) for that bin. This upper step avoids any equidistribution assumption about the shifted high prime in a sparse set of bins.

For the site variable, write \(v=r+2^b n\). For each odd sieve modulus \(q\) the multiples of \(q\) form one progression of \(n\) with step \(q\). For a nonzero Fourier index \(l\), its rotation frequency is
\[
                      {l q 2^{w+b-h}\over 3^m}.                       \tag{4}
\]
Uniformly for \(lq\le\exp(c_1\min(m,L))\), with sufficiently small fixed \(c_1\), this is a noninteger and its distance to the nearest integer is at least \(P^{-\zeta}/(2lq)\) for each fixed \(\zeta>0\) and sufficiently large \(P\). To verify the latter, take \(x=lq2^{w+b-h}\), \(y=3^m n'\) where \(n'\) is the nearest integer in (4). Our choices give \(w+b-h\ge0\), \(lq<3^m\), and (4) tends to infinity uniformly. The unreduced integer vector has norm at most \(P^{C}\) for one fixed \(C\). At infinity use the forms \(x-y,y\) and at 2 and 3 use \(x,y\). The product of the six absolute values is at most \(2 lq\,\|(4)\|_{\mathbb R/\mathbb Z}\), since the two finite contributions are at most \(1/(2^{w+b-h}3^m)\). If the asserted separation fails infinitely often, Schlickewei's subspace theorem with, for example, exponent \(\zeta/(2C)\) puts those vectors in finitely many rational lines. As \(y/x\to1\) uniformly they must eventually lie on the diagonal, contrary to nonintegrality. This uses the integer-vector version, so no primitivity of \((x,y)\) is required. [Schlickewei's theorem, Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf)

For detail on the quantitative choices let \(d_0=\min(m,L)\), \(J=\lfloor e^{a d_0}\rfloor\), Selberg level \(D=\lfloor e^{a d_0/4}\rfloor\), with \(a<\min(c_1/4,\beta/100)\). Reduce \(c\) so \(2^h\le J^{1/10}\) and \(c\log2<\nu/2\). For \(q\le D^2\), the normalized geometric sum up to frequency \(l\le J\) on its progression is \(O(l q^2 P^{\zeta}/W)\). Take \(\zeta<\beta/10\). Erdős–Turán, followed by a union over the \(2^h\) cells, gives error \(O(e^{-a d_0/2}+P^{-\beta/3})\), uniformly in the phase translate. Thus the number of passing multiples is \((W/q)(d+O(e^{-a d_0/2}+P^{-\beta/3}))+O(1)\). The odd Selberg square as in the [earlier prescribed-prefix estimate](SQUARES_ALONG_THE_ACTUAL_ROOT.md#the-square-calculation-after-a-growing-prescribed-prefix) gives a signed main factor \(O(1/\log D)=O(1/d_0)\), total error \(O_N(W L^{-N})\), since \(d_0\gg L^{1/5}\) and \(D^2 L^2/W\) saves a power. Normalize by \(W/\log V\), sum over bins with weight \(O(1/H)\), and obtain (3).

## Reaching the final ternary grade exactly

The initial \(s_0=\lfloor L/4\rfloor\) bits of \(p\) have bounded Haar upper domination in *every* \(I_v\) by Brun–Titchmarsh. The grade scan and polynomial intercept reset of PR225 §§3–4 now apply with (3) to all prospective root groups, including all current fractional parts in the affine offsets. We explain how to end this scan, since its remaining denominator in (4) can vanish.

While \(w=t-s\ge 10R\sqrt L\), take blocks \(h=\lfloor c'\min(L,w)\rfloor\), with a sufficiently small \(c'\). Throughout the tested grade band \(|g-s/2|\le R\sqrt L/2\) one has \(m\ge w/3\) here. Split grades into groups of width \(\lceil\sqrt h\rceil\). The multiplicative factor in (3) is \(O_\beta(1+L/h)\). Its logarithm adds only \(O_\beta(1+\log(L/h))\) to the squared block-tolerance budget in the cited scan. Thus the sum of all tolerances is \(O_{\beta,\rho}(1+\sqrt{\log(2+R)})\sqrt L\), by the same convergent geometric series. The per-group additive errors remain negligible. Use the polynomial intercept resets at each end (enlarge the Haar log-saving exponent to absorb the extra factor \(L\) in (3)). Choose \(R\) sufficiently large that the early grade deviations stay below \(R\sqrt L/4\) and the root exception is at most \(\rho\) of the normalized pair count. The final early block leaves \(w\) between \(8R\sqrt L\) and \(10R\sqrt L\) for large \(P\).

Now test successive fixed blocks of length \(h_0=\lfloor L^{.18}\rfloor\), as long as the observed grade at the start satisfies \(g<j_*-L^{1/5}\). Stop the deterministic testing schedule at its first boundary with \(w\le R\sqrt L\). To cover the true choice before following it, test all prospective groups intersecting this lower-grade range, using the least included grade and grouping widths \(\lceil\sqrt{h_0}\rceil\); also test all resets on their candidate integer grades. On this range (3) applies. The \(O_R(\sqrt L/h_0)\) blocks and polynomially many groups and resets cost \(o(1)\) of the normalized pair count by using grade tolerances \(C\sqrt{h_0\log L}\) and sufficiently high log-power reset savings. Their total allowed grade deviation is \(O_R(\sqrt{L\log L/h_0})=o(\sqrt L)\). If the grade had never reached \(j_*-L^{1/5}\) by the scheduled last boundary, its lower bound \(s/2-R\sqrt L/3\) there would exceed \(j_*\). Therefore at some boundary with \((R/2)\sqrt L\le w\le10R\sqrt L\) it has reached that lower threshold. The physical intercept at this boundary is at most \(L^D\) for a fixed \(D\). All tests and conclusions concern normalized counts on *each* odd low-bit site class, independently of the class and the eventual mask.

If \(g\ge j_*\), no further lower-grade argument is needed. Otherwise \(1\le m=j_*-g\le L^{1/5}\). The current state is
\[
 x=2^wv/3^m+z,\qquad
 z=E_s(p)+2^w(A_*p-v)/3^m\in[0,L^D+1].
\]
The numerator of \(z\) in denominator \(3^m\) is a nonzero positive integer, since \(3\nmid v\). The actual state and this positive rational have the same first \(w\) binary parities. Every positive rational state descended from \(z\) has denominator dividing \(3^m\) and size at least \(3^{-m}\); each odd step cancels one factor three until the denominator is one. If fewer than \(m\) odd steps occur in the \(w\) ticks, then the real product identity gives
\[
       2^w 3^{-m}\le (L^D+1)(3+3^m)^m .
\]
This would force \(w=O(\log L+m^2)=o(\sqrt L)\), a contradiction. Thus \(Q_t(p)\ge j_*\). The remaining at most \(10R\sqrt L\) ticks imply \(Q_t(p)-j_*=O_R(\sqrt L)\) and \(E_t(p)\le e^{C_R\sqrt L}\). Since \(0\le A_*p-v\le1/(4V)\), the true state belongs to the desired root rectangle on \(v\). Root states preceding this cut exceed \(V^{1-o(1)}\), by the early grade bounds and by halving at most \(10R\sqrt L\) times at the end.

## Simultaneous physical mergers

Fix an absolute small \(\rho\) using the pair denominator lower bound. First obtain the root and square grade and intercept tolerances, with fixed \(R\) as above, on each admissible low-bit class; then fix \(A\) large enough for the two rectangles and form the paired fusion mask with \(\eta\) small and \(2^{b_2}\le V^{.04}\). On every passing class (3) and the grade proof give the stated small root loss; (2) has small square loss on every individual fibre. Summing only over the passing classes, the joint bad loss is less than half their prime-pair population. Each \(I_v\) contains \(O(M/L)\) primes, so at least \(c V/\log V\) distinct sites retain at least \(c M/L\) good prime partners. The two counted masks give both calendar identities (1).

To retain both global minima, remove sites \(v\) with \(m(v)\) or \(m(v^2)>V^{1/2}\), which cost \(o(V/\log V)\) by the [finite prime and prime-square moments](FULL_PINNED_SQUARE_MOMENT.md). At all other retained sites the orbit prefixes of \(v,v^2\) to their stated mergers stay above \(V^{1/2}\) by halving, and the high prime prefixes do also by (2) and the preceding root bounds. Both minimum equalities follow from the common suffixes.

## Assigning one named target at the smaller prime

For any fixed \(y\ge1\) coprime to three one can require *either* the two primes *or* their two squares to reach \(y\), in addition to (1) and both minimum equalities. One may also require first entry into \([1,y]\) at \(y\) in the chosen coordinate. This requires choosing the tolerances above in terms of \(y\).

Here is the per-class lower bound which avoids comparing a target's possibly tiny mass with the mass of the joint fusion mask. Fix \(b\le\eta_0\log_2 V\), for sufficiently small absolute \(\eta_0>0\), and any odd site residue \(v=r+2^b n\). In this class at least \(c_y V/(2^b\log V)\) primes on any fixed compact relative subinterval of the octave have the chosen target property, with constants independent of \(r,b\). Bounded small \(b\) can be refined by a bounded number of extra bits first. For the root consume its first \(b\) bits and for its square the first \(b+1\). The continued states as polynomials in the remaining consecutive cofactor \(n\) are respectively
\[
 3^{q_1}n+c_1,\qquad 3^{q_2}(rn+2^{b-1}n^2)+c_2 ,
\]
where \(q_1=Q_b(r),q_2=Q_{b+1}(r^2)\), and \(c_i\) is the appropriate nonnegative endpoint at the residue. Both maps permute dyadic residues by their odd divided differences. In the selected fixed relative window on \(v\), their positive real sizes \(X\) are respectively \(V^{1+O(\eta_0)}\), \(V^{2+O(\eta_0)}\), and varying \(n\) by a fixed relative factor sweeps a fixed relative range of these sizes. This follows also by viewing the state as \(3^{q_i}v^i/2^{b+i-1}+E\) with \(E\le(3/2)^{b+1}\).

Use individual target fibres for the *exact* continued polynomial, with terminal scale \(Y_0=V^{.05+o(1)}\): at size \(X\), take its residual clock \(\lfloor(\log X-.05\log V)/\nu\rfloor\) and grade baseline half this clock less \(R'\sqrt{\log V}\). On each full terminal unit fibre, the real \(v\) length is \(\asymp V/Y_0\), the cofactor length is \(H\asymp V/(2^b Y_0)\), and (3.2) of Thorner–Zaman gives \(\asymp H/\log V\) primes in the specified original class. Constants in this count are uniform. The initial \(\lfloor(\log V)/4\rfloor\) additional dyadic cofactor bits have bounded Haar upper density by Brun–Titchmarsh. In the later linear grids, projected state size \(Z\) gives continuous image length \(\asymp Z/Y_0\) and a constant inverse Jacobian. In the quadratic grids the inverse Jacobian varies relatively by \(O(1/Y_0)\). In both cases when using the continuous grid, the incomplete periods cost the usual \(O(\exp(-c_{R'}\sqrt{\log V}))\), from the lower terminal grade buffer. On multiples of each odd sieve modulus \(q\) for the original prime, the cofactor follows one progression; endpoint cost after normalization is \(O(q/H+q2^b Z/V)\). For the linear polynomial this saves a power throughout after the initial block, since \(Z/V\ll V^{-\nu/5+O(\eta_0)+o(1)}\). For the quadratic polynomial use this calculation only for \(Z<V^{.7}\). At \(Z\ge V^{.7}\), the leading coefficient \(\theta\) after the prospective grade multiplier satisfies \(\theta\le V^{-\nu/5+O(\eta_0)+o(1)}\) and \(H^2\theta\asymp Z/Y_0^2\gg V^{.5}\). Thus the quadratic second-derivative and odd Selberg calculation in the [early-root proof](SQUARES_ALONG_THE_ACTUAL_ROOT.md) gives the same arbitrary-grid upper bound on *each* fibre, relative to \(H/\log V\). Here \(\eta_0\) and the fixed sieve level exponent can both be chosen with strictly positive power margins. The finite number of initial and geometric later blocks in scale \(\log V\), their total diffusive grade budget and their resets are uniform over all the permitted polynomials.

It follows by PR225's single-coordinate [target-uniform all-arm and first-entry argument](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) that \(\gg_y Y_0\) individual terminal sites each retain \(\gg H/\log V\) primes of the specified original class. Its terminal site supply applies on a fixed compact relative interval as in the three-factor moving-target proof. All states preceding the cut exceed the fixed \(y\). This proves the per-class lower bound, for each coordinate individually.

Take the paired-mask bit fraction small enough for this bound, and choose the earlier root and square losses \(\rho\) less than a sufficiently small multiple of its \(c_y\). This order is possible because \(c_y\) is independent of the mask and the high-lift grade constants. Summing the losses on the selected low-bit classes retains a positive proportion of sites with the named target and the claimed number of good lifts. The named target can be different in the two *alternative* conclusions. This proof does not combine two separately positive per-class lower bounds.
