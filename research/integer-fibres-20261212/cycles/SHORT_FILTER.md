# A filter with one coefficient per ternary digit of conditional spread

**Proposed written theorem.** Suppose the information of interest is
a signed sum D of folded integer labels. Conditionally on previously
given information Z, D ranges over an interval of length at most U.
A random integer filter of length \(\lceil\log_3 U\rceil\) retains the
information in D, up to the number of bits read, to arbitrary fixed
accuracy on the scale \(\log U\). We allow dependencies both among
launches and between the launches and Z.

Compared with [FILTERS](FILTERS.md), the filter is short and its
output here is tested on the probability of the **actual atom drawn**.
The simultaneous maximum over all output atoms and packets in
Theorem 1 there is a different assertion. We allow a larger fixed
coefficient alphabet in exchange for the short length. There is no
minimum number of launches in terms of height, and repetitions are
permitted.

## Setup

Use binary logarithms unless indicated. Let \(U\to\infty\), fix
\(A>0\), a positive integer J and \(0<\epsilon<1\). Use a finite list
of launches i, each on a positive odd path
\[
       2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad
                          X/R\le x_i\le X .
\]
Different paths may occur. Indices \(i+t\) always refer to that
launch's path. Require the indicated bounds through
\[
       L+\lfloor A\log U\rfloor,\qquad
       L=\lceil\log_3 U\rceil,\qquad R\log U=o(X).
\]
Initially R is fixed. Take \(c_i\) to be the power of two putting
\(Y_i=c_i x_i\in[X,2X)\). Write
\[
 \begin{split}
 2^{b_i}Y_{i+1}&=3Y_i+c_i,\qquad B_{i,t}=\sum_{j<t} b_{i+j},\\
 \gamma&=\log 3,\qquad F_t=\lfloor\gamma t\rfloor,\qquad
                          \lambda_t=3^t2^{-F_t}.
 \end{split}
\]
Choose \(u_k,\ 0\le k<L\), independently and uniformly from
\(\{0,\ldots,B-1\}\), B a sufficiently large **fixed** integer.
The same filter u is applied to all launches and dates. Set
\[
 \begin{split}
 V_i&=\sum_{k<L}u_k 2^{B_{i,k}-F_k} c_{i+k},\\
 C_i(a,b)&=\sum_{s=a}^{b-1}3^{b-1-s}2^{B_{i,s}-F_a}V_{i+s}.
 \end{split}                                                       \tag{1}
\]
A test consists of at most J disjoint nonempty integer intervals
\([a_l,b_l)\) within \([0,\lfloor A\log U\rfloor]\).
On an interval of length \(m_l=b_l-a_l\), choose a modulus
\(M_l=3^{m_l}\) or \(2^{F_{m_l}}\). Put \(M=\prod_l M_l\).

For integer coefficients \(\sigma_i\) with \(\sum_i|\sigma_i|\le H\),
where H is initially fixed, use
\[
 D=\sum_i\sigma_i Y_i,\qquad
 W=\left(\sum_i\sigma_i C_i(a_l,b_l)\bmod M_l\right)_l .            \tag{2}
\]
Thus (1) retains the clock up to the start of each interval through
a small factor \(2^{B_{i,a}-F_a}\). The same factor applies to
a launch regardless of which end of that interval is read.

## Result

Give \((\sigma,Z)\) any finite joint law independent of u.
Require that for each z of positive probability the possible values of
D conditional on \(Z=z\) have diameter at most U. Write \(p_z(d)\)
for this conditional law of D, and \(q_{z,u}(w)\) for the conditional
law of W given the same z and the filter. Use the actual information
values
\[
       I_D=-\log p_Z(D),\qquad I_W=-\log q_{Z,u}(W).
\]
There is \(c>0\) such that with probability at least \(1-U^{-c}\)
over the filter, the following holds. Except on a set of
\((\sigma,Z)\)-probability at most \(U^{-c}\),
**simultaneously for every test**,
\[
       \boxed{\quad |I_W-\min(I_D,\log M)|\le\epsilon\log U .\quad}  \tag{3}
\]
The same filter works for every member of any prescribed collection
of \(U^{o(1)}\) such laws with these common parameters, allowing an
exceptional set for each law. The choice of B can depend on
\(A,J,R,H,\epsilon\).

