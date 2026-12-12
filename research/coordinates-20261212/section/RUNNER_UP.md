# The two largest values of the Syracuse density

**PROPOSED, with two finite integer checks.** No strict columns
or equidistribution hypothesis is used here. The maximizing
point and the bound $5/3$ for the normalized maximum are
previously known. See the credits to Mahler and Weaver in
[the rStation paper, §1 and Corollary 4.4](https://rstation.ai/problems/collatz/papers/200/v1).
We include the first maximum in the argument because we need
a more precise estimate on its size and a uniform bound on
secondary branches. These are statements about residues at
each depth. They do not prove descent of every positive start.

Use the probabilities of [TRIT_WINDOWS](TRIT_WINDOWS.md),
with $P_n(z)=(2/3)^n\rho_n(z)$ and $P_0=1$. Let
$C_n=P_n(-1)$ and $D_n=\max_{z\ne-1\bmod3^n}P_n(z)$ for $n\ge1$.

* The unique maximum is at $-1\bmod 3^n$. We get
  $C_n\uparrow C_*$ exponentially with $1.4622<C_*<1.465$.
* For $n\ge2$ **every** second maximum is at
  $$
          y_s=-1+3^s/2^{s+1}\pmod {3^n},\qquad 1\le s<n.        \tag{1}
  $$
  In fact $n-s$ is bounded by an absolute constant.
* $D_n$ increases weakly to a constant $D_*>1.099$,
  exponentially fast. For $b\ge1$ let
  $L_b=\lim_{s\to\infty}P_{s+b}(y_s)$. Then
  $D_*=\max_{b\ge1}L_b$ and
  $\lim_{b\to\infty}L_b=3C_*/4<D_*$. The two endpoints
  are very close, so the strict comparison matters.

## 1. Reflection and a bound on the first peak

For $n\ge1$, exposing one geometric gap gives
$$
 P_n(v)=\sum_{e\ge0:\ 2^{e+1}v\equiv1\bmod3}
              2^{-e}P_{n-1}((2^{e+1}v-1)/3).                    \tag{2}
$$
Reverse this decoding at $v=-1$ and change signs. Consider
$T_-(m)=m/2$ for even m and $(3m-1)/2$ for odd m.
From a positive odd m take one odd step and then e even
steps to the next odd state. At an odd endpoint v the possible
odd inputs are precisely $(2^{e+1}v+1)/3$ when integral.
Their weights in (2) are $2^{-e}$.

Thus $C_n$ is the sum of $2^{-E(m)}$ over the positive odd
inputs m first reaching 1 in at most n odd transitions, where
$E(m)$ counts all even departures up to that arrival. Include
$m=1$ with zero steps. Indeed every path in (2) comes from
one such m and the only continuation at 1 in forward time
is the fixed point. In particular the sums increase.

For any state y reaching 1, at least $\log_2 y$ further even
departures are needed, since odd steps never decrease. For
odd $2^l\le m<2^{l+1}$ with $l\ge1$, let q count the odd
steps among the first l raw bits. Then $q\ge1$ and the state
there is at least
$$
                 3^q-(3/2)^q+1,
$$
by removing all halvings from the intercept applied to zero.
The weight of m is therefore at most
$$
        2^{-l}(2/3)^q(1+2\cdot 2^{-q}).
$$
This bound holds also when the first arrival is earlier,
by continuing at 1. There are $\binom{l-1}{q-1}$ such m
before testing for arrival, by the parity bijection with
first bit odd. The usual induction for this bijection works
for either sign of the intercept, since increasing the
starting point by $2^j$ changes the state at date j by an
odd number. The total on this octave is at most
$$
       \tfrac13((5/6)^{l-1}+(2/3)^{l-1}).
$$
Consequently the total for $m\ge 2^M$, $M\ge1$, is bounded by
$2(5/6)^{M-1}+(2/3)^{M-1}$. This proves finiteness.
For an arrival with t odd departures at odd states $m_i$
before the first hit, $m_i\ge3$ and
$$
     2^{-E(m)}
         =\frac1m\prod_{i<t}\frac{2}{3-1/m_i}
         \le \frac{(3/4)^t}{m}.
$$
Taking $M=2n$ and summing the latter estimate below $2^M$
for $t>n$ proves $C_*-C_n\ll (1+n)(3/4)^n$.

The exact weight with $E(m)\le48$ is
$411580971845982/2^{48}$. The omitted contribution is at most
$$
              2^{-11}+2(5/6)^{38}+(2/3)^{38},                    \tag{3}
$$
using $M=39$ and at most $2^{38}$ smaller odd integers
of individual weight at most $2^{-49}$. This proves the
claimed numerical interval.

[peak_count.cpp](peak_count.cpp) traverses the predecessor
tree through this budget, omitting precisely the loop at 1.
An edge of zero cost strictly decreases v except on the
omitted loop. Each vertex has a unique forward path, and a
vertex at budget k is at most $2^k$ by the even departure
bound. Hence the tree is finite, every shift in the
predecessor computation gives a number at most $2^{49}$,
and the count at k is at most $2^k$. Even the total scaled
sum is at most $49\cdot2^{48}$. [check_peak.py](check_peak.py)
repeats the scaled additions with Python integers, compares
the first 15 counts to a forward enumeration, and checks (3)
using rational arithmetic.

## 2. A decision at the last trit of agreement with −1

By (2), $P_n(v)=0$ on $0\bmod3$, and on the other two classes
$$
 P_n(v)=
  \begin{cases}
    \tfrac12 P_n(2v),                                          &v\equiv1,\\
    P_{n-1}((2v-1)/3)+\tfrac14 P_n(4v),                         &v\equiv2.
  \end{cases}                                                   \tag{4}
$$
Write $M_n$ for the maximum over all depths from 0 to n.
Consider a residue different from $-1$ at depth n.
Let $s=v_3(v+1)<n$ and $b=n-s$. At $s=0$ the answer
is at most $M_n/2$. For $s\ge1$ follow the first term
of the second line until reaching $u$ with $v_3(u+1)=1$
at depth $b+1$. At each preceding stage j of agreement
with $-1$ ($s\ge j\ge2$), the second term costs at most
$$
                    M_n(C_j-C_{j-1}).                           \tag{5}
$$
Indeed use (2) for **j** gaps, with the first gap at least
three. The allowed prefixes and weights are exactly those
at $-1$ at depth j, and the remaining factor at depth b is
at most $M_n$. The first-gap-one term at $-1$ is $C_{j-1}$.
Thus (5) sums to at most $M_n(C_s-4/3)$ since $C_1=4/3$.

At $u\equiv5\bmod9$ the first term of (4) vanishes since
$b\ge1$, leaving at most $M_n/4$. At $u\equiv2\bmod9$,
put $z=(2u-1)/3$. Now $z\equiv1\bmod3$ and
$$
                 P_{b+1}(u)=\tfrac12 P_b(2z)
                              +\tfrac14 P_{b+1}(4u).             \tag{6}
$$
These cases exhaust the possibilities. In particular every
noncentral value is at most
$(3/4+C_*-4/3)M_n<0.882M_n$. Applying this also at each
earlier depth shows $M_n=C_n$, and proves uniqueness.

The map $F(v)=(3v+1)/2$ increases the trit agreement
by one. Since $P_{n+1}(F(v))\ge P_n(v)$, $D_n$ is
nondecreasing. For $n\ge2$,
$D_n\ge P_2(2)=64/63$, by (2) with the admissible e cycling
modulo six. If $u\ne-1/4\bmod3^{b+1}$ in (6), **both**
arguments on the right are noncentral, since
$2z+1=(4u+1)/3$. In that case
$$
              P_n(v)\le\tfrac34D_n+C_*(C_*-4/3)<D_n.
$$
The cases $s=0$ and $u\equiv5\bmod9$ are even smaller,
by $M_n\le1.465$ and the bounds above. This proves (1),
since $v=F^{s-1}(u)$ at the given precisions.

## 3. A finite set of remaining depths

Put $V_{s,b}=P_{s+b}(y_s)$. Equations (4)–(6) give
$$
 \begin{aligned}
 V_{1,b}&=\tfrac12 C_b+\tfrac14 C_{b+1},\\
 0\le V_{j,b}-V_{j-1,b}&=\tfrac14 P_{b+j}(4y_j)
                           \le C_*(C_j-C_{j-1})\qquad(j\ge2).
 \end{aligned}                                                   \tag{7}
$$
Thus $L_b$ exists with $0\le L_b-V_{s,b}\le C_*(C_*-C_s)$.

For a positive integer v and $l\ge1$ one has
$\rho_l(v)\ll (1+l)v$. To see this, stop the fair bits
at the l-th one. Each legal word of length t at v decodes
to a positive integer at most $v2^t/3^l$, since nonpositive
integers stay nonpositive under the ordinary shortcut map.
For fixed t these integers are distinct, giving at most v
in density. Sum to $10l$. Later words cost at most
$3^l\Pr(\operatorname{Bin}(10l,1/2)<l)\le(15(3/5)^{10})^l$
by testing $(1/5)^{\operatorname{Bin}}$. Also $\rho_l(0)=0$.

Now $4y_j=-4+2(3/2)^j\ge(3/2)^{j-1}-1$ for $j\ge2$.
Expose the first $j-1$ raw reverse bits at this dyadic
argument, of denominator dividing $2^{j-1}$. Every legal
preimage is a nonnegative integer at most $3^j$ since the
intercept is between zero and $(3/2)^{j-1}-1$.
A prefix with i ones carries coefficient $3^i2^{-(j-1)}$
for $\rho$, leaving depth $b+j-i$. The preceding bound
therefore gives
$$
                P_{b+j}(4y_j)\ll(1+b+j)6^j(2/3)^b.
$$
Using this up to $j=\lfloor b/10\rfloor$, and (7) thereafter,
proves $L_b\to3C_*/4$ exponentially.

Finally the integer check in [check_peak.py](check_peak.py)
gives $V_{9,3}>1.099$. It truncates (2) at $e\le23$ at
every step and scales by $2^{23}$ per step, so this is a
lower bound. As $3C_*/4<1.09875$, no sufficiently large b
can maximize at any $n\ge12$. This proves the uniform bound
on $n-s$. The maximum of the $L_b$ is attained, and at
any fixed maximizing b the rate in (7) now gives the asserted
exponential convergence of $D_n$. We have not determined the
maximizing b analytically.
