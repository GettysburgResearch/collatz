# One finite ladder statistic for escape and nonstandard cycles

For a particular ordinary seed \(x>0\), put \(W_0=0\) and
\(W_t=2Q_t-t\), where \(Q_t\) counts the odd departures before raw
date \(t\). If \(W_t\to+\infty\), each integer \(i\ge0\) has a last
visit date \(\tau_i\). Put \(h_i=(\tau_{i+1}-\tau_i-1)/2\).
The word from \(\tau_i\) up to \(\tau_{i+1}\) is \(1w_i\) for a
Dyck word \(w_i\) of length \(2h_i\). The statistic
\(J_i=\min(h_i,4)\) can be read from the last seven parity inputs
before \(\tau_{i+1}\), including the departure at \(\tau_i\) if the
lower-level first hit comes that soon. The last-exit dates themselves
depend on the full future.

**Common sufficient condition.** If every positive ordinary seed
with \(W_t\to+\infty\) satisfies
\[
               \limsup_{N\to\infty}N^{-1}\sum_{i=0}^{N-1}J_i
                              \ \ge\ 141/100,                      \tag{1}
\]
then all positive ordinary inputs reach 1. Only the right-hand side
within the finite statistic is numerical. The universal assertion
(1) is open here.

For an escaping seed, \(W_t\to+\infty\) since its homogeneous gain
\(3^{Q_t}2^{-t}\to\infty\). Multiplication of the exact gains
\(A_{h_i}=(3/2)(3/4)^{h_i}\) between successive last exits gives
\[
 \limsup_N N^{-1}\sum_{i<N}J_i\le \log(3/2)/\log(4/3)<141/100.
\]
The last inequality is \(2^{382}>3^{241}\). The escape-specific
amplitude and the precursor-density-weighted version are established
in [CATALAN_LAST_EXITS.md](CATALAN_LAST_EXITS.md).

For an eventually periodic input, let a physical cycle have raw
length \(S\), \(q\) odd departures, and minimum odd value \(m\).
Multiplication of the actual physical ratios around the cycle gives
\[
        a:=S/q=q^{-1}\sum_{\text{odd }u}\log_2(3+1/u)
                           \le\log_2(3+1/m).
\]
A nonstandard positive cycle has \(m>1\), whence \(J=2q-S>0\).
On the time cover of the eventual cycle the imbalance gains \(J\)
every \(S\) dates, so \(W_t\to+\infty\). Once the last exits lie past
the transient and all preceding values of \(W\), we have
\(\tau_{i+J}=\tau_i+S\). The \(h_i\) are then \(J\)-periodic and
their exact mean is
\[
      \frac1J\sum_{l=i}^{i+J-1}h_l =\frac{S-J}{2J}
                        =\frac{S-q}{2q-S}=\frac{a-1}{2-a}.        \tag{2}
\]
This is a time-indexed deterministic sum. A physical cycle vertex
seen one lap later has a different \(W\), and its predecessor basin
can coincide with those of the other cycle vertices.

Every odd positive seed \(m\le4821\) reaches 1, as verified directly
in the accompanying exact checker. Any nonstandard cycle must
therefore have \(m\ge4823\). The fixed integer comparison
\((3\cdot4823+1)^{241}<2^{382}4823^{241}\) proves \(a<382/241\).
Monotonicity of \((a-1)/(2-a)\) on \(a<2\) gives that even the
unclipped cyclic mean (2) is strictly less than \(141/100\).
Every bounded forward orbit on the positive integers eventually
repeats, and every unbounded nonrepeating orbit tends to infinity.
These two cases exhaust possible failures. The standard cycle has
\(2q-S=0\) and does not furnish an ascending ladder.

The independent ternary-Haar reverse first-hit law has
\(\mathbb E\min(h,4)=187/128>141/100\). The canonical stopped
inverse law exists at a positive periodic unit, but its excursion
average mixes all legal backward rays. Equation (2) follows one
periodic lift and needs no inverse-path probability law. There is
no proved comparison identifying the deterministic average (1)
with the Haar or canonical one. Signed calibrations are the
constant orbit at \(-1\), with \(h_i=0\), and the cycle
\(-5,-7,-10\), with one ladder block and \(h_i=1\) per lap.
