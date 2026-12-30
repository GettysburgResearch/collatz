# All orders for tilted output at the ordinary trit representatives

**Explore · PROPOSED, source-qualified written proof.** This note
concerns the joint limit in the gap count and a real parameter.
We keep every output integer, including periodic points. The signed
error in the expansion below is estimated in **absolute sum norm**
and tends to zero at every positive expansion order. This does
not prove the absence of escape.

We use [PR 246, Transfer §§1–3][transfer], specifically (4), with
its analytic inputs. The cut at the first minimum is that of
[Diagonal §2][diagonal] and [Slices (5)][slices] there. Compare the
second tilt in [Trit (2)][trit], the multiplicative tilt of
[Records §3][tilt] and the bounded-error output theorem for
shortcut time in [Profile §§1–3][profile]. Here we keep a
variable power of the multiplicative correction. We exploit
decay of the multiplier on the restricted part **before**
Taylor expansion. No exponential mixing estimate for biased
gaps or fixed-bias infinite trit density is needed.

## 1. Exact finite rows

Use the positive odd return $\Phi x=(3x+1)/2^{g(x)}$ with
$g(x)=v_2(3x+1)$. Put
$$
 S_d(x)=\sum_{j<d}g(\Phi^j x),\qquad
 A_d(x)=3^d 2^{-S_d(x)},\qquad
 w_d(x)=\frac{x A_d(x)}{\Phi^d x}
       =\prod_{j<d}\frac{3\Phi^j x}{3\Phi^j x+1}.
$$
Logs are natural except where marked. Put
$$
 s=1+\lambda>0,\qquad p=1-2^{-s},\qquad
 R=R(\lambda)=\frac{3(2^s-1)}{3^s}.
$$
Take independent gaps of law $p(1-p)^{g-1}$, totals $S_j$ in
the sampled order, and let $X_n$ be the unique odd representative
in $I_n=[1,2\cdot3^n)$ of
$$
                         Z_n=\sum_{i=1}^n 3^{i-1}2^{-S_i}
                                     \pmod{3^n}.
$$
For odd $y\in I_n$ set
$$
      P_{n,\lambda}(y)=\frac{3^n\Pr_p(X_n=y)}{R^n y^s}
        =\sum_{x:\ \Phi^n x=y} \left(\frac{w_n(x)}x\right)^s.       \tag{1}
$$
Indeed every legal inverse gap starting at a positive odd integer
produces another such integer, and each word ending at $y$ has
scaled weight $R^{-n}3^n\Pr_p(\text{word})=(3^n2^{-S_n})^s$.
The same formula works on all odd $y$ if probability on the left
is for $X_n\equiv y\pmod{3^n}$.

Fix $\sigma=7/4$. Say $(x,d)$ is a record if
$S_i(x)<\sigma i$ for **every** $1\le i\le d$.
The empty record is included. Define the restricted quantity
$$
 L_m(\lambda,x)=
   3^m\mathbb E_{1/2}\left[\mathbf1_{E_m}\,
     \mathbf1_{Z_m\equiv x\ (3^m)} (3^m2^{-S_m})^\lambda\right],
 \qquad E_m=\{S_i\ge\sigma i\ (1\le i\le m)\}.
$$
Here the gaps for $L_m$ are inverse gaps. In an inverse word from
$y$ take the **first** minimum of $S_i-\sigma i$, $0\le i\le n$.
If its date is $d$, the first $d$ gaps in reverse give a record
starting at $x$ and ending at $y$. The remaining gaps satisfy
$E_{n-d}$ and give the next required trits at $x$. These two
requirements suffice. Consequently
$$
 P_{n,\lambda}(y)=
 \sum_{\substack{(x,d)\ \mathrm{record},\ d\le n\\\Phi^d x=y}}
       (w_d(x)/x)^s L_{n-d}(\lambda,x).                            \tag{2}
$$

## 2. A uniform expansion on the restricted part

In the rest of this note $n\to\infty$ and $\lambda\to0$ with
$\lambda\ge-B/n$ for any fixed $B\ge0$. In particular there is
**no upper bound on the product** $n\lambda$. Use
$\lambda_+=\max(0,\lambda)$.

Let $U_i(u,x)$ be $L_i(0,x)$ restricted to total $u$ and put
$J_0=U_0$, $J_i=U_i-g*U_{i-1}$ for $i\ge1$, using convolution in
the total with $g(a)=2^{-a}$ for $a\ge1$. By Transfer (4),
$$
       \sum_u (1+u)^a\sup_x|J_i(u,x)|\ll_{a,b}(1+i)^{-b}
                                  \qquad(a,b\ge0).               \tag{3}
$$
Define
$$
 H_{k,m}(x)=\sum_{i\le m}\sum_u J_i(u,x)
       [z^k](2^{1+z}-1)^i 2^{-zu},\qquad
 H_k(x)=H_{k,\infty}(x),\qquad H=H_0 .
$$
The index $k$ here marks Taylor coefficients in the bias parameter,
unrelated to the backward-difference index used in Transfer.
The coefficients inside are $O_k((1+i+u)^k)$. Thus the $H_{k,m}$
are uniformly bounded and converge with error $O_{k,b}((1+m)^{-b})$
for all $b$, uniformly in $x$. In particular $H$ is the limit of
$L_m(0,\cdot)$, a nonnegative continuous function on the trits.

For every fixed integer $K\ge0$, uniformly for $0\le m\le n$,
$$
  L_m(\lambda,x)= R^{-m}\sum_{k=0}^K \lambda^k H_{k,m}(x)
             +O_{K,B}(|\lambda|^{K+1}e^{-c\lambda_+m})           \tag{4}
