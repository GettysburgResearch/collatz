# True square-component incidences in the gap immediately below every unit square

**Source-qualified written theorem.** Let \(T\) be the one-halving shortcut. Two positive integers are in the same component if their forward trajectories meet. There are absolute constants \(c,C,D_1>0\) such that for each sufficiently large odd positive \(m\) coprime to three, there is an integer \(\kappa\) satisfying
\[
 c\sqrt{\log m\log\log m}\le\kappa\le C\sqrt{\log m\log\log m}.
\]
At least
\[
       c\,\frac{m}{2^\kappa(\log m)^{D_1}}                                      \tag{1}
\]
distinct positive integers \(W\) satisfy all three conditions
\[
 (m-1)^2<W<m^2,\qquad 2^\kappa\mid W,\qquad
 W\text{ is in the component of }u^2
 \text{ for a positive integer }u\text{ whose orbit reaches }m.                  \tag{2}
\]
The integers stay an absolute positive multiple of \(m\) from both ends of this gap. Thus the lower bound is \(m\exp[-O(\sqrt{\log m\log\log m})]\) in the entire gap and an inverse fixed power of \(\log m\) as a fraction of its available multiples of \(2^\kappa\). The exponent can depend on the root. The root and its square ancestor are connected by the ordinary positive dynamics specified in (2). The population estimate does not identify the two components with each other.

## Prescribing the last shortcut segment

Use the [negative signed pilot and its full time-window estimate (4)](../explorer_b/SIGNED_PILOT_INVERSE_ROWS.md), which combines the [PR215 physical fixed-total row floor (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) with the [local physical square-grid comparison](MATCHED_SQUARE_STATES_FROM_EVERY_ROOT.md). Write \(F+1\) for the uniform pilot carry bound. Fix an absolute \(d_0\) large enough that \(2^{-d_0}(1+3(F+1))\le1/2\). Choose \(d\in[d_0,d_0+5]\) for which
\[
                   m'=(2^dm-1)/3
\]
is an odd positive unit modulo three. Indeed the six powers of two exhaust the units modulo nine, and the favorable residues for \(2^dm\) are \(4,7\bmod9\). This true single odd departure and the succeeding halvings send \(m'\) to \(m\) in \(d\) shortcut steps. In particular \(m'\asymp m\) with absolute constants.

Apply the negative row to \(m'\). Put \(q=\lceil40\log m'\rceil\), \(r=(3/4)^q\), \(h=\lceil B\sqrt{q\log q}\rceil\) for the fixed sufficiently large pilot constant \(B\), \(s_0=2q+h\), \(e_0=q+h\). The row contains
\[
             \gg (r3^h\sqrt q)^{-1}                                               \tag{3}
\]
distinct \(u=2^hv-1\), indexed by integers \(v\). They reach \(m'\) at date \(s_0\) with grade \(e_0\) and physical carry \(E_0=m'-3^{e_0}2^{-s_0}u\in[0,F+1]\). At the extended true root date \(s=s_0+d\), the odd grade is \(e=e_0+1\), and
\[
  m-E=3^e2^{-s}u,\qquad E=2^{-d}(1+3E_0),\qquad
      2^{-d_0-5}\le E\le1/2.                                                      \tag{4}
\]
As an affine function of \(v\), \(m-E\) has constant step
\[
                       \lambda=3\cdot2^{-d}r3^h.                                  \tag{5}
\]
In particular (3) is \(\gg\lambda^{-1}/\sqrt q\) uniformly.

## Matching the odd grades and counting integer outputs

For all chosen sources the pilot estimates give \(Q_{2s_0}(u^2)\le2e_0-h/2\), and at \(2s_0+4h\) they give \(Q_{2s_0+4h}(u^2)\ge 2q+3h-C_0\sqrt{q\log q}>2e_0+2\). The fixed pilot amplitude \(B>4C_0+10\) is sufficient. The at most \(2d\) additional departures before \(2s\) leave \(Q_{2s}(u^2)\le2e-h/3\) for large \(m\). Since the grade increases by at most one at a step, it first reaches \(2e\) at a date \(2s+\kappa\le 2s_0+4h\) with \(h/3\le\kappa\le4h\). At that date let \(E_*=T^{2s+\kappa}(u^2)-3^{2e}2^{-2s-\kappa}u^2\). The full-window estimate gives \(0\le E_*\le q^D\). The ordinary integer
\[
             W=2^\kappa T^{2s+\kappa}(u^2)=(m-E)^2+2^\kappa E_*                   \tag{6}
\]
has the claimed component, since \(\kappa\) initial halvings reach the displayed true square iterate. By (4), \((m-E)^2\) has distance \(\gg m\) from both ends of \(((m-1)^2,m^2)\), uniformly. The perturbation in (6) is at most \(2^{4h}q^D=o(m)\), giving the claimed physical margins.

There are \(O(h)\) choices of \(\kappa\) and \(O(q^D)\) choices of \(b=\lfloor E_*\rfloor\). Fix one pair retaining \(\gg\lambda^{-1}q^{-D-2}\) distinct parameters from (3). For a fixed integer output \(W\) on this cell, all values \((m-E)^2\) must belong to an interval of length \(2^\kappa\). They are separated by \(\gg m\lambda\) between consecutive distinct parameters, by (4) and (5). Its multiplicity is thus
\[
          O\!\left(1+\frac{2^\kappa}{m\lambda}\right).
\]
Here \(m\lambda\le m(3/4)^q3^h=o(1)\), uniformly over the bounded choices of \(d\). Dividing the cell population by this multiplicity proves (1) after increasing \(D_1\).

For a component-invariant binary mark \(f\) satisfying \(f(u)\le f(u^2)\), (1) supplies that many actual marked integers in the preceding square gap of every marked unit root. The opposite inequality propagates the zero label of every unmarked unit root. Equivalently, each selected point has \(\lfloor\sqrt W\rfloor=m-1\). The size loss includes the explicit power of two arising from the actual grade-matching date. A bound on ordinary mean label density alone does not specify the labels on this possibly sparse divisibility class.
