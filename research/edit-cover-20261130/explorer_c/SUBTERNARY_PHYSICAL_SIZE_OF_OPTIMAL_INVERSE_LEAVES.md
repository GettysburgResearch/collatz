# Maximum-offset inverse leaves lie below their own ternary precision

Fix an ordinary positive odd ternary unit \(z\). At each depth \(m\) maximize the real normalized offset \(\beta=\sum_{i=1}^m3^{i-1}2^{-E_i}\) over true inverse odd words from \(z\), where \(E_i\) is the cumulative outward raw clock. Write \(s_m,v_m\) for the maximizing word's clock and positive outer source with a unit leaf, and \(s_m^{\rm all},v_m^{\rm all}\) for the versions with any ordinary odd leaf.

**Theorem.** For every \(m\ge1\),
\[
  s_m\le3m+3,\qquad s_m^{\rm all}\le3m+2,\qquad
  v_m<8z(8/3)^m,\qquad v_m^{\rm all}<4z(8/3)^m.
\]
In particular \(v_m/3^m\) and \(v_m^{\rm all}/3^m\) tend to zero exponentially at every fixed ordinary terminal. For \((9/8)^m>8z\), either maximizing leaf is literally the least positive representative of its residue modulo \(3^m\). The conclusion holds uniformly for changing terminals satisfying this displayed inequality. This sharpens the elementary four-divisions-per-step bound across the threshold \(2\log_2 3\). It does not assert coincidence of residues from two different terminal trees.

## Short legal replacements

Write \(D_m=s_m-s_{m-1}\), with \(s_0=0\). By the [finite winner transition](LINEAR_OPTIMIZER_CLOCKS_AND_A_FIXED_ORDINARY_CORE.md), every \(D_m\ge0\) is an actual exponent in \(\{1,2,3,4\}\), and the new winning path extends the preceding winning path by the least legal unit inverse. A negative increment is at most \(-1\). On any consecutive stretch of positive increments, every contiguous word is greedy at its own terminal and is a maximum-offset unit word there. Indeed, ending the stretch at the end of the selected subword gives an actual global winner. Retain its outward prefix before the subword; any better unit replacement of the remaining suffix would strictly raise the global reward. This is a property of a run of *consecutive finite winners*. It places no universal forbidden-factor restriction on an arbitrary forward word whose prefixes are optimal.

If \(e\ge3\) is a least unit exponent, its smaller alternative \(e-2\) must have given a multiple of three. The actual chosen parent is four times that alternative plus one and is therefore \(1\bmod3\). The next outward exponent, if present, must be even.

Three explicit replacements exclude short factors in these stretches. For each row of the table, \(a\) is the actual initial exponent and \(y=I_a(z')\) the actual first parent at the starting terminal \(z'\) of the factor. Replacing \(a\) by \(a+2\) gives the new parent \(4y+1\). Listed gaps are read outward. The gain in \(\beta\) is shown after multiplication by \(2^a\).

| Original gaps after \(a\) | Replacement gaps after \(a+2\) | Forced class of \(y\) | Positive representative \(y\) | Scaled gain |
|---|---|---|---:|---:|
| \(4,4,4\) | \(1,2,1\) | \(25\pmod{81}\) | 25 | \(405/4096\) |
| \(4,2,4,4\) | \(1,2,2,1\) | \(34\pmod{243}\) | 277 | \(1215/16384\) |
| \(2,3,4,4\) | \(1,1,2,1\) | \(220\pmod{243}\) | 463 | \(1215/8192\) |

Each original suffix of length \(l\) ends in a greedy four, so its final parent is \(1\bmod3\). The inverse affine formula now determines its initial \(y\bmod3^{l+1}\) uniquely. At the three listed representatives the successive original parents, omitting \(y\), are respectively
\[
 (133,709,3781),\quad (1477,1969,10501,56005),\quad
 (617,1645,8773,46789).
\]
The successive replacement parents, omitting \(4y+1\), are
\[
 (67,89,59),\quad (739,985,1313,875),\quad (1235,823,1097,731).
\]
This checks legal unit outputs. Perturbing \(y\) by a multiple of \(3^{l+1}\) preserves all required divisibilities and final unit trits. Every integral inverse from a positive odd terminal with a positive exponent remains positive. Finally, if the original and replacement suffixes have rewards \(b,c\), the scaled gain is \((1+3c)/4-(1+3b)\), giving the three strictly positive rational numbers in the table.

## Charging the raw clock

In a positive-increment stretch discard its first letter. In the remaining string, the factors \(444\), \(4244\) and \(2344\) are forbidden, since their immediately preceding letter would supply the initial \(a\) in the appropriate replacement. A letter three or four must be followed by an even letter wherever there is a next letter.

Measure excess relative to three per letter. A four costs one unit of positive excess, while either a one or a two can pay at least one unit. Runs of fours have length at most two. Charge the last four in each run to the following two, whenever present. For a double run charge its first four as follows. A preceding one pays directly. A preceding two pays directly and could not already have paid as the two after a four, because \(4244\) is forbidden. If the preceding letter is three, then its own preceding letter must be one: a three or four can only be followed by an even letter, and a two here would give \(2344\). Use that one. A direct charge of this latter kind or of a preceding one determines one particular double run; these do not conflict with the following-two charges. The start of the string can leave one such first four unpaid and its end can leave one last four unpaid. Thus the remaining string has excess at most two. Restoring its first letter brings the full stretch excess to at most three.

If among the first \(m\) increments there are \(k\) negative ones, the positive increments form at most \(k+1\) stretches. Each negative increment contributes at most minus four relative to the reference three. Hence
\[
       s_m\le 3m+3(k+1)-4k=3m+3-k.
\]
For the unrestricted outer source, the positive leaf comparison gives \(s_m^{\rm all}\le s_{m-1}+2\le3m+2\). Applying \(v=2^s3^{-m}(z-\beta)\) proves the physical estimates, including the stated strict inequalities.

The standalone Lean certificate checks the combinatorial step independently of the charging argument. It encodes the previous four letters, checks an integer potential on all 625 memory states, and telescopes the bound for every finite allowed string with arbitrary negative clock drops. The ordinary rewrite and the mathematical connection of these strings to maximizing leaves are given above. [Lean source](WinnerClock.lean).
