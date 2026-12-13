# Deleting pieces before the collision estimate

**PROPOSED written theorem.** Write $T(x)=(3^b x+b)/2$
for $b=x\bmod2$. Let $q_j$ count odd departures through
j steps and put $\Delta(j)=\gamma q_j-j$, $\gamma=\log_2 3$.
All logs below are binary. Set $\epsilon=10^{-7}$.

For either row, in every interval I of $2^L$ consecutive
positive integers one has
$$
 \boxed{\displaystyle
   \#\{x\in I:\Delta(j)\ge-\epsilon L\ (0\le j\le CL)\}
                   \ll 2^{(1-g)L} .}                              \tag{1}
$$

| C | g |
|---|---|
| 170 | .08873 |
| 8 | .0840 |

The bound is uniform in the translation and ineffective.
In particular the longer test gives exponent **.08873**
for ordinary minima by [FLOOR](../slopes/FLOOR.md)
with its additional inputs. Its transfer works with
$n=Ck$ for fixed C by choosing the slope there sufficiently
close to $1/\gamma$. The [single-date estimate](BALANCE.md)
retains separate scope. We make no pointwise descent claim.

Our inputs for (1) are the classical S-adic Subspace
Theorem as used in [SEPARATED](../slopes/SEPARATED.md)
and the binary moment calculation in [SORTED](SORTED.md).
The method again balances two collision counts. The change
is that any collection of pieces of **zero rise** can
be omitted. Their integer intercepts range over intervals
with lengths at most the binary sizes of the pieces times
a polynomial. Adding an independent interval of this size
to each collision count allows us to average out all omitted
pieces. Arithmetic separation still sees their full lengths.
We retain rising pieces and only as much of the rest as
needed to make up the desired total length.

## 1. Selecting pieces

Use the following parameters and abbreviations.

| C | k | p | $\lambda$ |
|---|---|---|---|
| 170 | 9 | .621 | 1.00556 |
| 8 | 6 | .645 | 1.00331 |

$$
 \begin{aligned}
 \rho&=\frac{2k}{k+1},\qquad \theta=\frac{k-1}{2k},\\
 d&=\frac1\gamma\log\frac p{1-p},\qquad
 B=-\log(1-p)+\frac{\log\lambda}{2k}-d .
 \end{aligned}
$$
The scalar comparisons used below are
$$
           d<1,\qquad d(1-\rho/C)>\theta,\qquad
                        \rho(1-B)-2\epsilon>g .                 \tag{2}
$$
These are verified by [check_sorted.py](check_sorted.py).

Use the partition of [BALANCE §1](BALANCE.md) on the
first $CL$ dates with mesh at most $\delta L$ for an
arbitrarily small fixed $\delta>0$. Each piece is
subdivided at a minimum of $\Delta$ including the
endpoints. Drop empty pieces. Write $l_i,h_i$ for the
resulting lengths and grades and $s_i=\gamma h_i-l_i$.
The rise $R_i$ is the ending value of $\Delta$ less
the minimum on that piece. Thus the pieces before
the cuts satisfy $s_i\le0,\ R_i=0$, and those after
the cuts satisfy $s_i\ge0,\ R_i=s_i$.
Call the latter pieces positive. The name includes a
possible equality.

Let P be the total length of positive pieces.

* If $P\ge\rho L$, stop at the first end of a positive
  piece at which their combined length is at least
  $\rho L$. Retain these positive pieces and omit the
  others up to the stopping point.
* If $P<\rho L$, use the whole horizon and retain all
  positive pieces. Among the rest retain in order of
  increasing $-s_i/l_i$, breaking ties chronologically,
  until the total retained length first reaches $\rho L$.

In both cases let N denote the stopping date, m the
retained length minus L, and G the collection of omitted
pieces up to N, the **gaps**. Write $l(A)=\sum_{i\in A}l_i$
and similarly for R. Then
$$
     l(G)=N-L-m,\qquad R(G)=0,\qquad
                   \rho L\le L+m\le(\rho+\delta)L .
$$
Let U be the sum of rises retained, and D the sum of
$-s_i$ over the retained pieces before the minimum cuts.
We claim
$$
                        D\le\frac{\rho+\delta}{C}(U+\epsilon L).
                                                                    \tag{3}
$$
In the first case $D=0$. In the second the sum of drops
over **all** the pieces before the cuts is at most
$U+\epsilon L$ by the barrier at N. The retained portion
takes at most its length fraction in drops by the ordering.
This fraction is at most
$((\rho+\delta)L-P)/(CL-P)\le(\rho+\delta)/C$.

Freeze the positions, grades, local minimum conditions
and retained set. There are polynomially many classes
for fixed $\delta$. On the retained pieces use all
word lists with the specified data. The list at a gap
will be enlarged to a full integer interval.

## 2. Counting with the gap intervals

Start a piece i at $j_i$, let $r_i$ be the cumulative
grade through its end and write $D_i$ for its integer
intercept as in [BALANCE §1](BALANCE.md). Thus
$$
  0\le D_i\le l_i 2^{l_i+R_i},\qquad
  x=\sum_i a_i D_i\bmod 2^N,\qquad
               a_i=-2^{j_i}3^{-r_i}\bmod2^N.
$$
Let $x_0$ be the first integer in I.

