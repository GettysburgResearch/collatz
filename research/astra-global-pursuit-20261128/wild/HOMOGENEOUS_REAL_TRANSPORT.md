# Exact transport of a continuous survival mark under the native grade

For real \(x\ge1\) put \(n=\lfloor x\rfloor\). Define
\(Z(x)=x/\xi(n)\) on an escaping ordinary component and zero otherwise,
where \(\xi(n)\) is the positive corrected height. For an actual raw
prefix of length \(t\) put
\[
       q=Q_t(n),\qquad S_t(x)=3^q2^{-t}x .
\]
This map drops the affine intercept but retains its original source and
grade. It is applied only where the new floor is positive.

## A single transport and the available binary bits

For \(x\) uniform on \([X,2X)\), integer \(X\ge2^{t+1}\), and
\(J\ge1\), the literal identity
\[
                        Z(S_t(x))=Z(x)                              \tag{1}
\]
fails with probability at most
\[
                     C/\sqrt{1+J}+O(2^{t+J}/X).                    \tag{2}
\]
On success the two integer orbits from \(n\) and \(\lfloor S_t(x)\rfloor\)
in fact have a meeting at clocks \(t+J,J\) with odd-count difference
exactly \(q\).

To see this, condition on the fractional part \(u\in[0,1)\), and write
\(n=2^t s+b\). With the original word's real intercept \(B\),
\[
 T^t(n)=3^q s+T^t(b),\qquad
 \lfloor S_t(x)\rfloor=3^q s+\lfloor 3^q2^{-t}(b+u)\rfloor .
\]
The two slopes agree. Their integer displacement is bounded by
\(1+B+3^q 2^{-t}\), so the equal-count [scalar bound](https://rstation.ai/problems/collatz/papers/124/v1)
applies to the fresh odd-coefficient quotient. Under a uniform binary
prefix, the affine slope product \(A\) and intercept \(B\) have
\(\mathbb E A^\eta\le1\), \(\mathbb E B^\eta\ll_\eta1\) for
every fixed \(0<\eta<1\): the one-step mean slope power
\(\chi=(2^{-\eta}+(3/2)^\eta)/2\) is below one, and subadditivity
bounds the intercept moment by a convergent geometric sum. Thus
\(\mathbb E\log(2+B+A)\ll1\). Condition first on each actual
prefix and then average the bounded failure estimate as in
[CALIBRATED_SCALE_COMPARISON.md](CALIBRATED_SCALE_COMPARISON.md).
The congruence-based finite error is uniform in \(u\). Finally
\(\xi(\lfloor S_t(x)\rfloor)=A\xi(n)\) on escape at such a meeting.
For the other components both sides of (1) are zero.

Uniform logarithmic source measure on this same octave changes (2) by
only an absolute factor. For \(t,J\) each a sufficiently small fixed
multiple of \(\log X\), (2) is \(O(1/\sqrt{\log X})\), with
no fluctuation loss from replacing the true grade by a deterministic
central grade.

For deterministic successive block lengths \(t_i\), define
\(x_0=x\), \(x_{i+1}=S_{t_i}(x_i)\), \(D_i=\sum_{h<i}t_h\),
and \(H_i=\sum_{h<i}Q_{t_h}(\lfloor x_h\rfloor)\). Exactly
\[
                           x_i=3^{H_i}2^{-D_i}x.                    \tag{3}
\]
Condition on the initial fractional part and the first \(D_i\) low
binary digits of \(n\). They determine all previous grades: at each earlier
stage the still unexposed high quotient has a coefficient divisible by
\(2^{t_h}\). The current integer floor is now an affine function of
\(\lfloor n/2^{D_i}\rfloor\) with odd coefficient \(3^{H_i}\).
Consequently the above one-stage probability estimate applies at stage
\(i\), with total finite error \(O(2^{D_i+t_i+J_i}/X)\) and the same
\(O((1+J_i)^{-1/2})\) term. In the remaining quotient, first expose
\(t_i\) bits to select the new word (the odd slope permutes these residues)
and apply the scalar estimate to the next \(J_i\) bits. A union bound over
stages is legitimate: inspecting a longer meeting clock to *verify* a
stage does not change any later definition in (3). It suffices here
that \(2^{D_i+t_i+1}\le X\) for the stages used, guaranteeing positive
floors. This proof retains fresh bits only up to the total original
binary precision. It does not independently reseed the later orbits.

## Injectivity on an octave and collisions across octaves

On one starting octave each composition (3) is injective, as observed
independently by the dynamics researcher. Distinct total grades land in
disjoint intervals with the same endpoint ratio 2 but mutually separated
by powers of 3. Equal total grades use one fixed linear dilation. Hence
pushforward of \(dx/x\) restricted to that octave has density equal to
one on its image and zero elsewhere. Its image can occupy pieces of many
different octaves, selected by the actual grades.

For a broad initial range there is an opposite effect. For every integer
\(d\ge1\), apart from a fraction
\[
             O((1+d)/\sqrt{t+1}+2^t/X)
\]
of \(x\in[X,2X)\), one has exactly
\[
                            S_t(3^d x)=S_t(x).                      \tag{4}
\]
Indeed \(\lfloor3^d x\rfloor=3^d n+\lfloor3^d u\rfloor\).
Give the second arm initial grade \(d\); the normalized offset is less
than one. With \(u\) fixed the scalar estimate applies to \(n\).
Counted fusion by \(t\) forces
\(Q_t(\lfloor3^d x\rfloor)=Q_t(n)-d\), which proves (4).

For a sufficiently small absolute \(c>0\), \(K=\lfloor c\sqrt t\rfloor\),
and \(2^t/X=o(1)\), the expected number of failures of (4) for
\(1\le d\le K\) is at most \(K/4\) for all large \(t\).
Markov's inequality puts at least \(K/2\) distinct additional preimages
of the same real output on at least half the starting octave. All these
preimages belong to the actual dilated octaves \(3^d[X,2X)\). This is
a source-weighted multiplicity statement for the homogeneous real map.
It is consistent with injectivity on each individual octave.

A summable error of the form (2) along a sequence of geometric
log-height scales would be attractive for comparing the singular positive
survival law with finite-height continuous measures. Formula (3) makes the
missing source distribution explicit after the original binary precision is
exhausted. Formula (4) prohibits simply treating a broad collection of
output octaves as a uniformly bounded-density transport on the whole line.
No global comparison with an absolutely continuous law follows here.
