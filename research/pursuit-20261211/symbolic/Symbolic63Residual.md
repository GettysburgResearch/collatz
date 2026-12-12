# A shrinking real test and a concentration effect for binary words

**Proposed written theorems.** Take \(j\ge1\) and \(n=128j\).
For each binary word \(w=(w_0,\ldots,w_{n-1})\) put
\[
  B_w=\sum_{i=0}^{n-1}w_i 2^i3^{\sum_{k>i}w_k},
       \qquad D_w=(B_w-2^n)3^{-j}\bmod 2^{n+1},                  \tag{1}
\]
using the least nonnegative residue. For a uniformly selected
**integer D** in
\[
                I_j=[j2^{126j},\ 2j2^{126j})
\]
let \(M_j(D)\) be the number of words with \(D_w=D\).
In the notation of [Shells](../arithmetic/SHELLS.md), let
\(\beta=2\sum_y f(y)\) over odd positive y that never reach 1.

* The multiplicity \(M_j\) tends to zero in probability, without
  an assumption on the conjecture.
* Its expectation has the limit
  \[
                   \lim_{j\to\infty}\mathbb E M_j=\beta/2.         \tag{2}
  \]
* A single positive start avoiding 1 would force constants
  \(c>0,C<\infty\) such that for **all sufficiently large j**
  \[
       \Pr(M_j\ge c\sqrt j)\ge c/\sqrt j.                        \tag{3}
  \]
  This still holds when counting only words whose number of
  ones lies in a particular interval of length \(C\sqrt j\)
  common to the whole experiment at j. The interval can depend
  on j and on the counterexample.

Thus the question can be put as one of uniform integrability
for variables tending to zero in probability. Equivalently, the
full conjecture holds if and only if, for **every** fixed
\(c>0\), one has
\[
                \liminf_j\sqrt j\Pr(M_j\ge c\sqrt j)=0.           \tag{4}
\]
In fact if every start reaches 1 the limit in (4) is zero
by (2). The nontrivial direction uses (3). We do not establish
the required upper bound.

The test probes a positive real displacement from all the odd
integer sections. It gives both the limiting mass and the
angular distribution at a growing ternary resolution. The main
ingredients are the [real density f](../arithmetic/DENSITY.md),
[integer sections](Symbolic63Singular.md) and the
[geometric expansion](../arithmetic/DIAGONAL.md). The words in
(1) are in application order, so the last bit is outermost.

## 1. Transporting a right interval

Write \(U(y)=\operatorname{oddpart}(3y+1)\) on positive odd
integers and
\[
     E_j(y)=\sum_{i<j}v_2(3U^i(y)+1),\qquad s_j(y)=2j-E_j(y),
     \qquad \Delta_j=(3/4)^j,\qquad r=\lfloor j/2\rfloor .
\]
Use the canonical ternary sample \(Z_v\) at a specified
\(R=v>0\) from [Sections, §1](Symbolic63Singular.md), and
\(\nu_y={\cal L}(y-Z_y)\) for odd y. For \(t\ge0\) define a
finite measure \(P_{j,t}\) on residues modulo \(3^r\).
For each odd positive x put \(v=x+\Delta_j t\). Add the measure
of weight \(3^j f(v)\) from \(Z_v\), restricted to
\(Z_v\equiv x\pmod{3^j}\), recording
\[
                       (4/3)^j(x-Z_v)\bmod3^r .
\]
We have the exact identity
\[
 P_{j,t}=
 \sum_{y\text{ odd}>0} f(y+h_y)\,
         {\cal L}\left(2^{s_j(y)}(y-Z_{y+h_y})\bmod3^r\right),
        \qquad h_y=2^{-s_j(y)} t.                               \tag{5}
\]

