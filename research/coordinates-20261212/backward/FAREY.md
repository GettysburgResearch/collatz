# The entire discrepancy on one left rational approximation

**PROPOSED written results.** The geometric dissection is
unconditional. Its use for escape assumes the strict estimate
(S) of [DENOMINATORS §1](DENOMINATORS.md). Use the finite test
of [ALL_DENOMINATORS](ALL_DENOMINATORS.md).

Give the N positive gaps the independent law
\(\Pr(g_i=k)=2^{-k}\). Thus a word w has probability \(1/D\).
Use its variables
\[
    D=2^t,\quad L=3^N,\quad V=I/L,\quad \beta=I/D,\quad
    \theta=a_w/D,\quad \lambda=V/D=\beta/L .
\]
In particular \(0<\theta<1\) and \(0<\lambda<2^{-N}\).
Let X be uniform on \([0,1]\), independent of w. Put
\(H_b=\sum_{k=1}^b1/k\). For \(0<\eta\le N^{-2}\) define
\[
 Q_{N,\eta}(x,l)=
    \sum_{r=1}^N\frac{H_{\lfloor N/r\rfloor}}r
      \sum_{\substack{0\le p<r\\(p,r)=1}}
       \frac{1_{0<x-p/r<\eta}}{x-p/r+l}.                         \tag{1}
\]
Only terms inside their indicated intervals are evaluated.
There is **at most one** nonzero term. The fraction zero has
denominator one.

If any positive rational of odd denominator escapes, then
for every fixed \(J\ge2\), \(\eta=N^{-J}\), all sufficiently
large N and some \(c>0\),
\[
 \boxed{\displaystyle
 \mathbb E[ Q_{N,\eta}(\theta,\lambda)
                    -Q_{N,\eta}(X,\lambda)]
                        \ge cN(\log N)^3.}                      \tag{2}
\]
The comparison term is explicit,
\[
      \mathbb E Q_{N,\eta}(X,\lambda)
        =N(N\log3+\log\eta-\mathbb E\log\beta)
              +O(N2^{-N}/\eta),\qquad
                        \mathbb E|\log\beta|\ll1.                \tag{3}
\]
The outstanding estimate is an upper bound at the scale of
(2). This concerns the fine joint distribution of the real
and modular readings of the same word. Ordinary discrepancy
of the angles on fixed or polynomial scales is insufficient.

## 1. Separation and the complementary cost

