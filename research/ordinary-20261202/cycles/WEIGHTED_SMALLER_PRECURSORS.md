# A weighted three-sum bound for smaller precursors and ternary leaves

Let \(s>1,M,p\) denote the minimum odd state, maximum odd state and least odd period of one positive ordinary cycle.

* If \(M\le3.01s\), more than \(p/256\) distinct positive odd integers below \(s\) enter the cycle in one odd step. Each has a distinct positive odd ancestor divisible by three, at most \(301s/300\), one or two more odd steps back.
* If \(M\le3s\), more than \(p/192\) such one-step precursors occur. All their designated ternary-multiple ancestors are strictly below \(s\). In particular more than \(p/96\) distinct positive odd integers below the least cyclic odd state lead into the cycle in at most three odd steps.

The previous argument gave more than \(p/16384\) one-step precursors for the larger strip by discarding columns with exceptional tag patterns. The estimates here keep all columns and charge the actual average frequency of an exceptional tag pair. The all-height conclusions use the [rank chart and the integer triple-sum property](../coordinator/MANY_SMALLER_PRECURSORS.md), the [finite clock exclusion](LONG_CLOCK_EXCLUSIONS.md), the [all-height logarithm estimate](../square/WOODS_ALL_HEIGHT_AUDIT.md) and their stated external inputs. [Exact rational checks](check_weighted_precursors.py)

## A dual bound for unequal tag-pair frequencies

Let \(C\) be a binary \(B_3\) code with \(K\) words and \(k\) coordinates. Distinguish \(t\) disjoint ordered pairs of coordinates. The three ordinary values on a pair are \(00,10,11\) and the exceptional value is \(01\). Let \(j(w)\) count exceptional pairs of a codeword and \(\bar j\) its average over the uniform code. Then
\[
 3\log_2 K\le \log_2 6+r k-d t+c\bar j,\qquad
 r=\log_2(16/5),\quad d=2r-\log_2(243/31),\quad
 c=6\log_2(31/18).                                                    \tag{1}
\]

For a probability law \(\mu\) on the cube let \(E(\mu)=\int|\widehat\mu|^6\) on the coordinate torus with normalized Haar measure. For the uniform law of the code, \(E(\mu)\le6/K^3\), since a triple sum has at most six ordered realizations. Let \(\nu\) be the product of the fair singleton laws and the uniform three-vertex law on each distinguished pair. For one local factor with characteristic function \(f\), the coefficient at \(x\) in the dual pairing
\[
 D(x)=\int e^{2\pi i\langle x,\theta\rangle}\overline{f(\theta)}|f(\theta)|^4\,d\theta
\]
is the probability that three independent symbols minus two independent symbols equal \(x\). For a singleton its value at zero or one is \(10/32=5/16\). For a pair its value on each of the three ordinary vertices is \(31/243\), while at the exceptional fourth vertex it is \(18/243\). These are exact counts out of \(3^5\) on a pair. In particular \(E(\nu)=(5/16)^{k-2t}(31/243)^t\), by averaging \(D\) over \(\nu\).

The analogous dual integral with \(\widehat\mu\) in the first position equals \(E(\nu)\,\mathbb E_\mu(18/31)^{j(w)}\) by the product form of \(\nu\). Hölder bounds its sixth power by \(E(\mu)E(\nu)^5\). Jensen's inequality for the convex function \(x\mapsto(18/31)^x\) gives
\[
 E(\mu)\ge E(\nu)(18/31)^{6\bar j}.
\]
This proves (1) for arbitrary correlations among the exceptional positions.

## The calendar and the effective margin

By the finite exclusion we may take \(z=\log_2s\ge 2^{27}\). Write \(l=\log_2p\), \(\rho=A/p\) for the whole native division clock, \(\gamma=\log_23\), \(e=2-\rho\), \(v=1/8\) and \(W=\lfloor p/l^6\rfloor\). Keep the \(K=W+1\) offsets of the earlier triple-sum proof. It established uniqueness of actual integer triple sums on this window at every fundamental base throughout the larger strip \(M\le3.01s\). At any starting rank, agreement of code sums on the next \(n=\lceil(z+4)/\gamma\rceil+1\) dates implies agreement of the actual integer sums by the same dyadic modulus and diameter bound.

