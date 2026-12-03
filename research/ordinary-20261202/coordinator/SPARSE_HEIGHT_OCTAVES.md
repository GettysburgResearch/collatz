# Most height octaves are excluded at every scale

Consider any ordinary positive odd cycle with minimum \(s\), maximum at most \((16s+7)/3\), and valuations in \(\{1,2\}\). This includes the bounded least-tripling-disagreement cycle. Define an octave of index \(j\) as \([2^j,2^{j+1})\). For each integer \(K\ge65536\), at most **36** of the octaves meeting \([2^K,2^{2K}]\) can contain a possible minimum *in that interval*. For all sufficiently large \(K\), the number is at most **eight** using the earlier four-segment count. The first threshold is effective. The second invokes the fixed-place Subspace Theorem and is ineffective. Both statements concern a computable arithmetic shortlist which can contain heights without any cycle.

This excludes all but \(O(\log J)\) of the first \(J\) octave indices even when there is no upper height cutoff. It bounds the number of candidate scales rather than the number of individual integer minima in a retained octave. The interval up to \(2^{65536}\) has a separate [absolute exclusion for the bounded least-disagreement branch](MIXED_MINIMUM_WINDOW.md).

## Two different physical clocks leave a gap

Put \(\gamma=\log_2 3\). Let \(p\) count odd departures and \(h\) all shortcut steps. Our [effective period estimate](BOUNDED_MINIMUM_INTERVAL.md) used only the displayed physical strip and the two allowed valuations for its full-block count. Thus \(p\le2^{13}s^{479/1000}\) for \(s\ge2^{71}\). Multiplication of the genuine odd edge identities gave

\[
 \frac1{12s}<\delta_s:=h/p-\gamma<\frac1{2s}.
\]

Define the arithmetic shortlist by allowing any integers \(h,p\), \(p\ge1\), satisfying these inequalities. Consider two listed minima \(s\le t\), choosing any witnessing fractions. If the fractions are equal, their error bounds give \(t<6s\). Otherwise their difference has absolute value at least \(1/(p_sp_t)\), including for unreduced clocks. Their two errors are positive and each is less than \(1/(2s)\). Consequently

\[
  2s < p_s p_t \le 2^{26}(st)^{479/1000},\qquad
  479\log_2 t>521\log_2 s-25000.
\]

In particular \(\log_2 t>(13/12)\log_2 s\) whenever \(s\ge 2^{65536}\). The sign of the clock error matters for the constants. No irrationality exponent for \(\gamma\) is required.

Pick one minimum in the interval for each distinct witnessing fraction, in increasing height order. Distinct fractions cannot occur at the same height there by the preceding inequality. For ten distinct fractions, the ratio of the last to first *logarithmic* heights would exceed \((13/12)^9>2\), which is impossible in this interval. Each of the at most nine fractions supplies heights in an interval of multiplicative ratio less than six. Such an interval meets at most four half-open octaves. Partitioning the index range above 65536 by repeated doubling proves the global \(O(\log J)\) estimate.

## The eventual eight-octave bound

The [four-segment estimate](https://github.com/GettysburgResearch/collatz/blob/1d67729f14ca167d075b7d62a03e70fcf3facd0e/research/six-hour-20261127/arithmetic/FOUR_COPY_TAILS.md) gives \(p\ll_\epsilon s^{\theta_0+\epsilon}\) for the whole class here, with \(\theta_0<3/8\). Hence \(p\le s^{3/8}\) for all sufficiently large \(s\), with ineffective onset. Use this additional restriction in the shortlist. Distinct fractions then give \(2s<(st)^{3/8}\), in particular \(\log t>(5/3)\log s\). Three distinct fractions would have log-height ratio exceeding \((5/3)^2>2\). Two fractions times four octaves proves the claim.

The determinant argument also identifies what an exceptional height would demand. Its same-clock companions lie within a factor six, and the next different clock has a power-size gap. One surviving exceptional clock is still sufficient for the bounded branch to remain open. The first-crossing branch can occur without a cyclic clock at all.
