# Escape would force nearly linear simultaneous-clock gain fibres

Fix \(H>1\), and use the forward first crossing
\(\tau(v)=\inf\{t:3^{Q_t(v)}2^{-t}\ge H\}\) for actual shortcut
inputs \(v>0\). At a target \(y\), define
\[
 M_H(y)=\max_{t,q}\#\{v:\tau(v)=t,\ Q_t(v)=q,\ T^t v=y\}
\]
with zero for an empty fibre. This is at most the total number
\(N_H(y)\) of first arrivals. Let \(G_H(y)\) sum their exact gains,
\(p_H\) be the fair raw-bit crossing probability and \(b\) the
all-input logarithmic mean of the survival mark \(v/\xi(v)\), zero
on cycles. These are the conventions of
[UPWARD_GAIN_EXIT.md](UPWARD_GAIN_EXIT.md).

**Theorem.** If any positive orbit escapes, there are constants
\(c>0,C<\infty\), allowed to depend on \(H\) and the ordinary
escape mass, such that for every sufficiently large \(X\) some
\(y\in[HX,CHX]\) satisfies
\[
                     M_H(y)\ge cX/\sqrt{\log X}.                   \tag{1}
\]
More precisely, for any positive threshold \(D(y)\to\infty\) with
\(D(y)=o(y/\sqrt{\log y})\), the full excess harmonic mass survives:
\[
 \lim_{Y\to\infty}\frac1{\log Y}
 \sum_{\substack{y\le Y\\ M_H(y)>D(y)}}\frac{G_H(y)}y
                         =(1-p_H)b.                                \tag{2}
\]

## The fixed-root clock window, including its tails

