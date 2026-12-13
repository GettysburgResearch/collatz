# A nonnegative test using adjacent odd counts on the ternary grid

**PROPOSED written theorem.** The limit below detects unbounded positive
trajectories. Each term uses two counts defined by modular arithmetic.
There is no terminal parity sign or exclusion of periodic addresses.
We prove a sharp logarithmic upper bound up to its unknown coefficient.
A strictly sublogarithmic upper bound would rule out escape and is open.

Use \(T(2u)=u,\ T(2u+1)=3u+2\) on positive integers. Form the
residues of [TRIT](TRIT.md). In each length n binary word w having k
ones, start at zero and apply \(r\mapsto(3^b r+b)/2\bmod3^k\)
for each successive bit b. Let \(N_n(k,y)\) count the words
ending at \(y\bmod3^k\), with y any positive integer. Define
\[
 A_n(k,y)=\frac{3^k}{2^n y}N_n(k,y)\quad(0\le k\le n),
 \qquad A_n(k,y)=0\quad\text{otherwise}.
\]
Take \(N_n(0,y)=1\). Write
\(\nabla f(k)=f(k)-f(k-1)\) and \(p=3/2\).

## Theorem

The finite sum
\[
 E_n=\sum_{k=1}^{n+1}\sum_{y=1}^{3^{k-1}}
                 |\nabla A_n(k,y)|^{p}
\]
satisfies
\[
 \boxed{\displaystyle\lim_{n\to\infty} \frac{E_n}{\log n}
       =4\!\int_{\mathbb R}|z\varphi(z)|^{3/2}\,dz
           \sum_{C\ {\rm escaping}} (\nu\bar U_C)^{3/2}.}           \tag{1}
\]
Here \(\varphi\) is the standard Gaussian density,
\(\nu=\log 2-\tfrac12\log3\). An escaping component C consists of
all positive integers with trajectories meeting a given escaping
trajectory, possibly at different dates. With
\[
 U_j(x)=\prod_{\substack{i<j\\T^ix\ {\rm odd}}}
                     \frac{3T^ix}{3T^ix+1},
 \qquad U(x)=\lim_{j\to\infty} U_j(x),\qquad
 \bar U_C=\lim_{X\to\infty}\frac1{\log X}
                        \sum_{\substack{x\le X\\x\in C}}\frac{U(x)}x,
\]
every such component has \(\bar U_C>0\). Their sum is at most one.
In particular a finite lower limit of \(E_n\) on any unbounded
sequence of dates would suffice to exclude escape. The weaker
condition \(\liminf E_n/\log n=0\) already suffices. The same limit
holds if we sum over **all** k and positive y.

The derivative and power in (1) go together. After expansion each
source sends out a shifted derivative of a binomial mass at every
date. At remaining duration s its \(3/2\)-power sum is asymptotic
to a constant divided by s. Escaping components contribute
coherently along distinct outputs. For a cycle the same output can
repeat arbitrarily often, including on a hypothetical large cycle
where \(U_j\) decays very slowly. Section 2 gives the uniform estimate
that handles these repeats.

## 1. Expansion

Let \(q_j(x)\) count the odd inputs before date j, and put
\[
 \pi_s(k)=2^{-s}\binom sk,\qquad
 D(x)=\frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x}.
\]
Use zero binomial mass outside the support. By [TRIT §1](TRIT.md)
\[
 A_n(k,y)=\sum_{\substack{T^n x=y\\q_n(x)=k}}\frac{U_n(x)}x.
\]
Prepending an even step has weight \(1/2\). Prepending an odd step
to an input x has weight \(3\mathbf1_{x\equiv2\bmod3}/2\).
Splitting this last weight as \(1/2+xD(x)\) and iterating gives
\[
 A_n(k,y)=\frac{\pi_n(k)}y+
   \sum_{j<n}\sum_{T^j x=y}
      D(x) U_j(x) \pi_{n-1-j}(k-1-q_j(x)).                          \tag{2}
\]
For fixed \(n,k,y\) this is finite. We take the difference in k
before using any infinite sums of powers.

For the derivative of the packet from x set
\[
 H_{n,x}(k,y)=\sum_{0\le j<n}
   U_j(x)\mathbf1_{T^jx=y}\nabla\pi_{n-1-j}(k-1-q_j(x)).
\]
All norms below are on integer k and positive y, or on k alone
for a single row. We will use
\[
 \sup_{x\ge1}\|H_{n,x}\|_p^p\ll \log(n+2).                          \tag{3}
\]

