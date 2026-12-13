# Unequal binary horizons and the exact odd mass

**Proposed written theorem.** Let $U,V$ be independent
stationary real and ternary endpoints of fair words, with
the notation of [PHYSICAL_PAIR](PHYSICAL_PAIR.md). Write
$G=\mathbb R\times\mathbb Z_3$, $S=G/\Delta\mathbb Z$,
$\pi:G\to S$ and
$$
  H_g=\operatorname{density}(V+3^gU)\text{ on }G,\qquad
  h_g(D)=H_g(D,D),\qquad
  f_g(\pi P)=\sum_{D\in\mathbb Z}H_g(P+D).
$$
Here addition of an ordinary integer to a point is diagonal.
We have the exact identity and rapid convergence
$$
   \boxed{\displaystyle
      \sum_{D\ {\rm odd}}h_g(D)=\frac12,\qquad
      \sum_D h_g(D)=1+O_A((1+g)^{-A})\quad(A>0).}                 \tag{1}
$$
For arbitrary integers $n,g\ge0$ let $F_{n,g}$ be the density
on S of
$$
                      \pi(V+3^g2^{-n}U).
$$
There is a continuous version with
$$
 \begin{split}
       &0\le F_{n,g}(y)\le C(n+1)\qquad (y\in S),\\
       &\|F_{n,g}-1\|_\infty\ll (1+g)^{-1}
                                   \qquad(n\le c g),\\
       &F_{n,g}(0)=1+O_A((1+g)^{-A})
                                   \qquad(n\le c_A g).             \tag{2}
 \end{split}
$$
Here $c,c_A$ are strictly positive constants. The estimates also
describe the relative contribution of **every** specified
outer n-letter prefix of U to the projected density $f_g$.
In fact that contribution is $2^{-n}$ times a function with
the bounds in (2), including the estimate at zero.

The one-arm conditioning in this result is exponentially rare
when n is proportional to g. To estimate its relative probability,
we express the ratio as a sum of ordinary count probabilities
under *different* incoming measures. We use
[TWO_ENDPOINTS](TWO_ENDPOINTS.md) and PHYSICAL_PAIR, with their
stated dependencies.

## 1. Residues of the integer lift

For $M=2^m$ let $S_M=G/M\Delta\mathbb Z$ with projection $\pi_M$.
We claim that for $A>0$ and $m\le c_A' s$,
$$
 \sup_{P\in G}\quad
 \sum_{j\bmod M}\left|
        \sum_{D\equiv j\bmod M} H_s(P+D)
                            -\frac{f_s(\pi P)}{M}\right|
                      \ll_A (1+s)^{-A}.                            \tag{3}
$$
These are absolute mass errors. To see this use the density
$f_{s,M}$ on $S_M$ with Haar mass M as in PHYSICAL_PAIR §1.
The inner sum is $f_{s,M}(\pi_M(P+j))$ by the same periodization
as (6) of that note.

