# Reading escape and periodic rates on the positive side of zero

**PROPOSED written theorem.** Let $T(x)=(3^e x+e)/2$ with
$e=x\bmod2$, on signed integers and real affine branches
indexed by a bit. Start an independent fair series as in
[OVERLAP](OVERLAP.md), with real and ternary values $(R,Z)$.
Write $D_J$ for its specified density of
$(R-[Z]_{3^J})/3^J\bmod1$. We use the real density f of
[PR 229, DENSITY (1)][F], continuous at positive integers,
comparable to $(1+x)^{-2}$ for $x>0$, zero for $x\le0$.
The test in §4 has a version requiring no density input.

Use the odd map S on positive odd integers and write
$g_J(y)$ for the number of halvings on the J-th odd step,
$L_J(y)=g_1(y)+\cdots+g_J(y)$. Write
$\gamma=\log_2 3$. For a positive ordinary cycle C with H
odd sites and total time P on a primitive turn put
$$
        r_C=P/H,\qquad
        w_C=2\sum_{y>0\ {\rm odd},\ y\to C} f(y).
$$
A simple path escapes if it never repeats. Use
$$
        E_J=\sum_{y>0\ {\rm odd},\ y\ {\rm escapes}} f(y)g_J(y).
$$

## 1. An escape test at the first trit grid point

For **any** real $0\le z_J=o(J)$,
$$
 \boxed{\displaystyle
 \frac1N\sum_{J=1}^N
 \sup_{2^{-z_J}\le a\le1}
             |D_J(a/3^J)-E_J|\longrightarrow0.}                   \tag{1}
$$
In particular the following are equivalent:

* every ordinary positive integer is eventually periodic,
  allowing other cycles,
* $\liminf_{J\to\infty}D_J(1/3^J)=0$,
* $N^{-1}\sum_{J=1}^N D_J(1/3^J)\to0$.

If even one odd y escapes, the liminf is at least $f(y)>0$.
The last implication uses a pointwise inequality in the proof,
not merely Cesàro convergence. Compare the triadic **sums**
in [RATIONAL](RATIONAL.md) and [TRIADIC](TRIADIC.md). The
single depth here is exactly the denominator exponent.

## 2. A profile between the trit and binary scales

For fixed $\rho>\gamma$ different from all $r_C$, put
$$
   A_J(\rho)=
     \sum_C\mathbf1_{r_C>\rho}
             \sum_{y>0\ {\rm odd},\ y\to C} f(y)g_J(y).
$$
If $n_J=\rho J+o(J)$, then
$$
  \frac1N\sum_{J\le N}
     |D_J(0)-D_J(2^{-n_J})-A_J(\rho)|\longrightarrow0.           \tag{2}
$$
Consequently
$$
 \boxed{\displaystyle
 \frac1N\sum_{J\le N}\big(D_J(0)-D_J(2^{-n_J})\big)
        \longrightarrow \frac12\sum_{r_C>\rho}r_C w_C .}        \tag{3}
$$
The sum on the right is finite. Indeed
$r_C-\gamma$ is the mean of $\log_2(1+1/(3y))$ over its odd
sites. A positive lower bound on it bounds the minimum of the
cycle and distinct cycles have distinct minima. Thus one-sided
limits of the resulting function recover the total stationary
basin mass of cycles of **each rate**. The analogous ordinary
basin measurement uses both sides of zero, see
[BAND](BAND.md) for the standard cycle.

## 3. Proof

Use the pointwise expansion (4) of OVERLAP. For $0\le a\le1$,
$$
 D_J(a/3^J)=
 \sum_{y>0\ {\rm odd}}
      \sum_{L_{J-1}(y)<t\le L_J(y)} f(y+2^t3^{-J}a).              \tag{4}
$$
Indeed a negative odd p of grade J at time t would give
$-1\ge T^tp\ge 3^J 2^{-t}p$, so the argument of f is then
nonpositive. For a positive y the grade condition gives the
indicated consecutive times. At $a=0$ their total weight for
each y is $g_J(y)f(y)$. Equation (4) also specifies the values
without any almost-everywhere choice.

If y escapes, set $y_J=S^J y$. By the simple-path reciprocal
bound of [LOCAL §2](LOCAL.md),
$$
       2^{L_J(y)}3^{-J}=
       \frac{y}{y_J}\prod_{l=0}^{J-1}
               \left(1+\frac1{3 S^l y}\right)\ll y/y_J\to0 .
$$
Consequently all summands for this y in (4) are $f(y)+o_y(1)$
uniformly on the whole interval. In particular even just the
last summand gives the stated pointwise liminf bound. If y
enters C then $L_J(y)=r_C J+O_y(1)$, $r_C>\gamma$, and
$g_J(y)$ is eventually bounded. Every term tends uniformly to
zero on the interval in (1). This proves the needed comparison
for every fixed y. For (2), instead take $a=3^J2^{-n_J}$,
eventually at most one. The same argument applies with a
periodic contribution tending to zero for $r_C>\rho$, and
to $f(y)$ per term for $r_C<\rho$.

To sum, each absolute error for y is bounded by
$O(g_J(y)(1+y)^{-2})$. Its average has a summable majorant
since $L_N(y)\le 2N+\log_2 y$ by positivity and the
per-step bound $3x+1\le4x$. This proves (1) and (2) by
dominated convergence. The same bound and
$L_N(y)/N\to r_C$ on each periodic basin prove (3).