## 2. Uniform bound on a single trajectory

We use the elementary binomial bounds, for \(a=0,1,2\),
\[
 |\nabla^a\pi_s(k)|\le C(s+1)^{-(a+1)/2}
        \exp\!\left(-c\frac{(k-s/2)^2}{s+1}\right).
                                                                    \tag{4}
\]
For \(a=0\) use the central bound and the successive binomial ratios.
For \(a=1\) use
\(\nabla\pi_s(k)=2(s+1-2k)\pi_{s+1}(k)/(s+1)\).
Differencing this expression gives \(a=2\).
By the local central limit theorem and (4),
\[
 \lim_{s\to\infty} s\|\nabla\pi_s\|_p^p
                = c_*:=4\!\int_{\mathbb R}|z\varphi(z)|^p\,dz .    \tag{5}
\]
Indeed for \(z=(2k-s-1)/\sqrt{s+1}\) the derivative is asymptotic
on compact z intervals, with additive error \(o(1/s)\), to
\(-4z\varphi(z)/(s+1)\) and the mesh is \(2/\sqrt{s+1}\).

Every segment of distinct states contributes at most
\(C\sum_{s<n}1/(1+s)\) to the p-th power in (3), by disjointness
in y. This handles escape and the initial segment before any cycle.
On the standard cycle \(1,2\) each lap contributes a factor \(3/4\)
to U, so the triangle inequality gives a uniform bound.

Suppose the cycle has least period h and d odd departures, and differs
from the standard cycle. We have
\[
 \delta=d-h/2\ge c_0h>0
\]
by [CURRENT §4](CURRENT.md), with
\(c_0=\log2/\log(10/3)-1/2\).
For j on the cycle set
\[
 s=n-1-j,\quad b_j=1+q_j(x),\quad
 P_j(k)=\pi_s(k-b_j),\quad m_j=b_j+s/2 .
\]
For any fixed y the dates contributing lie in one progression with
step h. Their centers \(m_j\) increase by \(\delta\) at each return.

First take dates with \(s<2h^2\). For fixed k and y, the sum of
the Gaussian factors \(g_j=\exp(-c(k-m_j)^2/(s+1))\) is bounded
absolutely, by the spacing and \(\sqrt{s+1}\le\sqrt2h\).
Thus by (4) and weighted Hölder,
\[
 \left|\sum_j U_j\nabla P_j(k)\right|^p
       \ll \sum_j (s+1)^{-p}g_j .
\]
Summing over k and y costs \(O(\log(n+2))\).

