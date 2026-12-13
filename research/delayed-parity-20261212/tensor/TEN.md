# Two disjoint windows and a ten-part barrier count

**PROPOSED written theorem.** We extend [SIXTH](SIXTH.md)
to a collision with four groups. This improves the numerical
exponent from $.06770$ to
$$
                         \boxed{g=.07022}.
$$
Inputs are the rational S-adic Subspace Theorem as used
in [SEPARATED](../slopes/SEPARATED.md) and a finite
Fourier computation extending [MOMENTS](MOMENTS.md).

Use the shortcut $T(x)=(3^b x+b)/2,\ b=x\bmod 2$.
Write $q_i$ for the number of odd departures through
i steps, $\gamma=\log_2 3,\ \alpha=1/\gamma$ and
$\Delta(i)=\gamma q_i-i$. All logs are binary.
Put $\epsilon=10^{-7}$ and take an integer L with
$s=\lfloor L/7\rfloor,\ N=L+3s$. On every interval I
of $2^L$ consecutive positive integers,
$$
 \boxed{\displaystyle
   \#\{x\in I:\Delta(i)\ge-\epsilon L\ (0\le i\le N)\}
                       \ll 2^{(1-g)L}.}                           \tag{1}
$$
The bound is ineffective and uniform in the translation.
With the transfer and additional inputs of
[FLOOR](../slopes/FLOOR.md), g also applies to ordinary
minima and simple paths there. Indeed the barrier through
$2L$ in its §1 implies (1). These estimates do not rule
out individual escaping trajectories.

The freedom to use pieces **after** date L is important.
The arithmetic separation bound works there even when
several such pieces enter the same sum. Two short windows
can then be chosen anywhere before the last s dates.
Their rises are controlled by a boundary value and one
drop inside a chosen window. Two changes of Bernoulli
bias pay for those terms.

## 1. Moments and local counts

We retain the notation $P_W(t)$ of [SIXTH §2](SIXTH.md)
for the number of ordered pairs with **integer** intercept
difference t on one contiguous piece W of length l,
grade h and prescribed minimum data. Its rise is
$$
 R_W=\Delta(j+l)-\min_{j\le i\le j+l}\Delta(i)
$$
when it starts at date j. The intercept is
$D_W=\sum_{i<l} b_i2^i3^{h-q_{i+1}(W)}$, with dates
numbered locally. Its range is $[0,l\,2^{l+R_W}]$.
Write
$$
 p_2=.626878,\quad p_3=.627,\quad r_3=1.00209,\qquad
 e=-\log(1-p_3),\quad
 d=\min\left(\log\frac{p_2}{1-p_2},
               \log\frac{p_3}{1-p_3}-\tfrac14\log r_3\right).
$$
We use two bounds,
$$
 \begin{aligned}
   \sum_t P_W(t)^2 &\ll 2^{-l-R_W+4(el-dh)},\\
   \sum_t P_W(t)^6 &\ll 2^{-5l+12(a_j l-d_j h)} .
 \end{aligned}                                                    \tag{2}
$$
The first is SIXTH (5). In the second, the subscript j
now denotes a row of the table below. For that row set
$$
    a_j=-\log(1-p_j)+\tfrac1{12}\log r_{6,j},\qquad
    d_j=d-\gamma c_j .
$$

| j | $p_j$ | $r_{6,j}$ | $c_j$ | $J_j$ |
|---|---|---|---|---|
| 0 | .626878 | 1.00859 | 0 | 6379509 |
| i | .611460 | 1.00168 | $5/84$ | 3118929 |
| z | .601054 | 1.00054 | $25/252$ | 1858065 |

Here is the verification of the second bound. Use the
binary moment argument of SIXTH §1 with bias $p_j$.
We refine its (2) by summing over the exact set of odd
frequencies among the six. The size is 2, 4 or 6.
For any fixed such set, sum the factors at two designated
odd positions by Hölder, costing $T_r$. At the remaining
positions Cauchy–Schwarz now costs only
$P_{r-1}=(1+\beta)^{r-1}$ on even frequencies and
$\beta P_{r-1}$ on odd ones, where $\beta=(2p_j-1)^2$.
These are the two sums of squared transform magnitudes
by projection to the preceding depth and Parseval.
Thus the coefficient for the increment at $r=20$ is
at most
$$
           T_{20}(1+\beta)^{76}(15+15\beta^2+\beta^4).
$$
The finite upper bound as in [MOMENTS §4](MOMENTS.md) is
$$
            T_{20}^{1/4}\le (J_j/2^{40})^{1/4}+27000/2^{29}.
$$
Only the weight in the binary recurrence changes. In
particular the same error estimate of $50n/2^{29}$
per coefficient holds. The resulting coefficient for
the increment is smaller than $(r_{6,j}-1)r_{6,j}^{19}$.
Now proceed as in SIXTH §§1–2, using
$0<d_j\le\log(p_j/(1-p_j))$. This proves (2).

