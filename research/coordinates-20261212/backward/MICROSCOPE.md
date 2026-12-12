# A local limit at a rational angle and its exact signed shells

**PROPOSED written theorem, assuming (S) of
[DENOMINATORS §1](DENOMINATORS.md).** Use the random angle
\(\theta\), offset \(\lambda\) and \(L=3^j\) of
[FAREY](FAREY.md) at grade j. Fix a positive q coprime to
six. We include every positive numerator on
\(Y_q=\{m/q:m\ge1\}\), with parity always that of m.
Unreduced fractions are allowed.

For each \(y\in Y_q\) there is a finite measure \(\lambda_y\)
on \((0,y]\). Its mass M on odd states is
\(M(y)=K(y,y)/y\). We give its construction below.
The **aggregate** \(\mathcal A=\sum_{y\in Y_q}\lambda_y\)
has finite mass on every bounded interval, including intervals
approaching zero. For continuous \(g:[0,\infty)\to\mathbb R\)
of compact support,
\[
   \boxed{\displaystyle
   \lim_{j\to\infty}\mathbb E
       \sum_{\substack{0\le p<q\\p/q<\theta}}
            \frac{g(L(\theta-p/q))}{q(\theta-p/q+\lambda)}
           =\frac1q\int g\,d\mathcal A .}                         \tag{1}
\]
Keeping only primitive p on the left restricts the right
to states of reduced denominator q. This includes the fixed
X version of [PRIMITIVE (1)](PRIMITIVE.md) whenever X is
a continuity point of the corresponding aggregate.

Split \(\mathcal A=\mathcal A_e+\mathcal A_o\) by parity
of the numerator. The following difference has a limit through
**all** positive real X tending to infinity,
\[
 \boxed{\displaystyle
 \mathcal A_e((X,2X])-\mathcal A_o((2X/3,X])
               \longrightarrow D(q)=q\nu-\Delta(q).}             \tag{2}
\]
Here \(\nu=\log 2-\tfrac12\log3\), and \(\Delta(q)>0\)
exactly when there is an escape on this lattice, by
[RATIONAL_FLUX](RATIONAL_FLUX.md). Thus the sign in (2)
is important. The result gives no estimate forcing the value
\(q\nu\).

## 1. The two parity classes

Use the column \(U_j^y\) from DENOMINATORS, and set
\[
  \lambda_{j,y}=\frac1y(\beta\mapsto y-\beta)_*
                       (U_j^y|_{[0,y)}),\qquad
                 M_j(y)=\lambda_{j,y}(1).
\]
At grade zero take \(\lambda_{0,y}=\delta_y/y\).
The slope of a stopped word is \(A_w=3^j/2^t\).
Each mark below y corresponds to a positive odd start
\(x=(y-\beta_w)/A_w\) in \(Y_q\), following the shortcut
map T in physical order. The full congruence fixes every
departure parity in reverse by successive inverse branches.
A final even y means the last halving run has been stopped
part way, which is allowed here. The residual has the formula
\[
            y-\beta_w=A_w x
               = y\prod_{u\ {\rm odd\ departures}} c(u),
                      \qquad c(u)=3u/(3u+1).                     \tag{3}
\]
This follows by cancellation of the intermediate heights.

For odd y the measures converge weakly on \([0,y]\) to
the corresponding transform of \(\mathcal U^y|_{[0,y)}\).
Indeed \(D_j(q)\to D(q)\) by RATIONAL_FLUX, and each mass
has the lower limit bound (4) of DENOMINATORS. All coefficients
in \(D_j(q)=\sum_{y\ {\rm odd}}(1-c(y))M_j(y)\) are
strictly positive. Applying Fatou also off any one point
therefore gives convergence of the mass at that point.
For a nonnegative continuous test on \([0,y]\), the same
lower limit argument applies to its product with the open
cutoff in the mark variable. Use a constant minus the test
to get the reverse bound. This proves weak convergence and
the limit has no mass at zero.

Write \(R_s(u)=su\). Splitting at the first reverse bit gives
for all \(y\in Y_q\) and \(j\ge1\)
\[
  \lambda_{j,y}
       =(R_{1/2})_*\lambda_{j,2y}
         + c(x)(R_{3/2})_*\lambda_{j-1,x},
                       \qquad x=(2y-1)/3 .                       \tag{4}
\]
The second term is omitted if x does not belong to \(Y_q\).
When present it has odd numerator. The multipliers follow from
\(A_w/y\) and the residual transforms by the slope of the
first bit. Rearranging (4) gives weak convergence successively
at all powers of two times an odd state. The limits are
nonnegative and have no mass at zero, since
\(\lambda_{j,2y}\le(R_2)_*\lambda_{j,y}\).
Denote all the limits by \(\lambda_y\) and their masses by
\(M(y)\).

## 2. Domination at every grade

