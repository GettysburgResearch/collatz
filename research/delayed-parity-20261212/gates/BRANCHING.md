# Many odd starts join one smaller source in a short interval

**PROPOSED elementary proof with an exact finite certificate.**
Use the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\). Put
\(\rho=743/500>2^{4/7}\).

For every \(s\ge350\) and every positive multiple N of \(2^{2s}\),
more than
\[
                         \rho^{s-36}/20
\]
distinct odd integers y in \((N-2^s,N)\) satisfy
\[
   T^{2s}y=3^s N/2^{2s}-1=T^{2s}(N-2^s),
       \qquad q_{2s}(y)=q_{2s}(N-2^s)=s .                         \tag{1}
\]
Here q counts odd departures. The common smaller start has odd
part \(N/2^s-1<y/2^s\). This supplies ordinary descent even
when the fate of that smaller start is unknown.
The number of such y is also \(O(2^{2s/3})\).
The residue recurrences here follow the general inverse-tree
approach of Krasikov–Lagarias. The [Mazur dossier](../../external/mazur-2026/predecessor-x090.md)
concerns counting by ordinary height. The estimates below instead
fix an exact number of even moves and do not use that external
height exponent.

## A lower bound at an exact even count

For every odd or even positive integer x prime to three and every
\(s\ge9\), there are more than \(\rho^{s-32}/10\) distinct
positive odd predecessors reaching x with **exactly s even**
departures and at most \(7s\) odd departures. The same statement
holds with signs reversed for a negative target other than \(-1\).

Write the target as \(-m\), allowing either sign of m. A reverse
letter with cost e means e doublings then one odd inversion, giving
the new negative of the site
\[
                       P_e(m)=(2^{e+1}m+1)/3 .
\]
Keep only integral results prime to three. They are odd, and the
actual signs of the sites are preserved. Distinct words with the
same cost cannot give the same start. Otherwise the actual forward
path sees the target twice with only odd departures in between,
and the only such periodic site is \(-1\).

For \(9\le s\le32\) keep words with at most three letters and
positive last cost. One always exists, checked on the units
modulo \(3^4\). For larger s first take j zero-cost letters,
\(0\le j\le6\), then one positive cost \(1\le e\le24\), then
use this rule at cost \(s-e\). The cut at the first positive cost
makes this parsing unique and the length bound follows by induction.

Here is the finite lower-bound test, a residue recurrence of the
type used for inverse-tree bounds. Let \(M=3^8\). Vectors on
units modulo M are extended by zero on forbidden terms. For
positive v put \(h_{-1}=0\) and compute, through \(j=6\),
\[
 h_j(i)=\min_{a=i,i+M,i+2M}
   \left(\sum_{e=1}^{24}\rho^{-e}v(P_e(a))
                         +h_{j-1}(P_0(a))\right).
\]
The extra trit fixes every child residue. The minimum in the
zero-cost continuation may relax the lift anew, which only
lowers the bound. Thus \(h_j(m\bmod M)\) is a lower bound on
the weighted sum of child values v over legal first blocks with
at most j initial zero-cost letters. Each such child has weight
\(\rho^{-e}\).

[Integer replay](check_branching.py) starts at \(10^{12}\) on the
units and replaces v by \(\lfloor h_6\rfloor\) sixteen times.
For the resulting v it checks \(h_6>v\) coordinatewise after
clearing \(743^{24}\), and
\[
               346225443922\le v(i)\le2943351782391 .
\]
Induction now bounds the number of words from below by
\(\rho^{s-32}v(i)/\max v\). It starts from one word and uses
the preceding weighted sum for the induction step. This proves
the exact-count claim.

## The exceptional target and the positive interval

For target \(-1\) first take cost four to reach \(-11\).
The preceding bound gives more than \(\rho^{s-36}/10\) odd
magnitudes D reaching \(-1\) from \(-D\) with s even moves.
These are first arrivals since the reverse path leaves \(-1\)
immediately and cannot revisit it. One has \(1<D<2^s\), by
reversing the steps and using strict shrinkage at odd inversions
of magnitudes greater than one.

If the path uses q odd moves, then
\[
                    D\le(3\sqrt2/4)\,2^{s-q/2}.
\]
Indeed at odd magnitudes at least seven the forward magnitude
expands by at least \(\sqrt2\). Five is on a different cycle and
three, expanding by \(4/3\), occurs at most once. Thus \(q>s\)
costs at most \(2^{s/2}\) possible D. For \(s\ge350\) this is
less than \(\rho^{s-36}/20\), using \(\rho>2^{4/7}\).

For every remaining D, extend the signed trajectory at \(-1\)
to date \(2s\) with odd steps. The total odd count is s.
The positive lift \(y=N-D\) has these exact first \(2s\)
parities, proving (1) by the affine formula. The comparison start
halves s times and climbs s odd steps.

In particular take \(N=2^k,\ k\ge2s\). Whenever [STEER](STEER.md)
merges \(2^k-1\) with \(2^k-2^s\) by a later date, it also
merges every one of these smaller odd starts at that same counted
deadline. In the two-obstruction construction there, for any
\(\beta<4/21\) choose \(7\beta/4<\alpha<1/3\).
Then \(2^s>k^\alpha\) gives more than \(k^\beta\) such odd
siblings for all sufficiently large selected k.

## Upper bound on the same interval

Conversely substitute 0 for N in (1). Every counted solution
corresponds to exactly one D of the signed type just used, since
the words stay fixed, the slopes agree and \(-1\) is fixed.
The count therefore depends only on s.

For an integer m let \(U_s(m)\) sum \(\lambda^q\) over all
integral reverse words of total cost s and q letters, including
nonunit final sites, with \(\lambda=4/5\). Then
\(U_0\le1/(1-\lambda)\), and \(U_s=0\) off the units for \(s>0\).
Put \(b=139/100\). The second [replay](check_branching.py) finds
a positive vector v on units modulo \(3^5\), again extended by
zero on forbidden terms, with
\[
     \lambda\sum_{e\ge0} b^{-e} v(P_e(m))
                            \le(1-\delta)v(m)
\]
for every unit m and some \(\delta>0\). It maximizes the sum
through 60 over the three lifts and adds
\(\lambda b^{-60}\max v/(b-1)\). Starting at \(10^{12}\)
on units, apply the ceiling of this upper operator seventeen times
and check strict contraction with integer arithmetic.

Hence \(U_s(m)\le C b^s v(m)\) for all \(s>0\).
Indeed cap the word length and induct on this cap, then remove
it. The first letters costing less than s contribute at most
\(C b^s(1-\delta)v(m)\). The cost-s case adds at most
\(\lambda/(1-\lambda)\), absorbed by choosing C sufficiently large.
At \(m=1\) the signed candidates with \(q\le7s/12\) thus
number \(O((b\lambda^{-7/12})^s)=O(2^{2s/3})\).
For longer candidates use \(D\ll2^s(149/100)^{-q}\), since odd
magnitudes at least 50 expand by this factor and smaller sites
occur at most once before first arrival. This gives the same
bound. The two numerical inequalities are in the replay.
