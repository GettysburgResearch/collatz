# Which binary cancellations can prove descent?

**Proposed theorem.** There is an exact graph test for the existence of a descent certificate built from arbitrary linear combinations of the compressed equations in [LEADING](LEADING.md). It works separately at **each cutoff**. In particular, disproportionate growth of secondary branches under iteration of K can be bypassed by ordinary two-endpoint mergers with the same cutoff on the equations. The test gives a necessary condition on the more restricted mixed-power certificates of [START §2](../START.md).

Here the cutoff is on y in equation (2) of LEADING. Thus the cost of using a nonzero original K row at x is its **largest output** $F(x)$. At a zero row in the exit set D the cost is x itself.

## The graph

Use $A=2\bmod6$, $D=14\bmod24$ on the positive integers, and $F,\psi,J$ from LEADING. Call $x$ active if x is even, prime to three and $F(x)$ exists, equivalently $x\not\equiv6\pmod8$ among even x prime to three. Then $J(x)=\psi(F(x))$ on active indices, $J(x)=x$ on D, and J deletes the remaining indices. Define the **smaller representative**
$$
           \rho(y)=\begin{cases}
           \min F^{-1}(F(y))&y\in A\setminus D,\\
           y&y\in D.
           \end{cases}
$$
The preimages here are taken among all active indices. Thus $y/2\le\rho(y)\le y$, $J(\rho(y))=y$, and $\rho(J(x))\le x$ whenever J keeps a term.

For $y\in D$ set $d=(y+2)/4\equiv4\pmod6$. Define
$$
 \gamma(y)=
 \begin{cases}
     J(d) & d\text{ active},\\
     J\left((2/3)^{v_3(t)}t\right),\quad t=(d+2)/4 & d\text{ inactive}.
 \end{cases}                                                          \tag{1}
$$
In the second case t is even and divisible by three, so its normalized index is divisible by four and active. We have $\rho(\gamma(y))\le d$ and $\gamma(y)\le2d<y$.

On A form the undirected graph $\mathcal G_N$ with edges
$$
          (\psi(y),y)\quad(y\le N),\qquad
          (y,\gamma(y))\quad(y\in D,\ y\le N).                           \tag{2}
$$
Orienting as written gives at most one outgoing edge per vertex. At infinite cutoff this is the map $F$ off D and $\gamma$ on D. We prove below that its invariant label space is equivalent to the ordinary Collatz label space by restriction to $u_y=f(y-1)$. For a positive integer x the shortcut map is $T(x)=x/2$ on evens and $(3x+1)/2$ on odds.

Let the compressed binary rows of LEADING be named
$$
       E_y(h)=h_{\psi(y)}+L(y)h,\qquad B_y(h)=h_y\quad(y\in D),
$$
where $L(y)h=h_y+\sum_{z\in C(y)}h_z$. Give either row cost y. Let $\mathcal S_N$ be their span over $\mathbf F_2$ at costs at most N.

**Cutoff test.** Fix $v\in A$ and order A by increasing $\rho$ or by increasing y. There exists a row
$$
                       h_v+\sum_{z<v} c_z h_z\ \in\mathcal S_N             \tag{3}
$$
using the chosen order if and only if $\mathcal G_N$ connects v to a strictly earlier vertex. Along a simple path the oriented arrows can only point forward toward a meeting vertex and then backward, since two outgoing arrows are impossible. Thus the path is a genuine merger in the oriented map. Every vertex entered by an arrow on it is at most N.

The test keeps $h_2$ as a coordinate. For $v\ne2$ one may equally normalize it to zero. The result follows from two triangular transformations, one of variables and one of equations. We provide the transformations explicitly.

## Transforming arbitrary defects

Start with **arbitrary** $h$ on A. Extend to even indices prime to three via J, put zero on odd indices prime to three, and extend to multiples of three by the elimination R from LEADING. Write $H=\sum h_n X^n$. Use the series operator
$$
      \mathcal R(W)=\sum_{j\ge0}\sum_{m\in P_j}X^{-m}W^{2^j}
$$
of [PR 238, TRANSFORM](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/TRANSFORM.md). Set
$$
  g_s=\sum_{\ell=0}^{v_3(s)}h_{2s(2/3)^\ell},
  \quad G=\sum_{s\ge1}g_s X^s,
  \qquad U=H+G^2+G(X^3).
$$
Every even coefficient of U is zero by telescoping. For odd $p=3^a b$, $3\nmid b$, $a\ge1$, its coefficient is
$$
              U_p=h_{2^a b}+K(2^a b)h.
$$
Here and below K acts on the extended h. The other odd coefficients vanish. In particular $U_p$ is exactly one of the following named rows or zero.

