# A family of frequencies in the rotation estimate

**PROPOSED written theorems.** This note strengthens
[PR 232, ROTATION](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/ROTATION.md)
at small fixed power gaps. One consequence concerns the order of
the weighted moment in
[PR 232, RESTRICTION](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md).
Throughout we allow repeated states and unrestricted upper heights.

Fix \(\eta>0\). Use N consecutive positive odd Collatz states
\(2^{a_i}x_{i+1}=3x_i+1\), with
\(N\ge S^\eta\) and \(x_i\ge S\to\infty\). Write
\[
 u_i=\{\log_2 x_i\},\quad y_i=2^{u_i},\quad
 D(v)=\sup_{I\subset[0,1)}
  \left|\frac1N\sum_{i<N}1_I(u_i)e(vy_i)\right|,
                  \qquad e(z)=\exp(2\pi\mathrm i z),
\]
where I is an interval. Logarithms without base are natural.
For fixed \(0<\delta<1\) set
\[
 \Phi(\delta)=\inf\liminf_{S\to\infty}
              \frac{-\log D(v)}{\log S},
                 \qquad |v|=S^{1-\delta+o(1)},
\]
taking the infimum over all such sequences of data.
The earlier estimate gives
\(\Phi(\delta)\gg\delta/\log(2/\delta)\) for small \(\delta\).
We get
\[
        \boxed{\displaystyle
        \lim_{\delta\downarrow0}
             \frac{\Phi(\delta)\log(1/\delta)}{\delta}
                                =+\infty.}                         \tag{1}
\]

**Weighted moment.** For the same floor assumptions, for either
consecutive odd states or consecutive states of the shortcut map
\(T(2z)=z,\ T(2z+1)=3z+2\), there are even integers
\[
                   r(\epsilon)=o(\log(1/\epsilon))
                           \quad (\epsilon\downarrow0)
\]
such that for fixed \(\epsilon>0\), writing \(r=r(\epsilon)\),
all complex weights satisfy
\[
 \boxed{\displaystyle
 \int_0^1\left|\sum_{i<N} w_i e(t x_i)\right|^r\,dt
           \ll_{\epsilon,\eta} S^{-1+\epsilon}
                             \left(N\sum_i|w_i|^2\right)^{r/2}.}    \tag{2}
\]
In particular, the guaranteed deficit from exponent one in the
sumset bound for any \(NS^{-o(1)}\) observations tends to zero
faster than any fixed exponential in the number of summands.
The precise sense is given in §7. This argument supplies neither
a fixed order valid for all \(\epsilon\) nor a descent criterion
for individual states.

The proof works with the rotation itself up to §7.
The ordinary angular error bound and finite Diophantine type are
sufficient. The new ingredients are transport through a full
shift range, an iteration using many frequencies instead of one
maximizing difference, and the polynomial precision dependence
in [DISPLACEMENTS](DISPLACEMENTS.md).

## 1. Rotation inputs

With \(\gamma=\log_2 3\),
\[
     u_{i+1}=u_i+\gamma+\epsilon_i\pmod1,\qquad
                      |\epsilon_i|\le 1/S .
\]
The finite type bound \(\|h\gamma\|\gg |h|^{-B}\) is classical
by the theorem on linear forms in logarithms. Use the following
two estimates from ROTATION, for some \(b_1,c_1>0\).
The normalized discrepancy of the \(u_i\) on intervals is
\(O(S^{-b_1})\), and
\[
 D(v)\ll |v|^{-1}+\exp\left(\frac{-c_1 k}{\log(2\log S/k)}\right),
 \qquad 1\le |v|<S,\qquad k=\log(S/|v|).                           \tag{3}
\]
Choose once and for all a positive
\(b<\min(b_1,\eta,1)/100\). In particular on fixed gaps
\(0<\delta\le b\) any limiting bias exponent
\(a=\lim(-\log_S D(v))\) satisfies
\[
                     a\ge c_2\delta/\log(2/\delta)                 \tag{4}
\]
for a fixed \(c_2>0\).