For \(s\ge2h^2\) use
\[
 \nabla P_j=(P_j-P_{j+h})/\delta+R_j,\qquad
 |R_j(k)|\ll h\,s^{-3/2}\exp(-c'(k-m_j)^2/s).                      \tag{6}
\]
Indeed write \(\tau_a f(k)=f(k-a)\), \(f=\pi_{s-h}\) and
\(K\sim{\rm Bin}(h,1/2)\). After removing the common shift by
\(b_j\), the two masses are \(\mathbb E\tau_K f\) and \(\tau_d f\).
For \(0\le a\le h\), summing first differences gives
\(\tau_a f=f-a\nabla f\) with error bounded by
\(h^2\max_{0\le u\le h}|\tau_u\nabla^2 f|\). Replacing
\(\nabla f\) by \(\mathbb E\tau_K\nabla f\) adds an error bounded
by h times the same maximum before multiplication by a.
Divide by \(\delta\), apply (4), and use \(h\le\sqrt{s/2}\).
This is (6).

For each y the main differences in (6) telescope with the decreasing
coefficients \(U_j\), including the two boundary terms. Their total
p-norm for this y is at most \(2/\delta\) since each \(\|P_j\|_p\le1\).
The p-th powers summed over h outputs are \(O(1)\).
For the remainders group dates with \(S\le s<2S\), starting at
\(S=2h^2\) and doubling. In each group the sum of the absolute
remainders, placed at their own y, has 1-norm \(O(h)\) by (6).
Its supremum is \(O(1/S)\) since for each y the Gaussian factors
sum to \(O(\sqrt S/h)\). Its p-th power sum is therefore
\(O(h/\sqrt S)\). The p-norms sum geometrically over the groups.
This proves (3) with no dependence on the period or the input.

## 3. Removing the large sources

For every \(B>0\) we claim
\[
 \left\|\sum_{x>X}D(x)H_{n,x}\right\|_p
          \ll_B (1+\log X)^{-B}(\log(n+2))^{1/p}.                 \tag{7}
\]
Consider any interval in an octave \([Y,2Y)\), with
\(r=\lfloor\log_2 Y/4\rfloor\).
For one fixed \(j<\min(n,r)\), the contribution has 1-norm
\(O(1)\), since \(\|\nabla\pi_s\|_1\le2\).
It has supremum \(O(2^j/Y)\) because one output has at most
\(2^j\) preimages at date j. Thus its p-norm is
\(O((2^j/Y)^{1-1/p})\), exponentially small in the octave index.

If \(n>r\), group the remaining terms by the state
\((q_r(x),T^rx)=(a,z)\).
By multiplicativity of the survival product, each group contributes
the packet \(H_{n-r,z}(k-a,y)\) multiplied by
\[
   \sum_{x\text{ in group}} D(x) U_r(x).
\]
These coefficients have sum of absolute values
\(O_L((1+\log Y)^{-L})\) for any L. Indeed \(1-U_r(x)\ll2^r/Y\).
After discarding this error take the sign of each group as a test
in [TAO (1)](TAO.md) and use partial summation exactly as in
[TRIT §3](TRIT.md). Apply (3), sum over octaves with \(L>B+1\)
and obtain (7). In particular the ordering in (2) gives convergence
in p-norm after taking the difference.

## 4. Finite sources and coalescence

The initial term in (2) after differencing has p-th power sum
\(O(1/(n+1))\) by (4) and \(\sum y^{-p}<\infty\).
Fix a finite cutoff X. Every nonescaping \(x\le X\) has
\(\sum_j U_j(x)<\infty\) and thus contributes \(O_x(1)\) in
p-norm at all dates by the triangle inequality.

For an escaping x one may replace \(U_j(x)\) by \(U(x)\) at cost
\(o_x((\log n)^{1/p})\) in p-norm. This follows by disjointness in
y, (4) and convergence of the weights. For two escaping x in the
same component, the packets with unit weights agree to within a
bounded p-norm independent of n. After their trajectories meet,
the corresponding dates and the corresponding grades differ by
fixed integers. Changing the shift or the binomial duration by one
in \(\nabla\pi_s\) costs \(O((s+1)^{-7/6})\) in p-norm by (4)
and \(\nabla\pi_{s+1}=(\nabla\pi_s+\tau_1\nabla\pi_s)/2\).
These costs are summable over durations, and a bounded number
of unpaired dates adds only a bounded error.

Different escaping components have disjoint outputs. Each unit
packet on an escaping trajectory has p-th power sum
\(\sum_{s<n}\|\nabla\pi_s\|_p^p\sim c_*\log n\) by (5).
This asymptotic is unchanged by projecting to the finite region
of \(E_n\). Indeed \(y=T^j x=3^{q_j(x)}x/(2^j U_j(x))\)
by [TRIT (5)](TRIT.md), and \(U(x)>0\). Hence for all sufficiently
large j we have \(y\le3^{q_j(x)}\), while the packet at j lies
in \(1+q_j(x)\le k\le n+1\). The finitely many earlier dates cost
a bounded p-norm.

It follows that for the truncated sources the limiting normalized
p-th power sum, with or without projection, is
\[
          c_*\sum_{C\ {\rm escaping}}
               \left|\sum_{\substack{x\le X\\x\in C}}D(x)U(x)\right|^p .
\]
The coefficient vector converges in 1-norm as X tends to infinity.
On each octave the same sign test as in §3 works for arbitrary
component signs, replacing \(U(x)\) by \(U(T^r x)\) at cost
\(O(2^r/Y)\). For each C the limit is \(\nu\bar U_C\) by the
boundary identity of [TRIT §3](TRIT.md) restricted to this invariant
set. Positivity follows from [TAO (2)](TAO.md) and the uniform
positive lower bound on U on escape in [TRIT §2](TRIT.md).
Finite partial sums of the \(\bar U_C\) are bounded by one by
disjointness. Finally apply (7) to the normalized p-norms and
let X tend to infinity. This proves (1).

[Finite controls](check_energy.py) check the endpoint expansion,
the exact derivative identity and the finite shifted expansions
used in (6). They do not verify the asymptotics.
