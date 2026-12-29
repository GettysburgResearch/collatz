# Long exact progressions in positive sumsets

**Explore · PROPOSED, written proof.** Let $X$ be any $N$
consecutive distinct states of the ordinary positive shortcut
$T(2x)=x,\ T(2x+1)=3x+2$, or of its map on odd states. Suppose
$$
                  X\subset[M,FM],\qquad M\le N^B
$$
with $F,B$ fixed. Take binary logs. A sumset $rX$ uses
exactly $r$ summands, repetitions allowed.

## 1. Statement

Put $g=\gcd\{|x-y|: x,y\in X\}$. For all sufficiently large
$N$ we have $g=O_F(1)$ and, if
$$
              R=\lceil C_{F,B}\log\log N\rceil
$$
with a sufficiently large constant, **$RX$ contains an
arithmetic progression of step $g$ and length
$\gg_{F,B} M\sqrt{\log\log N}$**. This step is the smallest possible,
and on the shortcut clock $g=1$ so the progression consists
of consecutive integers. In particular $RX-RX$ contains
all multiples of $g$ of magnitude at most $M$.

With order doubled if necessary we obtain a progression of
length $\gg_{F,B} MR$ at the same step. In fact, add
$R-j$ copies of $\min X$ and $j$ copies of $\max X$,
for $0\le j\le R$. The progressions overlap since their
translation increment is at most $FM$ and divisible by $g$.
The diameter of $X$ is $\gg M$, e.g. by the existence of
an odd transition with $a_i=1$ as proved below.

