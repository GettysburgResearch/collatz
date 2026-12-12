# One dyadic point in the observed trit class

**PROPOSED written theorem, conditional only on the strict-column
estimate (S) in [DENOMINATORS §1](DENOMINATORS.md).** This tests
**both** an unbounded trajectory and a positive cycle other than
\(1,2\). The map is \(T(2m)=m,\ T(2m+1)=3m+2\) on the positive
integers, with odd map \(Sx=(3x+1)2^{-v_2(3x+1)}\).

The method uses the last-minimum argument of
[PR 231, HARMONIC_PROFILE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/HARMONIC_PROFILE.md)
and the uncorrected reciprocal weights of
[UNCORRECTED](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/UNCORRECTED.md).
We prove the moving-cutoff profile used here, including its
nontrivial periodic term. The sampling calculation is on a
single finite pair of scales. It does not require passing through
the stationary real density in [REAL_TRACE](REAL_TRACE.md).

## 1. An explicit observable

Use iid fair bits \(e_i\) and the affine maps
\(f_0(x)=x/2,\ f_1(x)=(3x+1)/2\). Put
\[
 f_{e_1}\circ\cdots\circ f_{e_l}(x)=b_l+A_l x,\qquad
             A_l=3^{d_l}/2^l,\quad d_l=\sum_{i=1}^l e_i .
\]
The first bit is outermost. Let \(L_N\) stop at the N-th one,
\(B_N=b_{L_N}\), \(Z_N=B_N\bmod3^N\) in the trits and
\(B=\lim_l b_l\) in the reals. The strong law gives the real
limit. Write
\[
 \nu=\log2-\tfrac12\log3,\qquad
 2\log_2(3/2)< c <\log_2 3,\qquad k=\lfloor cN\rfloor.
\]
For example \(c=4/3\) works. Take a nonnegative Lipschitz
function \(\phi\) on \([0,\infty)\) with compact support and
\(\mathbb E\phi(B)>0\), for example \((1-v)_+\).
For this example positivity follows by prepending enough zeros
to a bounded interval of positive probability.

Choose the **single** integer m and dyadic y
\[
         0\le m<3^N,\qquad m\equiv 2^k Z_N\bmod3^N,\qquad
         y=m/2^k .
\]
Set the test to zero unless
\[
           d_k<N,\quad m\not\equiv e_k\bmod 2,\quad
                           y>b_k+A_k .                            \tag{1}
\]
Use \(N\) large enough that \(k\ge1\). The first guard can be
decided as \(L_N>k\), so the test never needs bits beyond \(L_N\).
On (1) one has \(y>B_N\), as proved below. Define
\[
             V_N=\frac{3^N}{N\,2^k}
                      \mathbb E\left[
                       1_{\text{(1)}}\frac{\phi(y)}{y-B_N}
                                \right] .                         \tag{2}
\]
Use the zero branch before forming the quotient.

There is a finite constant W independent of c and \(\phi\) with
\[
  \boxed{\displaystyle
        \lim_N V_N=
             \left(\frac{c\nu}{2}+(1-c/2) W\right)
                                  \mathbb E\phi(B),\qquad
        W=0\ \Longleftrightarrow\
                    \text{every positive start reaches 1}.}       \tag{3}
\]
In particular it suffices to bound the lower limit at the
single pair of scales \(N,\lfloor4N/3\rfloor\) by
\(2\nu\,\mathbb E\phi(B)/3\). This estimate is **open**.
Although \(2^k/3^N\) decays exponentially, a marginal bound
on the trits alone would still have to account for the
reciprocal distance in (2).

## 2. Exact decoding

For odd x put \(R_j(x)=\sum_{S^j z=x}1/z\), over positive odd
z, including \(R_0(x)=1/x\). In the notation of DENOMINATORS,
\[
              R_j(x)=\int\frac{dU_j^x(v)}{x-v},                  \tag{4}
\]
since the possible v are marks at the j-th one and all legal
words there decode to positive odd z with \(x-v=A_w z\).
This is the finite congruence calculation in [STRIP §2](STRIP.md).
No stationary measure replaces the singular integrand.

