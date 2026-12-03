# A physical displacement bound for open returns and permanent minima

**Finite replay status.** The wide occupation cover is complete. Its 480 contiguous lattice receipts and the narrow upper slabs supply the finite ranges used here. The all-height arguments have been reviewed separately.

Let \(x_0,\ldots,x_N\) be consecutive actual positive odd states, let the \(N\) departure states be distinct, and suppose every state, including both endpoints, is at least \(s\). Call the segment sparse if at most \(N/8192\) departures exceed \(4.1s\). The endpoint may repeat a departure. The height \(s\) may be any common lower bound. The following uses the actual division exponents and allows excursions of arbitrary height. [Open residence count, finite lattice and source dependencies](PHYSICAL_OUTLIER_OCCUPATION.md) · [Directed continued-fraction certificate](../cycles/LONG_CLOCK_EXCLUSIONS.md)

* For \(2^{8192}\le s\le2^{68,500,000}\), every sparse segment satisfies
  \[
        |x_N-x_0|>2^{-14}\sqrt{s},\qquad N|x_N-x_0|>2^{-26}s .
  \]
  The same inequalities hold for \(2^{68,500,000}\le s\le2^{77,000,000}\) if at most \(2^{-34}N\) departures exceed \(4.0001s\).
* At unrestricted heights, all sufficiently large dyadic bit-index intervals \([J,2J]\) contain at most **39 octave indices** at which such a sparse path can satisfy \(|x_N-x_0|\le N/32\). Here and in the next assertion “sparse” uses \(4.1s\). This exceptional set is common to all ordinary starting integers.
* For every sufficiently large continued-fraction denominator \(q\) of \(\log_2 3\), at every floor \(q^{2.01}\le s\le q^{2.05}\), each sparse segment satisfies \(|x_N-x_0|>s^{.502}/8\). These bands contain a positive lower density of all dyadic octave indices. The all-height onset uses the fixed-place Subspace Theorem and is ineffective.

## Real endpoint drift on the finite height range

Put \(\gamma=\log_2 3\), \(A=\sum_{i<N}v_2(3x_i+1)\). Multiplying the \(N\) true odd edges gives
\[
 \log_2(x_N/x_0)=N\gamma-A+E,\qquad
 E=\sum_{i<N}\log_2(1+1/(3x_i)),\qquad 0<E<N/(2s).
\]
The finite source upper bound for the period on each of the wide upper slabs applies to \(N\) as well. Indeed on an open path omit the last \(n\) candidate starts of the length-\(n\) source window. For \(N>10n\), the omitted fraction is at most \(1/10\). The high-endpoint loss is at most \(2/8192\) since both endpoints of each retained source window are departures in the original segment. Summing all its high entries and deleting starts with more than \(n/1024\) such entries costs at most \((n+1)/(8n)\). These losses total less than one half. The same population multiplier two therefore suffices. The adaptive narrow slabs keep more than half after omitting the last \(n\) starts and all windows meeting a high departure, since \(1/10+(n+1)2^{-34}<1/2\). These upper bounds use distinct initial odd states. For \(N\le10n\), the absolute bound \(n<2^{27}\) already places \(N\) below every threshold used here.

In particular if the finite lattice proof used its short quotient audit we have \(N<2^{-8}\sqrt{s}\) and \(N<2^{32768}\), with \(|N\gamma-A|>1/(32770N)\). On the remaining slabs \(N<2^{-12}\sqrt{s}\) and \(N\le2^{33554432}\), with \(|N\gamma-A|>1/(14465969N)\). Let \(C\) be the corresponding denominator constant. In both ranges \(N^2<s/C\). Hence
\[
 |\log_2(x_N/x_0)|>1/(2CN).
\]
Both endpoints are at least \(s\), so the mean-value theorem gives \(|x_N-x_0|\ge s|\ln(x_N/x_0)|\). In the short case \(C<2^{16}\), in the long case \(C<2^{24}\), and \(\ln2>1/2\). The two displayed displacement bounds follow, including for a downward displacement. The finite proof uses neither a hypothesis on the logarithm's limiting irrationality exponent nor a limit in the physical height.

