# Nonlinear observations of a positive-entropy Collatz tape

**PROPOSED written theorem.** Sample the **shortcut parities** of
\(x\in\mathbb Z_2\) by any stationary ergodic binary process of positive
entropy. They need not be independent and their frequency of ones can
exceed \(\log_3 2\). Then for almost every x the shortcut parity tapes of
\[
                          x^2,x^3,\ldots,x^d
\]
have the joint empirical law of independent fair tapes. This whole
family is independent in empirical frequencies of the original tape
and **any finite list of affine observations together**. In particular
this holds for the supercritical block example of [TWINS](TWINS.md)
where the extra observation \(5x+45\) itself fails to be fair at
certain phases.

Here is the general version. Set
\[
 T(x)=(3^b x+b)/2,\quad R(x)=(x-b)/2,\quad b=x\bmod2 .
\]
Use either \(S=T\) or \(S=R\) as the input map. Choose the unique x
with the specified sequence of symbols \(e_t=S^t x\bmod2\). Both
codings are bijective and respect initial words modulo \(2^n\) because
at either branch the numerator multiplier is odd. Take finitely many
nonconstant integer polynomials \(P_i\). Assume that among those
of degree at least two, no two have proportional first derivatives.
Use T on every output \(P_i(x)\).

In **each subsequential joint empirical limit**, the nonlinear
output tapes are iid fair across dates and indices, independently
of the joint law of the input and the affine output tapes. The
input marginal is the specified law. Equivalently, for each
cylinder test on the latter tapes, adjoining any prescribed finite
bits on the nonlinear tapes multiplies the frequency by \(2^{-k}\)
up to \(o(1)\), where k is the number of distinct prescribed bits.
This does not require convergence of the auxiliary joint law.

For \(S=R\) compare [MEETINGS](MEETINGS.md). For \(S=T\), TWINS
leaves a potential exception when the slope law inside an ergodic
component has zero information dimension. The new argument reads
the *variation of the derivative over actual starting points*,
before passing to a stationary limit. The main outside input is the
fair stationary vector theorem of
[PR 233, SLOPES §1](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SLOPES.md).
That is a written result. We use entropy in bits, the ergodic
theorem, Shannon–McMillan–Breiman, and standard conditional
probability and compactness throughout.

## 1. The first and second derivatives

