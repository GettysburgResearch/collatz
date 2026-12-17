# The 2-adic boundary of a four-factor square

**PROPOSED partial obstruction.** Take the polynomial case of
[Curve4](../words/CURVE4.md). Write $f_i=P_i/X$, $M_i=1-f_i$,
$d_i=\deg f_i$, $m_i=\operatorname{ord}_0 f_i$ for $0\le i\le3$.
Write $c_{in}=[T^n] f_i$ and put
$$
 \lambda=\max_{c_{in}\ne0}\frac{-v_2(c_{in})}{n}.
$$
Call a label active when it attains this maximum. Then the denominator
of $\lambda$ in lowest terms **must be even**. In particular the
first 2-adic radius of roots has nonintegral valuation. The proof
below excludes odd denominators. Even denominators are open here.

The argument uses that $\prod M_i$ is a polynomial square, and
the degree and order inequalities recalled below. In particular no
height bounds on the coefficients are required.

## 1. Widths and supports

Write $e_i=d_i-m_i$. We have strictly increasing degrees and
$m_i\ge d_i/\gamma$, where $\gamma=\log_2 3$. By the endpoint
test of [Coefficients §2](../words/COEFFICIENTS.md), for $i<j$
at least one of the following holds.
$$
 m_j\ \ge\ \frac{d_j+.585 d_i}{1.585},\qquad
 m_j\ \ge\ .415d_j+.585(d_i+m_i).                               \tag{1}
$$
These use $\gamma<1.585$ and, in the second case,
$d_j\ge d_i+m_i$. In particular, as in [AllFour §1](../words/ALLFOUR.md),
$$
                m_j>(d_j+d_i)/2 .                               \tag{2}
$$
Indeed when $d_i\le d_j/4$ use $m_j\ge d_j/\gamma$.
Otherwise $m_i>(d_j-d_i)/(3\gamma)$, and either bound in (1)
gives $e_j<(d_j-d_i)/2$. Thus the blocks $[m_i,d_i]$ are disjoint.

## 2. Reduction of the square

Work over a ramified extension at 2, with $C=2^\lambda$ and
$v_2(2)=1$. Give each polynomial the minimum valuation of its
coefficients. The polynomials $F_i=f_i(CT)$ are integral. Write
$\prod(1-F_i)=S^2$ with $S(0)=1$. Its square root is integral
by the Gauss valuation. Also $S\in\mathbb Q_2[CT]$, as is seen
from its formal series at zero.

Modulo the ideal of valuation at least 1, each $F_i$ is a square
with its square root in $\mathbb Q_2[CT]$ and integral in the
Gauss valuation. In fact, inspect each exponent n in increasing
order. By disjointness there is at most one new coefficient from
the four blocks at n. All products of previously inspected terms
are squares in this quotient, and squares add since it has
characteristic two. The coefficient at n of $S^2$ is likewise
the coefficient of the square of a single integral monomial,
or zero. This proves the assertion by induction, and gives
polynomials $G_i$ supported on $[m_i/2,d_i/2]$ with
$(F_i+G_i^2)/2$ integral. The plus sign is permitted by reduction
modulo 2. The polynomial $B=\prod(1+G_i)$ satisfies
$S^2\equiv B^2\bmod 2$. Therefore $v_2(S-B)\ge1/2$.
For odd denominator of $\lambda$ this gives $v_2(S-B)>1/2$,
since coefficients are rational multiples of integer powers
of C. Hence $v_2(S^2-B^2)>1$.

Reduce $(S^2-B^2)/2$ modulo positive valuation. Let $g_i,h_i$
denote the reductions of $G_i,(F_i+G_i^2)/2$, respectively.
Expansion of the product and division by the nonzero reduction
of $B^2$ give
$$
   \sum_i R_i=0,\qquad R_i=\frac{g_i+h_i}{1+g_i^2},\qquad
   \operatorname{supp}(g_i)\subset[m_i/2,d_i/2],\quad
   \operatorname{supp}(h_i)\subset[m_i,d_i].                    \tag{3}
$$
All subsequent calculations use the residue field of characteristic
two. A label is active exactly when $g_i\ne0$. Write $r_i,s_i$
for the least and greatest exponents of an active $g_i$. Thus
$R_i$ has order $r_i$ at zero, and degree at infinity (numerator
degree less denominator degree) at most $d_i-2s_i\le e_i$.