Take \(N\ge2\). For \(0<x<1\) with \(qx\notin\mathbb Z\)
for \(1\le q\le N\), consider
\[
              P_N(x,l)=\sum_{q=1}^N\frac1{\{qx\}+ql},
                     \qquad l>0.
\]
Reduce \(\lfloor qx\rfloor/q=p/r\) and write \(q=kr\).
Then the summand is
\(1/[kr(x-p/r+l)]\). If \(0<x-p/r<1/(rN)\) all
\(1\le k\le N/r\) give that same reduced fraction. These
intervals for all the reduced p/r are disjoint, by the
spacing \(1/(rr')\) or more between distinct p/r and p'/r'.
This proves both the multiplicity in (1) and its disjointness.

Let \(Q_N^*\) use the widths \(1/(rN)\) instead of \(\eta\)
in (1). We have the pointwise bounds
\[
          0\le P_N(x,l)-Q_N^*(x,l)\ll N\log(2N).                 \tag{4}
\]
For the upper bound, put the remaining fractions in bands
\[
            B\le rN(x-p/r)<2B,\qquad
                 B=1,2,4,\ldots,\quad B\le N .
\]
Each such fraction and all its participating multiples cost
at most \((N/B)(1+\log(N/r))\). For \(r<N/(4B)\) there
is at most one fraction in a band, again by spacing.
For the rest take dyadic groups \(R\le r<2R\) with
\(N/(8B)<R\le N\). Each group lies in an interval of
length \(2B/(RN)\) with spacing at least \(1/(4R^2)\).
Its total cost is
\[
              O((N/B+R)(1+\log(N/R))).
\]
Summing in R costs
\(O(N+(N/B)(1+\log B)^2)\), and the possible small
fraction contributes \(O((N/B)\log(2N))\). Summing the bands
gives (4).

At \(x=\theta\) we have \(D>N\) with odd \(a_w\), so no
denominator in the range gives an integral product. Thus
\[
     \mathbb E P_N(\theta,\lambda)=
              \sum_{q=1}^N R_N(q)+O(e^{-c_1N}).                  \tag{5}
\]
Indeed word probability \(1/D\) exactly cancels the D in
the numerator of its term. The excluded long words cost
exponentially little by ALL_DENOMINATORS §1.

## 2. Comparison with a uniform angle

At fixed l the integral of (1) is
\[
       \left(\sum_{r\le N}
                \frac{H_{\lfloor N/r\rfloor}\varphi(r)}r\right)
                    \log(1+\eta/l)=N\log(1+\eta/l).
\]
Use \(\sum_{r\mid q}\varphi(r)=q\) after grouping by q.
Here \(\varphi(1)=1\). This proves (3) since
\(\lambda=\beta/3^N\). For the log moment, reverse the
iid gaps to see \(\beta\) has the law of
\(\sum_{i=1}^N3^{i-1}2^{-(g_1+\cdots+g_i)}\). Its square
root has uniformly bounded mean by subadditivity and
\(\sqrt3\sum_{k\ge1}2^{-3k/2}<1\). Its negative log part
is bounded in mean by the first gap times \(\log2\).
Also \(\mathbb E Q_N^*(X,\lambda)\le
N\mathbb E\log(1+1/\lambda)\le N^2\log3+O(N)\).

## 3. Removing every polynomial scale

Assume (S). We have for every A
\[
      \sup_{I\subset[0,1]\ \text{interval}}
            |\Pr(\theta\in I)-|I||\ll_A N^{-A}.                 \tag{6}
\]
Indeed \(\theta+\lambda=h/L\) with
\(h=(La_w+I_w)/D\) an integer, writing \(I_w=I\) for the
word mark numerator. Its residue h modulo L has probability
\(\rho_N(h)/L\) by trit legality. The proof of
[BINARY_GRID §3](BINARY_GRID.md) applies to the full
representative set \(0,\ldots,L-1\) in place of the odd
one. Within each lower trit class the real points are equally
spaced. Moving on the circle by at most \(2^{-N}\) changes
the interval error by at most the mass in two enlarged
boundary neighborhoods, also covered by that estimate.

For fixed J the difference \(Q_N^*-Q_{N,\eta}\) uses
\(x-p/r\ge N^{-J}\). In this difference one may replace
l by zero at either random angle with a uniform cost
\(O(2^{-N} N^{2J}(1+\log N))\), by disjointness.
The resulting function has variation polynomial in N by
summing the variations of the individual intervals and
their endpoint jumps. Hence (6) gives
\[
   \mathbb E [(Q_N^*-Q_{N,\eta})(\theta,\lambda)
            -(Q_N^*-Q_{N,\eta})(X,\lambda)]\ll_{J,A}N^{-A}       \tag{7}
\]
in absolute value, for every A. Equations (4), (5), (7)
and the upper estimate in §2 now give (2) from
ALL_DENOMINATORS (2).

Equivalently the microarc on a word supplies a primitive
\(p/r\) and a positive integer \(b=r a_w-pD<rD\eta\).
After multiplying by word probability its contribution
is exactly
\[
                   \frac{H_{\lfloor N/r\rfloor}}{b+r V}.
\]
Almost all angles miss these intervals when \(J>2\), by
(6). Neither rarity nor the bound (4) controls the weight of
the exceptional rational approximation itself.

[check_farey.py](check_farey.py) compares the output-period
and residue formulas, checks all multiples on each arc against
the reduced fraction, and tests removal of both powers of two
and three. It includes even denominators and runs with ordinary
Python assertions enabled.
