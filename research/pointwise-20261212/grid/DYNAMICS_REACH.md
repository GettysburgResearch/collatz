# A compact interval of dyadic outputs distinguishes escaping inputs

**Proposed written theorem, source-qualified.** Start at a fixed
positive integer x. Allow arbitrary finite compositions of the two
maps
\[
                 F_0(v)=v/2,\qquad F_1(v)=(3v+1)/2
\]
on positive real numbers. Count **distinct values**, keeping no
lengths, words or multiplicities. Retain only values in \([1,4)\)
of exact denominator \(2^k\), where \(k\ge1\). Write \(N_k(x)\)
for the count, a finite integer even though there is no bound on
the allowed length. On integers write \(Tx=F_{x\bmod2}(x)\).

We obtain the following separation for all sufficiently large k.
\[
 \boxed{\begin{aligned}
  \text{bounded T-orbit}&\quad\Longrightarrow\quad
        N_k(x)\ll_x \frac{2^k}{\sqrt k},\\
  \text{unbounded T-orbit}&\quad\Longrightarrow\quad
        N_k(x)\gg 2^k\sqrt{\frac{\log k}{k}}.
 \end{aligned}}                                                     \tag{1}
\]
The constant in the lower bound is absolute. The threshold may
depend on x. In particular a bound on a subsequence by a constant
times \(2^k/\sqrt k\) would exclude escape of that x. The result
does not exclude a nonstandard cycle.

The lower bound uses only a short segment after a prescribed
height crossing. More precisely put \(\nu=\log2-\frac12\log3\)
with natural logs and \(m=\lfloor k^{1/4}\rfloor\).
Suppose \(m\) consecutive true shortcut states
\(v_0,\ldots,v_{m-1}\) have
\[
                e^{\nu k}\le v_0\le 2e^{\nu k}.
\]
The union of their arbitrary **exactly k**-step outputs, with the
same interval and denominator restrictions, has at least the number
in the second line of (1), up to an absolute factor. This statement
requires no hypothesis about unboundedness or distinctness. The
first crossing of \(e^{\nu k}\) from a fixed smaller start supplies
the hypothesis, since \(Tx\le2x\).

## 1. Denominators and the bounded side

Use chronological words w of length k, with \(r_w\) ones. Then
\[
           F_w(v)=\beta_w+A_w v,\quad
           \beta_w=C_w/2^k,\qquad A_w=3^{r_w}/2^k .
\]
Here \(C_w\) is a nonnegative integer. With a fixed number of
ones, the \(C_w\) are distinct. At the first different bit the
contribution to the difference is an odd multiple of the
corresponding power of two, all earlier contributions agree by
the fixed grade, and later contributions use higher powers.

Starting at an integer, exactly one branch remains integral.
Every other first choice produces an odd numerator over two.
Thereafter each branch increases the reduced binary denominator
exponent by exactly one, since \(3a+2^d\) is odd for a odd
and \(d\ge1\). Thus every output counted in (1) is obtained by
first following the integer orbit for some time, then a length-k
word whose first bit differs from the true parity. Every such word
gives exact denominator \(2^k\).