For clarity fix s and m and let the tape length N go to infinity.
Use the pair $X,Y=-3^sX+b$ and central counts
$i=j'=\lfloor N/2\rfloor$. For the endpoint residue
$Y_N+3^sX_N\equiv j\bmod M$ the numerator condition in
PHYSICAL_PAIR (5) has right side
$2^N j-3^{j'}b\bmod M2^N$. Dividing by $p_N(i)^2$, the joint
mass is therefore
$$
             f_{s,M}(\pi_M(P_b+j))+o(1),\qquad
                 P_b=(-3^{j'}b/2^N,-3^{j'}b/2^N),
$$
uniformly in b for these fixed s,m by PHYSICAL_PAIR §1.
Without the endpoint test the corresponding expression is
$f_s(\pi P_b)+o(1)$. Independent uniform endpoints give a
uniform residue. Apply TWO_ENDPOINTS (2), using
$p_N(i)^2\asymp1/N$ and contraction of the sum norm under
this residue projection. The grids of $\pi_M P_b$ become
dense as N grows. Continuity proves (3), with a constant
independent of s and m. For $m=0$ the error is zero.

## 2. The exact odd mass

Put $O_s=\sum_{D\ {\rm odd}}h_s(D)$ and
$E_s=\sum_{D\ {\rm even}} h_s(D)$. At $g\ge1$, sum the
one-bit decomposition of PHYSICAL_PAIR (7) over the integer
target. Denote the bits of U and V by p and q respectively.
A source integer D is at level $s=g+p-q$ and gives the target
$$
                        D'=\frac{3^q D+q+3^g p}{2}.
$$
Precisely $D\equiv p+q\bmod2$ makes this integral. Its
contribution is $h_s(D)/2$ and the map at fixed p,q is
injective. Thus
$$
          E_g+O_g=E_g+\tfrac12(O_{g-1}+O_{g+1}).
$$
This includes the incoming level zero. The bounded sequence
$O_g$ is constant. By (3) for $M=2$ and $f_g(0)\to1$ its
limit is $1/2$. Applying (3) once more with any power proves
(1).

## 3. Formula for a prescribed prefix

Fix the first n outer letters w of U. Its count and integer
numerator are $t,C_w$ with the outermost-first convention.
Write $Y_w=-3^{-t}C_w$ as a binary residue. The projected
conditional law has continuous density $F^w_g$ by the formula
below. Since
$$
             U=(3^t U'+C_w)/2^n
$$
on this event, $F^w_g=F_{n,g}$ when w is all zeros.

For $P=(x,z)\in G$ and each $q=0,\ldots,n$ set
$$
       s=g+t-q,\qquad r=\min(q,g+t),\qquad
       P_q=2^n(P+k_0)/3^r,\qquad
                   k_0\equiv-z\bmod3^r
$$
with any integer $k_0$ in the indicated class. Define the
binary affine map on ordinary integers
$$
       L_{s,w}(D)=
          \begin{cases}
             D-3^sY_w,&s\ge0,\\
             3^s(D-Y_w),&s<0.
          \end{cases}
$$
Then
$$
 \boxed{\displaystyle
     F^w_g(\pi P)=
        \sum_{q=0}^n \sum_{D\in\mathbb Z}
           H_{|s|}(P_q+D)\,
            \mathbf1_{Q_n(L_{s,w}(D))=q}.}                         \tag{4}
$$
Here $Q_n$ on binary integers uses just the residue modulo
$2^n$. In the all-zero case at $P=0$ this is particularly
simple. Using $k_0=0$, each term with $q\le g$ takes the form
$$
         \sum_{D\ge1} h_{g-q}(D)\,\mathbf1_{Q_n(D)=q}.             \tag{5}
$$

To prove (4) expose also the first n outer letters v of V, with
count q. Conditioned on w, the prefix v has probability $2^{-n}$.
The two remaining tails enter with common scaling $3^r/2^n$,
of volume factor $2^{-n}$ in G. Thus there is no scalar weight
after passing to densities. At lift $P+k$ its contribution,
when the ternary divisibility holds, is
$$
                H_{|s|}\left(
                     \frac{2^n(P+k)-C_v-3^g C_w}{3^r}\right).
$$
For fixed v, the lifts giving ternary divisibility correspond
bijectively to the ordinary integer shifts D of $P_q$ with
$$
               D\equiv -3^{-r}(C_v+3^g C_w)\pmod{2^n}.
$$
Indeed $3^r D=2^n(k-k_0)-C_v-3^g C_w$. The congruence
is equivalent to $L_{s,w}(D)\equiv -3^{-q}C_v\bmod 2^n$.
By the parity bijection the sum over all v of count q gives
the indicator in (4). In particular the choice of $k_0$
only reindexes the sum. Each inner sum is continuous by
periodization modulo $2^n$ and a locally constant choice
of $k_0$ in the ternary variable.

## 4. Bounds and their scope

Each inner sum of (4) is bounded by $f_{|s|}(\pi P_q)$,
which is uniformly bounded by TWO_PROFILE. This proves the
first line of (2). When $n\le c g$ with c sufficiently small
we have $s\ge g-n$ and may apply (3) with $M=2^n$.
The affine map $L_{s,w}$ is a permutation at that modulus.
Thus the inner sum in (4) is
$$
             f_s(\pi P_q) p_n(q)+O_B((1+g)^{-B})
$$
for any fixed desired B if c is sufficiently small depending
on B. The uniform bound $f_s=1+O((1+s)^{-1})$ proves the
second line of (2) with $B=2$. At $P=0$ take $k_0=0$ and
use (1) with $B=A+1$. This gives the last line of (2).

For a positive integer x and $g=Q_n(x)$, equation (5) at
$q=g$ gives
$$
                     F_{n,g}(0)\ge h_0(x)>0 .
$$
The lower bound is uniform in n for this fixed x. This is one
reason a bound for a range of heights is different from a
bound at the odd counts of a particular orbit. The range
$n\le c_A g$ in (2) has a small constant $c_A$ and does not
reach $g=Q_n(x)\le n$. In that latter range the linear bound
alone gives no exclusion.
