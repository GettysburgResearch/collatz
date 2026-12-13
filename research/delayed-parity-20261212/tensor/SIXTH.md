# A sixth moment for differences and a longer barrier test

**PROPOSED written theorem.** The inputs are the rational
S-adic Subspace Theorem as in [SEPARATED](../slopes/SEPARATED.md)
and the same integer computation as in [FOURTH](FOURTH.md).
We use the fourth moment at two places again, and bound
a higher moment of **physical pair differences** on the
binary side.

Let $q_j(x)$ count the odd departures through j steps
of the shortcut Collatz map. Use binary logs and put
$$
   \gamma=\log 3,\quad \alpha=1/\gamma,\quad
   \epsilon=10^{-7},\quad g=.06770.
$$
For an integer L put $s=\lfloor L/5\rfloor$.
On every interval I of $2^L$ consecutive positive integers,
$$
 \boxed{\displaystyle
  \#\{x\in I:\gamma q_j(x)\ge j-\epsilon L
             \text{ for all }0\le j\le L+2s\}
                         \ll 2^{(1-g)L}.}                         \tag{1}
$$
The constant is ineffective and uniform in the translation.
This improves the exponent $.06618$ of FOURTH with a
longer barrier through approximately $1.4L$ steps. The
two-date result of FOURTH still has its own scope.
With the transfer and additional inputs of
[FLOOR](../slopes/FLOOR.md) the exponent g applies there
as well, in particular to ordinary minima. The barrier
in FLOOR §1 through $2L$ includes all the dates in (1).

We work with a sum modulo $2^{2s}$. Among the first L
parities two groups each of length about $2s$ give two
Fourier factors. An extra piece A of length s combines
with the last $2s$ dates to give a third factor. To obtain
a useful second moment of that factor we count its equal
pairs by three simultaneous projections. The choice of
A limits the loss in one of these projections.

## 1. Moments of the physical difference law

Use [MOMENTS](MOMENTS.md) at $p_2=.626878$. On
$\mathbb Z/2^n$ let $\mu_n$ be the law of the starting
residue for independent parity bits with this probability
of one. Put
$$
 Q_n=\mu_n*\check\mu_n,\quad
 B_{n,k}=2^{(k-1)n}\sum_x Q_n(x)^k,\qquad k\ge2\ \text{integral}.
$$
Let $F_n$ be the transform of $\mu_n$, and
$T_r=\sum_{t\ \mathrm{odd}\bmod 2^r}|F_r(t)|^4$ as before.
Then for $1\le r\le n$,
$$
 B_{n,k}-B_{n-1,k}\le
        \binom{k}{2}T_r P_r^{k-2} B_{n-r,k},
 \qquad
 P_r=\sum_t |F_r(t)|^2=[1+(2p_2-1)^2]^r.                          \tag{2}
$$
The expression for $P_r$ follows by Parseval, since the
parity map permutes the residues and the input word
measure is a product.

Indeed
$$
          B_{n,k}=
     \sum_{t_1+\cdots+t_k=0\bmod 2^n}\prod_j |F_n(t_j)|^2 .
$$
The increment on the left of (2) retains exactly those
tuples with at least one odd frequency, hence at least
two. Apply [MOMENTS (1)](MOMENTS.md) to the $2k$ independent
words in the product. Write $t_j=u_j+2^r v_j$ with
$u_j\bmod2^r,\ \sum_j u_j=0\bmod2^r$. Summing over
the $v_j$, whose sum is fixed modulo $2^{n-r}$, forces
the k exposed pair differences to agree modulo $2^{n-r}$.
It contributes a factor $2^{(k-1)(n-r)}$ times a phase
on agreement. The factor times the probability of that
agreement is exactly $B_{n-r,k}$.

Given the exposed data take absolute values in the sum
over the $u_j$. Each position contributes a product
$|F_r(U_j u_j) F_r(V_j u_j)|$ for two odd multipliers.
For a fixed pair of odd positions and all other frequencies
fixed, the two odd frequencies are determined by either one.
Hölder with four exponents 4 bounds their sum of products
by $T_r$, since the allowed change from one odd frequency
to the other is a reflection and an even translation.
Sum each remaining factor over all frequencies by
Cauchy–Schwarz at cost at most $P_r$. Summing over
the choices of two odd positions proves (2).