This improves a cardinality conclusion to a complete
interval on the correct lattice, in bounded ratio segments
of polynomial height and with the displayed slowly growing
order. It does not give such an interval at fixed order.
For related small-order questions see [Energy](Energy.md)
and [rStation 357](https://rstation.ai/problems/collatz/papers/357).

## 2. Approximate coverage by normalized sums

First take the setup of [Shells](Shells.md). For
$v_i=Dm_i+O_F(1)$ as there, write $V=\{v_i:i<N\}$, and put
$\mu=\int_1^2 t\,dt/(t\ln2)$. Let $r\asymp\log\log N$
be an integer above the threshold of Shells (2) at
$s=s_{\min}$. Put $W=\lceil 2^{s+1}\rceil=O(\log\log N)$.
Then
$$
        \operatorname{dist}(t,rV)\le W
             \qquad\text{whenever } |t/D-r\mu|\le\sqrt r .     \tag{1}
$$
To see this use the test
$$
      K(y)=(1-y^2)\left(\frac{\sin\pi y}{\pi y}\right)^4
$$
with its continuous value at zero. It is nonpositive for
$|y|\ge1$, has bounded continuous Fourier transform supported in
$[-2,2]$ and $\widehat K(0)=2/3-1/(2\pi^2)>0$.
Indeed the squared sinc has transform $(1-|\xi|)_+$,
so the fourth power has the convolution of two tents as
transform. This convolution is twice continuously differentiable,
with second derivative $-2$ at zero. We use
$\widehat K(\xi)=\int K(y)e(-\xi y)\,dy$.

For independent $v_i$ sampled with their empirical probabilities,
the mean of $K((\sum v_i-t)/W)$ over $r$ draws is
$$
          W\int \widehat K(W\alpha)e(-t\alpha)\phi(\alpha)^r\,d\alpha
$$
in the notation of Shells. The part with $|\alpha|\ge
N^\epsilon/D$ is $O(W2^{-s}/D)=o(W/(D\sqrt r))$
by Shells (1). On the remaining part substitute $\xi=D\alpha$
and use Shells (3) to replace $\phi(\xi/D)^r$ by $\psi(\xi)^r$
at integrated cost $O(WrN^{2\epsilon-c_0}/D)$.
For $u=(t/D-r\mu)/\sqrt r$ in $[-1,1]$ this gives
$$
 \frac{W}{D\sqrt r}
   \left(\widehat K(0)\int_{\mathbb R}
                e^{-2\pi^2\sigma^2 z^2} e(-uz)\,dz+o(1)\right),
$$
where $\sigma^2$ is the positive variance for $dt/(t\ln2)$
on $[1,2]$. Indeed set $z=\xi\sqrt r$ and use
$\psi(\xi)e(-\mu\xi)=1-2\pi^2\sigma^2\xi^2+O(|\xi|^3)$
near zero, with a Gaussian majorant there after taking the
power. Away from zero use $|\psi|<1$ and $\psi=O(1/|\xi|)$
at infinity for exponentially small integrated tails.
The error is uniform in $u$ by absolute domination. The
Gaussian transform is strictly positive and bounded below
on this compact interval. Hence the mean is positive,
proving (1).

A fixed-order variant will also be useful. For any fixed
$0<\delta<1/2$, with $r$ sufficiently large depending
on $F,B,\delta$, (1) holds with $W=\lceil 2N^\delta\rceil$.
Use Shells at $s=\delta\log N$ (taking a smaller $\epsilon$
if needed), increasing the order as necessary. The same
central Gaussian integral approximates the limiting main term
as $r\to\infty$ uniformly in $u$. Thus its sign is positive
for all sufficiently large **fixed** $r$ and then large $N$.
In particular for small $\delta$ one may take order
$O_{F,B}(1+\log(1/\delta))$.

## 3. Equal positive multiplicities

Return to $X$ and take its subsequence of consecutive odd
states $x_i$, renaming its size $N'$.
A run of even states has bounded length since the values
remain in $[M,FM]$, so $N'\gg_F N$. In particular
$(N')^{1/2}\le M\le (N')^{B+1}$ for large $N$. Write
$2^{a_i}x_{i+1}=3x_i+1$ for internal transitions.
Here $2^{a_i}\le 3F+1$ and
$$
      \frac{\sum_{i<N'-1}a_i}{N'-1}
                =\log 3+O_F(1/N'+1/M)
$$
by telescoping. Thus some $u$ has $a_u=1$ and some $v$ has
$a_v=a\ge2$. In particular $x_{u+1}-x_u=(x_u+1)/2$.

Set $h_i=\lfloor\log x_i\rfloor$, $H=\max_i h_i$,
$D=2^H$, $c_i=2^{H-h_i}$ and $L=\max_i c_i\le2F$.
Then $v_i=c_i(x_i+1)=Dm_i+c_i$ satisfies §2.
Moreover
$$
      v_i+3L x_u
         =c_i x_i+2 c_i x_{u+1}+3(L-c_i)x_u\in(3L)X .           \tag{2}
$$
Thus a common translate of the entire approximate sumset
uses a fixed number of positive summands per observation.
The identity uses $2x_{u+1}=3x_u+1$.

## 4. Filling the final gap

Put $d=2^a-2>0$. We have
$$
 \begin{aligned}
 P&=2^a x_{v+1}+2(2^a-3)x_{u+1},\\
 Q&=3 x_v+3(2^a-3)x_u,
 \end{aligned}
 \qquad P,Q\in(3d)X,\qquad P-Q=d .                               \tag{3}
$$
In particular $g\mid d=O_F(1)$. On the shortcut clock both even and
odd departures occur. If all states are congruent to some $c$
modulo $g$, the even departure gives $2c=c$ and the odd one gives
$2c=3c+1$ modulo $g$, so $g=1$.

For every integer $t$ in (1) choose $y\in rV$ with
$|y-t|\le W$. These sums are integers. Take $d$ copies of
$y+3Lr x_u$ from (2), then add $W+t-y$ copies of $P$
and $W-t+y$ copies of $Q$. This yields
$$
          dt+3dLr x_u+W(P+Q)\in (3dLr+6dW)X .
$$
Consequently there is an exact progression of step $d$ with
span $\gg dD\sqrt r$, all at this positive order.

To get the optimal step fix $x_0\in X$ and consider the residues
of $x-x_0$ modulo $d$. They generate the subgroup of multiples
of $g$. Each subgroup element can be reached by a sum of at
most $d-1$ such residues, since in a finite group nonnegative
sums already form the subgroup and shortest paths repeat no
partial sum. Pad to $d$ terms by the zero residue. We now have
one positive sum in $dX$ per residue class congruent to $dx_0$
modulo $g$ among the classes modulo $d$. Translate the progression
by each of these sums. The common span loses at most $dFM$,
which is negligible as $\sqrt r\to\infty$. In that common
interval the union contains every integer in one class modulo
$g$. Padding with a single repeated element of $X$ up to $R$
proves §1.

The order cost comes from both ends of the construction.
Fixed-order smoothing at physical gap $N^\delta$ still
leaves an unbounded cost in (3). No deduction here excludes
the existence of an orbit segment satisfying the hypotheses.