For \(R=3.01\) choose \(m=3073\), and for \(R=3\) choose \(m=666\). Set \(\beta=\{m\rho\}\) and \(a=v-10^{-8}\). All variable dates lie in the half-open phase interval \(I=[a,a+\beta)\). Indeed the correction to a folded label's rank angle and \(W/p\) are each smaller than \(10^{-9}\) by the earlier period bounds on this tail. Below the lower endpoint all window labels are below \(2s\) and have tag one. Above the upper endpoint all fundamental labels exceed \(Rs\) and have tag two. Wrapped labels are twice initial tag-one labels. The strict upper margin follows from \(\beta>\log_2(R/2)+3\cdot10^{-8}\), checked for both choices of \(m\).

Keep all \(k\) dates in \(I\), allowing constant dates inside it. Pair each date before the last with its successor whenever its phase is in \([a+e,a+\beta)\). These are winding-two steps, and the next phase is in \([a,a+\beta-e)\). The pairs are disjoint since \(\beta<2e\). Their start arc has length \(\eta=\beta-e=\{(m+1)\rho\}\). By the circle-rotation discrepancy proof for arcs of an exact rotation length,
\[
               k\le\beta n+500,\qquad t\ge\eta(n-1)-500.                 \tag{2}
\]
For detail, the error for an arc of length \(\{h\rho\}\) is at most the oscillation of \(\sum_{i<h}\{x+i\rho\}\). At length 53 that oscillation is at most seven by comparison with the translated \(84/53\) grid. For \(3074=58\cdot53\) the bound is 406 and removing one summand costs at most one. For 666 and 667 use twelve blocks of 53 plus at most 31 summands. [Grid and discrepancy argument](../coordinator/EVERY_CYCLE_ODD_SPREAD.md)

Let \(\delta\) be the fraction of actual cycle departures of valuation three. Average the starting rank uniformly around the full circuit. Each fixed column sees on average \(n\delta\) such departures in its \(n\) dates, so there is a base with \(\bar j\le n\delta\) on the matched pairs of all \(K\) columns. A pair of tags \(01\) there has actual valuation \(2+\log_2(2/1)=3\), including on unwrapped columns. The integer triple-sum property makes these \(K\) columns a binary \(B_3\) code.

The all-height logarithm estimate gives \(s<2p^{5.054324}\). Also \(l<z\) from the unconditional strip bound. From \(K>p/l^6\), (1) and (2), a hypothetical upper bound \(\delta\le1/D\) would give
\[
 \frac{3(z-1)}{5.054324}
 <18\log_2z+\log_2 6+
   (r\beta-d\eta+c/D)\left(\frac{z+4}{\gamma}+2\right)
   +(r+d)500+d\eta .
\]
The [checker](check_weighted_precursors.py) uses outward rational logarithm bounds and \(\log_2z\le27+(z-2^{27})/2^{26}\). For \((R,D)=(3.01,256),(3,192)\) respectively, the left side exceeds the upper bound for the right side at \(z=2^{27}\) by more than 4,339 and 4,224 bits. Its slope is larger by more than \(1/25000\). This proves the frequency claims.

## Distinct ternary leaves

Consider any valuation-three departure \(x\mapsto w=(3x+1)/8\). Then \((8s-1)/3\le x\le3.01s\). Its cycle predecessor has valuation one since an exponent of at least two would place that predecessor above \(3.01s\). Thus \(u=(2x-1)/3\) is the preceding odd state and \(x\equiv2\pmod3\). The number \(y=(x-1)/4\) is odd, is one modulo three, and satisfies \(3y+1=2w\). It lies in \([(2s-1)/3,(Rs-1)/4]\), strictly below \(s\).

The predecessor of \(u\) has valuation one or two, since \(u\ge(16s-5)/9\). If that valuation is two, \(u\equiv1\pmod3\) and
\[
     b=(u-1)/2=(x-2)/3
\]
is an odd multiple of three. It satisfies \(3b+1=4y\). If the valuation is one, the older odd state is \(v_0=(2u-1)/3=(4x-5)/9\). Its own predecessor can have neither valuation one, which would lie below \(s\), nor valuation at least three, which would lie above \(3.01s\). These inequalities use \((32s-19)/27\le v_0<(4\cdot3.01/9)s\) and the finite lower bound on \(s\). Therefore \(v_0\equiv1\pmod3\), and
\[
          b'=(v_0-1)/2=(2x-7)/9
\]
is an odd multiple of three with \(3b'+1=2b\). All the displayed states are positive and the indicated odd transitions have exactly their stated valuation. In both cases the designated leaf is at most \(Rs/3\), strictly less than \(s\) when \(R=3\). No odd cycle state is divisible by three. The one-step precursors enter the cycle at distinct \(w\) because the native map permutes the odd cyclic sites. Any two designated leaves have distinct first cycle entries as well. Their ternary residues distinguish them from every designated \(y\).