## 3. One or two active labels

Let j be the first active label. The term of degree $r_j$ in
(3) forces an earlier inactive label $i<j$ with
$d_i\ge r_j$. In particular $j\ne0$. By (2),
$e_j<m_j-d_i\le r_j$. Hence $R_j$ is not a polynomial, since
its order at zero exceeds its degree at infinity. This rules out
just one active label.

Suppose now the only active labels are $j<k$. Set
$$
  g=g_j,\quad h=h_j,\quad r=r_j,\quad s=s_j,\qquad
  H=\sum_{i\text{ inactive}}h_i,\qquad a=\deg H\ge r .
$$
The identity $R_k=H+R_j$ gives $\deg_\infty R_k=a$ since
$\deg_\infty R_j<r$. Therefore $d_k\ge2s_k+a$.
There are no terms in H from labels after k since $a\le e_k$.
Thus $a\le d_{k-1}$ and
$$
           m_k>d_{k-1}+e_k\ge d_{k-1}+a,\qquad
           r_k>\max(a,s).                                      \tag{4}
$$
Write $U=H(1+g^2)+g+h$. Its degree is exactly $a+2s$ since
$d_j=m_j+e_j<2r+r\le a+2s$. From
$(1+g^2)R_k=U$ we find
$$
        (1+g^2)g_k-U\equiv0\bmod T^{m_k}.
$$
This polynomial is nonzero, of degree $s_k+2s$ by (4).
Consequently $s_k+2s\ge m_k>(2s_k+a+d_{k-1})/2$, so
$a<4s-d_{k-1}\le2s$. No label between j and k can contribute
to H since its order would exceed $d_j\ge2s$. Now $a<m_j$,
and by (4) the coefficients of (3) up to degree $\max(a,s)$
give $H=g$. In particular $a=s$ and $d_{j-1}\ge s$.

We now have $U=g^3+h$ of degree $3s$ and order $r_k$,
with $m_j\le r_k\le3r$ since $d_j<3r$.
By (2), $m_j>3s/2$ and $m_k>s_k+3s/2$.
Also $m_k>3s$ by (4). Expand
$$
                 g_k\equiv U(1+g^2+g^4+\cdots)
                            \pmod{T^{m_k}} .
$$
The first two groups have degrees through $3s$ and starting at
$2r+r_k\ge2m_j>3s$, respectively. Hence $s_k\ge3s$.
But $s_k<m_k-3s/2\le2r_k-3s/2<2r+r_k$, where the last
inequality uses $r_k\le3r$ and $r\le s$. The first term of the
second group cannot appear, so $m_k\le2r+r_k\le5s$.

This is impossible. We have $d_k\ge2s_k+s\ge7s$, $d_j\ge2s$
and $d_{j-1}\ge s$. By (1) and $m_{j-1}\ge s/\gamma$,
$m_j>1.63s$. Both alternatives of (1) for $j<k$ now imply
$m_k>5s$. Thus at least three labels are active. Since label 0
is inactive, the only remaining active set is $1,2,3$.


## 4. Three active labels

From now on denote the active factors by
$$
      g=g_1,\quad p=g_2,\quad q=g_3,\qquad
   (r,x,y)=(r_1,r_2,r_3),\quad(s,t,v)=(s_1,s_2,s_3).
$$
Thus $s<x$, $t<y$. Set $H=h_0$, $a=\deg H$. As before
$r\le a\le d_0$ and $d_1<3r$. Also $m_1>3s/2$ by (2) if
$d_0\ge s$. In full generality $m_1>s+r/2$ by (2), whence
$r>2s/3$. Put $c_i=\deg_\infty R_i$. We have $c_1<r$, so the
maximum of $a,c_2,c_3$ occurs at least twice by (3).

Consider $V=H+R_1=R_2+R_3$. Its order is x, and the truncation
through t is precisely p, since $m_2>t$ and $y>t$. If $x>a$,
then $H=g$ because $a<m_1$ and $s<x$. Consequently one of
the following holds.
$$
 \begin{array}{ll}
 {\rm A}: & x\le a,\\
 {\rm B}: & H=g,\quad h_1\ne0,\quad x=\operatorname{ord}_0 h_1,\\
 {\rm C}: & H=g,\quad h_1=0,\quad x=3r.
 \end{array}                                                    \tag{5}
