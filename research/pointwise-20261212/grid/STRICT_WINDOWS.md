# A short-interval bound uniform in the ternary root of a strict record

**PROPOSED written theorem, source-qualified.**
Use [PR 231, RECORD_CONES (2)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its stated inputs. We show that the real mark can be
localized even on an exponentially short interval, at a cost
logarithmic in the inverse length. The application to simultaneous
grades on an actual segment is in [SEGMENT_GRID](SEGMENT_GRID.md).

Use outermost-first words in \(F_0(v)=v/2\),
\(F_1(v)=(3v+1)/2\). For a word w of length t and grade u, put
\[
   F_w(v)=B_w+A_w v,\quad
   A_w=3^u2^{-t}=1/R_w,\quad D_w=22t-35u .
\]
Call w strict if every nonempty prefix has positive D.
For \(y\in\mathbb Z_3\), call w legal at y if
\((y-B_w)/A_w\in\mathbb Z_3\). Thus legality fixes one
residue of y modulo \(3^u\). Write \(U_y(t,u)\) for the sum
of \(A_w\delta_{B_w}\) over the strict legal words of those
length and grade. This is the notation of
[PR 231, TERNARY_TRACE §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).

**Interval estimate.** For every real interval J of length
\(0<a\le1\), uniformly over t,u and y,
\[
      \boxed{\displaystyle
          U_y(t,u)(J)\ll
            \frac{a(1+\log(1/a))}{\sqrt{1+t}}+A\,
                      1_{\{a<A\}},\qquad A=3^u2^{-t}.}            \tag{1}
\]
In particular the atom correction is absent for \(a\ge A\).
It is necessary for very short intervals in this discrete result.

**Translated intervals of starts.** On any interval of L
consecutive integers, for any \(t\ge1\) and u, the fraction of
starts with grade u through t ordinary shortcut steps and all
nonempty chronological suffixes having fewer than \(22/35\)
of their bits odd is at most
\[
         \boxed{\displaystyle
          C\frac{1+\log_+(R/L)}{\sqrt t},\qquad R=2^t3^{-u}.}     \tag{2}
\]
Here \(\log_+(x)=\max(0,\log x)\). A translation of the entire
interval by any binary integer is permitted when only those t
parities are tested.

**Limiting strict measures.** With \(\mu_y\) the strict measure
of TERNARY_TRACE (4), uniformly for all y and intervals as above,
\[
                  \mu_y(J)\ll a(1+\log(1/a)).                      \tag{3}
\]
Thus at every unit y this positive finite measure gives zero
mass to every set of Hausdorff dimension less than one.
We make no absolute continuity assertion.

## 1. Counts at and near the score boundary

Put \(\gamma=\log_2 3\) and \(c_0=1-22\gamma/35>0\).
On strict words
\[
        \log_2 R_w=c_0 t+\gamma D_w/35,\qquad
                           0\le B_w\le C_0
\]
for an absolute constant, by summing the prefix slope bound.
At fixed t,u,y distinct legal marks are spaced by at least A.
Indeed the integer numerators of the marks at denominator
\(2^t\) are distinct by the least differing binary exponent
and are congruent modulo \(3^u\).

RECORD_CONES (2) with the test \(g(z)=z\) gives
\[
       U_y(t,u)(\mathbb R)\ll(1+t)^{-1/2}.                         \tag{4}
\]
For the reduction, lift y modulo \(3^u\) to a positive integer
Y as large as desired. Each strict legal word gives a positive
integer source \(x=R_w(Y-B_w)\). Its forward parity word is
the prescribed word in reverse order by integrality of the
endpoint, peeling the first chronological bit modulo two
and then repeating. These are exactly the record starts of
the indicated date, grade and target, and each has weight
\(1/R_w\) in that test.

We also need, for absolute constants \(c_1,c_2>0\),
\[
    0<D_w\le c_1 t
       \quad\Longrightarrow\quad
               U_y(t,u)(\mathbb R)\ll e^{-c_2 t}.                 \tag{5}
\]
To verify it directly take \(m=\lfloor c_0 t/2\rfloor\).
These starts lie in an interval of length \(C_0 R_w\).
Each residue modulo \(2^m\) therefore occurs at most
\(O(R_w/2^m)\) times. The first m chronological bits have
score at most \(D_w\), since the remaining prefix of the
outermost-first word has positive score. If \(c_1\) is
small enough this requires at least \(0.60m\) ones for
all sufficiently large t. Such parity words account for
an exponentially small fraction of the residues by the
parity bijection and the binomial bound. This proves (5).

## 2. The last visit below a score

We first prove (1) for \(A\le a\le1\).
We may assume \(D_w>0\), \(t\ge1\), the other cases being
empty or immediate. Use the integer cutoff
\[
                  B=22+\lceil35\log_3(1/a)\rceil.
\]
It suffices to treat \(B\le c_1 t\) with \(c_1\) as in (5).
Indeed when \(B>c_1 t\) the packing bound
\(U_y(t,u)(J)\le a+A\le2a\) suffices, as
\(1+\log(1/a)\gg\sqrt{1+t}\).

If \(D_w\le B\), (5) suffices after reducing \(c_1\) once
more so \(e^{-c_2 t}\ll a/\sqrt{1+t}\) whenever
\(B\le c_1 t\). Otherwise cut w at the **last** date l
with running score at most B. The prefix p has
\[
     B-22<D_p\le B,\qquad A_p\le a ,
\]
since the next increment is at most 22.
The remaining word z is strict, and legal at
\((y-B_p)/A_p\). We have
\[
                    B_w=B_p+A_p B_z .
\]
In particular \(B_p\) lies in J extended down by \(C_0 A_p\).
For a fixed l the score interval determines at most one
prefix grade since successive possible scores are 35 apart.
The weighted mass of possible prefixes is at most
\(C a\) by the separation in §1. For
\(l\le C_3(B+1)\), with \(C_3\) a sufficiently large fixed
constant, the remaining mass is at most
\(C/\sqrt{1+t-l}\) by (4).
When \(t\ge2 C_3(B+1)\) this part costs
\(O((1+B)a/\sqrt{1+t})\). If \(t<2C_3(B+1)\)
use the packing bound for the whole word directly.

For \(l>C_3(B+1)\), use (5) on the prefix and (4) on the
remainder. The cost is at most
\[
   C\sum_{l>C_3(B+1)}^t\frac{e^{-c_2l}}{\sqrt{1+t-l}}
          \ll \frac{e^{-c_2 C_3(B+1)/2}}{\sqrt{1+t}} .
\]
Taking \(C_3\) sufficiently large proves (1) for \(a\ge A\).
For \(a<A\) there is at most one atom in J, which gives
the remaining assertion.

For (2), shift the interval by a multiple of \(2^t\) to
make all endpoints positive and at least three. Such shifts
preserve the parity test. At grade u the endpoints lie in
an interval of length \(L/R+C_0\). For \(L\ge R\), sum
(4) over these endpoints and multiply by R.
Otherwise there are boundedly many endpoints, and at each
one the required real marks lie in an interval of length
\(L/R\ge1/R\). Now use (1) and multiply by R. This also
allows the stated binary translation by first lifting its
residue modulo \(2^t\).

## 3. Passing to the limiting measure

For this step one needs a bound on the sum in u, with
no loss in the length t. TERNARY_TRACE §1 gives the uniform
bound \(\sum_u U_y(t,u)(\mathbb R)\ll1\) and its weak
convergence to \(\mu_y\). Repeat the cut of §2, now
summing freely over the remaining grade in (4). The prefix
at each l still has at most one grade. For fixed a and
large t, the first \(C_3(B+1)\) possible dates therefore
cost \(O((1+B)a)\), and the rest cost \(O(a)\) by (5).
The uncut case \(D_w\le B\) costs \(O((1+B)e^{-c_2t})\).
This proves (3) by testing an open interval and then by
arbitrarily small enlargement. Since
\(a(1+\log(1/a))\ll_\eta a^{1-\eta}\) for each
\(\eta>0\), the dimension assertion follows by summing
over covers.

## 4. One reference measure for all central grades

The following comparison will allow summation over many grades
even when the interval tested is different for each grade.
There are absolute constants \(c,\eta,C>0\) such that for
\(e^{-\eta t}\le a\le1\), any interval J of length at most a,
any y and any \(|u-t/2|\le t/100\),
\[
     \boxed{\displaystyle
         U_y(t,u)(J)\le
          \frac{C}{\sqrt{1+t}}\,\mu_y(J+[-Ca,Ca])+C e^{-ct}.}     \tag{6}
\]
We may take J closed. The measure on the right is the **same**
for every grade and every t.

Use the last crossing in §2 with the cutoff from a. For small
enough \(\eta\) and large t, the final score is greater than
the cutoff. Prefixes longer than \(t/2\) cost \(O(e^{-ct})\)
by (5), using only the bounded remaining mass. For each shorter
prefix p in this cut, the total contribution of all tails is
at most \(C A_p/\sqrt t\) by (4). The residual trit root
\(y_p=(y-B_p)/A_p\) is a unit. Indeed a strict prefix of
length at most \(t/2\) has grade at most \(11t/35\), so
the legal suffix has positive grade and forces a unit.
Also \(A_p\le a\) and \(B_p\in J+[-C_0a,0]\).

Now at each such p take a single zero, then **any** legal
strict continuation at \(2y_p\). These form disjoint families
for distinct p at every common sufficiently large total length.
Every continuation after p has score strictly beyond the cutoff
because \(D_p>B-22\) and the zero adds 22. Thus p is recovered
as the last visit at or below B. Each mark obtained lies in
\(J+[-Ca,Ca]\), and the total mass at p converges to
\(A_p\Lambda(2y_p)/2\gg A_p\), using TERNARY_TRACE (4)
and its uniform positive mass on units.
For each fixed t there are only finitely many prefixes.
Pass to the weak limit in the aggregate strict measure at y
using a closed enlarged interval. This bounds the sum of all
their \(A_p\)'s by a constant times the measure on the right
of (6), proving the claim.

In particular (6) gives upper bounds for simultaneous tests
at a scale fixed by the largest grade near the center. The
argument at every cut uses the positive lower mass of an
unrestricted future **inside the strict cone**, independently
of the particular continuation used in the finite count.

[StrictWindowCut.lean](StrictWindowCut.lean) verifies extraction
of the last score visit, strictness of the suffix, the single
prefix grade at each length, and disjointness after the forced
zero. It also verifies the elementary translated identity and
finite overlap inequality used in SEGMENT_GRID §5. It does not
formalize the probabilistic or analytic estimates.