For any fixed integer v the full set of length-k outputs from v
has size \(O_v(2^k/\sqrt k)\). We give the short reduction to two
existing estimates. First, the set of distinct \(C_w\) over **all**
grades has size asymptotic to \(2^{k+1}/\sqrt{\pi k}\), by
[PR 230, SOLENOID §6, proof of the abundance of anchors](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/SOLENOID.md)
using [MAXWELL](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
Second, for U Haar in \(\mathbb Z_2\), with probability
\(1-O_v(1/\sqrt k)\), the trajectories from U and \(U-v\)
agree after k steps in both state and odd count, by
[the scalar absorption input, (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
Writing w and u for their parity words gives on that event
\[
                     C_w+3^{r_w}v=C_u .
\]
The word w is uniform since its parities determine the input
modulo \(2^k\) bijectively. At most \(O_v(2^k/\sqrt k)\) words
are exceptions, proving the claim. A bounded orbit has finitely
many possible v, proving the first line of (1).

## 2. A family of real translations from actual states

For each i in the segment choose the unique integer \(r_i\) such that
\[
                  t_i=3^{r_i} v_i/2^k\in[1,3).
\]
The growth bounds \(v_i/2\le v_{i+1}\le2v_i\) give
\(\log v_i=\nu k+O(m)\), hence \(r_i=k/2+O(m)\). We will use
only words with \(r_i\) ones at the start \(v_i\).
At that grade the exact displacement of the intercept is \(t_i\).

The \(t_i\) have a uniform interval bound
\[
    \frac1m\#\{i:t_i\in I\}\ll |I|+k^{-b}
                                                          \tag{2}
\]
for some absolute \(b>0\), for every real interval I. Indeed
\[
  \log_3 t_i=\log_3(v_0/2^k)-i\log_3 2
                     + O(m e^{-\nu k/2})\pmod1 ,
\]
by the shortcut identity and the lower bounds just given on
the states. The finite-type inequality
\(\|d\log_3 2\|\ge c d^{-B}\) for \(d\ge1\) follows from
[Baker and Wüstholz](https://doi.org/10.1515/crll.1993.442.19)
applied to the two logarithms. Choose a reduced approximation
\(p/q\) by Dirichlet with \(q\le\sqrt m\) and
\(|q\log_3 2-p|\le2/\sqrt m\), so \(q\gg m^{1/(2B)}\).
In each block of q dates the rotation is within \(2/\sqrt m\)
of a translated rational grid. Count in those grids and allow
one incomplete block, then use the bounded derivative of
\(\log_3 t\) on \([1,3]\). This proves (2).

## 3. Short outer words make narrow sections

Work in \(\mathbb R\times\mathbb Z_3\) with product volume
of Lebesgue measure and ternary Haar probability \(m_3\).
Apply both maps on both coordinates. For l positive put
\[
   K_l=\bigcup_{|u|=l} F_u([0,1)\times\mathbb Z_3),\qquad
   K_l(z)=\{a:(a,z)\in K_l\},\qquad
   V_l(z)=|K_l(z)|.
\]
By [MAXWELL (2)](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/MAXWELL.md)
at exponent zero,
\[
                           \int V_l\,dm_3\ll l^{-1/2}.              \tag{3}
\]
Every section is a union of at most \(2^l\) intervals, determined
by \(z\bmod3^l\), because an individual image is a product of an
interval with a trit cylinder of depth at most l.

For a constant H let
\[
                     E_l=\{z: V_l(z)>H/\sqrt l\}.
\]
By (3), \(m_3(E_l)\ll 1/H\). Let \(\sigma\) be the trit law of
the infinite independent fair word with the first bit outermost,
obtained as the ternary limit of intercepts. We need only
\(\sigma\ll m_3\), for instance from
[PR 231, AC at parameter 1/2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md).
Thus \(\sup_l \sigma(E_l)\) can be made arbitrarily small
by increasing H. The use of sections here is to keep control
after translating **only the real coordinate**.

Take \(l=\lfloor c_0\log k\rfloor\) with a sufficiently small
fixed \(c_0>0\) that \(2^l k^{-b}=o(1/\sqrt l)\) in (2).
We claim that at each i there is a set \(A_i\) of distinct
length-k images y of \(v_i\) with
\[
 \begin{gathered}
   |A_i|\gg 2^k/\sqrt k,\qquad 1\le y<4,\qquad
                        y\text{ of exact denominator }2^k,\\
           z=y\text{ in }\mathbb Z_3,\qquad
              z\notin E_l,\qquad y-t_i\in K_l(z).
 \end{gathered}                                                     \tag{4}
\]
The equality defining z uses the natural ternary value of a
dyadic rational.

## 4. Many distinct points in each section family

Choose uniformly a word of grade \(r_i\) with the first chronological
bit fixed to be the **wrong** parity of \(v_i\). This is the
innermost bit. There are \(\gg2^k/\sqrt k\) such words, by the
central binomial estimate since \(|r_i-k/2|=O(k^{1/4})\).
The corresponding outputs are distinct by §1 and have the required
denominator. We show the tests in (4) retain a positive fraction,
uniformly in i.

Read from the outer end. For any fixed number of additional bit
prescriptions, the law on the other bits is the uniform law with
their remaining count specified. The probability of an event
using at most half of these remaining bits is at most an absolute
constant times the fair probability. Indeed the conditional
factor is bounded by the largest binomial point mass on the
unobserved half divided by the prescribed binomial point mass
on the whole remaining length. The denominator is \(\gg k^{-1/2}\)
with absolute constant for sufficiently large k, since each fixed
number of prescriptions changes the deviation by \(O(1)\).
For events using all remaining bits the factor is \(O(\sqrt k)\).

The trit coordinate z of the output is that of \(\beta_w\) modulo
\(3^l\) since \(r_i\ge l\). If the first \(4l\) outer bits have
at least l ones, they already determine that coordinate modulo
\(3^l\). Under independent bits the other event has exponentially
small probability in l. The preceding comparison applied to these
\(4l\) bits thus gives
\[
                    \Pr\{z\in E_l\}\ll\sigma(E_l)+e^{-c l}.      \tag{5}
\]

We next check a uniform positive chance that both the intercept
\(\beta_w\) and the intercept after deleting the l outermost bits
are in \([0,1)\). Prescribe a fixed block of h zeros at the outer
end and another at positions \(l+1,\ldots,l+h\) counted from
that end. At any fixed h this has probability tending uniformly
to \(2^{-2h}\), by the binomial ratios. For the remaining segment
after either prescribed block, the intercept B has
\[
                           \mathbb E\sqrt B\ll1                 \tag{6}
\]
conditionally, with an absolute bound independent of h for
sufficiently large k depending on h.

To verify (6), a bit at outer position \(d+1\) of that segment
contributes at most \(3^Q/2^{d+1}\), Q the preceding number of
ones in that segment. Use subadditivity of the square root. For
\(d\le k/3\) the first comparison bounds the expected square root
by \(C\theta^d\), where
\(\theta=(1+\sqrt3)/(2\sqrt2)<1\). Any prescribed outer zeros
can only reduce the fair upper bound, and the innermost bit
does not enter Q. For \(d>k/3\) use the second comparison with
the extra factor \(\sqrt k\). Summation proves (6).
Each block of h zeros halves the corresponding argument h
times. Thus for a sufficiently large fixed h both desired
intercepts are below one with conditional probability at least
one half, by (6) and Markov's inequality.

We can now choose H in §3 so large that (5) costs less than half
this **unconditional** positive fraction, for all sufficiently
large k. For a retained word take \(y=F_w(v_i)=\beta_w+t_i\).
Then \(1\le y<4\). The real and trit pair of the intercept
\(\beta_w\) belongs to \(K_l\) by the inner intercept bound.
The trit of y agrees with it to depth l, hence
\(y-t_i\in K_l(z)\). This proves (4).

## 5. Overlap cost

Fix a point y in the union of the \(A_i\). Its trit z is fixed
and \(V_l(z)\le H/\sqrt l\). Whenever \(y\in A_i\),
\[
                             t_i\in y-K_l(z).
\]
Merge overlapping intervals of that section. By (2), the number
of indices using the point is at most
\[
              C m\big(H/\sqrt l+2^l k^{-b}\big)\ll m/\sqrt l.
\]
Dividing the sum of the cardinalities in (4) by this maximum
overlap gives \(\gg 2^k\sqrt{l/k}\) distinct outputs. This proves
(1), including the finite segment version.

## Scope

The inputs of §§1 and 3 and their dependencies are used as
written results. The candidate bound on the full reachable set
would have to control arbitrary word lengths at a fixed output
denominator. In particular the compressed support at word length k
alone does not establish that bound.

[DynamicsReach.lean](DynamicsReach.lean) verifies the forced
integer prefix for a prescribed denominator, parity after a
wrong choice, fixed-grade injectivity, and the final finite
overlap inequality. The coalescence estimates, Diophantine
approximation, trit absolute continuity, and counting asymptotics
are outside that verification.