$$
Indeed $R_1+g=(g^3+h_1)/(1+g^2)$ and $d_1<3r$. In each case
$t<m_2-s\le2x-s$, by (2). Thus $t<5r$ and, when $h_1\ne0$,
$t<2r+\operatorname{ord}_0 h_1$, since $x\le3r$ and
$x\le\operatorname{ord}_0 h_1$. Expanding V shows
$$
       p=(H+g+h_1+g^3)_{\le t},\qquad t\le3s,\qquad
                 t\le d_1\ \text{or}\ t\ge3r .                 \tag{6}
$$

## 5. Excluding C

Now $d_0\ge s$, hence $m_1>1.63s$ by (1) and $r>.815s$.
By (6) the polynomial p is the initial part of $g^3$.
If $t<3s$, the order y of $V+R_2$ is at most $3s$.
Indeed $g^3+p$ has degree $3s$, while $m_2>t+s>3s$,
$5r>3s$ and $3x>3s$.

Suppose $t<3s$. Since $m_3>v+t$ by (2) we have
$v<6s-3r<5r$. Also $m_3>d_2\ge6r$. We cannot have $c_3\ge s$,
since it would give $d_3\ge2v+s$. Either bound of (1) with
$i=2,j=3$ would then contradict $m_3\le2y$, $y\le3s$, using
$d_2\ge6r$, $v\ge y$, and $m_2>t+s>3s$.
So $c_2=s$ and $d_2\ge2t+s\ge6r+s$.
Either bound of (1) with $i=1,j=2$ gives $m_2>5r$ since
$d_1\ge2s$, $m_1>1.63s$, $r\le s$. The term of degree $5r$
from $g^5$ in
$$
   0=g^3+p+\frac{g^5}{1+g^2}
                +\frac{p^3+h_2}{1+p^2}+\frac{q+h_3}{1+q^2}
$$
is now unmatched, a contradiction.

Therefore $t=3s$, $p=g^3$ and
$$
 R_3=\frac{E}{1+g^6},\qquad E=g^5+g^7+h_2,\qquad
             \deg E=6s+c_3,\quad \operatorname{ord}_0 E=y .      \tag{7}
$$
In particular $d_2\ge6s$. If $m_2\le5r$, (1) gives $d_2<7r$,
using $d_1\ge2r$ and $m_1>1.63r$. It follows that $y\le7r$,
since $7r>5s$ and the first terms of both $g^5$ and $g^7$
cannot be cancelled by $h_2$.

In fact $q=E$. If $c_3\ge s$, then $d_3\ge2v+c_3$ and
$$
  2y\ge m_3>v+(d_2+c_3)/2\ge v+3s+c_3/2
$$
by (2). Hence $v<y+6r$, using $y\le7r$.
We also have $\deg E<m_3$, since $\deg E\le\max(7s,d_2)$
and $m_3>7s$ by $v\ge y$ in this display.
Moreover $d_2\ge6s+c_3$ if $c_3>s$, by the degree tie above.
Thus $y+6r>6s+c_3$ both when $c_3=s$ and when $c_3>s$.
If $c_3<s$, then $c_2=s$ and $d_2\ge7s$, so $m_2>5r$.
This gives $y=5r$. We have $\deg E<7s<m_3$ and
$v<m_3-d_2/2\le10r-3.5s<y+6r$.
In all cases both $q,E$ have degree below $\min(m_3,y+6r)$,
and the formula for $R_3$ at zero gives equality through this
range. This proves $q=E$.

If $c_3\ge s$ we now have $v=6s+c_3\ge7s$,
$m_3>v+3.5s\ge10.5s$, so $y>5.25s$. Thus $h_2$ cancels
the term at $5r$. This gives $d_2<7r$, and therefore
$c_3=s$, $v=7s$ and $\deg h_3=15s$. In the equality
$$
    q+qg^6+qg^{12}+\cdots=q+h_3+q^3+q^2 h_3+\cdots             \tag{8}
$$
the term of degree $15s$ in $h_3$ is unmatched. On the
left $v+6s=13s$ and $y+12r>(5.25+12\cdot.815)s>15s$.
On the right $3y>15s$ and $m_3>y$.