## 2. Transporting shifts with bounded total error

Take an integer \(1\le H\le S^b\). Use a list of M entries
\(j=(v_j,h_j,q_j)\), with
\[
 |h_j|\le H,\qquad |h_j\gamma-q_j|\le2,\qquad
                  |v_j|H/S\le 2 ,
\]
where the shifts and \(q_j\) are integers. Allow repetitions.
Put \(w_j=2^{h_j\gamma-q_j}v_j\). Give the entries any partition
into L parts. Then, writing \(j\sim k\) for membership in one part,
\[
 \left(\sum_j D(v_j)-C M S^{-10b}\right)_+^2
  \ll L(\log S)^2
        \sum_{j\sim k}\max_{|t|\le4,\ t\in\mathbb Z}
                              D(2^{-t}(w_j-w_k)).                  \tag{5}
\]
Only a bounded number of dyadic factors occur. In particular, one
can use the full range \(H\asymp S/|v|\) at comparable frequencies.

To prove (5), choose for each entry an interval and a phase
so that the real part of its average realizes \(D(v_j)\) up
to \(S^{-10b}\). Reindex by \(i+h_j\), at cost \(O(H/N)\).
Write \(E_{i,h}\) for the signed sum of the \(\epsilon\)'s from
i to \(i+h\), extending the errors by zero at the ends.
With \(\theta_j=h_j\gamma-q_j\), treat the possible integer
wraps t separately. Up to \(O(S^{-10b})\) in normalized average
we can test interval membership at
\(u_i+\theta_j-t\). Indeed the shift error is at most
\(H/S\), and the discarded intervals at endpoints have
small measure by discrepancy. One can also restore the missing
end indices at the same cost. For this wrap the exponential in
the reindexed sum is exactly
\[
 e(2^{-t}w_j y_i)\ e\!\left(c_{jt}y_i R_i(h_j)\right),
 \qquad c_{jt}=2^{-t} w_j H/S,\quad
 R_i(h)=(2^{E_{i,h}}-1)S/H .
\]
Here \(|c_{jt}|=O(1)\), \(|R_i(h)|=O(1)\), and
\(|R_i(h+1)-R_i(h)|\ll1/H\).

The membership test is an interval in \(u_i\in[0,1)\). Smooth
its periodic indicator by the uniform density on a centered
interval of length \(S^{-10b}\), again with average error
\(O(S^{-10b})\). The absolute Fourier coefficients have a common
envelope of sum \(O(\log S)\), by
\(O(\min(1,1/|n|,S^{10b}/n^2))\) for \(n\ne0\).
Expand the second exponential in powers of \(R_i(h_j)\).
For each fixed wrap, Fourier mode and power d, the expression
to bound, after removal of the envelope and the Taylor factors,
has the form
\[
  \frac1N\sum_i a_i\sum_j z_j R_i(h_j)^d e(2^{-t} w_j y_i),
                       \qquad |a_i|,|z_j|\le1.
\]
All the removed Taylor factors cost at most \(C^d/d!\), with
a fixed C. Extend \(R_i(h)^d\) by reflection to period \(4H\).
Its discrete Fourier coefficients \(c_i(s)\), with centered
indices modulo \(4H\), satisfy
\[
                \sum_s(1+s^2)|c_i(s)|^2\ll C_3^{2d}(1+d)^2.
\]
This follows by Parseval on the sequence and its first difference,
using \(|e(s/(4H))-1|\gg |s|/H\).
Insert the series and apply Cauchy over i, the L parts and s,
with weight \(1+s^2\) on the coefficient factor.
For the other factor expand the mean square of
\(\sum_{j\text{ in part}}z_j e(sh_j/(4H)) e(2^{-t} w_j y_i)\).
It is at most the sum of the D's in that part. The reciprocal
weights in s have bounded sum. Thus the displayed average costs
at most \(O(C_3^d(1+d))\) times the square root of L times the
square root of the pair sum in (5). Summing the absolutely
convergent expansions proves (5).

