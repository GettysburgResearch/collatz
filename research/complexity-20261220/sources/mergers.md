# Which merger results are already available?

**Source comparison, 20 December 2026.** The linked PRs were open at inspection. These are proposed mathematical results on separate branches. The links freeze the proofs at their inspected commits. This comparison gives no new review status to the claims or their dependencies. Where a PR reports a Lean check, we did not rebuild it for this comparison.

Use the shortcut map $T(2x)=x$, $T(2x+1)=3x+2$. Let $Q_t(x)$ count odd departures before time $t$. There are three different questions.

* **Ordinary descent by a merger.** For a given $n>1$, find a positive $m<n$ and clocks $i,j$ with $T^i(n)=T^j(m)$. Doing this for every $n$ is equivalent to Collatz by strong induction. A putative least failure excludes every such meeting.
* **Balanced synchronization.** For several inputs $3^{h_i}x+c_i$, require a common time $t$, equal endpoints and a common adjusted count $h_i+Q_t$. A successful choice of the first $t$ bits of $x$ then works for every remaining continuation with positive starts. The common count makes the coefficient of the unread input the same.
* **Selective control.** In [Stérin's pending logspace draft, §§3–5](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf), the two copies of an unaffected label must coalesce while distinct labels remain distinguishable. A theorem merging the entire list would erase the state being computed. The freedom to select the next bits is still essential.

## The odd run example is prior work

[PR 125, VL-001](https://github.com/GettysburgResearch/collatz/blob/081dd4fb8af75b3b237a5eb4cef28b84bb5329be/research/paired-comparison/valuation-ladder/PROOF.md#L26-L62) credits [Sodelin's earlier exit constraint](https://github.com/Sodelin/Collatz-Conjecture-Work/blob/026aa4ad4be6453a005ab950b160a9f2204c5271/proof-search/lemmas/L6_Minimal_Counterexample_Exit_Constraint.md). For $n=2^r u-1$, $u$ odd, $r\ge2$, take $m=(n-1)/2$. If $3^r u\equiv1\pmod4$, then

$$
 T^{r+2}(n)=T^{r+1}(m)=T^{r+2}(n-1)=(3^r u-1)/4.
$$

This follows from the two odd runs followed by the parity pairs $00$ and $01$. Switching to $n-1$ just prepends a halving. In particular the example $15,14\to20$ after six steps is covered. If $3^r u\equiv3\pmod4$, the corresponding endpoints are $9C+2,C$ with $C=(3^{r-1}u-1)/4$. That comparison is unresolved in general.

[PR 135, FSS-002](https://github.com/GettysburgResearch/collatz/blob/40c59116ba9a3f94565d9782e4ffe3c97cc0ce71/research/paired-comparison/fixed-source-splicing/PROOF.md#L79-L109) handles an actual occurrence of $9C+2$ for $C=2^{2k+1}v$ with $v$ odd. After $2k+2$ steps it meets $T(3^{k+1}v)$. The relevant inequality is $3^{k+1}v<n$ against the **original** launch. A decrease relative only to the checkpoint is insufficient.

[PR 196, two-anchor obstruction](https://github.com/GettysburgResearch/collatz/blob/27d03cfe902660e06604eb55bb28ca3d2754ff48/research/astra-orbit-cycle-20261124/mergers/TWO_ANCHOR_MERGERS.md) explains the importance of letting the arrival time vary. For $2^r\mid n+1$, $3^A\mid n-1$, $r,A\ge1$, any smaller start reaching $T^h(n)$ for $0\le h\le r$ requires at least $h+A+1$ odd departures, regardless of its clock. At exact $r\ge2$ the bound $r+A+1$ extends through $h=r+1$. Yet the guarded formula above needs only $r$ odd departures at $h=r+2$. [The PR](https://github.com/GettysburgResearch/collatz/pull/196) reports Lean checks for the clock-zero obstruction and guarded histories. Its general positive-clock obstruction is a written argument.

## Multiple arms and the freedom to choose digits

[PR 130, UFS-002](https://github.com/GettysburgResearch/collatz/blob/53cf9b53bd568b1ab67601b00e789b464198e42b/research/paired-comparison/universal-finite-synchronization/PROOF.md#L143-L201) constructs a common meeting for any finite family $3^{h_i}x+c_i$ with nonnegative integral $h_i$ and integral $c_i$, on a subprogression of any prescribed progression. [UFS-004](https://github.com/GettysburgResearch/collatz/blob/53cf9b53bd568b1ab67601b00e789b464198e42b/research/paired-comparison/universal-finite-synchronization/PROOF.md#L261-L321) realizes arbitrarily many smaller original partners simultaneously for selected sources, even while the entire displayed trajectory of the larger source stays above its initial value.

[PR 242, LINEAR](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md#L1-L38) proposes a linear deadline for **all** $3^h x+c$ with $0\le h\le H$, $|c|\le2^H$. After prescribing any $r\le H$ low bits one can choose the remaining bits up to time $O(H)$ to obtain balanced synchronization. [ADVERSARY](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/ADVERSARY.md#L1-L26) allows sparse additional adaptive prescriptions and exhibits a two-arm obstruction at spacing six. An ordinary integer fixes **every** bit including all trailing high zeros. Its own path need never use any of the available continuations. Even $1,2$ never meet at equal times under the shortcut map, although they have an immediate unequal-clock meeting.

## The Fourier input

[PR 242, PAIR](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md) gives a proof of one bound from [David Leen, *Exact rates in Collatz synchronization*](https://doi.org/10.5281/zenodo.23268751) for a pair with count gap and displacement. Keep its displacement dependence distinct from the uniform logarithmic estimate cited by Stérin. [PR 237, ENTROPY §1](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/ENTROPY.md#L50-L92) already uses fusion to bound the translation loss for $b_{Q_t(x)}(-1)^{T^t(x)}$ with arbitrary unit phases. Averaging translations gives Fourier concentration. [DUAL](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/DUAL.md) also studies terminal correlations uniformly in the translation after averaging odd slopes. Neither a mean-square approximation nor a favorable average over slopes certifies a prescribed integer and slope.

**Test for further progress.** Identify the variable that can still be chosen after fixing $n$. If it is a competing start, prove its positivity, its size against $n$ and the exact meeting on the original trajectory. If it is a bit of $n$ itself, record the quantifier over extensions explicitly. This distinguishes a programmable finite computation from a universal descent certificate.
