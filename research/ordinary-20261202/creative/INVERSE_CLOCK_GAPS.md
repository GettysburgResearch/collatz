# A lower bound on approximation to the inverse clock

Let a nontrivial positive ordinary Collatz cycle have least and greatest odd sites \(s,M\), primitive odd period \(p\), and total valuation \(A\). Suppose \(M<3s\). Put \(q=A-p\), let \(wq\equiv1\pmod p\), and denote distance to the nearest multiple of \(p\) by \(\|\cdot\|_p\). Then
\[
       b\,\|bw\|_p>2^{-23}p^{5/6}\qquad(1\le b\le p^{1/16},\ b\in\mathbb Z).       \tag{1}
\]
In particular, if \(p_-\) is the denominator of the previous convergent to \(\log_2 3\) before the convergent \(A/p\), then **both** \(p_-\) and \(p-p_-\) exceed \(2^{-23}p^{5/6}\). The hypothesis still allows the preceding denominators of a bounded-partial-quotient segment. There are no probabilistic assumptions about the tags.

The [all-height rank result](../coordinator/EXTREME_RANK_MASKS.md) supplies \(1\le k\le15\) for the maximum's displacement, \(p>2^{33,554,432}\), \(p^2/s<1\), \(M>2.94s\), and the elementary \(s<2^{175}p^{5.59}\). These use the [finite proof](LONG_EXACT_FOUR.md), direct ordinary convergence verification below \(2^{71}\), and the [elementary cubic clock bound](../coordinator/ELEMENTARY_CYCLE_CLOCK.md). The positive product identity gives \(0<A/p-\log_2 3<1/(2s)\), so Legendre's criterion applies and the convergent determinant gives \(w\equiv\pm p_-\pmod p\).

## A long ordinary stretch has a one-sided bound

