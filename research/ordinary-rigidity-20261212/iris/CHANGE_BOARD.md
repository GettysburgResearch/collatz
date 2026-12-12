# Checking the discrete binary-change bounds

[ChangeBoard.lean](ChangeBoard.lean) is a standalone Lean 4.36.0 file with matching Mathlib. From a matching Mathlib project run

```sh
lake env lean -DwarningAsError=true /path/to/ChangeBoard.lean
```

If the Mathlib directories are already on `LEAN_PATH`, run `lean -DwarningAsError=true ChangeBoard.lean`. The final three axiom reports list only `propext`, `Classical.choice` and `Quot.sound`.

Write \(R(z)\) for `ChangeBoard.changes z`, the number of binary digit changes after padding by zeros to the left and right. Set \(m=2^k\), so \(3^k=m^{\log_2 3}\). The following are unconditional.

* `ChangeBoard.powers` proves \(3^k\le 13\sum_{t<m} R(3^t)\).
* `ChangeBoard.rational` proves \(3^k\le 2^{50}\sum_{t<m}R(\lfloor P3^t/Q\rfloor)\) for all positive integers \(Q\le P<2Q\).
* `ChangeBoard.odd_high` proves
  \[
      3^k\le 2^{52}\sum_{t<m}R(x_t),\qquad
      3^k\le 2^{52}\sum_{t<m}R(y_t)
  \]
  for any block with \(x_t\ge4^m\) and \(2^{e_t}x_{t+1}=3x_t+1\) on internal steps. The exponents are arbitrary naturals. Put \(L=\lfloor\log_2 x_0\rfloor\), \(H_t=\sum_{j<t}e_j\). The prefix \(y_t=\lfloor x_t/2^{L-H_t}\rfloor\) uses at most \(2m\) leading binary digits by `head_approx`, which proves \(H_t\le L\) and \(y_t<4^m\).

The [continuous argument](TRIANGLES.md) has its own constants and includes the transfer to arbitrary fixed words. That transfer and the claim with arbitrary real starting multipliers are written mathematics. All three Lean statements above count changes.

## Proof map

The discrete board consists of cells \((t,s)\) with \(s<t<m\). For \(Y=P3^t/Q\) a cell is covered if the distance from \(Y\) to a positive multiple of \(2^{\lfloor\log_2 3^s\rfloor+3}\) is at most \(3^s\). If uncovered, some neighboring binary digits in that three-bit test differ. A covered cell has a unique such center. On stepping forward, a center triples and a nonzero distance triples. Removing all factors of three from the center identifies the unique birth of its triangle. A very small distance causes an initial rectangle along the bottom edge. The lemmas `build_packing` and `controls` turn this construction into a disjoint family whose sum of side lengths \(S\) is at most twice the total changes \(F\). Also \(D=2S+2E\le8F\), with \(E\) the number of uncovered cells.

For triangles of sides \(r\) and initial rectangular waits \(w\), put
\[
  G(J)=\sum(r^2-(r-J)_+^2),\quad C(J)=2\sum_{r<J}rw,\quad
  X_i=G(2^i)+D+m.
\]
The disjoint strips before births give `packing_scale`, hence \(3X_{i+1}\le4X_i+C(2^{i+1})\). Also \(X_{i+1}\le2X_i\). If \(P=Q=1\) all waits vanish, giving `powers` by direct iteration. In general the sum of waits is at most \(m\). The board area and \(4rw\le4r^2+mw\) give \(4^k\le6X_k\). For the accumulated cost define
\[
 A_0=0,\qquad A_{i+1}=2A_i+C(2^{i+1}).
\]
Each tile first contributes when the scale passes its side. Summing the resulting geometric series separately for each wait gives \(A_i\le4\cdot 2^i m\). Two inductions yield
\[
 3^s X_s\le4^s X_0+3^s A_s,\qquad
 (q+2)X_{s+q}\le2^{q+1}X_s+A_{s+q}.
\]
For \(k=s+76\), use \(q=76\) and \(78X_k\ge13\cdot4^k\). The errors \(A_k+2^{77}A_s\) are at most \(12\cdot4^k\), leaving a positive term. This gives `root_bound`, then `rational` since \(X_0\le13F\). The smaller scales follow from \(F\ge m\).

Finally \(U_t=2^{H_t}x_t\) satisfies \(U_{t+1}=3U_t+2^{H_t}\), hence \(U_t\le 4^t x_0\) and \(0\le 4^m(U_t-3^t x_0)\le4^t x_0\). This puts \(y_t\) within one unit of the rational-seed integer part with \(P=x_0, Q=2^L\). Rounding upward loses at most two padded changes, and taking the prefix adds at most one.

These results constrain all high paths. A lower bound on changes among leading bits does not determine the low-bit valuation \(e_t\) or prove a descent.