## 4. Two finite rational sums with no analytic input

Form all binary words of lengths $J\le t\le3J$ with first
letter one, read in chronological order, and exactly J ones.
Let $C_w=\sum_{l=1}^J 3^{J-l}2^{i_l}$ with ones at positions
$0=i_1<\cdots<i_J<t$. Define $b_w$ as the least positive
residue of $-C_w/3^J$ modulo $2^t$, using a modular inverse.
For positive rational s compute
$$
      W_J(s)=\sum_{w:\ b_w\le2^J}
                   \frac1{(b_w+2^t s)^2}.                        \tag{5}
$$
No real or ternary stationary input is required. We have

| Choice of s at depth J | Condition equivalent to $\liminf W_J(s)=0$ |
|---|---|
| $3^{-J}$ | Every positive integer eventually enters some cycle |
| $2^{-\lfloor 7J/4\rfloor}$ | Every positive integer reaches one |

In both rows a zero liminf is equivalent to a vanishing
Cesàro mean. Otherwise the liminf is at least $m^{-2}$, where
m is the least positive exception to that row. Thus the
two tests separate escape from the full conjecture. A bound
giving the zero liminf in either row is **open**.

Here is an elementary proof. The single congruence is exactly
the parity word. For the converse to this familiar fact,
reduce the affine numerator modulo two to force the first
parity and peel its step by dividing by two. Induct on the
remaining word. Since $t\ge J$, the representative is the
unique possible start at most $2^J$. Such a start y has
$L_J(y)\le3J$. Thus (5) equals
$$
    \sum_{\substack{1\le y\le2^J\\ y\ {\rm odd}}}
           \sum_{L_{J-1}(y)<t\le L_J(y)}(y+2^t s)^{-2}.           \tag{6}
$$
In the first row repeat the estimates in §3 with the
continuous weight $v^{-2}$ for $v\ge1$ and the same majorant.
For clarity, the elementary reciprocal estimate used there
follows by counting simple path sites below Y. Drop the final
$l=\lfloor\log_2 Y\rfloor$ sites. Those with more than
$.60l$ odd departures in the next l steps number
$O(Y^{1-\eta})$ for some $\eta>0$ by the parity bijection and
the binomial bound. All others map injectively by $T^l$ below
$Y/2$ for large Y, using
$Y(3^{.60}/2)^l+(3/2)^l<Y/2$. Iterating this counting
inequality gives $O(Y^{1-\eta'})$ visits uniformly on all
simple segments, with $\eta'>0$. Sum reciprocals by octaves.

For the second row $L_J(y)=2J+O_y(1)$ on the basin of one.
For every other y the elementary bound
$$
           2^{L_J(y)}\le y(10/3)^J
$$
holds because every odd departure is at least three. Thus
$2^{L_J(y)} s\to0$ on that set since $10/3<2^{7/4}$.
For either test a fixed exceptional m contributes at least
the last term tending to $m^{-2}$. With no exception,
dominated convergence **after time averaging** proves both
zero assertions. The truncation in y is harmless throughout
by the same summable majorant. This argument gives no estimate
for the time to reach a cycle.

[F]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md

[check_right.py](check_right.py) compares the complete lists
of pairs $(t,y)$ from (5) and (6), as well as both rational
sums, for $1\le J\le8$. There were respectively 2, 6, 8, 22,
39, 70, 128 and 254 pairs. The test is finite.

## 5. A full Lean equivalence at every fourth depth

[Right.lean](Right.lean), importing [ClockBand.lean](ClockBand.lean),
proves the entire following variant of the second test, including
both directions and the infinite quantifiers. Use (6) in its
equivalent grade form, summing over $1\le x\le 2^{4j}$ odd,
$0\le t\le 12j$, $Q_t(x)=4j$, and put
$$
          P_j=\sum_{x,t}\frac1{(x+2^t/2^{7j})^2},\qquad j\ge1.
$$
The checked theorem `CorrectionSampling.Right.faultTest` states
$$
  \left(\forall x\ge1\ \exists u\ge0,\ T^u x=1\right)
      \quad\Longleftrightarrow\quad
  \left(\forall K\ge1,\ M\ge0\ \exists j\ge M,\ K P_j<1\right).
$$
Here K and all indices are natural numbers. The formal definition
also gives a value to $P_0$, immaterial to the criterion.
The word-to-grade change and the escape test in the first row
are outside this Lean theorem.

For the converse proof choose $B=193K$. Once the starts
through B are known to hit one, at all sufficiently large j
their terms have $t\ge 7j+B$. For the other starts simply use
$x>B$. Summing on $N\le j<2N$ counts each pair $(x,t)$ at
most once. For each t the sum is bounded by the telescoping
majorant $8/(B+x)-8/(B+x+1)$ summed over x from zero, and
$t<24N$. Thus the average is at most $192/B<1/K$. In the
other direction one odd exception forces a fixed rational
lower bound for all sufficiently large j.

The theorem uses no unverified analytic inputs. It does not
prove the right side. At $j=1,2$ the rational output evaluated
by Lean agreed exactly with the independent Python word counts.