For each of these filters the conditional Shannon entropy differs from
\(\mathbb E\min(I_D,\log M)\) by at most
\((\epsilon+o(1))\log U\). Indeed \(\log M=O(\log U)\), and the
contribution to the information of W on a set of probability \(\delta\)
is at most \(\delta\log(M/\delta)\), by concavity and conditioning
on Z. For a uniform single launch from P distinct folded labels,
(3) specializes to \(\min(\log P,\log M)\) up to the stated loss.
More generally one may condition on the identity of a rank packet or
on a first set of observations of the unfiltered path.

The theorem also holds for \(R,H\le U^{o(1)}\) if B is allowed to
be \(\lceil U^\xi\rceil\), for any fixed \(0<\xi<\epsilon/(4J)\),
still with \(R\log U=o(X)\). No input about the growth of iterated
sumsets is used.

## 1. Spacing of the dual frequencies

For each interval put \(t_l=b_l\) for trits and \(t_l=a_l\)
for bits. The frequencies
\[
         G(v)=\sum_l \frac{v_l}{M_l}\lambda_{t_l},
                        \qquad 0\le v_l<M_l,\quad v_l\in\mathbb Z     \tag{4}
\]
have separation at least \(M^{-1}U^{-o(1)}\), uniformly over the
tests. In the one-interval case use \(1\le\lambda_t<2\) directly.

