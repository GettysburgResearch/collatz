# Three small periodic lists on the same halving schedule

**Explore · PROPOSED, elementary.** Let $2^{g_i}x_{i+1}=3x_i+1$
on a nontrivial positive ordinary odd cycle, indices modulo
its odd period $k$. Let $M=\min_i x_i$. Here is a direct
division argument for the one-third bound of
[Semigroup §1](Semigroup.md), a strengthening for the
balanced digits, and a second signed list bounded by
the height **relative to the minimum**. No bound on the
ratio of heights is required.

For a cyclic list $a$ put $e_i(a)=2^{g_i}a_{i+1}-3a_i$.
There are componentwise least positive integer periodic lists
under each of these restrictions:
$$
\begin{array}{ll}
 v & v_i\text{ odd},\quad e_i(v)\in\{-1,1,3\},\\
 w & |e_i(w)|\le1,\\
 z & |e_i(z)|\le2 .
\end{array}
$$
They satisfy
$$
 \boxed{\qquad v_i\le w_i\le\lfloor x_i/3\rfloor,\qquad
             z_i\le\min(w_i,\lfloor x_i/M\rfloor).\qquad}         \tag{1}
$$
In particular $3\nmid x_i$ makes $3w_i<x_i$ strict.
Whenever $x_i<2M$ we have $z_i=1$. Moreover the only
negative digit of $z$ is $-1$, and this occurs precisely
when $g_i=1$ and $z_{i+1}=1$.

## 1. Proof of (1)

Use the three simultaneous backward updates, with $u$
the next coordinate:
$$
 \begin{aligned}
 V_g(u)&=\text{largest odd integer at most }(2^g u+1)/3,\\
 W_g(u)&=\lfloor(2^g u+1)/3\rfloor,\\
 Z_g(u)&=\max(1,\lfloor2^g u/3\rfloor).
 \end{aligned}
$$
All are nondecreasing on positive integers. For the odd
update use odd inputs. For such inputs the three errors
$-1,1,3$ represent the possible trits with odd parity,
and the odd predecessor is uniquely $V_g(u)$. Similarly
$W_g$ gives the unique predecessor with error in
$\{-1,0,1\}$. For the last alphabet the smallest positive
predecessor is $Z_g(u)$, since
$\lceil(2^g u-2)/3\rceil=\lfloor 2^g u/3\rfloor$.
Its negative digit can occur only in the clamp case
$2^g u=2$, with the value stated.

Thus simultaneous iteration from the list of ones increases
weakly. For each update $T_g$, any positive list $s$ of
the indicated parity satisfying
$T_{g_i}(s_{i+1})\le s_i$ bounds all these iterates above.
The resulting integer lists must stabilize at the least
possible solutions. The list $x$ is such an upper list
for each update. Also $V_g(u)\le W_g(u)$ and
$Z_g(u)\le W_g(u)$, giving the comparisons with $w$.
No pointwise comparison of $V_g$ and $Z_g$ is needed.

For the improved $W$ bound take
$s_i=\lfloor x_i/3\rfloor$ and write $x_i=3s_i+r_i$
with $r_i\in\{1,2\}$, using the ordinary equation modulo
three. Then
$$
       2^{g_i}s_{i+1}-3s_i
             =(3r_i+1-2^{g_i}r_{i+1})/3
                   \le5/3<2 .
$$
This gives the required upper list for $W$.

For any positive integer $q\le M$ take
$s_i=\lfloor x_i/q\rfloor$. We have
$$
             2^{g_i}s_{i+1}\le (3x_i+1)/q<3s_i+3.
$$
This bounds the $Z$ iteration above. Use $q=M$
for the asserted height bound.

## 2. The central pair of gaps

Write $T_i$ for the increasing trit list in
[Semigroup §2](Semigroup.md), at the full closing denominator.
The member immediately before $x_i$ is $x_i-w_i$.
Indeed $x-w$ has digits $1-e_i(w)$ among $0,1,2$,
and the order of trit profiles is strict at each cut and
unchanged by rotation. The difference between $x$ and
any lower profile is positive with errors of absolute value
at most one, hence at least $w$. By reflection
$x_i+w_i$ is the immediate upper neighbor. Thus both
central gaps are strictly below $x_i/3$.

Every other gap, and indeed every gap between consecutive
profiles in **any** common trit class as defined in §3, is
at least $z_i$ at cut $i$. Subtracting consecutive profiles
gives positive integers with errors of absolute value at
most two. Also, applying $W_{g_i}$ to an odd input $v_{i+1}$
agrees with $V_{g_i}$ there except when $3\mid v_{i+1}$,
when the former gives one more. In particular $v=w$
as whole lists if and only if no entry of $v$ is divisible
by three. One implication uses $v\le w$ and the minimality
of $w$ when $v$ is a balanced solution.

## 3. A large class always exists

At a fixed cut use the weights $L_j$ and denominator $D$
of Semigroup (3). Each trit word $b_j\in\{0,1,2\}$
gives a periodic rational profile $y$ with errors $b_j$,
by the formula
$$
                       y_i=D^{-1}\sum_{j<k} b_j L_j .
$$
A class consists of the words with the same fractional part
of $y_i$. Within a class, differences of coordinates are
integers at every cut. Indeed their denominators divide $D$,
odd and prime to three, and integrality propagates by the
recurrence. Distinct words give distinct $y_i$ by the
trit uniqueness in Semigroup. Ordering these profiles at
any cut orders them identically at all cuts: a positive
integer difference remains positive after multiplying by
three, adding the difference of two trits and dividing
by a power of two. The class of fractional part zero
is exactly $T_i$ at this cut.

There is a class containing at least $3^k/(2D)$ words with
$$
            |y_i-x_i|\le \frac{2}{D}\sqrt{\sum_{j<k}L_j^2}.
                                                                    \tag{2}
$$
For a uniform trit word the mean is $x_i$ and variance
$(2/3)\sum L_j^2/D^2$, so Chebyshev gives more than half
the words. There are at most $D$ classes.

For example suppose $X=\max x_i\le F M$ with fixed $F$ and
$k/M\to0$. Then the right side of (2) is $O_F(M/\sqrt k)$,
since
$$
 \frac{L_j}{3^{k-1}}
    =\frac{x_i}{x_{i+j}}\prod_{t<j}(1+1/(3x_{i+t}))
                       \asymp_F 1,\qquad
            D/3^k\asymp_F k/M
$$
by unrolling one lap and using $\sum L_j=Dx_i$.
Consequently some class has $\gg_F M/k$ words in this short
interval, and at least a fixed fraction of its consecutive
gaps **in the interval** are $O_F(\sqrt k)$ at this cut.
This follows by summing their lengths. This argument
makes no claim that the large class is the zero class.
In particular it gives no uniform bound on $|T_i|$, and
does not show the small signed lists are incompatible with
an ordinary cycle.
