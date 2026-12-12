# Recovering ternary addresses at zero drift

**Proposed written theorem.** The affine classification at the start
of [Affine cuts](AFFINE_CUTS.md) holds also at its missing endpoint
\[
                         p=\log_3 2.
\]
That is, for the ternary law of independent reverse bits with
probability p of a one, all rational affine overlaps come from
replacing a finite outer word. The same description of the masses
holds. The address determines the individual bits almost surely.
We give a finite-depth error bound below.

There is no longer any positive drift to make the last term of
a long affine product dominate. The first step is to compare the
running maxima on **both** paths at equal ternary precisions.
A clock delay costs more in bit probability than it can gain
from extra choices of the integer part of a correction. At a
record, this recovers both clocks within a logarithmic error.
The second step uses independent excursions between successive
increases of the maximum. In this time variable the correction
has summable tails along almost all the tests we need.

## 1. Finite statement

Use natural logarithms. Write
\[
    a=\log(3/2),\quad b=\log 2,\quad c=\log 3,\quad
    \kappa=-\log(2(1-p))>0 .
\]
Letters are sampled in **reverse** order. For the first n letters
of X write \(Q_n\) for their odd count, \(S_n=cQ_n-bn\), and
\(S_n^*=\max_{t\le n}S_t\), including time zero. Write u for
the letters in physical order. Then, as in Affine cuts,
\[
 F_u(z)=e^{S_n}z+\beta_u=e^{S_n}(z+C_u),\qquad
 \beta_u=\tfrac12\sum_{1\le t\le n\,:\,X_t=1} e^{S_{t-1}} .
\]
We also use X for the corresponding ternary address. For Y use
primes on the clocks, counts and heights.

Fix a nonzero rational \(\eta\) with numerator and denominator
prime to six, a positive D prime to six clearing its denominator,
and a constant B. Consider
\[
 \phi(z)=\eta 3^j z +d,\quad |j|\le B\log N,\quad
 |d|_\infty\le N^B,\quad D3^{\max(0,-j)}d\in\mathbb Z.               \tag{1}
\]
For \(1\le h\le N/4\) there is a set of reverse sequences of
probability at least
\[
                1-O_{\eta,D,B}\big((\sqrt h+\log N)/\sqrt N\big)
                                                                         \tag{2}
\]
such that for **any two** sequences in this set and any map (1),
\[
      Y-\phi(X)\in 3^{2N}\mathbb Z_3
      \quad\Longrightarrow\quad
      \phi=\mathrm{id},\quad X_{1:h}=Y_{1:h}.                       \tag{3}
\]
We may suppose N is large. By the identity case this gives an
error bound for recovering an outer segment of the address from
its residue, with arbitrary tie-breaking among compatible good
segments. Only the good segments are to be used for decoding.

As in [Affine cuts §5](AFFINE_CUTS.md), take a general rational
affine relation and orient it to have slope of 2-adic valuation
\(-l\le0\). Remove k outer letters on the input and \(k+l\) on
the output, with \(k=\max(0,-l-v_2(d))\) for nonzero translation d
and zero otherwise. The transformed relation has unit slope at
two and intercept integral there. Its 3-adic denominator is
automatically allowed in (1) for an exact relation between trits.
Taking \(N=2^r,\ h=\lfloor\sqrt N\rfloor\), Borel–Cantelli gives
(3) eventually for every fixed choice of the parameters in (1),
simultaneously over countably many choices and after every finite
shift. Thus the two inner words are equal and the inner relation
is the identity. The converse and the overlap masses follow as
in that reference. It remains to prove (2)–(3).

## 2. Comparing the two clocks

For the moment discard sets of probability \(O(N^{-3})\).
We can require that by \(4N\) letters each word has at least
\(3N/2\) ones, by a binomial tail. Let \(n_i\) be the position
of the i-th one of X, with \(n_0=0\), and \(m_k\) the corresponding
position in Y. Consider \(n=n_i,\ m=m_{i+j}\), with
\(0<i\le N+|j|\) and \(i+j>0\). In these comparisons use only
indices at most \(N+2|j|\).