The [integer computation](./check_fourier.cpp) and
[rational wrapper](check_fourier.py) verify these
comparisons and the numerical bounds in §5. The wrapper
also tests the window selection in §2 on 64,049 paths. Run
`python3 -B check_fourier.py` as in MOMENTS.

## 2. Two disjoint windows

Write $M=N-s=L+2s\ge9s$ and
$f(t)=\Delta(t)+\epsilon L\ge0$ on the full interval.
All dates in this argument are integers and s is positive.
For $s\le t\le M$ let
$$
                    r(t)=f(t)-\min_{t-s\le u\le t} f(u).
$$
Take a **rightmost** minimizer t and put $A=[t-s,t)$,
$a=r(t)$. Among the windows of length s in $[0,M)$
disjoint from A, take one W of minimum rise b. In
particular $a\le b$. We claim that A splits at some
$y\in[t-s,t]$, with the subpiece rises summing to a,
such that
$$
           a+b\le \tfrac5{21} f(M)+\tfrac17 D,\qquad
                      D=f(t-s)-f(y).                              \tag{3}
$$
D is a signed drop over the first subpiece of A.

From any $u\ge s$ we can step backwards to a minimum
on $[u-s,u]$, losing $r(u)$ in f. Nine steps from M
are possible since no step goes back more than s dates.
Even if a step stays put, this proves $9a\le f(M)$.
Also
$$
                 f(t-s)\ge \lfloor (t-s)/s\rfloor b
$$
by taking that many steps, all with windows disjoint
from A.

Now start at M and step backwards to minima until the
first arrival y at or before t. This is possible since
for $u>t$ we have $r(u)>a\ge0$ by rightmost choice.
If $M=t$ take $y=t$. Then $t-s\le y\le t$. When an
actual step gives y, it minimizes f through t from y
onwards. Thus the minimum on the whole of A including
its right endpoint occurs on $[t-s,y]$, and the minimum
on $[y,t]$ equals $f(y)$. This proves additivity of the
two rises, also immediate for $y=t$.

At least $\lfloor(M-t)/s\rfloor$ steps have windows to
the right of A, costing b each. If $M-t$ is not a
multiple of s, there is at least one more step, costing
at least a. The two floor counts sum to at least 7,
and to at least 8 in the multiple case. Combining
the two walks,
$$
                     f(M)\ge7b+a-D .
$$
So $a+b\le(f(M)+D)/7+6a/7$. Use $9a\le f(M)$ to
obtain (3).

## 3. The groups and the separation rule

Use the two subpieces of A and the whole W from §2.
Let Z be the final s dates $[M,N)$. Among all remaining
dates take the first s as Y, then the next $3s$ as B,
then the rest as C. Thus $|C|=3s+O(1)$ and
$|Y|+|B|+|C|=L$. In these three groups take maximal
contiguous pieces. There are at most five such pieces
altogether, at most three in any group. Delete empty
pieces. Fix all lengths, positions, grades and local
minimum data as in SIXTH. The choice of groups can
depend on the path, since freezing all data only costs
polynomially many classes. Every word list used within
one class must preserve these data at its own piece.

Write $m=3s$. For any piece P starting at j with
cumulative grade h through its end use
$$
  V_P=[-2^j3^{-h}D_P]_{2^N},\qquad
  U_P=\lfloor V_P/2^L\rfloor\bmod2^m .
$$
As in SIXTH §4 there are boundedly many possible values
of $\sum U_P$ for an actual path in I. Fix one of them.
For any group J let $\rho_J$ count its word tuples
by their sum of $U_P$ modulo $2^m$.

For any collection of pieces of total length $m+O(1)$,
given one residue of a pair difference of their sums,
the number of tuples of integer intercept differences
is at most
$$
                  2^{\sum R_P+k\epsilon L+o(L)}                   \tag{4}
$$
with k the number of pieces. This is [SIXTH (7)](SIXTH.md)
with two changes. First any bounded number of pieces
is allowed, since the estimate in SEPARATED works in
every fixed dimension. Second some pieces may start
after date L. In the last step of that proof one has
a congruence
$$
              v+\sum 2^j3^{-h} b_P=0\bmod 2^{L+m},
              \qquad |v|\ll 2^L ,
$$
where each nonzero $b_P$ is the difference of two integer
differences in a common bin of length at most $2^{|P|}$.
When $v\ne0$ the 2-adic estimate uses v for the maximum
lower bound regardless of j. When $v=0$, the terms with
nonzero $b_P$ have distinct 2-orders in the date ranges
of their pieces. The least order, if present, is already
strictly below $L+m=N$, a contradiction. All arguments
for the 3-adic estimates are unchanged. This proves (4).


