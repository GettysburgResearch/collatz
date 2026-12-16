# Four offsets with arbitrary exponents

**Proposed written theorem.** Assume the inputs of [Coefficients](COEFFICIENTS.md), [Quartic](../offsets/QUARTIC.md), [Mixed](../offsets/MIXED.md), and [Curve4](CURVE4.md).
Outside a finite set of positive odd launches, each fixed launch X admits
a constant \(\eta_X>0\) with the following property. Take at most four
distinct positive dates in I with \(N=\max I\) sufficiently large, an
integer \(k\ge2\) and arbitrary integer coefficients with \(k\nmid B_N\).
Then
\[
   \boxed{\displaystyle
     \sum_{q\text{ prime}:\ k\nmid\sum_{u\in I}B_u v_q(C_u)}
                           \log_2 q\ \ge\ \eta_X N .}           \tag{1}
\]
In particular this holds at every sufficiently late fixed launch on
any orbit with distinct odd states. The finite exceptional set is
ineffective. This argument does not exclude escaping orbits.

By the reductions in Coefficients §1 the only case to consider is
four comparable dates on a path with distinct odd states, with
coefficients all nonzero modulo a prime p. Allow p and these coefficients
to vary. The case \(p=2\) follows from [Uniform](../offsets/UNIFORM.md).
We assume \(p\ge3\) and total weight \(o(N)\) of primes violating the
relation modulo p. As in Mixed, choose a sequence generic on a minimal
locus of the orbit coordinates. Group the coordinates according to
whether each pair lies on a curve. We first treat the case where the
last coordinate is a singleton group.

## 1. Three generic pairs with the terminal date

Use the notation and estimates of Quartic §§1–2. Thus
\[
  n_1<n_2<n_3<n_4=N,\qquad Y_i=Z_{n_i}/X,\quad f_i=Y_i-1,
  \qquad H_*=\gamma N,\quad \gamma=\log_2 3 .
\]
All weights below are limits of binary logs divided by \(H_*\),
taking subsequences as necessary. Put
\[
 d=3691/10000>1-1/\gamma,\qquad \Delta=3d-1,\qquad
 L_i=\lim n_i/N,\quad K_i=\lim A_{n_i}/H_*,\quad H_i=L_i-K_i .
\]
In particular \(L_4=1\) and \(K_i\ge(1-d)L_i\).
Write \(m_{ij}\) for the limiting weight of \((Y_j-Y_i)^{-1}\),
\(i<j\). Then
\[
 m_{ij}\ge H_j-d(L_j-L_i),\qquad
 \operatorname{wt}\gcd(C_{n_i},C_{n_j})\le L_j-K_i-m_{ij} .       \tag{2}
\]
For \(1\le i\le3\), let \(E_i\) be the weight of
\(C_{n_i}C_N/\operatorname{rad}(C_{n_i}C_N)\). The three generic pairs
and the forest inequality of Quartic §2 give
\[
             E_i\le H_i+H_4-m_{i4}\le H_i+d(1-L_i)\le d .
                                                                    \tag{3}
\]
Define \(s_i=d-E_i\), \(S=\sum_{i=1}^3 s_i\), so that
\[
         0\le K_i-(1-d)L_i\le s_i .                             \tag{4}
\]

At each prime q put \(a_i=v_q(C_{n_i})\), \(b=v_q(C_N)\),
\(A=a_1+a_2+a_3\). Its multiplicity in \(E_i\) is
\(c_i=(a_i+b-1)_+\). Define
\[
 \sigma=\sum_i c_i-b
       =\begin{cases}
           A+2b-3 & b\ge1,\\
           \sum_i(a_i-1)_+ & b=0.
         \end{cases}                                            \tag{5}
\]
A prime is good if the weighted sum of all four orders vanishes
modulo p. All other primes together have weight zero. The only way
\(\sigma<0\) is \(b=1,A=0\), a bad prime with \(\sigma=-1\).
Thus the total weighted sum of \(\sigma_+\) is
\[
                    \sum_i E_i-1=\Delta-S .                    \tag{6}
\]
It follows that \(E_i\ge1-2d\) for each i. Also \(L_i\ge1-2d\):
for \(\{i,j,l\}=\{1,2,3\}\) we have \(b\le a_i+c_j+c_l\)
except for \(b=1,A=0\), at a cost of one per such prime.
The weights of the offsets themselves are \(L_i\).

For each i there must be a good prime with \(b=1,A=a_i=1\).
In fact outside that configuration \(c_i\le2\sigma_+\), allowing a
cost of one for each bad prime with \(b=1,A=a_i=1\).
For \(b=1,A\ge2\) use \(A\le2(A-1)\), and at \(b=0\) or
\(b\ge2\) the bound follows directly from (5).
Since \(1-2d>2\Delta\), (6) forces the claimed configuration at all
large terms of the sequence. Consequently
\[
    B_{n_i}=-B_N\quad(1\le i\le3),\qquad
                  A\equiv b\pmod p\quad\text{at good primes}.    \tag{7}
\]