Fix a positive odd nonperiodic root \(r\). For an odd source \(u\)
first reaching \(r\) after \(n\) odd steps and \(s\) raw divisions,
put \(P_{n,s}=r2^s3^{-n}\). A simple prefix gives
\(u\le P_{n,s}\le C_*u\) by uniform reciprocal orbit packing.
The weighted exact row is
\(m_n(s)=P_{n,s}^{-1}\#\{u: U^nu=r,\ E_n(u)=s\}\).
Use the actual fixed-root signed-forcing representation in
[PR 195, ROOT_CLOCKS, following (4), 3fa7ef4a](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md):
\[
 m_n(s)=\sum_{j\le n,h} c_{j,h} g_{n-j}(s-h),\qquad
       \sum_{j,h}|c_{j,h}|<\infty .
\]
Here \(g_d\) is the law of the sum of \(d\) independent positive
geometric variables of mean two, with \(g_0\) a point mass.
In particular we use more than a pointwise local limit.

Take \(u\in[U,2U]\), and write \(L=\log_2(U/r)\),
\(\lambda=\log_2 3\), \(\alpha=2-\lambda>0\).
All its eligible cells satisfy \(s-\lambda n\in[L,L+C_0]\) with
absolute \(C_0\). For each fixed forcing site \((j,h)\), the sum
of \(g_{n-j}(s-h)\) in this strip outside
\(\lvert n-L/\alpha\rvert\le K\sqrt L\) has upper limit tending
to zero as \(K\to\infty\). Indeed the fixed shifts in \(n,s\)
move the center by \(O_{j,h}(1)\); Stirling's binomial estimate
for \(g_d(k)=2^{-k}\binom{k-1}{d-1}\) bounds its central tail by
\(C\int_{|z|\ge cK}e^{-cz^2}\,dz\). The ranges \(d\) outside fixed
positive multiples of \(L\) have exponentially summable tails
by the geometric moment generating function. In the central range,
there are only \(O_{C_0}(1)\) integer \(s\)'s per \(n\).

The total strip occupation of any forcing site is bounded uniformly
over its shifts: the walk of geometric increments minus \(\lambda\)
has positive drift. From any visit to a strip of fixed width, one
sufficiently large next increment places the walk a fixed distance
above it. The probability of never returning is then bounded below
uniformly, since the unrestricted walk's all-time minimum is finite
almost surely. This gives a geometric bound on expected visits.
Absolute summability of the forcings permits finite approximation
before the two limits. Multiplying the resulting weighted bound by
\(P_{n,s}\le2C_*U\) proves that all but \(\epsilon U\) of these
ordinary sources, for fixed sufficiently large \(K=K(r,\epsilon)\)
and \(U\) large, fall in \(O_{r,K}(\sqrt{\log U})\) exact \((n,s)\)
rows. The argument is a counting bound on the original octave and
does not condition a central-limit theorem on already having crossed.

## Why one true cell selects a single future record

Write any source in \([X,2X]\) as \(v=2^a u\), \(u\) odd. Truncating
\(a\) at a fixed constant costs an arbitrarily small fraction.
The first-upward source law proves the following with this order of
limits. After fixing an error tolerance, discard escapes with global
odd minimum above a fixed \(R\), and crossings after an initially
fixed date but before that minimum. The omitted large-minimum
fraction and the upper limiting late pre-minimum fraction can be
made arbitrarily small. Finite-date crossings have limiting share
\(p_H\) on escape, by the finite-residue comparison there. Thus on
each large octave a positive fraction of the starts first cross
after a visit to one of finitely many fixed escaping odd roots \(r\)
when escape exists. Harmonic weight from these post-minimum crossings
exhausts the excess \((1-p_H)b\) as \(R\) and the initial date are
allowed to increase. This is exactly the pre-minimum drawup and
ordinary minimum argument of [UPWARD_GAIN_EXIT.md](UPWARD_GAIN_EXIT.md).
The finitely many roots are fixed before the source height tends
to infinity.

Apply the clock window to each of these \(r\) and each retained \(a\)
with \(U=2^{-a}X\). A source in the row \((a,r,n,s)\) reaches \(r\)
at raw date \(a+s\), with \(n\) odd departures and gain
\(3^n2^{-a-s}\). Its first subsequent crossing is the first date
on the one actual trajectory of \(r\) with suffix gain at least
\(H2^{a+s}3^{-n}\). Every retained member of the row has avoided
an earlier crossing. The selected target, elapsed raw date and
odd grade are therefore identical for all its members. On escape
\(Hv\le y<(3H/2)C_*v\) by the uniform correction bound. There are
only \(O_{R,K,a_{\max}}(\sqrt{\log X})\) rows in all.
Pigeonholing proves (1).

For (2), the retained rows whose target has \(M_H(y)\le D(y)\)
account for \(o(X)\) inputs on the octave, since their common
upper size is \(o(X/\sqrt{\log X})\). Each source contributes
\(A_{\tau}/y\le1/v\). Summing dyadic octaves and then sending the
discarded source fraction to zero retains the whole excess in the
logarithmic limit. The bounded-ratio target to source cutoffs cost
only \(O_H(1)\) in the unnormalized escaping harmonic sum.
For the converse upper bound, arrivals through any fixed raw date
give bounded count per target. The set \(M_H(y)>D(y)\) has density
tending to zero on octaves by \(\sum_{y\le Y}N_H(y)\le Y/H\).
Consequently finite-date arrivals contribute zero logarithmic mean
there, including finite-date arrivals at targets that also have late
visitors. The first-upward law makes the remaining late periodic
and late pre-minimum contribution arbitrarily small. This gives
the upper bound in (2) as well.

The near-linear demand uses the continuing low-root-to-high record
on escape. The central row multiplicity at a fixed low root, by
itself, also occurs on actual terminating trees. The signed-lift
families in [UPPER_EXIT_MULTIPLICITY.md](UPPER_EXIT_MULTIPLICITY.md)
give an unconditional smaller power lower bound for true positive
target fibres. No uniform positive-target upper bound of order
\(o(y/\sqrt{\log y})\) has been established here.