| Condition | $U_p$ |
|---|---|
| $p\equiv3\pmod4$, $3\mid p$ | $E_{(p+1)/2}$ |
| $p\equiv1\pmod4$, $9\mid p$ | $U_{p/3}=E_{(p/3+1)/2}$ |
| $p\equiv1\pmod4$, $3\parallel p$, $2p/3\in D$ | $B_{2p/3}$ |
| All other cases | $0$ |

In every case with a name its cost is at most $2p/3$.

Put $\sum_{n\ge1} f(n)X^n=\mathcal R(G^2)$, so $f(2n)=f(n)$ by the even-grade pairing. For every positive even q put $u_q=f(q-1)$. At positive multiples n of three define
$$
 V(n)=[X^{n-1}]\mathcal R(U)
       =U_n+\sum_{j\ge1,\ m\in P_j,\ 2^j d-m+1=n,\ d\ge2} U_d
       =f(n-1)+f(2n/3-1).                                                \tag{4}
$$
The last identity uses $[X^{n-1}]\mathcal R(H)=0$ by elimination and the odd-rule identity (2) of TRANSFORM, which holds for arbitrary G.

**Column transformation.** Denote by M the map from h to $u|_A$. At $y\in A$ the leading input is $g_{y/2}=h_y$. Further terms are $g_{d/2}$ with
$$
               d=(y+m-1)/2^j\ \text{even},\qquad m\in P_j\ \text{odd},\ j\ge1.
$$
After expansion each surviving index is at most $2d$. We always have $j\ge2$, hence $2d\le y/2+1$. Off D, grades 2 and 4 would require $m=3,11$ respectively, each forcing $y\equiv6\pmod8$, and grade 3 has no odd m. Thus off D one has $2d\le2\lceil y/32\rceil<y/2$ for $y\ge8$. At 2 the row is a singleton. It follows that M and its inverse are row-finite unit lower triangular for **both** orders.

## An exact equality on twins

For $x=2^a b$ with $(b,6)=1$, $a\ge1$, put $p=3^a b$. Telescoping (4) gives
$$
          W(x):=\sum_{r=0}^{a-1} V((2/3)^r p)=u_x+f(p-1).                 \tag{5}