## 4. Four projections of a collision

Use the following log prices on pieces of length l and
grade h.

* On B, C and Y use $el-dh$.
* On W and the last subpiece of A use $a_0l-d_0h$.
* On $[t-s,y)$ use $a_i l-d_i h$. On Z use $a_z l-d_z h$.

Write $P(J)$ for the total of these prices on group J.
Let $\mathcal E_J=\sum_v(\rho_J*\check\rho_J)(v)^2$.
For B and C, Cauchy–Schwarz in (4) followed by the
first bound of (2) gives, as in [SIXTH (8)](SIXTH.md),
$$
         \tfrac14\log(\mathcal E_B\mathcal E_C)
            \le -m/2+P(B)+P(C)+\tfrac54\epsilon L+o(L).           \tag{5}
$$
Here and below we can ignore empty classes. The term
$5/4$ uses the bound on the total number of pieces.

Let $J=A\cup W\cup Y\cup Z$. For
$E_J=\sum_v\rho_J(v)^2$ consider the tuples of integer
pair differences in such collisions,
reducing **only** $t_Z$ modulo $2^s$. This removes any
charge for the rise of Z. Indeed Z starts at $L+2s$,
so its contribution is fixed by that residue. Its
sixth power sum satisfies the same bound in (2) by
[SIXTH (5)](SIXTH.md), which works for modular differences
in the higher moment. In (4) when Z occurs, simply use
representatives in $[0,2^s)$ for the difference bins
at this piece. The congruence is unchanged and the count
of bins loses the factor $2^{R_Z}$. Thus (4) holds with
the Z rise set equal to zero, a convention we use in
the rest of this section.

For each fixed subtuple belonging to one group $G\in\{A,W,Y,Z\}$
the remaining subtuple has at most
$$
                 2^{\sum_{P\subset J\setminus G}R_P
                                          +6\epsilon L+o(L)}
$$
choices by (4), summing over the pieces P of the
complement. Indeed the fixed differences give only
boundedly many possibilities for the difference of the
$U_P$ sums on G, by the floor formula. So the difference
on the complement of length $3s$ is also fixed up to
boundedly many choices. There are at most six pieces
in any such complement.

The collision count is at most the sum over occurring
tuples of $\prod_P P_P(t_P)$, using the pair counts
of §1 evaluated at the respective differences. Apply
Hölder on this set with exponent 2 for the product
on Y and 6 for the product on each of A, W and Z.
For each factor its power sum is bounded by the
companion count above times the product of its local
power sums in (2). Consequently
$$
 \log E_J\le -3s+2P(J)+
                  \tfrac56(a+b)+6\epsilon L+o(L).                 \tag{6}
$$
For clarity the length term here is $-s/2$ from Y
and $-5s/6$ from each of the other three groups.
Every rise on Y is charged with coefficient $3/6$
in the companion counts and repaid with coefficient
$1/2$ by the first estimate of (2). The three remaining
groups have rise coefficient $1/2+2/6$. The remaining
rises sum to $a+b$ by the convention above.

## 5. Paying for both rises

The number of word tuples with the specified sum
is at most $\mathcal E_B^{1/4}\mathcal E_C^{1/4} E_J^{1/2}$
by Fourier inversion and Hölder on the frequency group.
By (5)–(6) the log count is at most
$$
 -m+\sum_{\rm pieces}\text{price}
                +\tfrac5{12}(a+b)+\tfrac{17}4\epsilon L+o(L).
$$
The rise term by (3) is at most
$$
                         c_z f(M)+c_i D .                         \tag{7}
$$
For a price on a piece of length l and grade h use
$$
  a_j l-d_j h=(a_j-\alpha d_j)l-
                        \alpha d_j(\gamma h-l).
$$
Summing the second terms, including the analogous
terms on B, C and Y with coefficient d, yields
$$
              -\alpha d\Delta(N)
      +c_z(\Delta(N)-\Delta(M))-c_i D .
$$
The internal correction uses
$\gamma h-l=-D$ on $[t-s,y)$. Adding (7) leaves
$-\alpha d_z\Delta(N)+c_z\epsilon L$ at most.
The final barrier makes this at most $\alpha d\epsilon L$.

Set $b_j=a_j-\alpha d_j$. The numerical comparisons give
$b_i>b_0$, so charging all of A at length price $b_i$
is an upper bound. The resulting upper rate per L
is at most
$$
           -\tfrac37+ e-\alpha d+
                  \tfrac17(b_0+b_i+b_z)+5\epsilon
                        < .92978.                                 \tag{8}
$$
This proves (1) by the strict slack and the polynomial
number of choices. Equation (8) is a numerical inequality
on the stated constants. The analytic separation steps
give no effective threshold in L.
