# Occupation and short gaps for every trit class

**Explore · PROPOSED, source-qualified.** We use the notation, strip
assumption (1) and two-logarithm input of [TritMass](TritMass.md).
We fix a trit word $b$, and let $\mathcal P\subset\mathbb Z$ be the
fixed points of its backward lap (3). These label the words in its
class by their first-coordinate differences. In particular, when the
ordinary cycle closes, we can take the reference word identically one
and obtain the entire zero class.

Let $I$ be any interval of $R\ge2$ consecutive integers,
$T=\min(k,\log_2 R)$, and $L\ge1$ integral. Then
$$
 \begin{aligned}
  |\mathcal P\cap I|&\ll_F R/\sqrt T,\\
  |\{y\in\mathcal P\cap I:\ (y,y+L]\cap\mathcal P\ne\varnothing\}|
       &\ll_F RL/T.                                            \tag{1}
 \end{aligned}
$$
All constants are independent of the reference word. In particular,
for a primitive ordinary cycle in $[M,BM]$ the size of **each** class
is $O_B(M/\sqrt{\log M})$, with $O_B(ML/\log M)$ gaps of size at most
$L$. Indeed $F$ can be taken in terms of $B$ and
$Q=3^k/D\asymp_B M/k$. The initial value of any trit profile lies
between $0$ and twice the ordinary initial value. Also
$M\ll_B k^{O(1)}$ by the two-logarithm estimate on $2^n/3^k-1$.
The gap bound is useful even if the class has only a small fraction
of the possible locations. These results still allow the three
constant words in the zero class as required by ordinary closure.

## 1. Reverse the image test

For each date put
$$
   P_i(s)=\lfloor (2^{g_i}s+b_i)/3\rfloor,\qquad
   C_i(y)=\lceil(3y-b_i)/2^{g_i}\rceil.
$$
Then $P_i(s)\ge y$ iff $s\ge C_i(y)$. For
$C=C_{t-1}\circ\cdots\circ C_0$ and $1\le t\le k$,
any fixed point $y$ is an image of $P_0\circ\cdots\circ P_{t-1}$
and so
$$
                              C(y)<C(y+1).
$$
If also $y'\in\mathcal P$ with $y<y'\le y+L$, then by monotonicity
$$
                C(y)< C(y+1)\le C(y')<C(y'+1)\le C(y+L+1).      \tag{2}
$$

For an integer $y$, start $Y_0=y$, $Y_{j+1}=C_j(Y_j)$.
The remainders
$$
     U_j=(3Y_j+2^{g_j}-1-b_j)\bmod 2^{g_j},\qquad 0\le j<t,
$$
are independent uniforms when $y$ ranges uniformly modulo $2^{A_t}$.
Indeed a shift of $y$ by $2^{A_j}v$ leaves the first $j$ remainders
unchanged and shifts $Y_j$ by $3^j v$. Thus each lift from $A_j$ to
$A_{j+1}$ bits permutes the next remainder.

Follow the trajectories from $y,y+a,y+a+d$ with $a,d\ge1$.
Write $D_j,E_j$ for the two successive differences, initially $a,d$.
Then
$$
   D_{j+1}=\left\lfloor\frac{3D_j+U_j}{2^{g_j}}\right\rfloor,
 \qquad
   D_{j+1}+E_{j+1}=\left\lfloor\frac{3(D_j+E_j)+U_j}{2^{g_j}}\right\rfloor.
                                                                    \tag{3}
$$
Here $D_j$ denotes a gap, separate from the denominator $D$.
The single gap $E$ follows the same rule with the translated uniform
remainder $(U_j+3D_j)\bmod 2^{g_j}$. Both are absorbed at zero.

## 2. One gap and two gaps

Under the uniform model put $B_j=3^j/2^{A_j}$. Each gap divided by
$B_j$ is a martingale, with increments bounded by $F$. Given current
gap $h$, the next conditional variance after normalization is
$$
                 r(1-r)/B_{j+1}^2,\qquad r=\{3h/2^{g_j}\}.
$$
This is bounded below by a positive constant depending only on $F$
whenever $2^{g_j}\nmid h$, since $2^{g_j}\le 3F$.
Consequently
$$
                     \Pr(D_t>0)\ll_F a/\sqrt t.                 \tag{4}
$$
Here are details of the transfer of [TritMass §§3–4](TritMass.md).
If $a\ge\sqrt t$ the claim is immediate. Otherwise stop the
normalized martingale upon reaching zero or $[\sqrt t,\infty)$,
or at $t$ if neither has happened. The upper barrier costs at most
$a/\sqrt t$, and the expected sum of conditional variances through
the stop is at most $a(\sqrt t+F)$ by the second moment identity.
On a surviving path that did not reach the upper barrier, all gaps
are positive and $\le F\sqrt t$. They satisfy
$$
              2^{g_j}D_{j+1}=3D_j+f_j,\quad |f_j|<2^{g_j},
$$
with $f_j\ne0$ exactly at steps with positive variance.
This is already the forward form in TritMass §3. Its argument
applies with the alphabet factor $4$ in (7) there replaced by
$\lceil6F\rceil$ and with the return error multiplied by at most
$3F$. With sufficiently small fixed mark threshold the same
contradiction follows. Thus a surviving path avoiding the upper
barrier costs conditional variance $\gg_F t$ for large $t$,
proving (4), uniformly also on any subinterval of dates.

For $r=\{3D_j/2^{g_j}\}$, $s=\{3E_j/2^{g_j}\}$ the conditional
covariance of the two unscaled next gaps is
$\max(0,r+s-1)-rs\le0$, by (3). Hence
$$
                     \mathbb E D_j E_j\le B_j^2 a d.
$$
Write $q_t=\Pr(D_t E_t>0)$, and put $m=\lfloor t/2\rfloor$.
Conditionally on the past through $m$, apply (4) to the shorter
current gap if both survive. Cauchy gives
$$
 q_t\ll_F t^{-1/2}\mathbb E\big[
    {\bf1}_{D_m E_m>0}\sqrt{D_m E_m}\big]
             \ll_F \sqrt{q_m a d/t}.
$$
It follows by induction that $q_t\ll_F ad/t$. Indeed $m\ge t/3$
for $t\ge2$, so the induction constant can be chosen larger than
three times the square of the last implied constant and at least
one.

## 3. Count the starting positions

For sufficiently large $R$ depending only on $F$, take
$t=\min(k,\lfloor\log_3(R/F)\rfloor)$. Then $t\gg_F T$ and
$2^{A_t}\le F3^t\le R$. Each residue modulo $2^{A_t}$ occurs at
most $2R/2^{A_t}$ times in $I$. The first count in (1) now follows
from (4) with $a=1$. For the second take $a=1,d=L$ in (3).
Condition (2) requires both gaps to survive, so the joint bound
gives the result. Bounded $R$ is covered by increasing the
constants. This argument tests necessary image conditions only.
It imposes no assumption of randomness on the fixed trit word.