Among good primes with \(b=0\), \(A>0\) and \(\sigma=0\), the only
possibility is \(a_1=a_2=a_3=1\), which requires \(p=3\).
Let t be their total weight. For each i let \(u_i\) be the weight
of primes with \(b=0,a_i>0,\sigma>0\), so \(0\le u_i\le\Delta-S\).
If D is the weight of \(C_N/\operatorname{rad} C_N\), then
\[
                 L_i=E_i-D+t+u_i .
\]
This identity counts one extra copy at primes appearing in the ith
offset and absent from the terminal one, ignoring bad primes with
\(\sigma=0\) at a cost of just one each. From the two consecutive
gcd bounds (2) on the first three labels, each of which must cover t,
\[
 \begin{aligned}
   2t &\le K_3-K_1+d(L_3-L_1)\\
      &\le L_3-L_1+s_3=s_1+u_3-u_1\le \Delta .                 \tag{8}
 \end{aligned}
\]

Finally write in lowest terms
\[
          \frac UV=\frac{f_1 f_2 f_3}{f_4}
            =\frac{C_{n_1}C_{n_2}C_{n_3}}{C_N X^2}
                             3^{N-n_1-n_2-n_3}.
\]
Away from the fixed primes dividing \(3X\), a prime dividing UV must
have \(A\ne b\). By (5)–(7), apart from bad primes, this requires
\(\sigma\ge1\) or membership in the set counted by t. Hence
\[
              \operatorname{wt}\operatorname{rad}(UV)
                        \le \Delta-S+t\le 3\Delta/2 .            \tag{9}
\]
The four orders \(v_2(Y_i)=A_{n_i}\) are positive and strictly
increasing. Expanding the ratio at two shows
\(v_2(U-V)=A_{n_1}\) exactly, since the unique lowest-order term
in \(f_1 f_2 f_3-f_4\) is \(Y_1\).
In particular \(U\ne V\). Rational abc applied to their difference
therefore gives
\[
                    K_1\le\operatorname{wt}\operatorname{rad}(UV).
\]
Indeed \(\operatorname{rad}(|U-V|)\le 2\max(U,V)/2^{A_{n_1}}\),
and \(\log\max(U,V)=O_X(N)\), so the usual arbitrarily small loss
tends to zero after taking limits. This contradicts (9), since
\[
                K_1\ge (1-d)(1-2d)>3\Delta/2.
\]
This part used rational abc and the rational-point forest estimate.
It allows arbitrary dependence among the first three coordinates.

## 2. More than one group, with a terminal curve

Use the parametrizations and notation of Mixed §§1–2. For each
nonsingleton group replace the parity polynomial F there by the
reduced product of monic irreducibles whose weighted order is nonzero
modulo p, as in Coefficients (3). Take a subsequence fixing these
polynomials. The degrees f are positive for groups of size two or
three. Otherwise all primes outside a fixed finite set would have
zero weighted order for that group, contrary to Coefficients (1).
For a singleton use the polynomial \(t-X\) on its own coordinate.

Outside a fixed enlargement of S, a prime meeting the product of any
two of these polynomial values exactly once gives nonzero weighted
order from the two groups. This uses the fixed resultant exclusions
as in Coefficients §1. Thus (3) of Mixed and its consequence for primes
of order one hold unchanged. The case of exactly two groups is
impossible. In the remaining mixed case with one terminal pair and
two singletons, such a prime must be absorbed by the omitted group
or be bad. Hence both inequalities of Mixed (4) still hold, the
upper bound using the curve with the later singleton and the lower
bound using both singletons.

We recall the resulting numbers to address the change of modulus.
With notation local to this paragraph, \(a,b\) are the two degrees
of the terminal pair, \(m,m_N\) their orders at zero, and k the
limiting proportion of parameter height contributed at two, with
\(r=1-k\). Mixed gives \(f=1\), \(r>1/5\), \(k\ge0.63\),
\(m>0.78a\), \(m_N>0.78b\), \(b>a\), and
\[
                0.37(b-a)\ge k(b-m_N)+rm .                     \tag{10}
\]
Except for at most one root, every root of the product of both
labels has multiplicity at least two, since a simple root necessarily
has nonzero weighted order. The last label has at least \(m_N\)
distinct roots by differentiation. Therefore \(2m_N\le a+b+1\),
with no parity condition needed. As in Mixed this implies
\[
         b\le(a+1)/0.56,\qquad
         0.37(b-a)\ge0.315(b-a-1)+0.156a .
\]
Thus \(a\le3,b\le7,m=a\). If \(b-a\) is even then
\(b-m_N\ge(b-a)/2\), whence (10) yields
\(0.055(b-a)>0.2a\), impossible by the displayed upper bound on b.
For odd \(b-a\) the list and contradictions are exactly those of
Mixed §3. This eliminates all mixed groups.

## 3. The remaining curve

When all dates are on one curve, the one-variable argument in
Coefficients §1 forces the weighted orders to vanish modulo p at
all geometric roots. [AllFour](ALLFOUR.md) then gives finitely many
normalized image curves across all launches. On any of these,
the diagonal has finite intersection since the coordinates have
different degrees. The common limiting value \(\xi_X/X>1\) thus lies
in a finite set. [Uniform §4](../offsets/UNIFORM.md) shows there
are only finitely many possible launches. Together with the
\(p=2\) case this proves (1).
