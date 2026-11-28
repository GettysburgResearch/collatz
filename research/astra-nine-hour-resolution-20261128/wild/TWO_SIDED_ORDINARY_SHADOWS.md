# Positive ternary shadows and nonpositive binary shadows at a real spike

Let \(y_i\) be an actual odd escape ray, \(H_i\) its homogeneous height and \(d_i=H_i-y_i>1\). Use the shortcut clock \(n_t=T^tn_0\) when specifying a number of bits, extending \(H_t\) by raw homogeneous transport and writing \(D_t=H_t-n_t\). Every late forward state on the ray has macroscopic incoming profile in its own clock, by [rank concentration](TWO_ENDED_RANK_FLOW.md) and the [physical tower cutoff](NATIVE_HEIGHT_PHASE_WINDOWS.md). The following arithmetic inequalities operate at the original integers.

## Two finite tests with opposite signs

Put \(A_{i,j}=H_i/H_{i-j}\) and \(R_{i,k}=\tfrac13\sum_{j=1}^k A_{i,j}\) for \(1\le k\le i\). If \(v\) is the least **positive** representative of \(y_i\bmod 3^k\), then
\[
 v\ \ge\ R_{i,k}+A_{i,k},\qquad
 v+d_i\ \ge\ A_{i,k}(1+d_{i-k}).                                      \tag{1}
\]
Indeed replay the last \(k\) odd gaps in reverse from \(v\). Each inverse \((2^e v-1)/3\) is integral at its turn, since the terminal target was fixed modulo \(3^k\). Starting from any positive integer, an integral such inverse is positive and odd. The ending source is therefore an integer \(b\ge1\), with \(v=R_{i,k}+A_{i,k}b\). The same affine relation at the actual source gives \(R_{i,k}=A_{i,k}d_{i-k}-d_i\). The finite first inequality needs no escape assumption if the ratios are read off the word.

In the other time direction let \(r=3^q/2^s\) be the multiplier of the actual next \(s\) shortcut decisions from \(n_t\). For **any** multiple \(w\) of \(2^s\) with \(w\ge n_t\),
\[
                  H_t-w\ \le\ D_{t+s}/r.                              \tag{2}
\]
The signed integer \(n_t-w\le0\) has the same first \(s\) decisions, and the signed shortcut rule preserves the nonpositive integers. Subtracting the two affine evolutions gives \(r(H_t-w)=D_{t+s}+T^s(n_t-w)\). More generally a fixed positive center \(u\equiv n_t\pmod{2^s}\) gives the exact relation
\[
                  r(D_t+u)=D_{t+s}+T^s u.                               \tag{3}
\]
These inequalities involve an entire low residue, in contrast to the moving finite word in the [defect window](NATIVE_DEFECT_DIGIT_WINDOWS.md).

## Records and bounded drawdowns in the unrestricted escape regime

At any homogeneous record \(H_i\ge\max_{0\le j<i}H_j\), equation (1) yields
\[
     (y_i\bmod 3^k)_{+}\ge 1+k/3\qquad (1\le k\le i).                 \tag{4}
\]
For every prescribed positive integer \(u\), choose \(K>3(u-1)\) with \(3^K>u\). No such record with \(i\ge K\) belongs to \(u\bmod 3^K\). Equivalently, the ternary accumulation set of the infinitely many actual record roots is compact and disjoint from **every** positive ordinary integer. More generally, if \(H_{i-j}\le L H_i\) for all \(j\le K\), the lower in (4) is \((1+k/3)/L\). Conversely, a match \(y_i\equiv u\bmod 3^k\) with \(u\) positive forces \(\sum_{j=1}^k H_i/H_{i-j}\le3u\), hence some \(H_{i-j}\ge kH_i/(3u)\). The scale in this drawdown is supplied by the actual matched ternary precision.

## If the physical defect stays bounded

Suppose \(d_i\le B\) on a tail, with \(B>1\), and reindex that tail at zero. Put \(\lambda=(1-1/(3B))^{-1}>1\). Telescoping the reflected recurrence and using \(1<d_i\le B\) gives
\[
 A_{i,k}=\frac{d_i}{d_{i-k}}\prod_{j=i-k}^{i-1}(1-1/(3d_j))^{-1}
       \ge \lambda^k/B.                                                \tag{5}
\]
Thus at **all** late odd roots, the least positive residue in (1) is at least \(\lambda^k/B\) for every \(k\le i\). Their full ternary accumulation set omits a neighborhood of every positive ordinary integer. No assertion that this closed set has measure zero is needed.

On the raw tail there are constants \(C,c>0\), \(\Lambda>1\) depending only on \(B\), such that \(1<D_t\le C\) and every \(s\)-tick multiplier satisfies \(r\ge c\Lambda^s\). Indeed \(2^{e_i}=(3d_i-1)/d_{i+1}<3B\), so consecutive odds are separated by at most a fixed \(E\) ticks. The intermediate defects are the endpoint's dyadic multiples, bounded above by \(3B/2\) after an odd raw departure. Each odd departure multiplies \(D/H\) by at most \(1-1/(3C)\) and even ones preserve it. There are at least \(s/E-1\) odd departures. This gives the asserted uniform exponential gain.

Three consequences retain the unpadded source.

1. For every integer \(w\in[n_t,H_t]\), (2) gives \(0\le H_t-w\le (C/c)\Lambda^{-v_2(w)}\). In particular, for any \(0<\epsilon<1\) there exists a fixed \(s\) such that \(H_t\bmod 2^s\) always avoids \([\epsilon,1)\). Otherwise \(w=\lfloor H_t\rfloor\) is a multiple of \(2^s\) in that interval of integers, because \(D_t>1\).
2. For each positive ordinary center whose forward orbit is bounded, (3) gives a uniform bound on \(v_2(n_t-u)\). Thus the binary accumulation set also omits a neighborhood of each such center. The ternary conclusion covered *all* positive integer centers, independently of their future.
3. The defect is a Hölder-continuous function of the actual binary coordinate on the closure of the raw tail. If \(n_t\equiv n_{t'}\bmod 2^s\), their next \(s\) letters are the same and subtraction of the reflected affine maps gives \(|D_t-D_{t'}|\le 2C/(c\Lambda^s)\). This extends uniquely by uniform continuity. At a periodic binary point \(u\) of the closure the period multiplier exceeds one, by (5) in the raw normalization. Since its rational periodic address is the negative of the unique periodic reflected real value, the extended defect there is \(-u\).

A compact ternary set can omit every positive ordinary integer, and a compact binary set can avoid all the terminating ones. Entry into one of the resulting *low* cylinders at the right source is still needed to turn this into an exclusion. The joint moving-word theorem controls a fixed string at bounded displacement high in the integer. It does not force a bounded least residue in all the lower places. These comparisons sharpen the role of positivity and real growth in [PR219's time-density separation](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/outside/CONGRUENCES_TO_SHORT_PREDECESSORS.md), which uses a different return argument and growing sets of terminating centers. The signed and positive representatives here are elementary finite affine lifts.