For odd y we have
\[
                  M_j(y)\le C_q M(y)\qquad(j\ge1).               \tag{5}
\]
Indeed \(M_1(y)\le3/y\), and it vanishes at trit nonunits.
At large odd units, \(M(y)\ge c_0/y\) by the strict
mass bound (S) and bounded strict marks. At each smaller
odd unit choose a sufficiently large integer k with
\(2^k y\equiv1\bmod3\) but \(2^k y\not\equiv1\bmod9\).
This is possible since two generates the units modulo nine.
Then \(x=(2^k y-1)/3\) is a large odd unit mapping to y.
The positive transport of DENOMINATORS (6) and Fatou give
\(M(y)\ge\sum_{Sx=y}c(x)M(x)\), so \(M(y)>0\) at these
finitely many remaining units as well. This proves (5) at
grade one. The same transport and inequality give induction.

For general y write \(y=2^a u\) with u odd, and put
\(B_q(y)=M(u)+1/u\). By (4) and (5),
\[
       M_j(y)\ll_q B_q(y)\quad(j\ge0),\qquad
          \sum_{y\in Y_q}\frac{B_q(y)}y
                =2\sum_{u\ {\rm odd}}\left(\frac{M(u)}u+
                                              \frac1{u^2}\right)
                  <\infty .                                      \tag{6}
\]
For summability use \(D(q)<\infty\) and \(u\ge1/q\).

## 3. A uniform tail even when there are many cycles

For a simple shortcut segment in this lattice, the product
in (3) is at least a constant \(b_q>0\) by the octave
packing proof of RATIONAL_FLUX §2. That proof counts distinct
shortcut states up to a bounded number of last dates and
works also when the endpoint is even. We claim
\[
     \lambda_{j,y}((0,X])\ll_q \frac Xy B_q(y)
                                \qquad(X>0,\ j\ge0).              \tag{7}
\]
This is immediate for \(X\ge b_q y\) by (6).
Otherwise any contributing path must repeat, so y lies on
a shortcut cycle. Let its lap have p odd departures and
product \(a\in(0,1)\) in (3). The path consists of a simple
segment ending at y, followed by complete laps. The initial
simple segment may be empty. If there are n such laps then
\(a^n b_q\le X/y\).

Let k be the first nonnegative integer with
\(a^k\le X/(b_q y)\). Every contributing word has the same
last k physical laps and requires \(j\ge kp\). Removing
them leaves a path to y with \(j-kp\) odd departures. A
nonempty remaining path still starts at an odd state, so
it satisfies the same word convention. The multiplier of
the removed laps on its weight is exactly \(a^k\) by (3),
since they start and end at y. Thus all contributing mass
is at most \(a^k M_{j-kp}(y)\), proving (7). No estimate
on the number or the lengths of possible cycles is used.

Together (6) and (7) give summable domination over y on
every compact residual interval, uniformly in j. The
corresponding limit bound follows by continuous cutoffs,
first enlarging X slightly. In particular all the aggregate
measures used above are locally finite up to zero.

## 4. Sampling and cancellation

If g is supported in \([0,X]\) and \(L>qX\), the left
expectation in (1) equals
\[
                    \frac1q\sum_{y\in Y_q}\int g\,d\lambda_{j,y}.
                                                                    \tag{8}
\]
Indeed write \(a=a_w\) and use the notation of FAREY.
For an active term \(b=qa-pD\) satisfies \(0<b<D\).
It gives the terminal numerator \(m=(Lb+qI)/D\), and
\[
      y=m/q,\qquad L(\theta-p/q)=y-\beta_w,\qquad
                        q(\theta-p/q+\lambda)=m/L.
\]
Conversely trit legality and \(0<y-\beta_w\le X\) give
such an integer b and p. Weight \(1/D\) gives exactly
\(A_w/m\), proving (8). Finally
\(m=q(La+I)/D-Lp\) gives \((p,q)=(m,q)\).
Now use §§1–3 to pass to the limit, obtaining (1) also
with the primitive restriction.

For (2) define the finite measure
\[
           \mathcal L=\sum_{y\ {\rm odd}}
                           (1-c(y))\lambda_y,\qquad
                        \mathcal L(1)=D(q).
\]
Pass to the limit in (4) and sum. The first terms use each
even predecessor once, and the second terms each odd
predecessor once. This gives
\[
   \mathcal A_e+\mathcal A_o
         =(R_{1/2})_*\mathcal A_e+
                   (R_{3/2})_*(\mathcal A_o-\mathcal L).
\]
Evaluating on \((0,X]\) gives the exact identity
\[
       \mathcal A_e((X,2X])-\mathcal A_o((2X/3,X])
                        =\mathcal L((0,2X/3]).
\]
Its right side increases to \(D(q)\), proving (2).
On the primitive sublattice the same argument gives
\(\varphi(q)\nu-\Delta^\circ(q)\) because the reduced
denominator is invariant under T.