Read the retained pieces in chronological order and
group them into $2k$ consecutive parts of the retained
list with lengths $L/(k+1)+O_k(\delta L)$. This is
possible by taking the first piece endpoint at or after
each successive multiple of $L/(k+1)$ in retained length.
Take the first k parts as J and the other k as K.

For either group A let $\rho_A$ count all values
of
$$
             \sum_{i\in A} a_iD_i+
                    \sum_{i\in G} a_i v_i-v_0\pmod {2^N}
$$
on its word lists and on extra **independent** integers
$0\le v_i\le(N+1)2^{l_i}$ for gaps, $0\le v_0\le2^{L+1}$.
Here 0 in $v_0$ is a separate index. In a second copy
of these intervals use variables $v_i',v_0'$ and reverse
the signs of the extra terms, leaving the word terms
unchanged. Its resulting counting measure has the same
second norm as $\rho_A$, since reflecting an interval
translates it. Denote this copy by $\rho_A'$.

Every actual x counted within the class contributes at
least $2^{L+l(G)}$ tuples to
$(\rho_J*\rho_K')(x_0)$. Indeed choose
$$
                      v_i-v_i'=D_i,\qquad v_0-v_0'=x-x_0
$$
on the extra variables. There are at least $2^{l_i}$
choices at each gap by $R_i=0$, and $2^L$ choices at
index 0. Contributions from different x are disjoint
since the difference at index 0 determines x. Writing
$E_A=\sum_y\rho_A(y)^2$, Cauchy–Schwarz therefore gives
$$
             \#\{\text{starts in the class}\}
                         \le 2^{-L-l(G)}\sqrt{E_J E_K}.           \tag{4}
$$

## 3. Collision estimates with all gaps present

Let $P_i(t)$ count ordered word pairs on retained piece i
with integer difference $D_i-D'_i=t$. Use the price
$$
              p_i=B l_i-d s_i+\theta R_i .
$$
Then [BALANCE (5)](BALANCE.md) using [SORTED (1)](SORTED.md)
at the chosen p and k gives
$$
         \frac1k\log\sum_t P_i(t)^k
             \le -(1-1/k)(l_i+R_i)+2p_i+O(1).                   \tag{5}
$$

Consider a collision in group A. Let $t_i$ be the
retained intercept differences or the extra integer
differences at gaps, and $t_0$ the extra difference
at index 0. Thus
$$
              t_0=\sum_{i\in A\cup G}a_i t_i\bmod2^N,
                 \qquad |t_0|\le2^{L+1}.
$$
On fixing all differences, the choices of extra integer
pairs have multiplicity at most $2^{L+l(G)+o(L)}$.

Take one of the k parts F of A. On fixing its difference
tuple the number of remaining difference tuples in such
collisions is at most
$$
             2^{R(A\setminus F)+\epsilon L+O_k(\delta L)+o(L)} .
                                                                    \tag{6}
$$
Here it is essential to include the gaps **among the
unknowns**. To check this, the total length in
$(A\setminus F)\cup G$ equals
$$
       \frac{k-1}{k+1}L+l(G)+O_k(\delta L)
                        =N-L+O_k(\delta L).
$$
Any prefix of these pieces through the end of i has
length at most $\gamma r_i+\epsilon L$ by the barrier.
Apply [BALANCE (2)](BALANCE.md) with $m$ there equal
to $N-L$ and $u=\epsilon$. Its proof uses only the
congruence up to an integer error of size $O(2^L)$
and the interval ranges for the unknown differences.
Both are present here. Specifically, subtracting two
solutions gives the same congruence with integer term
the difference of their $t_0$ values. The factors $N+1$
on the gap ranges cost only $o(L)$ in the log bin count.
After the other coordinates are fixed, $t_0$ has boundedly
many possibilities modulo the given size restriction.
This proves (6).

Now sum $\prod_{i\in A}P_i(t_i)$ over all occurring tuples
of differences, including the extra differences. Apply
Hölder with weight $1/k$ to each of the k parts. For
the part F use (6) times $\prod_{i\in F}\sum_t P_i(t)^k$.
The rise coefficients from (6) sum after weighting to
$1-1/k$ at each retained piece, cancelling the corresponding
term of (5). Restoring the extra pair multiplicity yields
$$
 \log E_A\le L+l(G)-m+2\sum_{i\in A}p_i
                      +\epsilon L+O_k(\delta L)+o(L),
$$
since $(1-1/k)l(A)=m+O_k(\delta L)$.

By (4) the gap lengths cancel. The log count is at most
$$
     -m+B(L+m)-(d-\theta)U+dD
                  +\epsilon L+O_k(\delta L)+o(L).
$$
By (2)–(3), for sufficiently small fixed $\delta$
the U coefficient after substitution is negative, and
the error from the $\epsilon L$ in (3) is at most
$\epsilon L$. Divide by L, include the polynomially
many classes and let $\delta$ tend to zero. The upper
rate is at most $1-\rho(1-B)+2\epsilon<1-g$ as required.

**Finite checks.** Run the [wrapper](check_sorted.py)
in this directory with Python 3.11+ and a C++17 compiler
supporting 128-bit integers. It checks the constants in
(2) and uses the [integer calculation](./check_sorted.cpp)
described in SORTED. No effective bound for the separation
step is provided.

~~~sh
python3 -B check_sorted.py
~~~