If $c_3<s$ then $y=5r$, $v<10r-3.5s$, $m_2>5r$, and
indeed $m_2>5s$ by (1) with $d_2\ge7s$. Thus $v\ge5s$
since $q=E$ and $7r>5s$. We have
$10r\ge m_3>v+3.5s\ge8.5s$, so $r>.85s$.
Now the term of degree $3y=15r$ in $q^3$ is unmatched in (8).
Indeed $v+6s<10r+2.5s<15r$, $y+12r=17r$, and if $h_3\ne0$
then $\deg h_3=3v-6s<30r-16.5s<15r$.
This finishes case C.


## 6. Excluding A

Use units $s=1$ in this section. We compare exponent supports in
these units, so a stated exponent may be rational. Put $G=1.585$
and $D=.585$. We also use the clock increment inequality
$$
                G(m_j-m_i)\ge d_j-d_i \quad(i<j)               \tag{9}
$$
from Curve4. Whenever $d_j\le2.7d_i$ the first bound of (1)
holds. Indeed the second is then stronger than the first,
by $Gm_i\ge d_i>D(d_j-d_i)$.

In case A,
$$
       1<x\le a\le d_0\le Gr,\qquad d_1<m_2\le2x,\qquad
       d_2<4x-d_1\le4G-2.
$$
Here $d_0\le Gr$ uses $m_0\le r$. So $d_1<2d_0$ and
$d_2<2.7d_1$. Thus
$$
 Gm_1\ge d_1+Dd_0,\quad Gm_2\ge d_2+Dd_1,\quad
 Gm_3\ge d_3+Dd_1,                                             \tag{10}
$$
the last using (9). In particular $m_1>1.63$, $r>.815$.
We have $c_2\le d_2-2t<2x-2<x$, so $c_3=a$ and
$d_3\ge2v+a$. We need
$$
                       y\ge t+.854a .                         \tag{11}
$$
Indeed use $m_3\le2y$, $d_3\ge2y+a$, $d_2\ge2t$ in (1).
The first alternative gives $y\ge t+a/1.17$. The second gives
$y\ge t+(.415a+.585m_2)/1.17$, stronger since $m_2>a$.
In particular $y>1.854x$ and $m_3>3$ by (10).

We claim $h_1=0$. Otherwise put $b=\operatorname{ord}_0 h_1$.
Its term at b is in the interval $[m_1,d_1]$, above
$\max(a,1)$ and below $3r$. Among all other terms in the series
(3), only p and q can meet it. Indeed $m_2>d_1$, $3x>3r$.
If $t\ge b$, then
$$
          Gt\ge2+Dx,\qquad 2Gx\ge2t+1.17 .
$$
These imply $x>1.51$, $t>1.81$. Hence $m_2>3$ by (10), and
$y>3$ by (11). Now the term at 3 from $g^3$ is unmatched,
because $t<2x-1<3$, $d_1<3r$, $2r+m_1>3$ and $3x>3$.
If $y\le b$, then $1.854x\le d_1<2x$. By (10),
$m_1>1.53x$, $3r>2.29x$, $d_2<2.09x$. Also
$2v\le2Gy-Dd_1-a<4.26x$ by $y\le d_1<2x$.
Thus $3r$ from $g^3$ is unmatched, since $m_3>3$.
Both alternatives are impossible.

By (6), $p=H+g$ and $t=a$. In detail $t<2x-1<3r$ since
$x\le Gr$, and $a<y$ by (11) and $t\ge x>1$.
Terms through a of $H+g$ must coincide with those of p,
since $m_2>a$. Equation (3) reduces to
$$
   0=\frac{g^3}{1+g^2}+\frac{p^3+h_2}{1+p^2}
                           +\frac{q+h_3}{1+q^2}.               \tag{12}
$$
At $3x$ the first term of $p^3$ can only be met by q.
Indeed $3<3x\le3Gr<5r$, $d_2<4x-2<3x$, $m_2>x$ and
$m_3>3x$ since $Gm_3\ge2v+t+1.17>4.708x+1.17$.
So $3x\le v$, $y\le3x$, and (10) gives
$$
  Gm_3\ge7x+1.17>2G(2Gx-1.17)\ge2Gd_2 .
$$
The strict inequality uses $x\le1.585$. Hence $y>d_2$.
In particular no term of $h_2$ can lie below $3r$.

