# A forbidden sampling pattern for nearly geometric integer sequences

**Proposed written theorem.** Write $\log$ for natural log.
Let $p\ge1$ and $0\le q\le p$ be integers,
$\beta=3^q/2^p$. Let $Y_0,\ldots,Y_M$ be nonzero integers of
either sign and put
$$
 b_i=Y_i-\beta Y_{i-1},\quad 1\le i\le M,\qquad
 |Y_0|+\sum_{i=1}^M|b_i|\le 2^{p\sqrt M}.                         \tag{1}
$$
For all sufficiently large $M$, **uniformly in $p,q$**, one has
$$
        \#\{i\in[M/1000,M]: b_i\ne0\}>.01\log M.                  \tag{2}
$$
More strongly, the empty intervals in (3) below are impossible.

Sample at dates with a long exact run ahead. After dividing out the
forced power of two, the samples are integers so close to a geometric
progression that their leading Hankel determinants vanish.
A minimal recurrence must have the exact rational ratio as a root.
Dividing out that root gives an integer geometric progression
with an impossibly small first term.

See [TRAJECTORIES](TRAJECTORIES.md) for ordinary integer dynamics
and [POWERS](POWERS.md) for a rational-base application.

## 1. Choosing a spacing

Suppose (2) fails, listing all $J\le.01\log M$ exceptional indices
as $h_1,\ldots,h_J$. Apply the pigeonhole principle in the unit cube
cut into $200^J$ equal boxes to multiples $0,\ldots,200^J$ of
$(h_j/M^{4/5})$ modulo one. There is an integer $1\le l\le200^J$
with $\|l h_j/M^{4/5}\|\le1/200$ for every $j$.
Use $l=1$ for $J=0$. Round $M^{4/5}/l$ to a nearest integer $d$.
Since $.01\log 200<.06$, for large $M$
$$
        M^{.7}\le d\le2M^{.8},\qquad \|h_j/d\|<.01 .
$$
Rounding changes each phase by $O(M/d^2)=o(1)$.

Let $a$ be the first integer at least $M/1000$ congruent to
$\lfloor d/50\rfloor$ modulo $d$. Set $D=\lfloor .95d\rfloor$,
$K=\lfloor M/(3d)\rfloor$. We have
$$
     M/1000\le a\le M/500,\qquad
     b_{a+id+j}=0\quad(0\le i\le2K,\ 1\le j\le D).               \tag{3}
$$
Indeed all indicated indices lie in the interval of (2) and their
phases are strictly between $.01$ and $.99$. We now disprove (3)
for **any** $a,d$ in these ranges.
## 2. The integer samples

Write $\lambda=\log_2\beta\le.585p$. By (3),
$Y_{a+id+D}=\beta^D Y_{a+id}$, hence
$$
         z_i=Y_{a+id}/2^{pD}\in\mathbb Z\setminus\{0\}.
$$
If $\lambda\le0$, (1) gives $|Y_a|\le2^{p\sqrt M}<2^{pD}$,
impossible. For $\lambda>0$ similarly
$$
        2^{pD}\le |Y_a|\le2^{p\sqrt M+\lambda a},\qquad
                   \lambda a\ge .9pd .                          \tag{4}
$$
This lower bound matters when the mean slope approaches one.

Let $\xi=\beta^{-M}Y_M$, $C=2^{-pD}\beta^a\xi$, and $B=\beta^d$.
Telescoping (1) backwards, with the first $D$ errors absent, gives
$$
  z_i=CB^i+\eta_i,\qquad
  |C|\le2^{p\sqrt M+\lambda a},\qquad
  |\eta_i|\le E=2^{p\sqrt M-(p+\lambda)D}.
                                                                    \tag{5}
$$
In particular $|C|\ge1/2$ by the nonzero integer $z_0$.

For $1\le k\le K$ put $H_k=\det(z_{i+j})_{0\le i,j<k}$.
The main term in (5) has rank one, so multilinearity gives
$$
       |H_k|\le k!\left(E^k+k|C| B^{2(k-1)}E^{k-1}\right).
$$
Since $2\lambda-.95(p+\lambda)<-.33p$, the base-two log of the
right side is at most
$$
        \lambda a-.33pd(k-1)+O(k(p\sqrt M+\log M)).
$$
Thus for $2\le k\le K$ this is at most
$\lambda a-.30pd(k-1)$ for large $M$. Here and below
$p\sqrt M+\log M=o(pd)$ uniformly. Let $r$ be the largest index
through $K$ with $H_r\ne0$. It exists since $z_0\ne0$.
Integrality and (4) give
$$
                 rpd\le 6\lambda a,\qquad r<K.                    \tag{6}
$$
## 3. Forcing the rational root

Choose a monic rational polynomial $P_0$ of degree $r$ such that,
with $S$ the forward shift, $L_t=(P_0(S)z)_t$ vanishes for $0\le t<r$.
This is possible and unique by $H_r\ne0$.

In fact $L_t=0$ for $0\le t<K$. Suppose the first failure is $t<K$.
In the matrix of $H_{t+1}$ replace columns $j=t,t-1,\ldots,r$ in
descending order by the linear combination of columns
$j-r,\ldots,j$ with coefficients of $P_0$ in ascending degree.
These operations preserve the determinant. The changed entries in
row $i$ are $L_{i+j-r}$. Thus the top right block is zero and the
bottom right block has zeros above its anti-diagonal and $L_t$ on
that diagonal. This gives
$H_{t+1}=\pm H_r L_t^{t+1-r}\ne0$, contrary to maximality.

Set $P=H_r P_0$. Its coefficients are integral by Cramer's rule.
They are up to sign $r$-rowed minors on rows $0,\ldots,r-1$ and
columns drawn from $0,\ldots,r$. The same rank-one estimate with
$B^{2r}$ in place of $B^{2(r-1)}$ gives
$$
             \|P\|_\infty\le2^{10\lambda a}.                     \tag{7}
$$
Indeed even dropping the powers of $E\le1$, the log bound is
$\lambda a+2r\lambda d+p\sqrt M+O(r\log M)$.
Use $r\lambda d\le .585\cdot6\lambda a$ and (4), (6).

At $t=K-1$, (5) yields
$$
  |P(B)|\le 2(r+1)\|P\|_\infty E B^{-(K-1)}
                <2^{-pdr}.
$$
Here $(K-1)d>M/4\ge125a$ and $pdr\le6\lambda a$.
Since $B=3^{qd}/2^{pd}$, the only possibility is $P(B)=0$.

Gauss's lemma now gives
$P=(2^{pd}X-3^{qd})Q$ with $Q\in\mathbb Z[X]$.
Comparing coefficients from low to high gives
$\|Q\|_\infty\le\|P\|_\infty/(3^{qd}-2^{pd})$.
The integers $w_i=(Q(S)z)_i$, $0\le i\le K$, satisfy
$w_{i+1}=B w_i$ for $i<K$. Hence $2^{pdK}\mid w_0$,
while by (4)–(7)
$$
 |w_0|\le r\|Q\|_\infty (|C| B^{r-1}+E)
         \le 2^{16\lambda a}<2^{pdK}.
$$
Therefore $w_0=0$, and all the $w_i$ vanish.
The first $r$ equations contradict $H_r\ne0$ because $Q$ is
nonzero of degree $r-1$. This proves the theorem.
## Finite controls

Run python -B escape/check_hankel.py from the packet root. This tests
the first failure identity on small sequences, division by an exact
rational root, the sample divisibility and real error estimates on
finite orbits and on nearest integers. These checks exercise identities
in the proof. They do not test the asymptotic theorem numerically.