$$
for an absolute $c>0$. In fact, summing the scalar convolution
$U_m=\sum_{i\le m}g^{*(m-i)}*J_i$ with the indicated powers gives
$$
    L_m(\lambda,x)=R^{-m}\sum_{i\le m,u}
                         (2^{1+\lambda}-1)^i 2^{-\lambda u}J_i(u,x).
$$
For $\lambda\ge0$ and $0\le t\le\lambda$,
$$
 R(\lambda)^{-m}(2^{1+t}-1)^i 2^{-tu} \ll e^{-c\lambda m}
                 \quad\text{on the support of } J_i.
$$
Indeed $u\ge\sigma i-O(1)$, so $3^i2^{-u}\ll e^{-c_0i}$.
The logarithmic derivative of $R$ at zero is
$\log(4/3)>0$. Use the factors
$(R(t)/R(\lambda))^m$, $R(t)^{-(m-i)}$ and
$(3^i2^{-u})^t$ separately. Differentiating the numerator
$K+1$ times costs $O_K((1+i+u)^{K+1})$. Apply Taylor's theorem
and (3). For $-B/n\le\lambda<0$ all factors are bounded with a
constant depending on $B$ on $u\le8i$. On $u>8i$ one can absorb
$2^{Bu/n}$ and any fixed polynomial by the exponential tail used
in Transfer §2. Indeed both terms in $J_i$ are bounded by $3^i$
times the fair total probability, and
$\mathbb E(3/2)^{S_i}=3^i$, $9(2/3)^8<1$. This proves (4).

## 3. A sum-norm formula with arbitrarily small absolute errors

Call a record short if $d\le\log_2 x$ and long otherwise.
Write $h_{K,m}(\lambda,x)=\sum_{k=0}^K\lambda^k H_{k,m}(x)$
and $h_K=h_{K,\infty}$. On the positive odd integers put
$$
 D_{K,\lambda}(y)=
    \sum_{\substack{(x,d)\ \mathrm{short}\\\Phi^d x=y}}
       R^d A_d(x)^\lambda \frac{w_d(x)}x h_K(\lambda,x).
$$
At each $y$ this sum is finite since
$y\ge x2^{-(\sigma-\log_2 3)d}\ge x^{1-\sigma+\log_2 3}$.
The other term will retain the finite boundary at $m=0$:
$$
 V_{K,n,\lambda}(y)=
  \sum_{\substack{(x,d)\ \mathrm{long},\ d\le n\\\Phi^d x=y}}
      R^{d-n}\left(\frac{w_d(x)}x\right)^s h_{K,n-d}(\lambda,x).
$$
The labels short and long always include the record test.
The expansion is
$$
 \boxed{\quad
  \sum_{y\in I_n,\ y\ \mathrm{odd}}
   |P_{n,\lambda}(y)-R^{-n} y^{-\lambda}D_{K,\lambda}(y)
                       -V_{K,n,\lambda}(y)|
                  \ll_{K,B,b} |\lambda|^K+(1+n)^{-b} .\quad}      \tag{5}
$$
Here $b$ may be any fixed power and $0^0=1$ for $K=0$.

To prove it, first count the starts in a binary octave
$2^j\le x<2^{j+1}$. For a record of length $d$, the first
$l=\min(j,d)$ shortcut bits include at least
$\lfloor l/\sigma\rfloor$ ones. Indeed the indicated odd
departures have occurred by that time. The shortcut is
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. Its parity words are
bijective on residues modulo $2^l$ and $1/\sigma>1/2$.
By a binomial bound the number of possible $x$ is
$O(2^j e^{-c_1 l})$. In particular

* the union $\mathcal A$ of all starts of long records satisfies
  $\sum_{x\in\mathcal A,\ x\ge X}1/x\ll X^{-c_2}$, since for
  $d>\log_2 x$ the **same** test of length $j$ applies;
* at fixed $d$, the short records on the octave have total weight
  $\sum 1/x\ll e^{-c_1d}$.

The sum of $x^{-s}$ over $\mathcal A$ is uniformly bounded.
Over short records with $y\in I_n$ the estimate at fixed $d$
is $\ll e^{-c_1d}\min(n+1,1/\lambda_+)$, with $1/0=\infty$,
by summing octaves $j=O(n+1)$. Thus inserting (4) into (2) costs
$O(|\lambda|^K)$ in total. On long records sum the exponential
in $n-d$ and on short ones use the displayed minimum.

On short records we may next replace $H_{k,n-d}$ by $H_k$ at
cost $O_b((1+n)^{-b})$ using (3) for $d\le n/2$ and the
exponential bound in $d$ thereafter, since $R^{d-n}\ll_B1$ for
$d\le n$. Extending short records to $d>n$ has exponentially
small cost since $R^{d-n}\le e^{O(|\lambda|d)}$ there.
Finally $(w_d/x)^s=(w_d/x)y^{-\lambda}A_d^\lambda$.
This proves (5).

The expansion does not dispose of $V_{K,n,\lambda}$. In particular,
sparsity of its source set in $x$ does not give a small estimate
for the total output of each fixed source. [Landscape](Landscape.md)
identifies precisely what persists on the leading scale. The
finite identities are checked by [check_expansion.py](check_expansion.py).

[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[slices]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/SLICES.md
[trit]: https://github.com/GettysburgResearch/collatz/blob/f15360dbfe5d0ce355c448039cf458f47c2e4a30/research/tate-20261220/flux/TRIT.md
[tilt]: https://github.com/GettysburgResearch/collatz/blob/8f9e1e1801c23eb113a15dc18e29d53f069ad6cc/research/inverse-circuits-20261220/records/TILT.md
[profile]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/Profile.md