To verify it, the initial j gaps in reverse order have total
s and offset B in (5) of Sections. The congruence is precisely
\(3^j\mid 2^s x-B\). By the peeling in
[Diagonal, §2](../arithmetic/DIAGONAL.md), this is a genuine
path from the positive odd integer \(y=(2^s x-B)/3^j\) with
\(U^j y=x,\ E_j(y)=s\). Conversely each y occurs once.
The real preimage of v is
\(y+2^{s-2j}t\), and (4)–(5) of Sections give the weight and
the recorded residue in (5) above. Convergence is absolute
because \(f(y+h_y)\ll y^{-2}\) uniformly on this side of y.

## 2. The limiting mass at linear ternary precision

Write \({\cal B}\) for the odd positive integers avoiding 1.
We claim
\[
 \sup_{j\le t\le 2j}
 \left\|P_{j,t}-
       \sum_{y\in{\cal B}}f(y)
                   \left((2^{s_j(y)})_*\nu_y\right)^{[r]}
                                  \right\|_1\longrightarrow0 .   \tag{6}
\]
Here \((b)_*\) is multiplication by b, and \([r]\) denotes
reduction modulo \(3^r\). There is no presumption of weak
convergence of the moving comparison measure.
Its total mass is \(\beta/2\).

For fixed y reaching 1 the exponent \(s_j(y)\) is eventually
constant. Hence the corresponding contribution to (5) tends
to zero uniformly in the stated t range by the tail of f.
For fixed y avoiding 1, [Shells, (6)](../arithmetic/SHELLS.md)
gives
\[
              s_j(y)\ge j/4-\log_2 y.                            \tag{7}
\]
In particular the shift tends to zero and
\(f(y+h_y)\to f(y)\) by continuity at the integer y.
We check that the ternary tests at depth r can also be retained.

For a prefix of r reverse gaps at y, write S for its total
and \(p/3^r\) for its rational endpoint. Restrict to
\(S\le 2r+r^{3/4}\). By (9)–(10) of
[Sections](Symbolic63Singular.md) the discarded probability tends
to zero. The weight of a retained prefix before normalization
is \(3^{-r}f(p/3^r)\), and at the displaced section the same
prefix has weight
\[
             3^{-r} f\big(p/3^r+2^S3^{-r} h_y\big).               \tag{8}
\]
Since \(2-\log_2 3<1/2\), the shift of the argument in (8)
is exponentially small in j by (7) and \(r\le j/2\).
Every p occurs at most once under the original section.
At each fixed S the sum of the absolute changes of the weights
is smaller than every power of \(1/r\). Indeed for any such
shift b use the full mesh of spacing \(3^{-r}\).
Compare f on the original and shifted meshes with their
respective integrals over cells ending at the mesh points by
[Sections, (14)](Symbolic63Singular.md), then use
\(\|f(\cdot+b)-f\|_1\ll_N r^{-N}\) from
[Octave, (6)](../arithmetic/OCTAVE.md). The bound is uniform
throughout the given t range. There are only \(O(r)\)
retained S. Finally the total positive mass at the displaced
section is \(f(y+h_y)\to f(y)\), so any remaining prefixes
there contribute o(1), even those absent originally. The first
r gaps determine the ternary sample modulo \(3^r\).
This proves the individual comparison. Summing by the
\(O(y^{-2})\) bound proves (6).

The same reasoning works with any lower endpoint tending to
infinity, upper endpoint at most \(2^{\delta j}\), and
\(r=\lfloor c j\rfloor\) for fixed positive \(c,\delta\) with
\(\delta+c(2-\log_2 3)<1/4\).

## 3. A finite observation of the same measure

Consider the measure on residues obtained by putting mass
\(1/|I_j|\) at
\[
                         -2^{-126j}D_w\bmod3^r
\]
for each word in (1) with \(D_w\in I_j\).
It differs in sum norm by o(1) from
\[
                         \frac1j\int_j^{2j} P_{j,t}\,dt .          \tag{9}
\]
This comparison holds also if one restricts the initial j
reverse gaps to be the single prescribed inverse word from
\(x=U^j y\) to a fixed positive odd y, retaining just the
corresponding summand of (5).