For $k=6,\ r=20$ the same finite bounds in MOMENTS give
$$
 15 T_{20}P_{20}^4 \le (r_6-1)r_6^{19},
 \qquad r_6=1.0106 .
$$
Consequently by induction,
$$
                         \sum_x Q_n(x)^6\ll 2^{-5n} r_6^n.       \tag{3}
$$
The numerical comparison is included in
[check_fourier.py](check_fourier.py).

## 2. Counting measures on one piece

Use the intercept $D_W$ of [FOURTH §2](FOURTH.md).
For a piece W of length l freeze its grade h, an index u
of minimum of $\gamma q_i(W)-i$ on $0\le i\le l$, and
the grade up to u. Write
$$
   R_W=\gamma(h-q_u(W))-(l-u)\ge0 ,
$$
so $0\le D_W\le l\,2^{l+R_W}$. Put
$$
 \begin{aligned}
   e&=-\log(1-p_3),&
   d&=\min\left(\log\frac{p_2}{1-p_2},
       \log\frac{p_3}{1-p_3}-\tfrac14\log r_3\right),\\
   a&=-\log(1-p_2)+\tfrac1{12}\log r_6 ,
 \end{aligned}                                                    \tag{4}
$$
with $p_3=.627,\ r_3=1.00209$ from MOMENTS.
Here $d>0$ and $-\log(1-p_2)+(\log r_2)/4<e$ for
$r_2=1.000006$.

Let $P_W(t)$ count **ordered pairs of words** in the
allowed list having integer intercept difference t.
Use $P_W^{\rm mod}$ to count the same difference
modulo $2^l$. We have
$$
 \begin{aligned}
              \sum_t P_W(t)^2
                     &\ll 2^{-l-R_W+4(el-dh)},\\
              \sum_t P_W(t)^6 \le \sum_t P_W^{\rm mod}(t)^6
                     &\ll 2^{-5l+12(al-dh)} .
 \end{aligned}                                                    \tag{5}
$$
The first estimate is [FOURTH (3)](FOURTH.md) after dividing
by the fourth power of the common word mass, using biases
$p_2,p_3$ before and after the minimum. The second uses
$p_2$ throughout this single estimate. Modulo $2^l$
the intercept is the starting residue times $-3^h$,
a fixed unit. After multiplying the counts by the square
of the common word mass, the modular pair counts are
therefore bounded by $Q_l$ up to permutation. Apply (3)
and divide by the twelfth power of the word mass.
We are free to use both estimates on the same lists,
since (5) is now about unweighted counts.

## 3. Selecting the pieces

Write $\Delta(i)=\gamma q_i(x)-i$ and $D=.03335$.
The starts with $\Delta(L)>DL$ number at most
$$
                  2^{L h_2(\alpha(1+D))+o(L)}
                             \le2^{.93230 L}
$$
for L large, by the full binary parity period and the
binomial bound. Here $h_2$ denotes binary entropy, and
$h_2(\alpha(1+D))<.93230$ with strict slack.

For all other starts satisfying (1) there is a contiguous
piece A of length s in the first L steps with
$$
                            R_A\le (D+\epsilon)L/5.               \tag{6}
$$
Starting with $t_0=L$, choose $t_{j+1}$ minimizing
$\Delta$ in $[t_j-s,t_j]$ for $0\le j<5$. Each of
these intervals exists since $L\ge5s$. The sum of the
five rises $\Delta(t_j)-\Delta(t_{j+1})$ is at most
$(D+\epsilon)L$. Use one of the five intervals
with no more than the average rise. The definition
of $R_A$ agrees with this difference.

Take the first $2s$ dates outside A before L as group B
and the remaining dates outside A before L as group C.
We number dates starting at zero. Each of B,C consists
of at most two pieces, with group lengths $2s$ and
$2s+O(1)$. Split the last $2s$ dates into consecutive
pieces Y,Z of length s each. Freeze all lengths, grades,
splits at minima and corresponding subgrades for these
pieces. There are only polynomially many possibilities.
Use arbitrary local lists containing all actual words
of these data. They must preserve the grades and rises
of the pieces.