## A common exceptional set for all small displacements

Suppose \(|x_N-x_0|\le N/32\). Then \(|\log_2(x_N/x_0)|/N\le1/(32s\ln2)\). The product identity implies \(|A/N-\gamma|\ll 1/s\), so as \(s\) grows the length \(N\) tends uniformly to infinity by irrationality. The fixed \(397573379\)-point comparison in the occupation proof consequently applies to these open departures with an extra discrepancy at most \(397573379/N=o(1)\), by discarding the last incomplete block. The same upper and lower averages in the wide case give \(1/(6s)<E/N<7/(20s)\) eventually. In particular
\[
                 1/(9s)<A/N-\gamma<2/(5s).
\]
The open residence proof gives \(N\le s^{.486}\) for all sufficiently large \(s\), using its strict exponent margin. Two floors \(s\le t\) realizing different rational clocks therefore satisfy \(s<N_sN_t\le(st)^{.486}\), by the integer determinant bound and the positive clock intervals. Thus \(\log t>(257/243)\log s\). At most thirteen different fractions occur for bit heights in \([J,2J]\), whereas one fraction confines every corresponding floor to a ratio below \(18/5<4\), meeting at most three dyadic octaves. For integer octave indices \(J,\ldots,2J-1\) apply this directly. To include index \(2J\), whose upper edge is \(2^{2J+1}\), the same conclusion follows from \((257/243)^{13}>2.07\) for large \(J\). The exceptional octave count through bit index \(J\) is \(O(\log J)\).

## Square-root displacement on recurrent bands of physical heights

Let \(q\) be a large convergent denominator, with preceding denominator \(q_-\). For \(1\le N<q\), best approximation of the second kind gives \(\|N\gamma\|\ge\|q_-\gamma\|>1/(q+q_-)>1/(2q)\). On the stated band the open residence estimate gives \(N\le s^{.486}\le q^{2.05\cdot.486}<q\). Likewise \(N/(2s)\le s^{-.514}/2 <1/(4q)\) eventually, since \(2.01\cdot.514>1\). Thus \(|\log_2(x_N/x_0)|>1/(4q)\). The mean-value bound on the endpoints and \(1-1/2.01>.502\) give the displayed inequality.

To check density, write \(u_j=\log_2q_j\) for the successive convergents. The [elementary cubic logarithm estimate](ELEMENTARY_CYCLE_CLOCK.md) gives \(u_{j+1}<5u_j\) for all sufficiently large \(j\), from \(\|q_j\gamma\|<1/q_{j+1}\). Given a large cutoff \(J\), take the last \(j\) with \(2.05u_j\le J\). Then \(u_j>J/(5\cdot2.05)\); the single interval \([2.01u_j,2.05u_j]\) below \(J\) contains at least \(.04u_j-2\) whole unit intervals. This already gives lower density at least \(.04/(5\cdot2.05)>1/260\) of octave indices across which the bound holds at every floor.

On a hypothetical escaping orbit the successive attained minima of odd tails \(s_i\) grow without bound. From \(s_i\) to \(s_{i+1}\) the \(N_i\) intervening odd departures are distinct and every state is at least \(s_i\). Also \(s_{i+1}\le (3s_i+1)/2\), by the first odd successor from \(s_i\). Consequently every sufficiently large one of the preceding convergent bands contains actual permanent minima. At every such \(s_i\), either more than \(N_i/8192\) of its departures exceed \(4.1s_i\), or the next permanent minimum is larger by more than \(s_i^{.502}/8\). Outside the common exceptional set of at most 39 octaves per doubled range of bit indices, the corresponding alternatives are positive high occupation or \(s_{i+1}-s_i>N_i/32\). Both alternatives can occur on an escaping path; ruling them out simultaneously remains open.
