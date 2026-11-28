# Positive ordinary pulse energy lies in a finite range of Mellin frequencies

Consider the forward ray and positive logarithmic density in [the centered Mellin theorem](POSITIVE_CUBIC_AND_MELLIN_FLUX.md). At a starting date \(t\), remove its explicit initial interval \((0,2x_t+1/2)\). Write \(P_t\) for the resulting density on the circle of length \(D=\log3\). It has positive mass \(\delta_t=2-h_t\to0\), where \(h_t=(2x_t+1/2)/H_t\), and Fourier coefficients in the unnormalized integral convention
\[
 c_t(k)=\frac{B_t(1+i\tau_k)-H_t^{-1}(2x_t+1/2)^{1+i\tau_k}}{1+i\tau_k},
                  \qquad \tau_k=2\pi k/D .
\]
Thus this test removes the known initial atom and measures only genuine later ordinary intervals.

For absolute \(\eta<1\) given below, every \(B>1/(1-\eta)\) and a sufficiently small absolute \(c>0\) give, at every sufficiently late date,
\[
 \sum_{c/\delta_t<|k|\le\delta_t^{-B}} |c_t(k)|^2\ \gg\ \delta_t,
                       \qquad \sum_k |c_t(k)|^2\asymp\delta_t .       \tag{1}
\]
The physical requirement is simultaneous across an entire suffix of one ordinary escape, and the upper frequency endpoint is only a fixed power of the inverse tail mass. The positive intervals have unbounded local multiplicity even while obeying a uniform exponential upper tail.

## Uniform translated packing

A simple raw positive path has at most \(C L^\eta\) sites in **any** real interval of length \(L\ge1\), uniformly in its position, source, and duration. The path can be the full set of distinct sites reached by any positive integer, ending just before the first return in the periodic case. The calculation uses the usual parity-cylinder packing with images localized by their exact grade. For \(k=\lfloor\log_2 L\rfloor\), discard at most the last \(k\) sites of a finite path. The other \(k\)-step images of its sites are distinct. For inputs in an interval starting at \(X\) with fixed odd count \(q\le3k/5\), the outputs lie in the translated interval
\[
   3^q2^{-k}X+[0,\,3^q 2^{-k}L+(3/2)^k].
\]
Indeed the positive affine intercept starts at zero and each raw step sends its current value to at most \((3/2)b+1/2\). Summing this bound on the integer counts over \(q\le 3k/5\) uses a geometric series for the first width and costs \(O(k(3/2)^k)\) on the second. For \(q>3k/5\) the binary parity bijection counts each length-\(k\) word at most three times among the starts, and the binomial tail is at most \(3\cdot2^{k H_2(3/5)}\). One may take \(\eta=H_2(3/5)<1\), since \((3/5)\log_2 3<\eta\). The standard [initial-interval proof and source](FINITE_CREST_CLASSES.md) suffices for the tail estimates below. Its translated form is used for the local conclusion.

The bound also controls full ordinary precursor densities. If \(d(y)\) is the natural density of a uniform ordinary source ever visiting \(y\), then \(\sum_{y\in I}d(y)\le C L^\eta\) on every such interval. Average the finite sum of distinct visits over the source, apply the pathwise bound and pass to the limit. If the source densities are restricted to odd starts, the same argument applies with that source law. No assertion about a single high root tending to zero follows from this upper.

## Relative counts in the ternary cylinders

After the fixed angular rotation corresponding to multiplication by two, an ordinary pulse belongs to the interval \(J_n=[(4n+1)3^{-j},(4n+2)3^{-j})\subset[1,3)\), \(j=\lfloor\log_3(4n+1)\rfloor\). Endpoints have zero Lebesgue measure in these estimates. These are the [ordinary ternary jump cells](TERNARY_CYCLE_INTERSECTIONS.md). For any triadic subinterval \(Q\) at depth \(b\) of either unit interval in \([1,3)\), its occupied descendants at relative depth \(l\) have \(4n+1\) in one translate of an interval of length \(3^l\). Translated packing bounds their number by \(C3^{\eta l}\). Thus any subset of the path's cells satisfies the uniform Carleson estimate
\[
              \sum_{J_n\subseteq Q}|J_n|\le K |Q|.                  \tag{2}
\]
Here all lengths are in the significand coordinate, comparable by absolute constants to their logarithmic lengths.