In fact the integral in (9) is \(4^j/j\) times the law of
\((4/3)^j(x-Z)\bmod3^r\) on the event
\[
        x\text{ odd positive},\quad Z\equiv x\pmod{3^j},\qquad
                      j\le (4/3)^j(R-x)<2j .                      \tag{10}
\]
Here x is unique on the event for large j, since
\(2j\Delta_j<1\). Apply n independent outer bits to zero,
giving \((R_n,Z_n)=(B_w/2^n,B_w/2^n)\). The omitted independent
tail changes the two tests with probability \(o(4^{-j})\).
Indeed the number q of ones in the word exceeds \(j+r\)
except with probability at most \(2^{j+r}(3/4)^n\).
Then the ternary congruence and additional digits are unchanged,
and the initial j reverse gaps are present. Also
\[
 \Pr(R-R_n>2^{-4j})
        \le 2^{2j}\left(\frac{1+\sqrt3}{2\sqrt2}\right)^n
                           \mathbb E\sqrt R=o(4^{-j}).
\]
The boundary strips of width \(2^{-4j}\) at the interval
endpoints cost \(O(2^{-4j})\) for all x together, by summing
\(f(u)\ll(1+u)^{-2}\).

The test (10) on the finite word means exactly
\[
             B_w=2^n x+3^j D,\qquad x>0\text{ odd},\quad D\in I_j.
                                                                    \tag{11}
\]
The congruence defining \(D_w\) is precisely the oddness
condition, and D is smaller than \(2^{n+1}\).
Conversely for \(D_w\in I_j\) the odd integer
\((B_w-3^jD_w)/2^n\) must be positive, since
\(B_w\ge0\) and \(3^j D_w<2^n\) for large j.
The recorded ternary residue is exactly the stated negative
multiple of D. Finally
\(4^j/(j2^n)=1/|I_j|\). This proves (9), and hence (2) by
taking total mass in (6).

## 4. The multiplicity is usually zero

For a fixed odd y, [Sections, §2](Symbolic63Singular.md)
puts \(1-o(1)\) of the mass of \(\nu_y\bmod3^r\) in a set
of \(O(3^r/\sqrt r)\) residues. Multiplication by any power
of two preserves the size of this set. Keeping finitely many
terms in (6) and applying (9) therefore gives the following.
For every \(\epsilon>0\), there are sets \(H_j\subset I_j\)
of relative size \(O_\epsilon(j^{-1/2})\) such that
\[
          \frac1{|I_j|}\sum_{D\in I_j\setminus H_j} M_j(D)
                                 \le\epsilon                       \tag{12}
\]
for all large j. Indeed take the preimages of the retained
residue sets under \(D\mapsto-2^{-126j}D\bmod3^r\).
The length of \(I_j\) exceeds \(3^r\) by an exponential factor.
Since the multiplicity is a nonnegative integer, (12) proves
convergence in probability to zero.

## 5. A short interval of counts still carries positive mass

Suppose \(y\in{\cal B}\) is fixed. We show that a positive
fraction of its mass in (9) can be kept with the number q of
ones in the entire word satisfying
\[
             |q-n/2-s_j(y)/2|\le K_y\sqrt j                         \tag{13}
\]
for one fixed \(K_y\). At fixed q, the residues \(D_w\) are
all distinct. Indeed equal residues imply equality of
\(B_w\bmod 2^n\). At the first different bit, the difference
of the offsets has exactly that binary valuation. Earlier bits
are identical and have the same numbers of ones to their right
because the total q is fixed. Thus (13) bounds the multiplicity
at any D from the retained words by \(O_y(\sqrt j)\).

The conditioning for (13) is important because the original event
has exponentially small probability. For this y prescribe the
first j outer reverse gaps in the infinite experiment. They use
\(E=E_j(y)\) bits with exactly j ones. For the independent
stationary remainder the piece of (10) at the fixed target \(x=U^j y\) is precisely
\[
                 R'\in[y+h,y+2h),\qquad h=j2^{-s_j(y)} .           \tag{14}
\]
Hence for the first \(n-E\) bits of this remainder we need a
centered count within \(O_y(\sqrt j)\) on a fixed positive
fraction of (14).