Now $m_3>5$ and $d_2<3x<5r$. At $5r$ in (12), only q
can meet the term from $g^5$. Indeed $3t<5r$ and
$2x+3r>5r$. Therefore $v\ge5r$, which gives
$Gm_3\ge10r+t+1.17>6G$ and $y>3$. It follows that
$h_2=g^3$ by comparing (12) through $d_2$ and through 3,
since $3x>\max(d_2,3)$ and $y>\max(d_2,3)$.

Finally at $2t+3$ the last term of $p^2h_2$ must also be
met by q. In fact
$$
   5<2t+3<7r,\qquad 2t+3\le2d_2<\min(m_3,5x).
$$
Use $1<t\le Gr$, $r>.815$, $d_2\ge\max(2t,3)$
and $2d_2\le4Gx-2.34<5x$ for $x\le G$.
Thus $v\ge2t+3$. This gives
$$
      6Gx\ge2Gy\ge Gm_3\ge 2v+t+1.17\ge5x+7.17 ,
$$
which is impossible since $(6G-5)G<7.17$.


## 7. Excluding B

Continue with $s=1$, $G=1.585$, $D=.585$. Here
$$
 d_0\ge1,\qquad
 1.63<m_1\le x=\operatorname{ord}_0 h_1\le d_1,\qquad r>.815.
$$
We again have (10). To check this, $d_1<2.7$ by either
alternative in (1) since $m_1\le2$ and $m_0\ge1/G$.
Hence $Gm_1\ge d_1+Dd_0$, so $d_1\le3.17r-.585\le2.585r$.
By (2),
$$
 d_2<4x-d_1\le3d_1,\qquad
 D(d_2-d_1)\le1.17d_1<d_1+D\le Gm_1 .
$$
This makes the second bound in (1) for $i=1,j=2$ stronger
than the first. Use (9) to finish as before. In particular
$$
        d_2\le2Gx-Dd_1\le2.585x,\qquad
        Gm_3\ge d_3+Dd_1 .                                     \tag{13}
$$

### 7.1. If $t\ge3r$

Then $d_2\ge6r$ and $2.585x\ge6r$, so $x>2.32r$. Hence
$c_2\le2.585^2 r-6r<1$, $c_3=1$ and $d_3\ge2v+1$.
As in (11), $y\ge t+.854>3$, by (1) with $m_2>1$.
In the equality
$$
  R_3=h_1+g^3+p+\frac{g^2(h_1+g^3)}{1+g^2}
                    +\frac{p^3+h_2}{1+p^2}                     \tag{14}
$$
all terms of the two fractions have order exceeding 3 since
$m_2>t+1$, $2r+x>3$, $5r>3$. Therefore $p=h_1+g^3$ and $t=3$.

Consequently $x>2.32$, $r\ge(x+.585)/3.17>.916$ and
$Gm_2\ge6+Dx>7.357$. The first term on the right of (14)
after cancellation occurs at $2r+x\le4.585<m_2$. So $y=2r+x$.
Write $b=\deg h_1$. We need two more terms of this equality.
The term at $2+b$ from $g^2h_1$ cannot be met by $g^5$
since $2+b\le1.415+3.17r<5r$, and $m_2>4.585\ge2+b$.
It therefore occurs in q, so $v\ge2+b>4.32$. Thus
$$
        m_3>v+3.5>7,\qquad
        v<m_3-3.5\le 2y-3.5\le5.67 .
$$
Consider the term at $4+b$ from $g^4 h_1$.
Here $6.32<4+b\le3.415+3.17r<7r$ and $4+b<3x$.
Only $h_2$ can meet this term in (14), since $v<6.32$,
$m_3>7$, $5<4+b$ and $6r+x>7$.
Thus $2.585x\ge d_2\ge4+b\ge4+x$, giving $3x>7$.
But the term at 7 from $g^7$ now has no match, since
$d_2\le2.585^2<7$.

### 7.2. If $t<3r$

Here p is the initial part of $h_1$ by (6).
In fact $p=h_1$. Otherwise (14) gives $y\le d_1$, since
$d_1<3r$, $m_2>d_1$ and $2r+x>d_1$.
If $c_3\ge1$ then $d_3\ge2v+1$, giving $y\ge t+.854$
as in §7.1. This contradicts $d_1-t\le d_1-m_1\le.585$,
using (10) and $d_1\le2.585$. Thus $c_3<1$, $c_2=1$ and
$d_2\ge2t+1$. This gives $m_2>3$ by (10). Also
$$
 v<m_3-t-.5\le2d_1-m_1-.5<1.5m_1\le3r ,