For all sufficiently large N, with \(d=d_k\), one has
\[
       V_N=\frac1N\,\mathbb E\left[
         1_{d<N}\sum_{\substack{x\ge3\\x\ {\rm odd}}}
                    R_{N-d}(x)\phi(b_k+A_k x)\right].             \tag{5}
\]
Only the first k bits remain random on the right. To verify
this, fix those bits with \(d<N\), and write \(j=N-d\).
The remaining word is stopped at its j-th one, with mark
\(\beta\) so \(B_N=b_k+A_k\beta\). Put \(D=2^k b_k\), an
integer of parity \(e_k\). Trit compatibility is equivalent to
\[
          x=(m-D)/3^d\in\mathbb Z,\qquad
                            \beta\equiv x\bmod3^j .
\]
The two remaining guards in (1) require x odd and \(x>1\).
Thus \(x-\beta>0\), and \(y-B_N=A_k(x-\beta)\).
Conversely any positive odd \(x>1\) gives \(m=D+3^d x\).
On the support of the test \(y\le C_\phi\), so
\(m\le C_\phi 2^k<3^N\) for all sufficiently large N.
No second representative enters. For each suffix word the
probability is \(A_w/3^j\), and
\((3^N/2^k)/(A_k 3^j)=1\). Use (4) to obtain (5).

## 3. The moving harmonic profile with the target 1 removed

For a positive odd x let \(l_i(x)\) be the shortcut time of
\(S^i x\), so \(l_0=0\). Put
\[
 \mathcal E_d=\{x>0\ {\rm odd}:22 l_i(x)-35i\le0\ (1\le i\le d)\},
 \qquad
                   \mathcal E=\bigcap_d\mathcal E_d .
\]
Define
\[
 \begin{split}
    a_j(x)&=\int\frac{x}{x-v}\,dV_j^x(v),\qquad
    a(x)=\lim_j a_j(x) \quad(x\ge3\ {\rm odd}),\\
    W&=\sum_{x\in\mathcal E}\frac{a(x)}x .
 \end{split}                                                       \tag{6}
\]
Here \(V_j^x\) is the strict column from DENOMINATORS, distinct
from the scalar statistic \(V_N\) of (2).

### Boundedness at strict columns

For every strict word to an odd \(x\ge3\) the segment is
simple. Indeed any repetition would put x on a nontrivial
cycle and include a full lap immediately before x. Every
positive integer through 80 reaches 1, as can be checked by
the following bounded calculation.

~~~python
for a in range(1,81):
    t = a
    for _ in range(1024):
        if t == 1:
            break
        t = (3*t+1)//2 if t%2 else t//2
    if t != 1:
        raise ArithmeticError(a)
~~~

Since \((3\cdot81+1)^{22}<2^{35}81^{22}\), a lap of length
t with r odd departures and all states at least 81 would give
\(2^t\le(3+1/81)^r\), so \(22t-35r<0\).
The reversed lap is a prefix of the strict word, contradicting
strictness. The trivial cycle cannot include x.

The reciprocal packing bound in [STRIP §3](STRIP.md) holds
uniformly on all simple finite segments. To apply its r-step
argument at an octave, the last r starts of the segment may be
set aside, costing \(O((1+\log X)/X)\) there. Consequently
\((x-v)/x\), the product of \(3u/(3u+1)\) over the odd
departures of the segment, is at least an absolute \(c_0>0\).
Replace the test by \(x/\max(x-v,c_0x)\), uniformly bounded
and Lipschitz. By (S) the \(a_j\) are bounded and converge to
a uniformly, and
\[
        a(x)\ge\Lambda(x),\qquad
        a_j(x)=V_j^x(1)+O(1/x)
\]
because strict marks are bounded. These estimates concern
\(x\ge3\) only.

### A summable set of inputs

Uniformly in \(X\ge1\) and \(d\ge1\), the reciprocal mass of
\(\mathcal E_d\) on \([X,2X)\) is \(O(e^{-\delta d}+X^{-\delta})\)
for some \(\delta>0\). Indeed the first
\(m=\min(d,\lfloor\log_2 X\rfloor)\) shortcut bits must contain
at least \(22m/35\) ones. Between consecutive odd dates the
score first decreases and then increases, so testing the
endpoints suffices. Count the parity classes modulo \(2^m\)
and use the binomial upper tail. In particular
\(\sum_{x\in\mathcal E}1/x<\infty\) and W is finite.

A member of \(\mathcal E\) cannot reach 1 because repeated
trivial laps have positive score \(22\cdot2-35=9\).
Conversely on a trajectory avoiding 1 every state eventually
exceeds 80. Start at any sufficiently late odd unit, by which
we mean an odd state prime to three. For an odd prefix of d
transitions from this state x, positivity of the endpoint gives
\[
                 2^{l_d(x)}\le x(3+1/81)^d.
\]
Thus \(22 l_d(x)-35d\to-\infty\), so the score attains a
maximum at an odd date. The state there belongs to
\(\mathcal E\) by subtracting the maximum from every later
score. It is still a trit unit, and hence \(a(x')\ge\Lambda(x')>0\)
there. This proves the equivalence for W in (3).

