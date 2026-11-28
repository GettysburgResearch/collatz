# Last-exit shells and extreme valuations of ordinary inverse rays

Use the positive odd map \(U(x)=(3x+1)/2^{v_2(3x+1)}\) and
\(D=\log(4/3)\), with natural logarithms unless indicated. Start at a
nonperiodic positive odd ternary unit \(y\). Let \(Q_y\) be its physical
inverse law: the mass of a prescribed depth-\(m\) ancestral cylinder
ending at \(x\) is \(d(x)/d(y)\), where \(d\) is natural precursor density.
One can use odd-relative densities in this ratio. Let \(P_{h,y}\) be the
canonical inverse law with transition \((3/2^e)h(x)/h(y)\) for the unit
parent \(x=(2^e y-1)/3\). The two laws on the infinite ray from this
nonperiodic root have the same null events, with bounded likelihood ratios.
[Weaver 12, §10.1](https://rstation.ai/problems/collatz/papers/12).

Write \(X_0=y,X_1,\ldots\) and \(e_1,e_2,\ldots\) for the selected positive
inverse states and gaps. Each inverse ray visits a state at most once and
tends to infinity. For \(H\ge y\) define its last exit below a threshold by
\(t(H)=\max\{j:X_j\le H\}\). For a word \(w=(w_1,\ldots,w_d)\) put
\(p_w=2^{-\sum w_i}\) and let \(N_w(k)\) count its occurrences fully inside
the first \(k\) gaps, allowing overlaps.

**Inverse-ray consequences.** Almost surely under either law,
simultaneously for every finite nonempty gap word,
\[
\begin{split}
 \sum_{i\le k} e_i&=2k+O_\omega(\sqrt{k\log\log k}),\\
 \log X_k&=Dk+O_\omega(\sqrt{k\log\log k}),\\
 N_w(k)&=p_w k+O_{w,\omega}(\sqrt{k\log\log k}),\\
 \lim_{k\to\infty}\frac{\max_{i\le k}e_i}{\log_2 k}&=1.            \tag{1}
\end{split}
\]
Only the upper order of the iterated-logarithm fluctuations is asserted.
The final assertion gives the growth of the largest physical inverse
multiplication \(2^{e_i}/3\) along an individual typical ray. The same
almost-sure assertions hold under \(P_{h,y}\) from a periodic unit. The
finite cycle-parent selection has probability equal over a complete lap
to its gain, strictly less than one. Almost surely the chain eventually
leaves through a nonperiodic parent and then uses its fixed-root law.

Weaver 12, Theorem 9 gives positive upper frequencies under the canonical
law. Weaver 175, §§8–9 already obtains geometric single-letter frequencies,
mean gap two, and \(O(k^{3/5})\) errors in the natural first-hit laws of
global-minimum cells by coupling neighboring log-height scales. Here all
finite words, the upper iterated-logarithm scale, the maximum-gap law, and
a target-uniform estimate *after the last exit* come from the following
shell transfer. It does not assume independence of successive shells.
[Weaver 175, §§8–9](https://rstation.ai/problems/collatz/papers/175).

## A uniform shell estimate

Fix \(\gamma=1.001\) and \(L=\log H\). For every nonperiodic unit \(y\le H\),
consider the block of inverse exponents with indices
\((t(H),t(H^\gamma)]\). With \(1\le u\le c_0 L\), except on a set of
\(Q_y\)-probability
\[
               \ll_{A,w}d(y)^{-1}\bigl(e^{-c_w u}+L^{-A}\bigr),         \tag{2}
\]
all its subblocks of length \(r\) have exponent sum \(2r+O(\sqrt{Lu})\)
and word count \(p_w r+O_w(\sqrt{Lu})\). Its full length is
\((\gamma-1)L/D+O(\sqrt{Lu})\). For every fixed \(0<\epsilon<1\), its
largest gap lies between \((1-\epsilon)\log_2 L\) and
\((1+\epsilon)\log_2 L\) except with probability
\[
           \ll_{A,\epsilon} d(y)^{-1}(L^{-\epsilon}+L^{-A}).            \tag{3}
\]
Constants and the large-\(H\) onset are independent of \(y\). Here and in
the proof the absolute constant \(c_0>0\) can be taken sufficiently small.

**Passage transfer.** In chronological forward orientation the block is
the segment between the first entries at or below \(B=H^\gamma\) and at
or below \(H\). Reverse its order when testing the word. For a source
above \(B\) the event that this segment exists and is bad is a bounded
function of the first landing at \(B\), extended by zero at passage
failure. The event of hitting \(y\le H\) ensures both crossings. Compare
the unconditioned probability of the bad event in the odd natural-source
limit with that under a fixed smooth odd source near \(X=B^{1.01}\).
Their difference is \(O_A(L^{-A})\). Here is the precise telescope behind
this use of the smooth passage theorem. From \(X_0=X\) take
\(X_{i+1}=X_i^{1.001}\); the two sources are within the theorem's
comparison range for the threshold \(x_i=X_i^{1/1.001}>B\). Above that
threshold deleting the prefix preserves the event, even if the landing
at \(x_i\) overshoots \(B\): since there were no preceding states below
\(x_i\), this landing is then the first one below \(B\). Sum the common
bounded-test errors \(O_A((\log x_i)^{-A})\), a geometric series.
Intermediate source scales have the same comparison. For a fixed shell
and root the event jointly with hitting the root, conditioned on that hit,
has the claimed inverse-cylinder probability. In fact the finitely many
positive ancestors at most \(B\) have only finitely many first-arrival
depths at a nonperiodic \(y\), so both last exits and the intervening
block are determined by a fixed finite prefix, with its length allowed
to depend on \(B,y\). Starts that reach \(y\) in less than this fixed
depth have zero density: at fixed depth \(j\), there are
\(O_{j,y}((1+\log X)^j)\) ancestors at most \(X\), since the total
exponent \(s\) satisfies \(2^s y\le4^jX\) by \(3x+1\le4x\), and each
composition of \(s\) gives at most one ancestor. Thus one may take the smooth-source limit of the
joint event using the defining cylinder law of \(Q_y\), and upper-bound
it by the unconditioned comparison. Smooth fixed-ratio samples give the
same hit and cylinder densities as ordinary samples by partial summation.
Division by the root's density gives the factor in (2)–(3). This
argument only needs the common smooth-source comparison from Wren's
Proposition 6, as used for bounded count observables in Weaver 18.
[Wren 7/v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7)
· [Weaver 18, §2](https://rstation.ai/problems/collatz/papers/18).

**Estimate at the moderate source.** Its support lies in
\([cX,CX]\) for fixed positive constants. Use \(J=\lfloor L/10\rfloor\)
odd steps and expose \(3J+1\) binary digits. The distribution modulo
\(2^{3J+1}\) at a fixed smooth source has variation error
\(O(2^{3J}/X)\) from uniform odd residues, by bounded variation on
complete cells. Terras's exact cylinder identity couples these steps to
iid positive geometric gaps of masses \(2^{-e}\), except with the above
error and the exponentially small probability their total exceeds \(3J\).
For centered independent gaps, the exponential-moment maximal inequality
gives \(O(e^{-cu})\) probability that any prefix sum exceeds
\(C\sqrt{Lu}\) in absolute value, for \(1\le u\le c_0 L\). For word counts,
split starting positions into the \(d\) residue classes modulo word length;
the indicators in each class are independent and bounded. The same
maximal estimate follows from their centered exponential martingales,
including the \(O(d)\) endpoint correction. Subtracting two prefixes
gives the bound on all subblocks. The independent letters therefore
control the selected random crossing times as well.

Through first entry below \(H\), real logarithmic correction on these
steps totals \(O(J/H)\), because each previous input exceeded \(H\).
At every such time \(j\), including the landing,
\(\log U^j n=\log n-Dj+O(\sqrt{Lu}+J/H)\). Since
\(\log(X/H)=(1.01\gamma-1)L< D L/10\), the lower threshold is crossed
before \(J\) on the stated concentration event for sufficiently small
\(c_0\). At either threshold the logarithmic overshoot is at most
\(O(\sqrt{Lu})\), by the single-step bound obtained from the two adjacent
prefix sums. Subtract the two crossing formulas to obtain the length in
(2). For (3), first impose the same estimates with a fixed small
\(u=c_1L\) so the crossing block contains at least \(c_2L\) gaps, with
exponentially small exceptional probability. The chance of any gap
above \((1+\epsilon)\log_2 L\) among the \(J\) iid steps is \(O(L^{-\epsilon})\).
The chance that any interval of \(c_2L\) steps lacks a gap at least
\((1-\epsilon)\log_2 L\) is \(O(L e^{-c_3 L^\epsilon})\), by a union
bound over starting positions. This proves (2) and (3).

## Concatenating the actual inverse segments

Put \(L_i=\gamma^i\) and use thresholds \(H_i=e^{L_i}\). At fixed \(y\),
the errors in (2) are summable with \(u_i=K\log(i+2)\) for sufficiently
large \(K\). The errors in (3) are summable for each fixed
\(\epsilon>0\). By Borel–Cantelli both estimates apply at every
sufficiently late shell, without any independence assumption. Summing
the full-block sizes gives \(t(H_i)=L_i/D+O_\omega(\sqrt{L_i\log i})\);
the finite initial value of the last-exit time is absorbed. All depths
in the next block are comparable to \(L_i\). The subblock bounds and
the geometric sum of the errors prove the first and third lines of (1),
with a bounded word-end correction per boundary. The second line
follows by multiplying the inverse affine steps: \(\log X_k=\log y +
 (\log 2)\sum_{i\le k} e_i-k\log3+O_y(1)\). The error is bounded by the
uniform distinct-orbit reciprocal sum. The maximum of the completed
blocks and the preceding full block give the upper and lower estimates
for the last line of (1), since \(\log L_i/\log k\to1\) in block \(i\).
Take countably many \(\epsilon\)'s and words, and use the equivalence of
the two fixed-root measures.

For roots moving along an escaping positive orbit, their densities can
be bounded below uniformly. Equations (2)–(3) then remain uniform for
shells above those roots. The last exit time at an initial shell can
include the entire reverse run down that forward orbit to a fixed small
ancestor. This lower part of the ray is outside the segment controlled
by (2); no uniform bound for that delay is implicit in (1).
