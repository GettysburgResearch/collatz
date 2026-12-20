# Critical trajectories with no smaller ancestor

**PROPOSED, 20 December 2026.** Two results use the same comparison of affine histories. The second does not assert computational hardness on a set whose descent decision is fixed.

1. [A single exceptional date](DOUBLE.md) keeps first descent by bit length hard on $n$-bit inputs even when every first-$n$ height is between $X/2$ and $(\log n)^{O(1)}X$. Until $r=\lfloor(1-\delta)n\rfloor$, every meeting with a smaller launch is forbidden, even at arbitrary incoming depth. Through $n$ there is either one dip on a common date after $r$, or none. Both first descents are finite. The proposed lower bounds are linear bounded-error quantum or classical bit queries, and $\mathrm{NC}^1$ hardness by nonuniform $\mathrm{TC}^0$ many-one reductions.
2. [The cost of a polynomial band](BAND.md) concerns **exactly** $n$-bit launches with positive multiplier scores bounded by $C\lceil\log_2 n\rceil$ and unrestricted incoming exclusion through $n+\lfloor c\lceil\log_2 n\rceil\rfloor$ target steps. For fixed $c\ge0$ and sufficiently large fixed $C$ the proposed log count is $Hn-\Theta(n/(\log n)^2)$, $H=h_2(\log_3 2)$. The sharper lower bound retains the extra trajectory conditions there.

## Dependencies and review order

| Note | What to check |
|---|---|
| [STRIP](STRIP.md) | When the two next parities disagree is predictable. The tilted mismatch bound transfers terminal preference to cube-root strips. |
| [DIP](DIP.md) | A return from [PR 249](https://github.com/GettysburgResearch/collatz/blob/17b1d1406c5bc5d11a7b30b5a43cdf77fa536007/research/circuit-memory-20261220/CRITICAL.md) separates labels at only one dip. An inverse program erases the label. The shorter-clock count charges the same body to the competitor. |
| [LOG](LOG.md) | An offset spacing and a shortened binary horizon under one prescribed trit residue give logarithmic discrepancy. This uses [TAIL](../growth/TAIL.md) and [XOR](../growth/XOR.md). |
| [SHARED](SHARED.md) | A communication argument selects instruction lists with the same launch trits, producing a single deterministic reduction with nonuniform advice. |
| [DOUBLE](DOUBLE.md) | Local conditioning on chunks and the first affine meeting bound improve the score width to $O(\log\log n)$. The incoming promise is still through $r$. |
| [EXACT](EXACT.md) | A separate high plateau gives the count $\ge 2^{(H-\epsilon)n}$ through the full target horizon in a polynomial height range. It uses DOUBLE §2 only from the new filtering analysis. |
| [BAND](BAND.md) | Conditioning centered chunks replaces the fixed entropy loss by $O(n/(\log n)^2)$. Review the distortion at first ties and the stability under initial edits in particular. |

Run `python3 -B critical/check_dip.py`, `python3 -B critical/check_shared.py`, `python3 -B critical/check_alignment.py`, and `python3 -B critical/check_band.py` from the packet root. The finite tests exercise row arithmetic, the dip and the trit collision, aligned histories, and small exact incoming trees. They do not verify the asymptotic proofs or certify all-depth exclusion on the large encoded launches.

All results concern changing finite ordinary inputs. The two-block arguments use the $p$-adic Subspace Theorem with ineffective thresholds. The lower bound in the first result takes the ancestry condition as a promise. It does not decide that promise or show that following the trajectory is the only efficient algorithm. No all-time survivor is obtained.

[Dip.lean](Dip.lean) proves the actual one-dip readout for every lift of the two relevant row entries under explicit incoming height hypotheses. It also proves that the late label **must** admit a smaller partner at step 104 of the readout. This explains why the current hard-input construction cannot claim the full ancestry horizon of the separate counting theorem. See [DIP §7](DIP.md).