$$
If $p\equiv3\pmod4$ then $f(p-1)=u_{(p+1)/2}$. Suppose instead that $p\equiv1\pmod4$. Put $y'=(p/3+1)/2$, even. We have
$$
            f(p-1)+u_{y'}=V(3y'/2),\qquad V(p)=U_p+V(3y'/2).                \tag{6}
$$
Indeed $p-1=4(3y'/2-1)$. In the expansion of $V(p)$ the grade-one input $(p+1)/2$ is prime to three. Every later grade has $4\mid m$ and corresponds exactly to $m/4$ two grades earlier in $V(3y'/2)$.

At $a=1$, (5) and (6) give the identity
$$
          u_x+u_{(x+2)/4}=U_p\qquad(x\equiv6\pmod8).                      \tag{7}
$$
At $a\ge2$ take $1\le r<a$ and $n=(2/3)^r p$. The positive-grade terms of $V(n)$ and $V(n/2)$ agree by the pairing in (4) of LEADING, with $j=r-1$ and $v=3^{a-r-1}b$. The same argument applies to $U_d$ because the one discarded child is prime to three. Hence
$$
                V(n)+V(n/2)=\mathbf1_{r=1}U_{p/3}.
$$
Summing, and using $U_p=U_{p/3}$, yields $W(x)+V(3y'/2)=W(x/2)$. By (5) and (6),
$$
                   u_x=u_{x/2}\quad (a\ge2,\ p\equiv1\pmod4).             \tag{8}
$$
Thus the two F-preimages of y have identical u for every input h, even far from the kernel.

## Row transformation and proof of the test

For $y\in A$ let $2y-1=3^k b$, $3\nmid b$. Equations (5) and (8) give
$$
       u_{\psi(y)}+u_y=W(2^k b)
        =E_y+\text{a combination of rows of strictly smaller cost}.         \tag{9}
$$
In fact the leading term is $U_{2y-1}$. All further terms in (5) involve $U_d$ at $d\le y$ since the grade-zero terms at even arguments vanish. Their costs are at most $2y/3$.

For $y\in D$, (7) gives $u_y+u_d=B_y$ with d from (1). If d is active then $u_d=u_{\gamma(y)}$ by (8). Otherwise $u_d=u_t$ by (7), since d lies outside A. Removing factors of three from t costs the discrepancies (4) at the successive even arguments, after which (8) applies. Thus
$$
      u_y+u_{\gamma(y)}
          =B_y+\sum_{i=0}^{v_3(t)-1} V((2/3)^i t)                          \tag{10}
$$
with empty sum for active d. Every term after $B_y$ has cost strictly below y.

For completeness the cost drops in (9) and (10) are stronger. If z is a correction cost, then
$$
 z-2\le (y-2)\cdot
    \begin{cases}
      1/96 &\text{in (9) off D},\\
      1/24 &\text{in (9) on D},\\
      1/1536 &\text{in (10)}.
    \end{cases}                                                            \tag{11}
$$
To see this use the grade lists in LEADING. Nonzero $U_d$ requires $m\equiv1\pmod3$ and d odd. In $V(2y-1)$ the only possible extra term through grade 6 has $j=5,m=22$, giving $d=(y+10)/16$ and forcing $y\in D$. Later terms have $d\le\lceil y/64\rceil$. At even arguments of (9) the first possible m is 43 in grade 6, which forces $r=1$ and $d=(y+31)/48$, impossible. Later terms have $d\le\lceil y/96\rceil$. At the even arguments of (10) use $j\ge6$ and $d\le\lceil(y+10)/1024\rceil$. In each case use $z\le2d/3$.

Equations (9) and (10) are a unit triangular row transformation in cost order. For each N the incidence rows of $\mathcal G_N$ multiplied on the right by M therefore span exactly $\mathcal S_N$. Multiplication by M or its inverse preserves the form (3) in either order. The binary span of incidence rows consists of the finite vectors with even sum in each component, by telescoping along paths. This proves the cutoff test.

At infinite cutoff the same row argument gives equivalence of the two kernels because every row uses finitely many lower rows. When the binary rows all vanish, $U=0$ and (4) gives exact invariance of f. Conversely TRANSFORM recovers an h for each exact f, and necessarily recovers G as defined above by the even coefficients. Thus the restriction to $u_y=f(y-1)$ is bijective on invariant labels. Since the oriented map fixes 2, all positive inputs reaching one is equivalent to all its vertices reaching 2.

## Consequence for polynomial descent

Take $v\in A$, $v>2$, $q=\rho(v)$. Suppose row q of $P(K)$ is supported below q for a polynomial with $P(1)=1$. This includes the convention of START deleting index 2, since $K(2)=\{2\}$. Write
$$
                      P(X)=1+(1+X)Q(X).
$$
Project by J. Each original equation in the combination given by row q of $Q(K)$ becomes $E_{F(x)}$ for active x, $B_x$ on D, or zero. Every lower output projects to a vertex of smaller representative. Consequently the graph path in the cutoff test **must** exist with N the maximum cost used in that combination. Conversely a graph path supplies an arbitrary linear combination in compressed coordinates. No polynomial restriction on that converse is asserted.

## A sharp cutoff for the mixed-power example

Consider the subfamily $q=5744+H$, $H=27u2^M$, $u\ge1$, $M\ge13$, of the starting progression in START. The least cutoff for (3), in either order, is exactly
$$
                  z=16358+729H/256.
$$
There is no upper bound on u here. Indeed $q$ is its own smaller representative and
$$
 q\longrightarrow y=14540+81H/32\longrightarrow z\in D,\qquad
 z\longrightarrow 2d,\quad d=(z+2)/4<q.
$$
Here $\rho(2d)=d$, and $2d\to(3d+2)/4<q$ if using the y order. All formulas follow from the low bits for $M\ge13$. Even in the original coordinates just adding the three equation rows at $q,y,z$ descends, since every nonleading output is at most $\lceil z/4\rceil<q$ and $K(z)=0$.

For sharpness at $N=z-1$, the component of q consists of exactly
$$
                 y,\quad q,\quad a=7658+4H/3,\quad b=20420+32H/9.
$$
Indeed $a=\psi(q)$ and $b=\psi(a)$ by reduction modulo 9 using $27\mid H$. We have $a<z<b$. The smaller representatives of $y,q,a,b$ are $y,q,a,b/2$ respectively, all at least q. The three available edges are $b\to a\to q\to y$, and b exceeds the cutoff for incoming edges. A reset (1) landing on $y,q,a$ with cost below z is impossible. The target w is its own smaller representative, so a reset from s would need $(s+2)/4\ge w\ge q$ and $s\ge4q-2>z$. This exhausts the edges and proves sharpness.

## Reproduction

Run [filtered.py](filtered.py) with [leading.py](leading.py) alongside. The default checks the column maps, row identities and bounds through $y=100000$ for 20,834 named defect rows. These are finite checks of the proposed written argument.
