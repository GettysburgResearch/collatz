# A finite check of the pair probability

[Weights12Pair.lean](Weights12Pair.lean) proves
[the estimate for prescribed residues](PROFILE_ENERGY.md)
at fixed counts. It uses stock Lean and the shortcut map T on
nonnegative integers. Let
\[
  M=2^i,\quad D=2^l,\quad g=3^G,\quad D\le g\le M,
       \qquad q+G=h+r .
\]
On inputs \(0\le x<MD\) set \(y=3^h x+c\). Count those for which

* the two odd counts through i steps are q and r,
* the intercept numerators \(B_i(z)=2^i T^i z-3^{Q_i(z)}z\)
  for \(z=x,y\) are each at most \(KM\), with \(K\ge1\), and
* the two states at i have prescribed residues U and V modulo D.

Then \(D\) times the count is at most \(8K^2 M\).
This is [checked_pair](Weights12Pair.lean) with \(V<D\).
Thus on uniform x the probability is at most \(8K^2/D^2\).
Conditioning on an odd x costs at most two. The input c in
the formal proof is nonnegative. For signed c use its residue
modulo \(MD\), since adding multiples of \(2^{i+l}\)
preserves the first i parities and changes the i-th state by a
multiple of \(2^l\).

The discrete proof gives a count without using an asymptotic
mesh argument. Write \(u=B_i(x),\ v=B_i(y)\). The integer
\[
               a=gu+KM+MV-v
\]
is nonnegative and has the fixed residue
\(gMU+3^r c+KM\) modulo \(MD\). Use the two indices
\[
              \left(\left\lfloor a/(MD)\right\rfloor,
                       \left\lfloor v/g\right\rfloor\right).
\]
The first determines a. Hence v modulo g is determined, and
the second index determines v itself. Now u is determined, and
\(3^q x+u\equiv MU\pmod{MD}\) determines x. Counting the
possible indices gives the bound. This arithmetic proof is
independent of the concentration and spectral arguments, which
remain written mathematics.
