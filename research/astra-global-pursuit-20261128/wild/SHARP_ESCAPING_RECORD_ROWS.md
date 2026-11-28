# Sharp common-clock peaks on an escaping record ray

Let \(C\) be an ordinary escaping component, let \(P(v)=\xi(v)\) be its
corrected height, and put \(D=\log(4/3)\). Write \(H_C>0\) for its
scalar grade charge in [PR 195, LOCAL_HEIGHT_LAW (1)–(5), pin 3fa7ef4a](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/LOCAL_HEIGHT_LAW.md).
As in [the global classification](CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md),
\(M_H(y)\) is the maximum size of a genuine first-upward row at \(y\),
at one exact raw date and odd grade, from all positive integer sources.
The upper threshold is weak, and all earlier dates must be strictly
below \(H>1\).

For every sequence of strict forward gain records \(y_i\to\infty\)
on the tail of \(C\), and all \(H_i>1\) with \(X_i=y_i/H_i\to\infty\),
\[
 \limsup_i \frac{\sqrt{\log X_i}}{X_i}M_{H_i}(y_i)
             \le H_C\sqrt{D/\pi}.                                    \tag{1}
\]
On the entire sequence of records there exist moving barriers with
both \(H_i,X_i\to\infty\) for which the left side converges to equality.
Thus the finite set of candidate rays for critical rows has an exact
peak coefficient at each individual end. The tuning here permits
large barriers.

## Counting every initial parity at one height

Choose an odd base with \(P_0\) and write an odd cell height
\(p=P_0 3^{-d}2^l\). If \(\mathcal N_C(p)\) counts *all* positive
sources in this exact height class, including the even ones, then
\[
 \mathcal N_C(p)=\sum_{b\ge0}N_C(-d,l-b).
\]
Different pairs \((d,l)\) give different real heights by unique
factorization. The decomposition follows from \(P(2^b u)=2^bP(u)\)
with odd \(u\). In the odd row local limit the nominal denominator is
\(2^{-b}p\), so this summation supplies the factor two at a central cell.

Explicitly, for every fixed \(K\), uniformly when \(|l-2d|\le K\sqrt d\)
and \(d\to\infty\),
\[
 \mathcal N_C(p)=2H_Cp\,g_d(l)+o_{C,K}(p/\sqrt d),\qquad
        g_d(l)=2^{-l}\binom{l-1}{d-1}.                               \tag{2}
\]
Apply the local limit at each fixed \(b\) and use
\(g_d(l-b)-g_d(l)=O_b(1/d)\). For \(B<b\le\frac12\log_2 p\) the
uniform odd row upper bound gives a total \(O(2^{-B}p/\sqrt{\log p})\).
The remaining sources are divisible by \(2^{\lfloor\frac12\log_2p\rfloor}\)
and each is at most \(p\), giving \(O(\sqrt p)\) in total.
The same bounds give the uniform upper
\[
  \limsup_{p\to\infty}\frac{\sqrt{\log p}}p\,\mathcal N_C(p)
          \le H_C\sqrt{D/\pi}.                                       \tag{3}
\]
Indeed \(\sqrt{\log p}\,g_d(l)\to0\) when \(|l-2d|/\sqrt d\to\infty\),
by the negative-binomial Chernoff bound away from mean ratio two
and Stirling's bound on compact mean-ratio intervals. Bounded and
negative lags contribute zero in the limit. On central sequences
\(\log p=Dd+O_K(\sqrt d)\) and the maximal atom is asymptotic to
\(1/\sqrt{4\pi d}\). The all-integer central sequence
\(p_d=P_0(4/3)^d\) attains (3) by (2).

A row with common multiplier \(A=3^q2^{-t}\in[H,3H/2)\) arriving
at \(y_i\) has a single source height \(p=P(y_i)/A\). It is contained
in that entire class. On high records \(P(y_i)/y_i\to1\), so
\((2/3-o(1))X_i<p\le(1+o(1))X_i\). Equation (3) proves (1).

## Attaining the constant at each record

Fix \(d\) temporarily. All finitely many members of height \(p_d\)
attach to the chosen forward spine at fixed vertices, and each has
a finite maximal gain through that attachment. From the attachment
onward multiplier from any such source to a common vertex \(z\)
is exactly \(P(z)/p_d\). At all sufficiently late strict records \(y_i\),
the barrier \(P(y_i)/p_d\) strictly exceeds each pre-attachment gain
and is reached there for the first time by every member. Their dates
and grades to \(y_i\) agree: the common positive multiplier determines
both integer exponents of 2 and 3 uniquely. Thus the single physical
row contains the entire height class. Choose \(d=d_i\to\infty\)
sufficiently slowly for these finite-population statements and for
\(P(y_i)/p_{d_i}\to\infty\). Then \(X_i\sim p_{d_i}\) and (2) proves
the asserted equality.

## Physical normalization

With \(b_C=\int f\,d\mu_C(f)\) the unnormalized all-integer survival
mark mean in [the record flux law](RECORD_FLUX_PROFILE.md),
\[
                             H_C=(D/2)b_C.                            \tag{4}
\]
Indeed at a fixed nonperiodic unit \(r\) the ordinary first-hit
correction mean \(\beta_r\), unnormalized in relative odd natural
sampling, satisfies \(h(r)=(D/2)r\beta_r\) by
[Weaver 12, (23)–(29)](https://rstation.ai/problems/collatz/papers/12).
On an odd precursor \(v\) its first-hit correction is
\(3^n2^{-s}v/r=F(v)/F(r)\) for \(F(x)=x/P(x)\). Therefore
\(h(r)/P(r)\) is \(D/2\) times the unnormalized mean of \(F\) on
the odd precursors of \(r\). The all-integer mean there is the same:
the first odd residue maps through initial divisions and \(F(2u)=F(u)\);
the finite initial powers have limiting geometric weights summing to one.
As \(r\) advances along its forward unit spine the precursor sets
exhaust \(C\) in natural density by the fixed-minimum truncation
in [the frontier proof](CATALAN_LAST_EXITS.md). Their omitted marks
are bounded by one. The ratios \(h(r)/P(r)\) tend to \(H_C\) by
[the grade law](../dynamics/GRADE_ENTRANCE_PROFILE.md) and the fixed-root
cell comparison in the global classification. This proves (4).
All limits and counts above are conditional on the existence of \(C\).