If \(N_Q\) counts the occupied cells inside \(Q\) containing a point, then for \(r=\lceil 2K\rceil+1\) and \(m\ge1\),
\[
           |\{N_Q\ge mr\}|\le 2^{-m}|Q|.                            \tag{3}
\]
Indeed the first \(r\)-th occupied cells along each descending chain are disjoint, and by (2) and Markov their total length is at most \(|Q|/2\). Restart on their strict descendants and iterate. The bound holds also for any finite truncation, hence for the full family. In particular every fixed finite moment of the counts has a uniform bound on each maximal occupied cell, proportional to that cell's length.

At late dates \(h_t\ge1\). Every individual pulse density on its open support lies between one and two by the centered tiling, and these bounds hold for all later states too. Summing (3) over the disjoint maximal occupied cells and using the mass \(\delta_t\) gives
\[
               \int P_t^p\asymp_p \delta_t \qquad (1\le p<\infty).   \tag{4}
\]
Indeed their union has measure at most \(\delta_t\), and \(P_t\ge1\) there. The lower bound follows from \(P_t^p\ge P_t\). Integration is in the angular coordinate; its bounded Jacobian on \([1,3)\) changes only constants. The same stopping argument bounds \(\int(e^{c_1 P_t}-1)\ll\delta_t\) for sufficiently small absolute \(c_1>0\). In particular (3) allows arbitrarily high peaks on successively smaller subintervals, as the ordinary rotation forces.

## The upper and lower Fourier cutoffs

An individual pulse is bounded by two, has logarithmic length \(O(1/n)\), and has uniformly bounded total variation on the circle: in its interior it is an exponential in the angular coordinate, with jumps at its two endpoints. Its translation by \(u\), \(0<u<1/2\), differs in \(L^1\) by \(O(\min(u,1/n))\). Initial-interval path packing and dyadic summation above \(1/u\) therefore give, uniformly on every suffix,
\[
                     \|P_t(\cdot+u)-P_t\|_1\ll u^{1-\eta}.           \tag{5}
\]
Interpolate with the uniform \(L^p\) norm from (4) at any large fixed \(p>2\). For each \(\gamma<1-\eta\), sufficiently large \(p\) gives \(\|P_t(\cdot+u)-P_t\|_2^2\ll_\gamma u^\gamma\): the exponent of the \(L^1\) bound after squaring is \((p-2)/(p-1)\). Parseval and averaging \(0<u<D/K\) now yield \(\sum_{|k|\ge K}|c_t(k)|^2\ll_\gamma K^{-\gamma}\), since the average of \(|e^{i\tau_k u}-1|^2\) is bounded below absolutely there.

Parseval and (4) instead give total square sum comparable to \(\delta_t\). At low frequencies every \(|c_t(k)|\le\delta_t\); hence \(|k|\le c/\delta_t\) costs at most \((2c+\delta_t)\delta_t\). Choose \(c\) sufficiently small. When \(B>1/(1-\eta)\), choose \(\gamma<1-\eta\) with \(B\gamma>1\). Frequencies beyond \(\delta_t^{-B}\) cost \(O_\gamma(\delta_t^{B\gamma})=o(\delta_t)\). This proves (1).

No bound ruling out the residual spectral mass inside this middle range is established. The local exponential tail and the dense exceptional set can coexist; neither controls parity cancellation in the original physical low-root law.

The [exact finite control](check_pulse_cell_packing.py) checks 980 translated image windows, 1,341 native cells and 433 proper overlaps in ten second-moment identities, under standard and optimized Python.