$$
where the strict bound uses $Gm_1\ge d_1+D$ and $d_1\le2.585$.
Now the term at $3r$ from $g^3$ in (14) is unmatched.
Thus $p=h_1$, and the equation is
$$
     \frac{q+h_3}{1+q^2}
       =\frac{g^3+g^2p}{1+g^2}+\frac{p^3+h_2}{1+p^2}.           \tag{15}
$$
In particular $t\le d_1$. We finish with three cases.

**Case $m_2\le3$.** Then $d_2\le3G-1.17=3.585$,
$t<1.793$, $c_2<1$ and $c_3=1$. At $2+t$ the last term of
$g^2p$ in (15) can only be met by q. Indeed
$3.585<2+t<5r$, $3x>2+t$, $m_3>v+t+.5>2+t$ and
$2x+m_2>2+t$. Thus $y\le2+t\le v$. Consequently
$Gm_3\ge2v+1+1.17>9.43$ by (13). In fact $y>3r$.
Otherwise $m_3\le6r$, $d_3\le6G-1.17=8.34<2.7d_2$,
so $Gm_3\ge d_3+Dd_2\ge5+3.17t>6G$.

It follows that $\operatorname{ord}_0 h_2=3r$ from (15), so
$3r\ge m_2\ge(2x+1.17)/G>2.79$. We have
$v<m_3-t-.5\le2y-t-.5\le3.5+t$. The last term of
$g^4p$ at $4+t$ is now unmatched, since
$$
 v,\ 5,\ 3t,\ d_2 < 4+t <
           \min(7r,2x+3r,m_3,3y).
$$

**Case $m_2>3,\ c_3\ge1$.** By (15), $y=3r$ and $v\ge3$.
Since $m_3\le6r$, again $d_3\le8.34<2.7d_2$, whence
$$
     9.51r\ge Gm_3\ge d_3+Dd_2\ge 7+1.17t .
$$
So $d_2\le(9.51r-7)/D<5r$ and
$v\le(9.51r-1-1.17t)/2<3.31$. Also $m_3>5$ and
$2+t\le1.415+3.17r<5r$. Thus only $p^3$ can meet the first
term of $g^5$ at $5r$ in (15), as $2x+m_2>5$.
This gives $3x\le5r$, and $d_1\le Gx-D<2.057$.

Now the first term of $p^5$ at $5x$ is unmatched.
Indeed $5x>8.15$ and
$$
  6+t\le6+d_1<8.15,\qquad
  2t+d_2\le1.415d_1+3.17x<5x,\qquad
  d_3\le9.51r-1.17t<8.15 .
$$
For the middle comparison use $d_1\le Gx-D$ and $x\le5/3$.
The subsequent groups start later than $5x$ since
$9r>5x$, $8r+x>5x$, $4x+m_2>5x$ and $3y=9r$.

**Case $m_2>3,\ c_3<1$.** Here $c_2=1$, $d_2\ge2t+1$.
As before $y=3r$ and $v\ge3$. Then
$$
  2Gx\ge2t+1+Dd_1,\quad x>1.854,\qquad
  6r\ge m_3>v+t+.5\ge3.5+t,
$$
giving $r>.892$, $v<3.646$. By (2) we have
$d_3<2m_3-d_2\le11-2t$.
The term at $4+t$ from $g^4p$ in (15) can only be met by
$p^3$ or $h_3$. Indeed $\deg h_2=2t+1<4+t$,
$4+t\le3.415+3.17r<7r$ and
$2x+m_2>2\cdot1.854+3>4+t$.
If $t\ge7/3$, then $d_3<11-2t\le4+t$ and
$3x\ge3(2.585t+1)/(2G)>4+t$, impossible.

Thus $t<7/3$. Consider the last term of $g^7$ at 7.
Now $3t<7$, $6r+x>7$, $3y>7$, and
$2x+m_2\ge2x+(2t+1+1.17)/G>7$. So $d_3\ge7$ by the
required match in $h_3$. Hence $t<2$ since $d_3<11-2t$.
Also $d_3<2.7d_2$, so
$$
       Gm_3\ge 7+D(2t+1)>G(4+t) .
$$
Neither $h_3$ nor $p^3$ can now meet the earlier term at $4+t$.
This contradiction finishes B and proves the even-denominator assertion.