For two lists subtract their numerators, writing \(d_l\) for the
differences. Then
\[
 G(v)-G(v')=\sum_l d_l 3^{a_l}2^{-E_l},\qquad
 E_l=\begin{cases}
          F_{b_l} &\text{trits},\\
          F_{a_l}+F_{m_l} &\text{bits}.
     \end{cases}
\]
For distinct lists this is nonzero. In chronological order, after
clearing powers of two, the first nonzero term would have to have
\(3^{m_l}\mid d_l\), impossible for \(0<|d_l|<M_l\le3^{m_l}\).
See also the finite lemma in [Filters.lean](Filters.lean).

Suppose along a sequence its magnitude is at most \(M^{-1}U^{-\delta}\)
for fixed \(\delta>0\). Fix the number of terms and let
\(T=\max_l E_l,\ z_l=d_l3^{a_l}2^{T-E_l}\). For the nonzero integer
coordinates,
\[
 |z_l|\ll 2^T,\qquad
 |z_l|_2 |z_l|_3\le 2^{E_l-T}3^{-a_l}\ll M_l 2^{-T},\qquad
 0<\left|\sum_l z_l\right|\le 2^T M^{-1}U^{-\delta}.               \tag{5}
\]
Use the rational [Subspace Theorem, Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Choose a rational subspace of least dimension d containing infinitely
many vectors z and restrict to them. Use any d independent coordinate
projections on that subspace as integral input and also as forms at
both 2 and 3. At infinity take the sum of all the coordinates, a
nonzero form on this subspace, and complete it to a basis by coordinate
projections. They are fixed forms. By (5) the product of the absolute
values at the three places is \(O(U^{-\delta})\), since the product
of the selected \(M_l\)'s is at most M. The integral inputs have
size \(U^{O(1)}\). In dimension at least two the theorem puts the
inputs eventually in finitely many proper rational subspaces,
contradicting minimality. In dimension one the product formula gives
a fixed positive lower bound. This proves the separation. The argument
for more than one interval is ineffective.

## 2. The estimate for one signed form

We prove for arbitrary fixed coefficients of total absolute value
at most \(2H\), subject to \(|D|\le U\), that for every output w
\[
       \Pr_u(W=w)\ll U^{\epsilon/8}
                 \left(\frac1M+\frac1{1+|D|}\right).              \tag{6}
\]
The extra factor two allows use on differences. The estimate is
trivial if \(D=0\) or the test is empty.

Use the two integer recurrences of [FILTERS §2](FILTERS.md).
In the present range they follow from
\[
 B_{i,t}=\left\lfloor \log(Y_i/X)+t\gamma+
                  \sum_{j<t}\log(1+1/(3x_{i+j}))\right\rfloor .
\]
In particular \(B_{i,t}-F_t\in\{0,1,2\}\) throughout the ranges
in use. With
\[
 Z_{i,k}=2^{B_{i,k}-F_k}Y_{i+k},\quad
 E_{i,k}=2^{B_{i,k}-F_k}c_{i+k},\quad
 P_i=\sum_{k<L}u_k Z_{i,k},
\]
the recurrences are
\[
  2^{b_i}Z_{i+1,k}
       =2^{F_{k+1}-F_k}Z_{i,k+1}=3 Z_{i,k}+E_{i,k}.
\]
Also \(Z_{i,k}=\lambda_kY_i+O(kR)\), by multiplication of the
individual corrections. The first recurrence gives
\[
  C_i(a,b)=2^{B_{i,b}-F_a}P_{i+b}
                    -3^{b-a}2^{B_{i,a}-F_a}P_{i+a}.
\]
The two possible readings in (1) thus amount to observing
\(2^{B_{i,t_l}-F_{t_l}}P_{i+t_l}\) modulo \(M_l\), multiplied by
a common unit \(2^{F_{b_l}-F_{a_l}}\) for trits or \(-3^{m_l}\)
for bits. We drop the units in the proof.

Consequently the signed vector read modulo the product group
has filter coefficients \(z_k=(z_{l,k})_l\) given by
\[
 z_{l,k}=\sum_i\sigma_i 2^{B_{i,t_l}-F_{t_l}}Z_{i+t_l,k}
       =\lambda_{t_l}\lambda_k D+O_{A}(RH\log(2U)).
\]
The second recurrence gives
\[
 2^{h_k}z_{k+1}=3z_k+e_k,\qquad h_k=F_{k+1}-F_k\in\{1,2\},
 \qquad |e_k|_\infty\ll RH.                                       \tag{7}
\]
The constants here do not depend on X. For a frequency
\(\theta_l=v_l/M_l\), let \(u'_k\) be a nearest integer to
\(\theta\cdot z_k\), and let \(w_k=\theta\cdot z_k-u'_k\).
The absolute value of the Fourier coefficient is bounded by
\[
        \prod_{k<L}\min\left(1,\frac1{2B|w_k|}\right),              \tag{8}
\]
using 1 at zero. This follows by summing a geometric progression
for each independent filter coefficient.

### Encoding the few large errors

Let \(H_0\ge2\) be an integer bound on the coordinates of every
\(e_k\), of size \(O(RH+1)\). Write
\[
 n_k=2^{h_k}u'_{k+1}-3u'_k,\qquad
              \theta\cdot e_k-n_k=2^{h_k}w_{k+1}-3 w_k .
\]
In particular \(|n_k|\ll_J H_0\).
Call an index bad if \(|w_k|\ge\eta\), with \(\eta>0\) sufficiently
small in terms of \(H_0,J\). For every edge with two good endpoints,
\[
                         |\theta\cdot e_k-n_k|\le7\eta.
\]
All the equations \(r\cdot e_k=n_k\) for those edges have
**one common rational solution** \(r=p/q\) with q positive and
\(|p|_\infty,q\le H_0^{O_J(1)}\). We may take
\(\eta=H_0^{-C_J}\). Indeed choose a maximal independent set of
rows and as many independent columns. Inconsistency would give a
nonzero integral minor using those rows and columns plus one
violating row and the right-hand side. Subtract the linear
combination with coefficients \(\theta_l\) of all the row-data
columns from that right-hand side. Every row-data column is
spanned by the chosen columns on this enlarged set of rows.
The determinant is unchanged but now \(O_J(H_0^J\eta)<1\).
This also handles a zero-rank matrix. Solve the independent
equations by Cramer's rule with the unused variables zero.

Form the integer
\[
 v_k^*=p\cdot z_k-q u'_k,\qquad
   2^{h_k}v_{k+1}^*=3v_k^*+d_k^*,\qquad
                d_k^*=p\cdot e_k-q n_k.                           \tag{9}
\]
All \(d_k^*\) have size at most \(H_0^{O_J(1)}\).
They vanish except on edges incident with bad indices.
Given p, q and the word \((d_k^*)_{k<L-1}\), the initial integer
\(v_0^*\) lies in **one** residue class modulo \(2^{F_{L-1}}\).
Subtract (9) for two solutions, multiply out, and use the oddness
of \(3^{L-1}\). Since \(2^{F_{L-1}}\ge U/6\) and
\(|v_0^*|\le H_0^{O_J(1)}(U+O_A(RH\log(2U)))\), this gives
at most \(O_{J,A}(H_0^{O_J(1)})\) choices for large U.

For fixed R and H choose a small fixed \(\delta>0\) such that
the words in (9) coming from at most \(\delta L\) bad indices
number at most \(U^{\epsilon/32}\) for large U. This is possible
by the binomial sum with at most \(2\delta L\) nonzero entries
in a fixed alphabet, since \(L\sim\log U/\gamma\).
Then choose the fixed B so that \((2B\eta)^{-\delta L}\le U^{-3}\).
For the version \(R,H\le U^{o(1)}\) take \(B=\lceil U^\xi\rceil\).
Now \(\eta=U^{-o(1)}\), so more than \(\lceil 8/\xi\rceil\)
bad indices already give (8) at most \(U^{-3}\). With at most that
many bad indices all p, q, correction words and initial integers
together have only \(U^{o(1)}\) possibilities.

### Inverting the Fourier bound

For each remaining record p, q, \(v_0^*\), use
\[
             q w_0=(q\theta-p)\cdot z_0+v_0^*.
\]
Since \(\lambda_0=1\), this puts the value \(G(v)\) of (4) in
one interval of length \(U^{o(1)}/|D|\) about
\[
            \sum_l (p_l/q)\lambda_{t_l}-v_0^*/(qD).
\]
By §1 it allows at most \(1+U^{o(1)} M/|D|\) distinct frequencies.
The factors \(U^{o(1)}\) here include the logarithms in the
approximation of \(z_0\). Summing over the records and dividing by
M in Fourier inversion, with the other frequencies contributing
at most \(U^{-3}\), proves (6).

## 3. Conditional information in both directions

Work first with a prescribed z of positive mass and a fixed test.
For simplicity write \(p_d=p_z(d)\), and let S be its support.
Draw two independent coefficient vectors from the conditional law
at z, using one common filter. Formula (6) bounds the chance that
they return the same output. In particular for each d in S,
\[
 B_d:=\mathbb E_{u,\sigma\mid D=d,Z=z} q_{z,u}(W)
       \ll U^{\epsilon/8}
        \left(\frac1M+\sum_{e\in S}\frac{p_e}{1+|d-e|}\right).
\]
Here the expectation notation leaves u independent of the conditioning.
Consequently
\[
 \mathbb E_{u,\sigma\mid Z=z}
       \frac{q_{z,u}(W)}{p_D+1/M}\ll U^{\epsilon/8}\log(2U),        \tag{10}
\]
since \(p_d/(p_d+1/M)\le1\) and each column sum of
\(1/(1+|d-e|)\) on the integer set S is \(O(\log(2U))\).
The constant term uses \(p_d M^{-1}/(p_d+1/M)\le p_d\).

In the reverse direction **for each u**, given D the possible
outputs number at most
\[
                L_0=(1+O_{A,J}(B RH\log^2(2U)))^J .
\]
Indeed the integer sum at coordinate l before taking residues and
applying the common unit is within \(O_{A}(B RH\log^2(2U))\)
of \(\lambda_{t_l}D\sum_{k<L}u_k\lambda_k\).
In both versions \(L_0\le U^{\epsilon/4+o(1)}\). Thus
\[
 \mathbb E_{\sigma\mid Z=z}
        \frac{p_D+1/M}{q_{z,u}(W)}\le L_0+1 .                     \tag{11}
\]
To see this, sum the joint masses of \((D,W)\) divided by the
corresponding output masses. The sum in a fixed input row is at
most \(L_0\), and each occupied output column sums to one.

Average (10) and (11) over Z. By Markov's inequality both ratios
are below \(U^{\epsilon/2}\) except on a set of joint
filter-and-input probability at most \(U^{-\epsilon/5}\)
for large U. Also \(p_D+1/M\) lies between the larger of its terms
and twice that term. There are only \(O_{A,J}((1+\log U)^{2J})\)
tests. A union bound over them, followed by Markov in u and the
stated union over laws, proves (3), for example with
\(c=\epsilon/20\).

## Checks and scope

[ShortFilter.lean](ShortFilter.lean) checks the integer correction
formula in (9), separation of its initial solutions and the two
finite ratio inequalities used in (10)–(11). In the last inequality
the support count enters as a bound on the row sum after division
by the output probabilities. With Lean 4.36.0, Mathlib and warnings
as errors, the four printed theorems use only propext,
Classical.choice and Quot.sound. The command
`python -OB check_short_filter.py` replays
[finite controls](check_short_filter.py) on 281,344 normalized
windows, 16,668 correction comparisons and 50,176 rational
tests of the ratios. The asymptotics, Subspace Theorem, Fourier
and probability steps are written arguments.

This preserves information already present in the signed integer
sum. It does not estimate that information from the number of terms,
force entropy in any one unfiltered tag, or prove descent.