For words satisfying the congruence in (3) we can impose
\[
        \kappa(m-n) \le {S'}_m^*-S_n + C\log N
                    \qquad\text{whenever }m\ge n .                 \tag{4}
\]
Here and below the constant C may increase. We prove this by
removing bad **Y** words, allowing all X words. Fix the map,
i,n,m and a particular X prefix of length n. It fixes the class
of Y modulo \(3^{i+j}\). Among compatible Y prefixes v with
\({S'}_m^*\le H\), the number of choices is at most
\[
                       1+m\exp(H-S'_m).
\]
Indeed \(C_v\le m\exp(H-S'_m)\). The class fixes the fractional
part of \(C_v\), and its integer part determines v at fixed clock
and count by [the numerator test](CriticalRecords.lean). Classify
\({S'}_m^*\) into intervals \((H-1,H]\) with H integral,
including zero in the interval ending there. Only \(O(N)\) bins
are needed.

Each such prefix has probability relative to the prescribed
X prefix of
\[
              (p/(1-p))^j(1-p)^{m-n}.
\]
Since \(S'_m=S_n+cj-b(m-n)\) and \(H\ge S'_m\), the total
relative probability in this bin is at most
\[
              N^{O(1)}\exp\big(H-S_n-\kappa(m-n)\big).
\]
If (4) fails, this costs an arbitrarily large inverse power by
taking C large. Sum first over the X prefixes with their own
probabilities. The remaining choices, including the maps (1),
are polynomial in N. This proves (4) with the stated exceptional
probability, uniformly. Apply the same argument in reverse using
\(\phi^{-1}\), allowing precision \(2N-|j|\) and enlarged fixed
parameters. This precision still exceeds all the indices used.

If \(m<n\), then \(S_n\le S'_m+O(\log N)\) by the clock identity.
Consequently
\[
 S_n\le {S'}_m^*+O(\log N), \qquad S'_m\le S_n^*+O(\log N).
\]
Taking running maxima on the two sides, at all paired odd counts
up to this pair, yields
\[
                  |S_n^*-{S'}_m^*|=O(\log N).
\]
Both maxima occur at ones or zero. At most \(|j|\) unmatched
initial odd counts contribute \(O(\log N)\). In particular,
**at every X record** \(n=n_i\le N\) with \(i+j>0\),
\[
              |m-n|=O(\log N),\quad
     |S'_n-S_n|=O(\log N),\quad {S'}_n^*\le S_n+O(\log N).          \tag{5}
\]
For \(m\ge n\) use (4), and for \(m<n\) use
\(b(n-m)=S'_m-S_n-cj\). Heights have bounded increments.

## 3. Only a logarithmic number of unequal bits

At such an X record take u and v of **the same length n**, and
form the affine map
\[
       F_v^{-1}\phi F_u(z)=A z+E,\qquad
       A=\eta3^{s},\quad s=j+Q_n-Q'_n,\qquad
       E=(\eta3^j\beta_u+d-\beta_v)e^{-S'_n}.
\]
By (5), \(|s|=O(\log N)\) and \(|E|_\infty\le N^{O(1)}\).
Ternary compatibility gives \(v_3(E)\ge\min(0,s)\), while E
is integral at two and the remaining denominators divide D.
There are only polynomially many possible pairs \(s,E\).

For any such prescribed pair, run the two physical paths from
binary inputs \(x,y=A x+E\). Given u, the n physical parities
on the second arm equal v when this pair comes from our words.
Indeed \(F_v(y)=\phi F_u(x)\) is integral at two. As in
[Affine cuts §§2–4](AFFINE_CUTS.md), at physical date t the
relation is \(y_t=\eta3^{s_t}x_t+E_t\). The two parities
disagree according to an indicator \(I_t\) known before the
next bit of u is exposed. On a disagreement, \(s_{t+1}-s_t\)
is \(1-2e_t\), where \(e_t\) is that bit. Otherwise it is zero.
For a sufficiently small positive \(\lambda\),
\(b_\lambda=(1-p)e^\lambda+p e^{-\lambda}<1\), and
\[
 \mathbb E\big[\exp(\lambda(s_n-s)) b_\lambda^{-\sum I_t}\big]=1 .
\]
This estimate is under ordinary independent sampling of the n
physical letters, which has the same probabilities under reversal.
A compatible pair has \(s_n=j\). Summing the bound for prescribed
pairs and all \(n\le N\), we may remove X events of probability
\(O(N^{-3})\) and have
\[
                            \sum_{t<n} I_t\le C_0\log N            \tag{6}
\]
for every comparison at one of these records. In this step we
have used neither a conditional product law at record times nor
independence of X and Y.

## 4. Finding enough independent blocks

Take successive reverse record dates
\[
 \tau_0=0,\qquad
 \tau_{r+1}=\min\{t>\tau_r:S_t-S_{\tau_r}\ge a\}.
\]
Each increase belongs to \([a,2a]\). The blocks of X ending
at these dates are independent with the same law. Their lengths
\(L_r=\tau_r-\tau_{r-1}\) have
\(\Pr(L_r>t)\ll t^{-1/2}\).

Here are elementary bounds for the times used below. The centered
walk has bounded increments and positive variance. For a target
\(A>0\), the probability of failing to reach it in t steps is
\(\ll (A+1)/\sqrt t\). For \(A\le\sqrt t\) stop at the first
exit from \((-\sqrt t,A)\). This time has finite expectation,
for a long enough fixed run of ones forces exit. The mean-zero
identity gives lower exit probability \(O((A+1)/\sqrt t)\)
by bounded overshoot. The second moment of the exit position
is \(O((A+1)\sqrt t)\), so the variance identity bounds the
expected exit time by the same order. Use Markov's inequality.

Let r be the first record index with \(\tau_r\ge h\) and take
\(M=\lceil C_1\log N\rceil\), with a sufficiently large fixed
\(C_1\) chosen last. We have
\[
          \Pr(\tau_{r+M}>N)\ll (\sqrt h+M)/\sqrt N .               \tag{7}
\]
Indeed, conditional on the walk through h, a subsequent rise from
\(S_h\) by \(S_h^*-S_h+2a(M+2)\) forces all these crossings.
The expected drawdown at h is \(O(\sqrt h)\) by the second
moment maximal inequality. This proves (7). Take \(n=\tau_{r+M}\)
outside this exception. Increase \(C_1\) so that the record has
\(Q_n+j>0\) for all maps (1), and apply (5)–(6).

In the next section consider \(i=r+\lceil M/2\rceil,\ldots,r+M\).
The physical date \(t=n-\tau_i\) leaves the first \(\tau_i\)
reverse bits still to read. Let \(A_t,E_t\)
denote the current slope and intercept. We will test a fixed
number K of **whole record blocks** starting at this date in
physical order, that is, blocks \(i,i-1,\ldots,i-K+1\) with
the bits inside each block also reversed.

## 5. Controlling both corrections

Charge each record block k of X with the number \(d_k\) of
mismatches in its time interval, comparing to Y at the same
reverse dates. By (6), \(\sum_k d_k\le C_0\log N\).
Except for at most \(6 C_0\log N\) indices i, one has
\[
           6\sum_{\ell=k}^i d_\ell\le i-k+1
                              \qquad(1\le k\le i).
\]
Indeed set \(R_i=\max(0,R_{i-1}+6d_i-1)\) starting at zero.
Each positive \(R_i\) spends one unit and \(R_i=0\) suffices.
See [CriticalRecords.lean](CriticalRecords.lean).

For such i, for every \(\tau_{k-1}\le j'<\tau_k,\ k\le i\),
\[
 S_{j'}-S_{\tau_i}\le -a(i-k),\qquad
 S'_{j'}-S'_{\tau_i}\le -a(i-k)+c(i-k+1)/6
                            \le a-a(i-k)/2 .
\]
Here \(c/6<a/2\). For each arm the part of its remaining
correction coming from before block \(i-K+1\) in reverse order
is bounded by
\[
                     e^a\sum_{k\le i-K} L_k e^{-a(i-k)/2}.        \tag{8}
\]
Also \(S'_{\tau_i}\ge aM/2-cC_0\log N\), so
\(|d|_\infty e^{-S'_{\tau_i}}=o(1)\) for \(C_1\) large.

We can make (8) smaller than any given \(\delta>0\) for all
but \(M/32\) of our i, outside X events of probability
\(O(N^{-3})\). For \(k\le r\), the bound is at most
\(e^a N e^{-a M/4}\) using \(\tau_r\le N\). For \(r<k\le i-K\),
the condition \(L_k\le e^{a(i-k)/4}\) suffices, after summing
the geometric series and taking K large. A length \(L_k\) can
violate this condition at at most
\[
             (1+4a^{-1}\log L_k){\bf1}_{L_k>e^{aK/4}}
\]
indices. These variables for \(r<k\le r+M\) are independent
because r is a stopping index for the successive blocks. They
have an exponential moment at a fixed positive parameter and
expectation tending to zero as K increases. The exponential
Markov bound gives probability \(O(e^{-c_1 M})\) of total
exceeding \(M/32\), with \(c_1>0\) for large K. This suffices by
increasing \(C_1\). At most \(K C_0\log N\) further indices have
any mismatch in the K tested blocks.

## 6. Using the record blocks as fresh samples

For each tested i with all the preceding requirements, let w
be the common K-block physical word. Equation (7) in
[Affine cuts](AFFINE_CUTS.md), applied to the two remaining
words of length \(\tau_i\), gives
\[
      |E_t-(A_t-1)C_w|\le (1+|A_t|)\delta+o(1).                    \tag{9}
\]
If \(A_t=1\), then \(D E_t\) is an integer, as in that note
(or use the remaining words and the integrality at two and three).
So (9) forces the identity for small enough \(\delta\).
If \(A_t\ne1\), then
\[
     \left|C_w-E_t/(A_t-1)\right|\le C_\eta\delta+o(1)
\]
with \(C_\eta=\sup_{\eta3^s\ne1}(1+|\eta3^s|)/|\eta3^s-1|\)
over integer s.

For K independent record blocks put in physical order as above,
\(C_w\) converges in law to an atomless variable as K increases.
Indeed we can sample the reversed blocks in physical order.
A reversed block w' has \(M_{w'}\ge e^a\) and
\(0\le C_{w'}\le |w'|\), since it ends at a reverse record
before reversal. The physical concatenation law for corrections
uses the maps \(x\mapsto C_{w'}+x/M_{w'}\) with the first
physical block outermost. The length bound in §4 gives almost
sure convergence by exponential discounting. Any atom of
maximum mass would give a finite nonempty set permuted by
every one of these contractions, hence a common fixed point.
The block consisting just of one has fixed point 1. A possible
record block beginning with a reverse zero followed by ones
has a physical zero, so its correction map sends 1 strictly
above 1. Indeed the bit maps for corrections are \(x\mapsto 2x\)
and \(x\mapsto(1+2x)/3\). Thus there is no such atom.

Choose \(\delta\) small and K large so the probability of the
last interval test in (9) at any specified target is at most
\(2^{-10}\), for N large. This follows from tightness and the
atomless limit, uniformly for all sufficiently large K.
Enlarge K for (8) and then \(C_1\) for all the preceding estimates.
At least \(M/4\) of the indices in §4 meet the requirements of
(9). An identity at any of these tests implies (3), since it
persists for the remaining \(\tau_i\ge h\) physical letters,
with final relation \(\phi\). Otherwise at least \(M/4\) of
the interval tests have to succeed.

To estimate this last event, prescribe the initial pair \(s,E\).
Read the M blocks after r from last to first, in physical order.
These are independent samples even though their total length is
random. The target at the start of a block depends only on this
initial pair and on previously read letters. Assign an arbitrary
target at slope one. In this probability bound we impose no
conditions on the total length, compatibility, or corrections.
Some residue class of i modulo K has at least \(M/(4K)\)
successes. The corresponding tests use disjoint blocks of K
samples, each conditionally successful with probability at most
\(2^{-10}\). Summing over possible subcollections costs at most
\[
                K\,2^{1+M/K}\,(2^{-10})^{M/(4K)} .
\]
This absorbs the polynomial number of initial pairs and leaves
\(O(N^{-3})\) after choosing \(C_1\) large enough. Together
with (7) this proves (2)–(3).

## What this settles

In particular, the zero-drift address law is singular to all
of its translates by nonzero integers. It is singular to Haar
measure as well. An absolutely continuous part would overlap
its own translates by sufficiently large powers of three by
continuity in the Haar L¹ norm. The direct inputs are the finite arithmetic and
two-path identities in Affine cuts and elementary estimates
for independent bits. [CriticalRecords.lean](CriticalRecords.lean)
checks the integer slot test in §2 and the cost and interval
bounds in §5. The probability argument is written mathematics.

The zero-drift proof uses unbounded fluctuations
of centered independent bits. It does not rule out the exceptional
case of a single bounded-height word or any ordinary cycle.