## 4. Separating integer pair differences

Put $N=L+2s$. For a piece W starting at date j let b
be the cumulative grade through its end. Write
$$
   U_W=[-2^j 3^{-b} D_W]_{2^N},\qquad
   A_W=\lfloor U_W/2^L\rfloor\bmod2^{2s}.
$$
The sum of the $U_W$ equals x modulo $2^N$ by the
affine formula on the whole word. For $x\in I$ the
sum of the $A_W$ therefore takes only boundedly many
values modulo $2^{2s}$, since the floors lose a bounded
number of carries. Fix a value. The number of starts
under consideration is at most the number of word tuples
giving this sum.

Here is the separation bound we will use. Consider any
group J of at most two of the pieces starting at dates
$j\le L$. Suppose their total length is $m+O(1)$ with
$m=s$ or $2s$. For one fixed residue of
$$
                \sum_{W\in J}(A_W-A_{\widetilde W})\pmod{2^m}
$$
the number of different tuples of **integer** differences
$t_W=D_W-D_{\widetilde W}$ is at most
$$
                2^{\sum_{W\in J} R_W+|J|\epsilon L+o(L)}.         \tag{7}
$$
In particular Y is permitted here, starting exactly at L.

We give the adaptation of [SEPARATED §2](../slopes/SEPARATED.md).
For any small fixed $\delta>0$ divide the range of
$t_W$ into intervals of length $2^{e_W}$ with
$e_W=\max(0,|W|-(\epsilon+\delta)L)$, using singletons
at zero. Use half-open intervals. Their product count
fits (7) with an additional $|J|\delta L+o(L)$ in
the exponent. For two tuples in the same bins giving the
same residue there is an integer v of magnitude $O(2^L)$
with
$$
 v+\sum_W 2^j3^{-b} B_W=0\pmod{2^{L+m}},\qquad
                       B_W=t_W-t'_W .
$$
Indeed the discarded low pieces of the lifts contribute
only that magnitude. If $B_W\ne0$ then $|B_W|<2^{e_W}$,
so the nonzero summands other than v have distinct
2-orders in their own date intervals. Also for each
changed piece, the sum of $e$ over changed pieces through
its end is at most $\gamma b-\delta L$. This uses the
barrier at the end and the fact that their total physical
length through that end is at most the date of that end.
Their total $e$ is at most $m-\delta L+O(1)$ if any
piece changed.

Now the last two paragraphs of SEPARATED apply directly.
The 3-adic estimate there shows each nonempty subsum of
the changed pieces has 3-adic absolute value at least
$2^{\delta L-o(L)}$, so it cannot cancel v. The 2-adic
estimate gives absolute value at least
$2^{-L-\sum e_W-o(L)}$ for the left side with v,
using $j\le L$ also when v vanishes. This contradicts
the congruence if any piece changed. Taking $\delta$
arbitrarily small proves (7). The bins by physical length
are needed since the difference of two pair differences
need not already have low 2-order.


## 5. Three projections of a collision

For any group J let $\rho_J$ count its word tuples by
the sum of their $A_W$ modulo $2^{2s}$, and
$E_J=\sum_t\rho_J(t)^2$ for this section only. This
is the ordinary collision count of the group sum.

For $J=B,C$ we need the **fourth** moments of
$\rho_B,\rho_C$ on the Fourier side, namely
$\mathcal E_J=\sum_t(\rho_J*\check\rho_J)(t)^2$.
Here $h_W$ means the grade of piece W.
Explicitly for each bin r of the
difference of two group sums, let $P_J(r,\mathbf t)$
be its number of pairs with integer difference tuple
$\mathbf t$. There are at most (7) possible tuples per
bin. Also $\sum_r P_J(r,\mathbf t)\le\prod_W P_W(t_W)$.
Thus
$$
 \begin{aligned}
   \mathcal E_J
     &=\sum_r\left(\sum_{\mathbf t} P_J(r,\mathbf t)\right)^2\\
     &\le 2^{\sum_{W\in J}R_W+|J|\epsilon L+o(L)}
                             \prod_{W\in J}\sum_t P_W(t)^2\\
     &\le 2^{-2s+4\sum_{W\in J}(e|W|-dh_W)+2\epsilon L+o(L)} .
 \end{aligned}                                                     \tag{8}