We may assume there is a nonlinear observation. The input has
nonatomic law, since its realized prefix probability decays
exponentially almost surely. For each observation put
\(s_i=v_2(P'_i(x))\), and for the nonlinear ones put
\[
 c_i=v_2(P''_i(x))-s_i,\qquad c=\min_i c_i,\qquad l_i=c_i-c.
\]
All are finite almost surely. For distinct nonlinear observations
the polynomial \(P'_i P''_j-P'_j P''_i\) is nonzero by the assumption
on the derivatives. We may work on a fixed input cylinder on which
the displayed integers are constant and the valuations of all
these nonzero determinants are constant and finite. Cover the
full-probability set by countably many such cylinders. Refine to
ensure, on each cylinder for every nonlinear i,
\[
 v_2(P'_i(x)-P'_i(y))=v_2(x-y)+s_i+c_i\qquad (x\ne y).              \tag{1}
\]
The divided difference is continuous including the diagonal,
where it is \(P''_i(x)\).

Align output i by skipping \(s_i\) bits. Write
\[
 U_t=S^t x,\quad Y_{i,t}=T^{t+s_i}P_i(x),\quad
 f_{i,t}=Y_{i,t}\bmod2,\quad W_t=(e_t,(f_{i,t})_i).
\]
Write \(g_i(t)\) for the number of odd steps on this output through
the first \(t+s_i\) steps, and \(g_0(t)=\sum_{j<t}a_j\), where
\(a_j=e_j\) for T and 0 for R. Use the unit slopes
\[
 A_{i,t}=3^{g_i(t)-g_0(t)}\,P'_i(x)/2^{s_i},
 \qquad B_{i,t}=Y_{i,t}-A_{i,t}U_t .
\]
On nonlinear indices also define the units
\[
 C_{i,t}=3^{g_i(t)-g_0(t)}\,P''_i(x)/2^{s_i+c_i}.
\]
Both A and C update by multiplication, in coordinate i, by
\(3^{f_{i,t}-a_t}\).

For sufficiently large t, the grades \(g_i(t)\) are known from
the first t input bits. Indeed two inputs agreeing to t digits
have polynomial values agreeing to \(t+s_i\) digits by Taylor
expansion. If \(x'\) is such an input then
\[
 Y'_{i,t}-Y_{i,t}=A_{i,t}(U'_t-U_t)\pmod{2^{t-s_i}} .              \tag{2}
\]
In fact the difference of the input states at t is exactly
\(3^{g_0(t)}(x'-x)/2^t\), and the polynomial remainder before
advancing the output is divisible by \(2^{2t}\). In particular
any fixed number of low bits of \(A_t,B_t,C_t\) is known from the
first t input bits for t sufficiently large. For the aligned
statement these facts also show that, on fixing the grades at t,
\(A_t\bmod 2^r\) determines and is determined by the first
\(r-c\) input bits, for large r, by (1). Here and below the
grade vector includes \(g_0\). The affine components of A are
constant given the grades.

## 2. Sampling from a bad event

Suppose the aligned conclusion fails with positive probability.
Use a fixed cylinder as above, one fixed finite word test, a fixed
sign and a fixed positive tolerance. We can restrict to a set of
positive probability of infinitely many such failures where, for
**all prefixes** of length m tending to infinity, empirical input
frequencies converge to the input law \(\mu\), and
\[
                -\log\mu[e_0\ldots e_{m-1}]=hm+o(m)
\]
uniformly on this set, with \(h=h(\mu)>0\). This follows by
Egorov, treating countably many frequencies. At arbitrarily large N
the failure at N on this set has probability at least \(N^{-2}\),
by summability. Condition on that event, writing \(\rho_N\) for
the resulting input law. Thus a fixed signed discrepancy persists
in the averaged law over the first N dates. Word tests may use
bits after the last date.

We give a few consequences for this possibly very nonstationary
law. At all lengths \(m\) between \(N^{1/10}\) and \(2N\),
uniformly,
\[
                 H_{\rho_N}(e_{[0,m)})=hm+o(m).                  \tag{3}
\]
Each realized word had \(\mu\)-probability \(2^{-hm+o(m)}\).
Use this both to count words and to bound the largest conditional
mass after the loss of \(N^2\).

Choose t uniformly on the integer dates from \(\lceil N^{4/5}\rceil\)
to \(N-\lceil N^{4/5}\rceil\), independently of x. For any
\(N^{1/4}\le n\le N^{1/2}\), letting \(E=e_{[t,t+n)}\),
\[
                  I(e_{[0,t)}; E\mid t)=o(n).                   \tag{4}
\]
Indeed the average of the conditional entropies given the full
prefix is \(nh+o(n)\) by the chain rule and (3), since each
interior single-site term is counted n times. For the upper bound
on \(H(E\mid t)\), partition the block into pieces of fixed
length b, dropping at most b letters at cost b. By concavity, the
entropy cost per piece averaged over t is at most the entropy
of the averaged b-word law, tending to \(H_\mu(e_{[0,b)})\)
by uniform input typicality and negligible edges. Send b to infinity.

We will use a stronger *local* consequence. At a uniform date j
in a prefix of length \(M\in[N^{1/5},N]\), condition on j and the
input past of length j. Given any \(\epsilon>0\), choose a fixed b
sufficiently large. Except with probability \(<\epsilon\), every
conditional atom for the next b symbols has mass \(<\epsilon\),
for sufficiently large N. Fixed translations of the sampling
interval or deletion of \(o(M)\) endpoints do not matter. Here and
below b can depend on \(\epsilon\) and \(\mu\).

To see this, the expected conditional entropy is \(bh+o_b(1)\)
by the same chain rule. Fix small \(\eta>0\) and choose b large
enough for a dictionary of at most \(2^{(h+\eta)b}\) words of
\(\mu\)-mass at least \(1-\eta\). The conditional probability p
of missing it has average at most \(\eta+o(1)\). If there is an
atom of mass at least \(\epsilon\), describe that atom separately.
With one extra symbol for the dictionary test this gives the upper
bound on conditional entropy
\[
          2+(1-\epsilon 1_{\rm large\ atom})(h+\eta)b+pb .
\]
Comparing averages proves the claim for suitably small \(\eta\)
and large b. This proof also allows extra conditioning if the
average decrement of this b-block entropy is \(o(1)\).

## 3. Choosing the scale before taking the limit

For a 2-adic quantity use a superscript \([n]\) for its reduction
modulo \(2^n\). We claim there is a scale n in the above range
such that
\[
            I(A_t^{[n]}; W_{[t,t+n)}\mid t)=o(n).                 \tag{5}
\]
This step uses only the multiplicative update of the slopes. Set
\(h_m=H(W_{[t,t+m)}\mid t)/m\). Take \(J=\lceil\log N\rceil\).
Describe a word of length Jn first by the initial slope residues
at cost at most dn bits for d outputs, then by successive n-blocks.
Earlier letters and these residues give the current slope residues.
Thus
\[
 h_{Jn}\le d/J+h_n-n^{-1}I(A_t^{[n]};W_{[t,t+n)}\mid t)+o(1).
\]
Indeed shifting t by at most Jn changes the averaged cost divided
by n by \(O_d(Jn/N)\). Use the consecutive lengths starting at
\(\lceil N^{1/4}\rceil\) and growing by J while at most
\(N^{1/2}\). Their number tends to infinity and \(0\le h_m\le d+1\).
Summation and averaging give (5).

For this n draw a second input \(x'\) independently given the
original prefix of length t, under the same conditioned law.
Denote the second counterparts with primes. Put
\[
    A=A_t,\quad G=(g_i(t))_{0\le i\le d},\quad
    F=f_{[t,t+n)},\quad D=U'_t-U_t .
\]
The two experiments are exchangeable. The input blocks \(E,E'\)
specify D to n bits. The grades G and \(A^{[n]}\) are common,
since \(t\gg n\). From (4), (5), and the cost \(O_d(\log N)\)
of G, we have
\[
       I(A^{[n]},G; E,F,E'\mid t)=o(n),\qquad
       I(A^{[n]},G,E'; F\mid E,t)=o(n).                           \tag{6}
\]
In fact the information of \(E'\) with *all* the old variables
given t is bounded by its information with the common prefix,
by conditional sampling. Also \(A^{[n]},G\) determine the prefix
of length \(n-c\). In particular
\[
          I(e_{[0,n-c)}; G,E,F,E'\mid t)=o(n)                     \tag{7}
\]
by first paying for G and using the first inequality in (6)
conditional on G. The conditioning here does not presume
independence of the input from the original polynomial values.

## 4. A symmetry from two continuations

Choose r uniformly from \(0,\ldots,n-1\), independently. Let
\(\lambda_r\) be the conditional distribution of the **vector**
\(Y_{t+r}\) given \(t,r,E,F_{[0,r)}\), indexing F from zero.
Use the following two enlargements of that field:
\[
 \mathcal H_r=\sigma(t,r,G,E,E',F_{[0,r)},A^{[r]}),\qquad
 \mathcal K_r=\mathcal H_r\vee\sigma(A^{[n]}).
\]
Both fields are symmetric under exchange. Indeed (2) and the
parity bijection recover the first r primed output letters from
their original counterparts, \(A^{[r]}\) and the inputs, and
conversely.

For any fixed b the conditional law of \(Y_{t+r}^{[b]}\) given
\(\mathcal K_r\) differs from \(\lambda_r^{[b]}\) by \(o(1)\)
in expected total variation. Apply the second estimate in (6)
to the next b output letters given their predecessors. Summed
over r, the extra conditional information is at most b times
that in (6), ignoring the last b dates. Use Pinsker's inequality
and the parity bijection. The same holds with \(\mathcal H_r\)
or on the primed side with its own \(\lambda'_r\).

Given \(\mathcal K_r\), the primed vector mod \(2^b\) is a known
affine bijection of the original one whenever \(r+b\le n\).
Indeed put \(q_i=g_i(t+r)-g_i(t)\), with \(q'_i\) defined on
the primed output. Let \(M_i,M'_i\) be the corresponding
integer carries, e.g.
\(2^r Y_{i,t+r}=3^{q_i}Y_{i,t}+M_i\). Then (2) gives
\[
 Y'_{i,t+r}=3^{q'_i-q_i}Y_{i,t+r}
       +\frac{3^{q'_i} A_i D+M'_i-3^{q'_i-q_i}M_i}{2^r}
                                                \pmod{2^b}.       \tag{8}
\]
Now draw a second copy of the *pair of experiments* independently
given \(\mathcal H_r\), with slope \(\widetilde A\). The two
bijections have the same linear part. They transport their
respective fully conditioned laws to the primed ones. The two
original laws are each close to the same \(\lambda_r^{[b]}\)
on average and the two primed ones to the same
\((\lambda'_r)^{[b]}\). Pull back via the first bijection.
The triangle inequality gives
\[
 \mathbb E\,d_{\rm TV}(\lambda_r^{[b]},(+v)_*\lambda_r^{[b]})
      \longrightarrow0,\qquad
 v_i=3^{q_i}D\,(\widetilde A_i-A_i)/2^r .                         \tag{9}
\]
Only n bits of the auxiliary records were used for this precision.

### 4.1. The shift has controlled order

For every \(\epsilon>0\) there is a fixed B such that except
with probability \(<\epsilon\), for large N,
\[
       v_2(D)<B,\qquad
       r-c\le v_2(\tilde x-x)<r-c+B .                             \tag{10}
\]
For D use the local consequence of §2 at date t and conditional
independence of the two inputs. For the second comparison,
\(\tilde x\) denotes the original-side input of the extra pair.
Ignoring \(O_B(1)\) end dates, on fixing G the residue
\(A^{[r]}\) amounts exactly to the prefix of length \(r-c\).
The additional conditioning by \(G,E,E',F_{[0,r)}\) costs
\(o(1)\) in average information on the next B symbols given
this prefix. This follows by the chain rule from (7) as in
the proof after (6), enlarging to all of F. Use the local
consequence of §2 at this earlier random date, and draw the
two conditional copies independently. In both comparisons one
uses that agreement lengths of inputs are their 2-adic orders
of difference.

### 4.2. Identifying the direction

Let the vector w at date j have coordinates
\[
              w_{i,j}=2^{l_i} C_{i,j}
\]
on nonlinear indices and zero on affine indices. For each
fixed precision b, except for a vanishing fraction of r,
\[
                 v=\theta w_{t+r}\pmod{2^b},
      \quad \theta=
        D\,3^{g_0(t+r)-g_0(t)}\,2^{c-r}(\tilde x-x).              \tag{11}
\]
Indeed the two slope vectors at t have the same grades G.
Taylor expansion of \(P'_i\) gives the leading term in (11)
and the remainder after division by \(2^{s_i+r}\) is divisible
by \(2^{2(r-c)-s_i-r}\). For an affine observation the slope
does not change. The scalar \(\theta\) is 2-adically integral
and by (10) its order is bounded in probability. Thus the
symmetry obtained from (9) is nontrivial with full probability
in the limit, including on any limiting stationary component.
This last point is why a lower bound on average slope entropy
alone would be insufficient here.

## 5. Passing to a stationary experiment

Take a weak subsequential limit seen from date \(t+r\), including
the past and future of \(W,U,Y,A,B,C\) and of the probability
measure record \(\lambda_r\) (with the latter indexed relative
to t). Use arbitrary padding past endpoints. These are compact
spaces with the weak topology for probability measures. The
limit is stationary by uniform r. Its W-law is the limit of
averaged empirical frequencies at N since, for any fixed r,
the t-range loses only \(o(N)\) endpoints. Write \(\lambda\)
for the present measure record and use subscript zero for
present states in this limit.

In this experiment the conditional law of \(Y_0\) given
\[
        \lambda,\quad W_{<0},\quad e_{\ge0},\quad A_0,\ C_0
\]
is \(\lambda\). Indeed every fixed finite-precision test of
these records in the finite experiment is \(\mathcal H_r\)-
measurable except near the endpoints. For A and C use (1) to
read the initial \(r-c\) input bits, then the known grades at t
and through the following r letters. For \(\lambda_r\) this is
by definition. Apply the total variation estimate after (6) and
pass to the limit on finite tests, using continuous functions
of the measure record. We do **not** condition on the intercepts
in this assertion.

Moreover the next measure record is obtained by conditioning
\(\lambda\) on the observed vector of output parities and applying
T componentwise. This is exact before passage to the limit since
the whole input block is already conditioned on. On a realized
parity cell with mass at least \(\epsilon\) this update is
continuous. The other cells have total probability at most
\(2^d\epsilon\), which justifies the limiting update.

Include the one scalar \(\theta\) at the present date in taking
the subsequence, setting it arbitrarily on negligible end dates.
There is no need for a stationary scalar process. By (10) it is
nonzero almost surely. By (9)–(11), for each finite precision,
\(\lambda\) is invariant by translation by \(\theta w_0\)
almost surely. These tests are continuous on the finite quotients.
Closedness of the stabilizer and density of ordinary integers in
\(\mathbb Z_2\) give invariance under \(2^j w_0\mathbb Z_2\)
for some finite j almost surely.

Take the least such \(j\ge0\). A translation with even coordinates
preserves the conditioning parity cell. After applying T,
a shift by \(2^{\max(1,j)}w_0\) becomes a shift by
\(2^{\max(0,j-1)} w_1\) times a scalar unit, by the C update.
The next least j therefore is at most \(\max(0,j-1)\).
By stationarity, \(\Pr(j\ge k)\le\Pr(j\ge k+1)\) for every
\(k\ge1\). This forces \(j=0\) almost surely.

### A separate non-atomicity assertion

In the same limit the law of the present input \(U_0\) conditional
on
\[
                \mathcal F=\sigma(W_{<0}, A_0,B_0,C_0)
\]
is nonatomic almost surely. To verify this, the input has law
\(\mu\) by uniform typicality. Its next-bit entropy conditional
on any finite part of \(\mathcal F\) is at least h, because
all these finite records were known from the preceding input
bits by (2). More explicitly, the conditional entropy at date
\(t+r\) given that date and the entire finite input past averages
to \(h+o(1)\), by (3) and the negligible endpoint loss. Conditioning
on the finite part instead can only increase this entropy.
Take the limit, then increase the finite fields. The opposite
bound follows from the presence of the input past. Thus the
next-bit law is exactly the law given just that past.

The next such field is contained in the present field augmented
by the next input letter. That letter supplies the output parities
by the unit affine equations, which also update B. Iteration and
stationarity give the full input future law conditional only
on the input past. This law is nonatomic: the negative log
probability of the realized length-n prefix given its infinite
past is a sum of n successive conditional information functions.
Their ergodic average tends to \(h>0\). The bijective coding
gives the assertion for \(U_0\).

## 6. From one symmetry to independent tapes

Use only the nonlinear indices in the following vectors. Put
\[
 X_{i,t}=T^{l_i}Y_{i,t},\qquad
 L_{i,t}=3^{Q_{l_i}(Y_{i,t})} C_{i,t},
\]
where \(Q_l(y)\) counts the first l odd departures from y.
Every L is a unit. The translation by \(w_0\) times an independent
Haar scalar preserves the first \(l_i\) output bits on each
coordinate i. On X it acts by the vector \(L_0\) times that
scalar. The conditional law and symmetry of §5 imply that for
**any** reference i, \(X_{i,0}\) is Haar independently of the
joint collection of relative slopes and intercepts
\[
        L_{j,0}/L_{i,0},\qquad X_{j,0}-(L_{j,0}/L_{i,0})X_{i,0},
\]
and the entire forward input and affine tapes. Indeed these
records are unchanged by the random translation and its i-th
increment is uniform conditionally on all the old variables.
The relative slopes update by three to the difference of the
new X parities, by telescoping the grades.

We check that no two L's are equal with positive probability.
For a pair, let \(a=L_j/L_i\). On mixed X parities its next
value is \(3a\) or \(a/3\), equally likely given the relative
slope and intercept by the Haar reference property (being mixed
is determined by the intercept). Otherwise it stays put. Modulo
\(2^m\), stationarity makes the mass of a **on mixed dates**
harmonic under this symmetric walk, hence constant on every
orbit of multiplication by 3. Each such orbit has size
\(2^{m-2}\) for \(m\ge3\) by successive squaring. Consequently
at the exact value \(a=1\) the two parities agree almost surely.
Iterating gives equality of the entire X tapes and so of the
two X states on that event.

Now \(Y_i=A_i U+B_i\) still holds. At date zero split into
the finitely many pairs of initial words through \(l_i,l_j\).
If the two X states agree, on each word choice this is a single
affine equation in U with coefficients measurable on \(\mathcal F\).
By non-atomicity in §5, its two slopes agree except on a null set:
\[
     3^{Q_{l_i}(Y_i)} A_i/2^{l_i}
                 =3^{Q_{l_j}(Y_j)} A_j/2^{l_j}.
\]
This forces \(l_i=l_j\). Together with equality of the L's
it forces \(C_i/A_i=C_j/A_j\). But with \(c_i=c_j\) the
difference of these ratios has a fixed finite valuation on our
cylinder, since
\[
                  C_i/A_i=2^{-c_i} P''_i(x)/P'_i(x)
\]
at every sampled date. This condition persists in the limit.
The contradiction proves distinctness.

For one nonlinear coordinate the Haar assertion already
suffices. Otherwise the stationary X process, with one reference
and the above relative coefficients, now satisfies exactly the
fair vector hypotheses of SLOPES. Use the input and all affine
parities as the extra finite-alphabet tape. That theorem gives
the product of independent fair tapes, independently of the
extra tape. Stationarity removes the individual shifts \(l_i\):
translate every finite test forward far enough, and express
each nonlinear letter by the corresponding letter on X. The
other tapes are just translated together. This contradicts
the fixed signed discrepancy. The same shift argument removes
the original alignment shifts \(s_i\), using the shifted
versions of the affine tapes within the joint auxiliary test.
This proves the theorem.

## Scope

The proof works even when an input law forbids every local edit
that fixes both outside tails. The use of positive entropy is
essential to the proof, in both factors of the scalar in (11).
It gives no pointwise randomness assertion for a particular
ordinary integer. The argument above also does not separate
two nonlinear observations with proportional derivatives.

[Curvature.lean](Curvature.lean) checks the finite entropy
decrement from the coding bound, the tail descent from the
stationary inequality, the leading-term transformation in (11),
a Taylor identity in degree three and the determinant obstruction.
It uses Lean 4.36.0 with Mathlib, warnings as errors. The entropy,
stationarity and analytic assertions above are written proofs.