Put \(\kappa=2-\log_2 3\) and take a sufficiently large constant
K depending on y. Set
\[
        l=\left\lfloor
            \frac{\log_2(1/h)-K\sqrt j}{\kappa}\right\rfloor .
\]
Since (7) holds and \(s_j(y)\le j\), we have
\(l\asymp j,\ l<3j\) for all sufficiently large j.
In the section at y keep the l-gap prefixes whose total S and
real preimage v obey
\[
          |S-2l|\le K\sqrt j/2,\qquad c_y\le v\le C_y             \tag{15}
\]
for fixed \(0<c_y<C_y\). We can keep at least three quarters
of the conditional mass, by (9)–(10) of Sections and Markov's
inequality. On these prefixes the preimage of (14) is
\[
                  [v+d,v+2d),\qquad d=2^S3^{-l}h,qquad
          2^{-3K\sqrt j/2-\kappa}\le d\le2^{-K\sqrt j/2}.          \tag{16}
\]
Under the unrestricted stationary experiment for this remainder,
a particular prefix and this preimage together have mass
\[
             2^{-S}\int_{v+d}^{v+2d} f(u)\,du
                   \gg_y 2^{-S}d=3^{-l}h.
\]
This uses the pointwise positive lower bound on a fixed compact
interval. Since the same prefix in the section at y has probability
\(3^{-l}f(v)/f(y)\ll_y3^{-l}\), the total retained mass is
\(\gg_y h\).

For the independent stationary variable in (16), using the next
\(m=\lceil C K\sqrt j\rceil\) outer bits applied to zero suffices
to test its interval at error o(d), uniformly over these prefixes.
Indeed replace the variable by that truncation at tolerance
\(2^{-2K\sqrt j}\). The boundary probability is of that order,
and the half-moment bound for the truncation error exceeding the
tolerance is
\[
        O\left(2^{K\sqrt j}
             \left(\frac{1+\sqrt3}{2\sqrt2}\right)^m\right).
\]
Choose the absolute C large and apply the lower bound in (16).
This replacement is made only for testing the interval.
After replacement the remaining \(n-E-S-m\) bits are independent
and fair. This length is positive for all large j and the
centered count of these bits is within \(20\sqrt j\) with
probability at least half, by the variance bound \(n/4\).
The preceding m bits cost at most m in centered count, and the
l gaps cost at most \(K\sqrt j/4\) by (15).
Restoring the original interval test removes o(d) from the
probability at each retained prefix. We obtain the required
mass \(\gg_y h\) for (14) with the centered count bounded.

The initial j gaps prescribed before (14) have probability
\(2^{-E}\), and
\[
                        (4^j/j)2^{-E}h=1 .
\]
Thus (10) retains mass \(\gg_y1\) after normalization and
restriction to (13). The finite replacement in §3 still applies
because the count is taken on the same n outer bits in both
experiments. This proves the claim.

## 6. Forcing a multiplicity on the square-root scale

Let \(M'_j\) count just the words in (13). We have shown that
\(0\le M'_j\le C'_y\sqrt j\) and \(\mathbb E M'_j\ge b_y>0\)
for all sufficiently large j. Choose
\(\epsilon=b_y/4\) in (12), writing
\(\Pr(H_j)\le C''_y/\sqrt j\). Then
\[
    \frac{3b_y}4\le\mathbb E[M'_j{\bf1}_{H_j}]
       \le c C''_y+C'_y\sqrt j\,\Pr(M'_j\ge c\sqrt j).
\]
Taking c sufficiently small proves (3). All constants in
the implication can depend on the fixed counterexample.

## Verification boundary

[Symbolic63Residual.lean](Symbolic63Residual.lean) verifies the
finite congruence test (11), the determination of the residual
modulo an odd factor, distinctness for a fixed count using the
binary valuation argument, and a cleared multiplicity inequality.
The real estimates, asymptotic transfer, and concentration
conclusions are written mathematics.