$$

For the remaining group $J=\{A,Y,Z\}$ only the ordinary
collision count $E_J$ is required. Let $\mathcal T$
be the set of triples of pair differences
$$
             (t_A,t_Y,\ t_Z\bmod2^s)
$$
occurring in its collisions. Write $P_Z^*=P_Z^{\rm mod}$.
Then
$$
                 E_J\le \sum_{\mathcal T} P_A P_Y P_Z^*.           \tag{9}
$$
We have the following bounds for the number of companions
to a fixed value of each one of these three differences.

* With $t_A$ given, the high contribution from A has only
  boundedly many possible differences. This follows by
  taking the difference of floors, with the underlying
  lift difference fixed modulo $2^N$. Since Z starts at
  $L+s$, its contribution is a multiple of $2^s$.
  Thus the Y contribution, an odd unit times $t_Y$,
  is prescribed modulo $2^s$ up to boundedly many
  choices. The range in §2 gives at most $2^{R_Y+o(L)}$
  choices for $t_Y$. Each fixes $t_Z\bmod2^s$ up to
  boundedly many choices, since the contribution there
  is $2^s$ times an odd unit times $t_Z$.
* With $t_Y$ given, the A contribution difference is
  prescribed modulo $2^s$. Apply (7) to A alone, then
  use the same last step for Z. This gives at most
  $2^{R_A+\epsilon L+o(L)}$ companions.
* With $t_Z\bmod2^s$ given, (7) applied to A and Y
  gives at most $2^{R_A+R_Y+2\epsilon L+o(L)}$ companions.

Apply Hölder in (9) with exponents $4,12,2,6$ to
$P_A^{1/2},P_A^{1/2},P_Y,P_Z^*$ respectively. By the
three fibre bounds just proved the result is at most
$$
 2^{R_Y/3+(R_A+\epsilon L)/2+(R_A+R_Y+2\epsilon L)/6+o(L)}
   \left(\sum P_A^2\right)^{1/4}
   \left(\sum P_A^6\right)^{1/12}
   \left(\sum P_Y^2\right)^{1/2}
   \left(\sum (P_Z^*)^6\right)^{1/6}.
$$
Substitute (5). In the exponent the $R_Y$ terms cancel.
The remaining coefficient of $R_A$ is
$1/2+1/6-1/4=5/12$. We get
$$
 \log E_J\le
   -2s+\tfrac5{12}R_A+\epsilon L+
   2\big[(\tfrac12(e+a)+e+a)s-d(h_A+h_Y+h_Z)\big]+o(L) .          \tag{10}
$$

## 6. Finishing the count

Fourier inversion on $\mathbb Z/2^{2s}$ and Hölder
with exponents $4,4,2$ bound the number of word tuples
with the prescribed sum by
$$
                 \mathcal E_B^{1/4}\mathcal E_C^{1/4}
                          E_{\{A,Y,Z\}}^{1/2}.
$$
Indeed these are exactly the fourth, fourth and second
norms of the three transforms with normalized counting
measure on frequencies. Combine (8) and (10) and use
the barrier at date $L+2s$ for the total grade.
Since $s=L/5+O(1)$ and (6) holds, the upper log rate
per L is at most
$$
 -\tfrac25+\tfrac{11}{10}e+\tfrac3{10}a
   -d\alpha(\tfrac75-\epsilon)+\tfrac{D+\epsilon}{24}
          +\tfrac32\epsilon < .93230 .                            \tag{11}
$$
The strict inequalities in §§1–3 and here are checked
by [check_fourier.py](check_fourier.py).
All the frozen parameters have polynomially many choices,
so the strict slack absorbs that count and the sublinear
losses. This proves (1).