Fix \(b\) in (1). In the [shared rank chart](RAW_TERNARY_CHART.md), put the new cutoff \(L'=S_{p-q-16b}\), exactly \(16b\) ranks below \(2s\). It lies in the shared octave since \(16b\ll p\) and \(q/p\in(.58,.59)\). Write \(Z_i,c_i\) for the labels and tags in the new octave. Its first \(16b\) fundamental labels are odd, so every unwrapped tag on offsets \(0,b,\ldots,16b\) is one or two even across a wrap. The maximum has new rank \(q+16b-k\). Put
\[
 P(T)=(T-1)^2(T^2-1)(T^3-1)(T^4-1)(T^5-1),\qquad H=P(E^b)Z,\quad d=P(E^b)c,
\]
where \(E\) shifts the spatial rank by one. Along the chronological step \(i\mapsto i+q\pmod p\) we have \(2^mH'=3H+d\), where \(m\in\{1,2\}\) is the winding and \(|d|\le6\). Whenever the base lies strictly above \(q+16b-k\), the whole stencil is forced two, \(d=0\), and \(4\mid H\). Every winding-one arrival is forced except possibly those reached from ranks \(0,\ldots,16b-k\). There are at most \(16b\) exceptional dates.

In the circular chronological calendar there is consequently a consecutive stretch of at least \(p/(16b)-1\) edges free of the exceptional departures. Throughout its interior, the values at ordinary arrivals from winding one either all satisfy \(H\le4\), or all satisfy \(H\ge-4\). Indeed, if the initial value is nonpositive, every positive run on this stretch starts from a nonpositive predecessor. A birth at winding one is impossible since its target is a positive multiple of four at most three. A forced first winding two cannot create a birth. A second winding two can create only one, leading to a winding-one source. Thereafter a winding-one source of positive value at most three has a forced arrival of at most four, followed by three and, if there is a second winding two, a positive successor of at most three. If the first edge of the stretch is a winding two with an unobserved preceding edge, a birth on that first edge still has size one. If its successor is another winding two, the latter takes this one to at most two before the next winding one. The opposite argument applies if the initial value is positive, bounding the negative runs. This uses the ordinary calendar's absence of consecutive ones or three consecutive twos. Trimming two edges at the ends avoids all endpoint conventions.

Use the middle of this chronological stretch. For spatial ranks with \(.810<i/p<.811\) whose dates and preceding three dates all belong to its interior, the [two-step computation](SIXTEEN_RESIDUAL_RANKS.md) applies without an exception: its first and last rows are ordinary forced arrivals, of values \(4g,4h\), and \(8h=9g+d_{i-q}\). The corrections use the actual array \(V_i=Z_i+4c_{i-q}\). Hence
\[
 P(E^b)V_i=36(h-g).
\]
If \(g\le1\) throughout, this is nonpositive. If \(g\ge-1\) throughout, it is nonnegative. Either way these quantities have one weak sign on all the selected ranks.

## Embedding a spatial progression in that stretch

Suppose (1) fails and write \(u=\|bw\|_p\), so \(0<u\le p^{5/6}/(2^{23}b)\). We first check \(u>2^{20}b\). For some integer \(a\) the congruence \(uq\equiv\pm b\pmod p\) and the clock error give
\[
 |u\log3-a\log2| < b/p+u/(2s)<2b/p,\qquad |a|\le3u .
\]
If \(u\le2^{20}b\), the elementary two-logarithm estimate would make the left side greater than \(2^{-170}(3\cdot2^{20}b)^{-4.59}>2^{-272}b^{-4.59}\), contrary to \(p>2^{273}b^{5.59}\). All strict bounds follow from the stated period floor and \(b\le p^{1/16}\).

Set \(t=\lceil2^{10}p^{1/6}\rceil\). Advancing one spatial step \(b\) advances the chronological date by \(+u\) or \(-u\) modulo \(p\). Start at spatial rank \(\lceil.8102p\rceil\), and try at most \(\lceil p/u\rceil+1\) such steps. They meet the middle quarter of the free chronological stretch: before sweeping a complete temporal circle in the chosen direction the mesh between successive dates is at most \(u\), smaller than that quarter. The spatial cost is at most \(b(p/u+2)<.00001p\). Keep the resulting spatial base \(i\). Every rank \(i+bj\) for \(0\le j\le16t\) stays in \((.810p,.811p)\) because \(16bt<.0001p\). Its date is within \(16tu<p/(128b)\) of that middle quarter. This leaves at least four free dates on both sides. Thus \(P(E^b)V\) has the same weak sign at every one of those progression points.

## The magnitude of the sixth difference

Use the six strides \(a=1,1,2,3,4,5\) and apply \(\prod_a(1+E^{ba}+\cdots+E^{(t-1)ba})\) to \(P(E^b)V_i\). All terms have one sign. At offsets \(bj\) with \(t/2\le j\le3t/4\) each coefficient is at least \((t/32)^5\): choose the other five indices up to \(\lfloor t/32\rfloor\) and complete the sum with the first unit stride. If the central interval contains no 5,000 successive zeros along the progression, there are at least \(t/25000\) nonzero integers there. The absolute value of the convolution then exceeds \(2^{-40}t^6\).

On the other hand it equals \(\prod_a(E^{bat}-1)V_i\). On every tested fundamental rank write \(V_j=Z_0 2^{j/p}+e_j\), with \(|e_j|<3p\), by the [anchored estimate](ANCHORED_SIXTH_DIFFERENCE.md) and \(Z_0=L'<2s\). The correction \(4c\) is at most eight. Since \(2^x-1\le x\) for \(0\le x\le1\), the absolute value is at most
\[
   4s\prod_a (2^{bat/p}-1)+192p\ \le\ 480s(bt/p)^6+192p\ <\ 2^{-40}t^6 .
\]
Indeed \(480s b^6/p^6<2^{-42}\) using \(s<2^{175}p^{5.59}\) and \(5.59+6/16=5.965<6\); also \(192p/t^6<2^{-52}\). Thus 5,000 successive progression points have \(P(E^b)V=0\).

As a function of the progression index the recurrence is exactly \(P\). The [two-translates argument](SIXTEEN_RESIDUAL_RANKS.md) therefore supplies nine values of \(V\) filling nine lifts of one ternary residue, although the true \(Z\)'s and their two allowed correction values can fill at most eight. For its auxiliary chart, all the tested labels have log-height relative to \(s\) between 1.80 and 1.83: the cutoff is within \(16b/p+p/(2s)\) of \(2s\) in logarithmic angle, and all base fractions lie between .810 and .811. In the auxiliary octave the first \(5000b\) ranks are below \(2s\), by \(5000b/p+1/p+p/s<1/8\), so the common inverse tags for the spaced offsets are still one or two at every date. Writing \(i_0\) for the first index of the zero run, the corrected polynomial is nonconstant since \(Z_{i_0+60b}/Z_{i_0}\ge2^{60b/p-p/(2s)}\) and the increase exceeds four. This contradiction proves (1).