### Exact cut and estimates

For \(X\ge1\), let
\(H_j(X)=\sum_{3\le y\le X,\ y\ {\rm odd}}R_j(y)\).
Cutting in (4) by (3) of DENOMINATORS gives
\[
      H_j(X)=
        \sum_{d=0}^j
        \sum_{\substack{x\in\mathcal E_d\\3\le S^d x\le X}}
                            \frac{a_{j-d}(x)}x .                  \tag{7}
\]
Indeed the first d ones in reverse order give a last-minimum
word, equivalent in physical order to the score constraints of
\(\mathcal E_d\). The cut is at an odd x because the reversed
word ends in a one unless empty. The outer multiplier of this
word cancels from the reciprocal exactly. An x equal to 1
could not supply a target at least three.

For \(1\le X\le e^{Cj}\), any fixed C, we claim uniformly
\[
   H_j(X)=\tfrac12\log X+
        \sum_{x\in\mathcal E}\frac{a(x)}x
                    \#\{0\le d\le j:S^d x\le X\}+o_C(j).          \tag{8}
\]
For fixed d, each permitted word w at this cut leads from
\(x=(y-\beta_w)/A_w\) to an odd y. As y grows, x grows
proportionally. By the estimates on \(a_j\), replacing its
part of (7) by the corresponding sum of
\(A_w\Lambda(y_w)/y\) on the legal targets costs
\(O_d(1)+o_{d,C}(j)\). Indeed \(1/x=A_w/y+O_d(1/y^2)\)
for large y, and the limiting column error is uniform.
The resulting function multiplying \(1/y\) is continuous on
the trits, so finite-cylinder approximation gives its Haar
average times \(\tfrac12\log X\), up to \(o_{d,C}(j)\).
Over all fixed d these means sum to one by (3) and the Haar
integral of \(\mathcal U^z\) in DENOMINATORS.

For \(d\ge D,\ x\ge L\) the cost in (7) is
\[
                         O_C(j(e^{-c'D}+L^{-c'})).
\]
Indeed \(x\le 2^{35d/22}X\) by the allowed clock. Sum the
octave estimate over the \(O_C(j)\) possible octaves and over
d, using the geometric sum in d for its first part and in
the octave for the second. For the finitely many \(x<L\),
only \(\mathcal E\) can contribute unboundedly many dates.
There replace \(a_{j-d}(x)\) by \(a(x)\) at cost \(o_x(j)\)
by ordinary Cesàro convergence, uniformly in the height cutoff.
Insert any omitted fixed number of dates at bounded cost.
Now let D,L grow and use the summability in (6). This proves
(8). The same octave bound directly in (7) yields
\(H_j(X)\ll 1+j+\log X\) for all \(X\ge1,\ j\ge0\).

## 4. Reading the single point

For any \(\epsilon>0\), uniformly when
\[
   (\log(3/2)+\epsilon)j\le\alpha\le Cj,\quad A=e^{-\alpha},
   \quad b\ge0,
\]
one has
\[
 \sum_{x\ge3\ {\rm odd}} R_j(x)\phi(b+Ax)
                   =\phi(b)\big(\alpha/2+jW\big)+o(j).            \tag{9}
\]
Indeed, for fixed \(t>0\), set \(X=t/A\). On the finitely
many leading x terms of the series in (8), every date through j
then passes the cutoff, since \(S^d x+1\le(3/2)^d(x+1)\).
Summability gives \(H_j(t/A)=\alpha/2+jW+o(j)\).
For small fixed t, the argument in \(\phi\) differs from b by
at most t up to that cutoff, and the remaining range up to
\(C_\phi/A\) costs \(o(j)\) by the identical asymptotic there.
Use Lipschitz continuity and let t tend to zero. This is uniform
in b including values outside the support.

In (5), outside a set of probability \(o(1)\) one has
\[
   d_k=k/2+o(N),\quad j=N-d_k=(1-c/2)N+o(N),\quad
   \alpha=-\log A_k=c\nu N+o(N).
\]
Use, for example, deviations of size \(N^{2/3}\).
The strict lower bound on c is precisely
\(c\nu>(1-c/2)\log(3/2)\). Thus (9) applies there. On
the remaining words with \(d<N\), the universal bound after
(8) gives \(O_\phi(1+N)\) since \(X\le C_\phi 2^k\).
Finally \(b_k\to B\) almost surely. Divide by N and apply
bounded convergence to obtain (3).

The missing estimate must retain the trit residue, the ordinary
lift in (1) and the singular weight together. Dropping the test
\(y>b_k+A_k\) would allow the very target 1 whose repeated
trivial laps the proof had to remove.