## 3. One group of iterations

For every fixed integer \(r\ge2\) there is \(0<\delta_r<b\)
with the following property. Suppose along a sequence
\[
    |v_0|=S^{1-\delta+o(1)},\qquad D(v_0)=S^{-a+o(1)},\qquad
              0<\delta<\delta_r,\quad a<\delta/100 .
\]
Then on a subsequence there is a frequency \(v'\) with
\(|v'|=S^{1-\delta'+o(1)}\), \(D(v')=S^{-a'+o(1)}\),
\(0<\delta'\le b\), satisfying one of the following.
\[
 \begin{array}{ll}
 \text{I.}&\delta'\ge 2^r(\delta-32a),\qquad a'\le 2^r a,\\
 \text{II.}&\delta'\ge 2^j(\delta-32a),\qquad a'\le2^{j-1}a
                              \quad\text{for some }2\le j\le r .
 \end{array}                                                       \tag{6}
\]
All powers of S in the proof below can absorb factors \(S^{o(1)}\).
We work after subsequence extraction for the finitely many
exponents needed. In particular when selecting a class of
frequencies within a factor two, or amplitudes within a factor
two down to a fixed power threshold, there are only
\(O(\log S)\) classes. The parameters r, \(\delta\), a stay
fixed before S grows.

Use [DISPLACEMENTS §1](DISPLACEMENTS.md) with
\[
   \alpha=\gamma,\quad d=2,\quad R=2^{r+1},\quad F=100(r+1),\quad
   T=S^{2^{r+1}\delta},\qquad \tau=\frac{a}{2^{r+3}\delta},
\]
where T is the height H of that result. Its forbidden displacement
list has size \(O(S^{a/4})\). We take \(\delta_r\) so small
that
\[
           \delta+2^{r+1}\delta C'\tau^{-K'}<b/2.                  \tag{7}
\]
This is possible uniformly for all the indicated a by (4) and
\(\delta\log(2/\delta)^{K'}\to0\) for fixed r.
The polynomial dependence in that result is used here.

Represent frequencies by \(v_0 s(Z)\) with a signed list of
integer pairs, initially one term at the origin. Two lists are
equivalent if one is a translate of the other, possibly with
simultaneous reversal of all signs. This equivalence concerns
literal lists up to permutation. A list used as a representative
is always clean. If two shifted clean lists satisfy the box and
length bounds, their frequencies differ by at least
\(S^{1-b}\) unless the shifted signed multisets are identical,
by (7) and DISPLACEMENTS. This separation is valid also with
the bounded dyadic factors in (5) by translating the second
coordinates.

At stage i, starting with \(i=0\), we have one chosen frequency
per represented equivalence class, using lists of size \(2^i\).
Denote the number of representatives, their frequency magnitudes
and amplitudes respectively by
\[
    S^{m_i+o(1)},\qquad |v|\in[V_i,2V_i],\quad
    V_i=S^{1-\delta_i+o(1)},\qquad D(v)=S^{-a_i+o(1)}
\]
uniformly within this family. We maintain
\[
 \begin{split}
    &\delta_i\ge2^i(\delta-32a),\qquad a_i\le2^i a,\\
    &15\cdot2^i a\le m_i-a_i,\qquad m_i\le16\cdot2^i a
                                          \qquad(i\ge1).
 \end{split}                                                       \tag{8}
\]
At the root \(m_0=0\), \(a_0=a\), \(\delta_0=\delta\).
Stop with I if \(i=r\) or \(\delta_i\ge2^r\delta\).
In every step below \(H_i=\lfloor S/V_i\rfloor\).
All shifts have size \(O(S^{2^r\delta+o(1)})\), so all exponent
pairs stay in the box of size T, including differences of shifts
and the bounded adjustments of second coordinates. Each generating
shift uses \(z_h=(h,\lfloor h\gamma\rfloor)\), followed by at
most four extra units on the second coordinate. This also gives
the stated bound F on \(|\ell|\), including the auxiliary shifts
in §4.

Apply (5) to all representatives and all
\(0\le h<H_i\) with these \(z_h\). Partition the shifted
frequencies \(\lambda(z_h)v\) into bins of width
\[
     W_i=V_i S^{-D_i},\qquad
     D_0=\delta-32a,\qquad D_i=\delta_i\ (i\ge1).
\]
Split large bins into parts of size at most the ceiling of
the total number of entries divided by \(S^{D_i}\). There are
\(O(S^{D_i})\) parts and at most
\(S^{2m_i+2\delta_i-D_i+o(1)}\) ordered pairs in common parts.
For such a pair use its best dyadic factor from (5), so its
output is
\[
               v'=2^{-t}(\lambda(z_h)v-\lambda(z_k)w),
                  \qquad |t|\le4.                                 \tag{9}
\]
The sum of \(D(v')\) is at least
\[
                     S^{2m_i+2\delta_i-2a_i-D_i-o(1)} .            \tag{10}
\]
Here \(a_i<10b\) for all stages by decreasing \(\delta_r\)
if necessary.

## 4. Removing dirty pairs

Call a pair dirty if the concatenation in (9), with signs
reversed in the second list, fails cleanliness. Since the
parents are clean there must be a forbidden displacement between
a point in one shifted list and a point in the other. At the
root, fixing h and this displacement fixes k. The number of
dirty pairs is \(O(H_0 S^{a/4})\), negligible in (10).

For \(i\ge1\) use the following bound, unless conclusion II
has already been obtained. For any real x and any fixed constant
C the number of choices of an i-th stage representative w and
one of its list points p with
\[
                  |w/\lambda(p)-x|\le C W_i
\]
is at most
\[
                     S^{m_{i-1}+2a_{i-1}+o(1)} .                   \tag{11}
\]
To prove this, use the chosen construction of w at the previous
step. Fix which of its two constituent lists contains p, the
corresponding previous representative U, and the point q
of that earlier list giving p. Call the other representative V.
After normalization, the quantity is
\[
           \pm \frac{U-\lambda(z_k-z_h)V}{\lambda(q)}
\]
for shifts \(0\le h,k<H_{i-1}\), with the overall sign fixed by
the chosen side. The previous dyadic adjustment cancels. Each
choice of \((V,z_k-z_h)\) determines the equivalence class of
the combined signed list and therefore its representative.
There are only boundedly many choices of p even without fixing q.

If (11) fails with a fixed power excess, on a subsequence at
least \(S^{2a_{i-1}+\epsilon}\) distinct choices
\((V,z_k-z_h)\) for some fixed \(\epsilon>0\) have
\(\lambda(z_k-z_h)V\) in one interval of length \(O_r(W_i)\).
Use these as entries of (5) in a single part with
\(H=H_{i-1}\). The diagonal is negligible, since the square
of the sum of biases is at least the square of the number of
entries times \(S^{-2a_{i-1}-o(1)}\). Off the diagonal no
two shifted signed lists can agree. This would first force
equivalence of their V lists and hence equality of V, then
equality of their translations since a finite nonempty multiset
has no nonzero period. By (7) the output magnitude is therefore
between \(S^{1-b}\) and \(O_r(W_i)\). Some output has amplitude
at least \(S^{-2a_{i-1}-o(1)}\). This is II with \(j=i+1\),
since \(\delta_i+D_i=2\delta_i\) and
\(2a_{i-1}\le2^i a\). This proves (11) with its stated alternative.

Now fix the first representative v, its shift h, a point u
of its list and the forbidden displacement
\(e=u+z_h-p-z_k\). In a common part
\[
      |w/\lambda(p)-\lambda(e)v/\lambda(u)|\ll_r W_i .
\]
For each choice of w and p allowed by (11) the shift k is
fixed. Thus the total number of dirty pairs is at most
\[
           S^{m_i+\delta_i+a/4+m_{i-1}+2a_{i-1}+o(1)} .
\]
This is negligible in (10), since for \(i\ge1\)
\[
   m_i-2a_i\ge 13\cdot2^i a >
                       a/4+m_{i-1}+2a_{i-1}.
\]
The strict comparison follows from (8) and the root conventions.
We used only the trivial upper bound one on the amplitude of
each removed pair.

## 5. Continuing the family

The remaining outputs are clean and have magnitude between
\(S^{1-b}\) and \(16W_i\). Select a common dyadic magnitude
range and amplitude range keeping a subpower fraction of (10).
One can first drop amplitudes below \(S^{-3b}\) by taking
\(\delta_r\) sufficiently small. By the pair-count upper bound
in §3, the selected amplitude exponent satisfies
\(a_{i+1}\le2a_i\), and the new gap satisfies
\(\delta_{i+1}\ge\delta_i+D_i\). The selected pairs number at least
\[
          S^{2m_i+2\delta_i-2a_i-D_i+a_{i+1}-o(1)}.
\]

Each signed-list equivalence class of outputs arises from
\(O_r(H_i)\) pairs. In a representative of this class, specify
the two parts of the list and their signs. This determines the
two parent classes and therefore the parents. There are only
boundedly many choices in this specification. The relative
translation of the two parts is determined, so h determines k,
by their first coordinates. The final dyadic adjustment does
not change the class.

Choose one frequency from each such class and, if necessary,
truncate to \(\lfloor S^{16\cdot2^{i+1}a}\rfloor\) representatives.
Before truncation the lower bound on the logarithmic size minus
\(a_{i+1}\) is
\[
                    2(m_i-a_i)+\delta_i-D_i.
\]
For \(i=0\) this is \(30a\). Thereafter it doubles at least.
Truncation respects (8) since \(a_{i+1}\le2^{i+1}a\).
This constructs the required family and proves (6).

## 6. Combining the groups

Consider any fixed small gap \(\delta\) and any limiting exponent
a, passing to a subsequence for a finite liminf. Apply (6)
while the gap stays below \(\delta_r\) and the bias exponent
is less than one hundredth of the gap. Each step increases the
gap by a factor of at least two, so only finitely many are
needed at a fixed starting gap. In case I the ratio of gap to
bias exponent decreases by at most 32 and the gap increases
by a factor at least \(2^{r-1}\). In case II the new ratio
is at least twice the old one minus 64, hence increases.
At the end the ratio is bounded by a constant depending on r
and the fixed parameters, by (4). Thus
\[
       \frac{\delta}{a}\le C_r+
               \frac{32\log(1/\delta)}{(r-1)\log 2}.
\]
The subsequences used above do not change the initial exponent.
Take the infimum defining \(\Phi\), then let \(\delta\) decrease
to zero and finally take arbitrary fixed r. This gives (1).

## 7. The moment consequence

Fix any \(A>0\). For \(\epsilon>0\) sufficiently small in
terms of A and \(\eta\), take
\[
        \beta(d)=\frac{A d}{\log(1/\epsilon)},\qquad
        \epsilon/8\le d\le 1/2 .
\]
We can require \(5\beta(d)\le d\). For fixed \(\epsilon,d\)
and sufficiently large S we have
\[
      D(v)\le \tfrac12 S^{-2\beta(d)}
        \quad\text{if } S^{3\beta(d)}\le |v|\le S^{1-d}.           \tag{12}
\]
Indeed if this fails take a subsequence of violating frequencies
with a limiting gap \(\xi\in[d,1-3\beta(d)]\). For
\(\xi\ge b\) use (3), decreasing \(\epsilon\) as necessary.
For smaller \(\xi\), (1) and (4) imply
\(\Phi(\xi)>2\beta(d)\) uniformly once \(\epsilon\) is small.
In detail choose a small fixed \(\xi_0\) so that
\(\Phi(\xi)>8A\xi/\log(1/\xi)\) below it. Use
\(\xi\ge d\ge\epsilon/8\) there, and use (4) on the remaining
compact interval.

Use the same assertion for the odd rows among shortcut
observations, with denominator N. If their number is below
\(S^{\eta/2}\), the trivial estimate suffices. Otherwise use
the preceding argument with \(\eta/2\), then multiply by their
proportion.

For clarity we give the rest of the deduction from
RESTRICTION §§2–4 for this case. For a real mask on the odd
rows with \(\sum|f_i|^2\le N\), put
\(G(v)=N^{-1}\sum f_i e(vy_i)\). In any interval of length
\(W=S^{1-d}\), at most \(2\alpha^{-2}\) frequencies separated
by \(\alpha^{-3}\) can have \(|G|\ge\alpha\), where
\(\alpha=S^{-\beta(d)}\). Indeed rotate their exponential
columns by unit complex scalars to align the inner products.
The squared norm of the sum for m columns, with the inner
product normalized by N, is at least \(m^2\alpha^2\) by Cauchy
and at most \(m+m^2\alpha^2/2\) by (12). Covering by intervals
about a maximal separated list gives on any interval of length
at least \(S/2\) the relative measure bound
\[
             \Pr\{|G|\ge\alpha\}\ll \alpha^{-5}/W\le S^{-1+2d}.
\]
Start at \(d=\epsilon/8\) and double through the first value
at least \(1/4\). For any even order R with
\(R\ge 5\log(1/\epsilon)/A\), the Rth moment of G on such
an interval is \(O_\epsilon(S^{-1+\epsilon/4})\) as a normalized
average. Use the smallest d to bound the largest values, and
between two successive thresholds use the measure bound for
\(2d\) and \(R\beta(d)\ge5d\). Values below the final threshold
contribute \(O(S^{-5/4})\).

In the integer moment replace weights by absolute values,
which can only increase it by expansion and orthogonality.
Group the states into octaves \([H,2H)\), H dyadic, so that
\(H\ge S/2\). In a shortcut segment each date in the octave
can be assigned to the first odd date at or after it with
the same mantissa. This is injective within the octave since
the assigned dates of one odd endpoint form a halving string.
At most one date per octave is left over by a final halving
string. For the polynomial \(F_H\) of one octave set
\(E_H^2=N\sum_{i\text{ in octave}}|w_i|^2\). After deleting that
possible term and dividing by \(E_H\) in a nonzero group, the
result is \(G(Ht)\) with an allowed mask. The removed term has
normalized size at most \(N^{-1/2}\). Taking also \(R\ge2/\eta\),
we get
\[
                \|F_H\|_R^R\ll_{\epsilon,\eta}
                              E_H^R S^{-1+\epsilon/4}.
\]
Finally \(\|\sum F_H\|_R^2\ll_R\sum\|F_H\|_R^2\).
In each contributing equality of two sums of \(R/2\) positive
integers, a largest term has a term on the opposite side at
least \(2/R\) as large. Sum over these two slots and their
octaves, whose indices differ by at most
\(1+\lceil\log_2 R\rceil\). Drop the other restrictions and
apply Hölder to the integral with these two octave polynomials
and the other \(R-2\) full polynomials. The inequality
\(2uv\le u^2+v^2\) gives the assertion after division by the
power \(R-2\) of the full norm, unless that norm is zero in
which case it is immediate. Summing the bounds proves (2)
at the indicated R. Every fixed A is allowed. By taking a
sequence of increasing A and decreasing thresholds for
\(\epsilon\), one obtains the stated little-o order.

For any subset of \(NS^{-o(1)}\) dates and its set of values
X, use the uniform measure on the dates and apply (2) and
Parseval to its \(R/2\)-fold convolution. Cauchy gives
\(|(R/2)X|\ge S^{1-\epsilon-o(1)}\). More explicitly, for every
fixed \(C>0\) and every sufficiently large fixed integer k
the bound
\[
                         |kX|\ge S^{1-e^{-Ck}-o(1)}
\]
holds. Take \(\epsilon=e^{-Ck}\), choose A sufficiently large
in terms of C, and use \(R=2k\). Each such k is fixed before
S grows.
