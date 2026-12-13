# A positive-side lower bound and a count of long odd runs

**PROPOSED written theorem.** The parity profile has a forced
one-sided logarithmic singularity at one or more of three
specified points **on the positive side**, even without assuming
a single failing start. The earlier [SIGNED](../trace/SIGNED.md)
uses the other side of zero for unconditional nonvanishing.
The lower bound below has an explicit equality criterion.

Use the definitions and dependencies of [DYADIC](DYADIC.md).
Write $\alpha=\log_3 2$ and
$$
 \begin{split}
 A(u)&=\tfrac12\big(R_{1/4}(u)+R_{3/4}(u)\big),\\
 L(u)&=9R_0(2u)-A(u),\qquad
 M(u)=\tfrac12\big(L(u)+L(\sqrt3\,u)\big).
 \end{split}
$$
Then, with $d_E$ the ordinary density of positive starts missing 1,
$$
   \boxed{\quad
     \liminf_{u\downarrow0} M(u)
          \ \ge\ \frac{\alpha}{2}
              +\frac1{16}\left(\sum_{\substack{x>0\ \mathrm{odd}\\
                                 x\ \mathrm{misses}\ 1}} f(x)
                         +(\alpha-\tfrac12)d_E\right).
           \quad}                                                \tag{1}
$$
Under Collatz $M(u)\to\alpha/2$. Thus an upper bound
$\alpha/2+o(1)$ on **any** sequence going to zero would suffice
for Collatz. That upper bound is open. The nonnegative excess
in (1) is strictly positive if even one positive integer fails,
by positivity of f at the odd part of that integer.

Consequently at each sufficiently small scale at least one
of the six right-hand slopes entering M has absolute value
$\ge\alpha/20-o(1)$, after normalization by its own logarithm.
On the Fourier side the two shifts making A multiply the
odd c mode in a right increment by
$$
             \frac{e(c/8)+e(3c/8)}2=\frac{i}{\sqrt2}\chi_{-8}(c),
$$
where $e(v)=\exp(2\pi i v)$ and $\chi_{-8}$ is positive on
1 and 3, negative on 5 and 7 modulo 8. This is a single
quadratic character. Both signs of c are included.

## 1. The observable at a quarter

Put $y=T^s x$, $e_j=T^j x\bmod2$ and
$$
      F(y)=\frac{E_2(y+1)+E_2(y+3)}2 .
$$
As y runs over residues 0 to 7 the values are
$0,0,-1,1,0,0,1,-1$. Equivalently
$$
              F(y)=-e_{s+1}(2e_s-1)(2e_{s+2}-1).
$$
The two multipliers 1 and 3 are permuted by every integral
power of three modulo 8, including negative powers. Hence in
both terms of DYADIC (3) averaging these two multipliers removes
all grade dependence from the sign. For comparison, use that
formula at $a=0$, $l=m=0$ and width $2u$, then replace s by
$s+1$. Its phase is
$$
      -\log_3(2u)-\alpha(s+1)=-\log_3(4u)-\alpha s .
$$
This explains the factor **two** in L. Changing a bounded number
of endpoints and the normalizing N by one costs $o(1)$.
Thus the test for L in both sums is
$$
           9E_{s+1}(x)-F(y)\ \ge\
              \tfrac{17}2 E_{s+1}(x)-\tfrac12,                  \tag{2}
$$
by $F(y)\le e_{s+1}$. In the second sum the multiplier W of
DYADIC is evaluated at the common phase plus $\log_3 x$.
Averaging the two widths defining M replaces W by
$$
               W_2(t)=\tfrac12(W(t)+W(t-1/2)).
$$
No time averaging other than that already in the slope
representation is imposed.

## 2. Rotation without any assumption on an escape sequence

For a fixed trajectory reaching the standard pair, (2)'s
left side has mean $1/2$, also with the $W_2$ multiplier by
irrational rotation on each parity of s. On any other periodic
orbit the odd proportion is at least $\log 2/\log(10/3)>9/16$,
by the ratio bound on states at least 3. Irrational rotation on
each progression modulo the period therefore gives a mean sign
at least $1/8$, also with the multiplier.

For an escape, the odd proportion has lower limit at least
$\alpha$, by taking logs of the shortcut identity and observing
that the average of $\log(1+1/(3T^j x))$ tends to zero. In
particular its unweighted lower mean sign exceeds $1/8$.
On the interval $(0,1/2)$ the function $W_2$ is
$(1+\sqrt3)(\log3)3^t/4$, repeated on the other half.
The smallest $\alpha$ fraction integrates to
$$
              \frac{1+\sqrt3}{2}(\sqrt2-1)>\frac9{16}.
$$
Indeed take $(0,\alpha/2)$ in both copies.
For the weighted odd count use
$e_{s+1}W_2\ge c e_{s+1}-(c-W_2)_+$ with c the value
at $\alpha/2$. Both the mean of $W_2$ and the mean of
$(c-W_2)_+$ converge by irrational rotation uniformly in
the starting phase, by continuous envelopes. This proves
the weighted lower mean sign is at least $1/8$ even when
the parities correlate with that phase.

Thus the lower mean of the left side of (2) is at least
$9/16$ on every failure in either sum. The standard value
is $8/16$. Use the bounded summands and summable f weights
to pass to the lower limit in the first sum. For the second
keep H fixed, then use partial summation for the ordinary
density and let H go to infinity. The total coefficient
$1/2+\rho=\alpha$ gives (1).

## 3. A nonnegative statistic that sees pairs of consecutive odds

The opposite combination has an exact interpretation. Let
$$
   J(u)= A(u)+\tfrac12 R_0(2u)+\tfrac\alpha2,\qquad
   b_s(x)=1_{\{e_{s+1}=1,\ e_s\ne e_{s+2}\}}.
$$
We have $\liminf_{u\downarrow0}J(u)\ge0$. More precisely,
on any sequence $u\downarrow0$ with $N=\log_2(1/u)$,
$$
      J(u)\to0\quad\Longleftrightarrow\quad
        \frac1N\sum_{0\le s<N} b_s(x)\to0
                         \text{ for every fixed positive x}.    \tag{3}
$$
In fact $F(y)+(E_{s+1}(x)+1)/2=2b_s(x)$. The added constant
in J integrates the constant $1/2$ in the two sums of
DYADIC (3), up to an error vanishing in the successive limits,
by the mean of W. The resulting weights are positive and bounded
in the harmonic sum, and f is strictly positive at every odd
integer. Thus the forward implication holds first for odd x
and then by a fixed time shift for even x. For the reverse use
dominated convergence in the f sum, the uniform upper bound on
W at every fixed harmonic cutoff, then send that cutoff to infinity.

Each run of at least two consecutive odd departures flanked by
even departures contributes two, an initial and a final boundary.
Truncation affects at most a bounded number of terms. Any other
positive cycle has both parities and odd proportion greater than
one half, hence contributes with positive frequency. Therefore
a sequence in (3) rules out all other positive cycles. A possible
escape with arbitrarily long odd runs of vanishing boundary
frequency is not excluded by this statistic alone.
