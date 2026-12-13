# A product law at every large integer level

**Proposed written theorem.** Let $h_s(D)=H_s(D,D)$ be the
integer weights in [PHYSICAL_PAIR](PHYSICAL_PAIR.md). Let R
be a real stationary fair endpoint, and let Z be a ternary
stationary fair endpoint **independent** of R. Use least
nonnegative representatives for $[Z]_{3^k}$. There exists an
absolute $c>0$ such that for every fixed $\epsilon>0$, uniformly
in integers $S^\epsilon\le k\le S-S^\epsilon$,
$$
 \boxed{\displaystyle
   \sum_{D\in\mathbb Z}\left|
      h_S(D)-\Pr\{3^k\lfloor3^{S-k}R\rfloor+[Z]_{3^k}=D\}
                       \right|\ll_\epsilon S^{-c}.}                \tag{1}
$$
Here $h_S(D)=0$ for $D\le0$. The error is summed over all
integers before any further projection, so the test applied to
D can be arbitrary of modulus at most one, even depending on S.

Our inputs are [LAUNCH_PROFILE](LAUNCH_PROFILE.md), the
pointwise stopped expansion of PHYSICAL_PAIR, counted mergers
as in [TWO_PROFILE §1](TWO_PROFILE.md) and the atom upper bound
in [TWO_LOCAL](TWO_LOCAL.md). We first prove a bound on average
over a range of levels of length slightly larger than $\sqrt S$.
The passage to the individual level uses the stationarity of
the two-arm transition and its smoothing in the level variable.

## 1. A comparison sequence and a sampling rule

Use $f,K_l,\rho_j,G_l$ from LAUNCH_PROFILE. Throughout put
$$
   I=[S/2,3S/2]\cap\mathbb Z,\qquad k_0=\lfloor S^{1/10}\rfloor,
   \qquad F=f*K_{2S},\qquad
   w_s(D)=3^{-s} F(D/3^s)\rho_{k_0}(D),\quad s\in I .
$$
By (3) there,
$$
    F(u)\ll(1+|u|)^{-2},\qquad
    \|F'\|_\infty\ll 2^{S/10},\qquad
    \|F-f\|_1\ll_A S^{-A}.                                        \tag{2}
$$
We use the last notation for bounds holding for every fixed
$A>0$, with implied constants allowed to depend on A.

For a nonnegative periodic weight on the integers of period
$3^j$ and period average at most C, sums against
$3^{-s}\Phi(D/3^s)$ can be estimated on each residue class
by a mesh of size $3^{j-s}$. In particular for $j\le k_0+1$,
$\|\Phi\|_\infty+\operatorname{Lip}(\Phi)\le 2^{S/4}$ and
any interval $E\subset[-S^B,S^B]$ with fixed B, one has
$$
 \left|3^{-s}\sum_{D/3^s\in E}a(D)\Phi(D/3^s)
      -\langle a\rangle\int_E\Phi(u)\,du\right|
        \ll C(1+S^B)2^{S/4}3^{j-s}.                                \tag{3}
$$
Here $a$ is the weight and $\langle a\rangle$ its period average.
This follows by integrating the Lipschitz error on each mesh
cell and bounding the two end cells directly. For any $j\le s$,
sampling $(1+|u|)^{-2}$ on $|u|>R_0\ge1$ costs $O(C/R_0)$, since
the mesh is at most one. Thus the $w_s$ have bounded mass and
their mass on $D\le0$ is $O_A(S^{-A})$ by (2), (3) and the
support of f, taking B sufficiently large depending on A.

## 2. Additional trits with the length retained

For $s\ge1$ take a fair word v in outermost-first order
stopped on its s-th one, with length L. Write
$Z_v=C_v/2^L\in\mathbb Z_3$. The law of $Z_v\bmod 3^s$ is
that of $Z\bmod 3^s$ since the remaining multiplier contains
$3^s$. For $r\ge1$, replacing the next r trits of $Z_v$ by
fresh uniform trits, preserving the joint law of
$(L,Z_v\bmod3^s)$, changes the joint law of
$(L,Z_v\bmod3^{s+r})$ in total variation by
$$
                           O\left(\sqrt{(1+r)/s}\right).             \tag{4}
$$
This is the fair estimate of
[Extra ternary digits (1)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase11/EXTRA_DIGITS_AND_ORDINARY_TAILS.md).
We give the direct coupling to specify the convention.

Let X have odd Haar law on $\mathbb Z_2$. Its chronological
parities start with one followed by independent fair bits.
Take L to be the zero-based position of the $(s+1)$-st one,
and reverse the first L parities to get v. Each such word
has probability $2^{-L}$, including the test of the next one.
Independently choose $h=2j$ with j uniform in $[0,3^r)$
integral. The translated start $X+h$ has the same odd Haar law.
By the [growing additive gap estimate](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)
as used in TWO_PROFILE §1, the two counts and states agree by
$\lfloor s/2\rfloor$ except with probability bounded as in (4).
Restricting the Haar start to odd inputs costs at most a factor
two. On agreement both stopping lengths coincide, and equality
at time L gives
$$
                   Z_{v'}=Z_v-3^s2^{-L}h .
$$
The expression on the right, defined also on failure, has
uniform upper r trits given the original word since $2^{1-L}$
is a ternary unit. This proves (4). It does not condition the
error bound on any fixed value of L.

## 3. An average over the incoming levels

Put $J=\{s\in I:|s-S|\le\sqrt S\log S\}$. We claim that for
some absolute $c_1>0$,
$$
              \sum_{s\in J}\|h_s-w_s\|_{\ell^1(\mathbb Z)}
                                      \ll \sqrt S\,S^{-c_1}.       \tag{5}
$$
Let $\sigma>0$ be as in LAUNCH_PROFILE, choose
$0<\delta<\min(1/200,\sigma/4)$, and set $B=S^\delta$.
Work on $1\le D\le 3^s B$. The omitted tails cost
$O(B^{-1}+B^{-\eta})$ per s by §1 and PHYSICAL_PAIR §2.

For the stopped word of §2, PHYSICAL_PAIR (8) gives
$$
   h_s(D)=
       \sum_{\substack{v:\ Z_v\equiv D\bmod3^s}}
                    2^{-l} B_l(x),
         \qquad l=|v|,\qquad x=(2^l D-C_v)/3^s .                    \tag{6}
$$
Every such x is an odd positive integer and its chronological
parities are v read backwards. It has $Q_l(x)=s$ and $T^l x=D$.
Omit $|l-2s|>\sqrt S\log S$ at cost $O_A(S^{-A})$ in the
sum over D per s. Indeed $B_l\ll1+l$, there are at most
$1+B$ compatible D for each v in the range, and L is a sum
of s independent geometric lengths of mean two. Its deviation
probability is smaller than every inverse power by the binomial
tail bound, and $\mathbb E L^2=O(s^2)$.

Replace $B_l(x)$ in (6) by $G_l(x/2^l,x\bmod 3^{m_l})$,
where $m_l=\lfloor l^{1/20}\rfloor$. For **fixed l**, the
map $(s,v,D)\mapsto x$ is injective, even across all s in J,
by the chronological description. Moreover $0<x\le 2^l B$.
Thus the absolute error summed at this l is at most
$$
   2^{-l}\sum_{0<x\le 2^l B}
             |B_l(x)-G_l(x/2^l,x\bmod 3^{m_l})|
                              \ll B^{1/2} S^{-\sigma}               \tag{7}
$$
by Cauchy–Schwarz and LAUNCH_PROFILE (2). There are only
$O(\sqrt S\log S)$ different l. This use of the average over
s avoids any further square-root loss.

In the real argument replace $x/2^l$ by $u=D/3^s$.
The difference is at most $2^{-s}$ since $C_v/2^l$ is at most
the all-ones sum $(3/2)^s-1$. By LAUNCH_PROFILE (5) the error
is exponentially small in S even after summing over D, using
at most $1+B$ compatible integers per word. For the trit
argument apply (4) with $r=\lceil(3S)^{1/20}\rceil$. Indeed,
given l and $Z_v\bmod 3^s$, the variable
$x=2^l(D-Z_v)/3^s$ modulo $3^{m_l}$ depends by an affine
permutation on the next $m_l$ trits. We can therefore replace
the profile by
$$
               \overline G_l(u)=3^{-m_l}
                           \sum_{z\bmod 3^{m_l}}G_l(u,z)
$$
at cost $O((1+B)(1+r)\sqrt{(1+r)/s})$ per s in summed
absolute error. Here the sum over D is inside the total
variation estimate, using $\|G_l\|_\infty\ll1+r$ and the
same bound on the number of possible D.

We next replace $\overline G_l$ by F. By LAUNCH_PROFILE (5),
(3) and (2) here, the real $L^1$ difference is $O_A(S^{-A})$,
and both functions are bounded with Lipschitz constant
$O(2^{S/4})$. For each l the weight at D in this replacement
is at most
$$
       \Pr\{Z_v\equiv D\bmod 3^s\}=3^{-s}\rho_s(D).
$$
In this upper bound against the absolute difference we may
replace $\rho_s$ by $\rho_{k_0}$ at cost $O_A(S^{-A})$ by
LAUNCH_PROFILE (4) and the bounded suprema, since we use at
most $1+B$ periods. Apply (3) here to finish this replacement,
even after summing in l. Restore the omitted lengths with F
at negligible cost by the same binomial tail estimate. The
result at D is $3^{-s}F(D/3^s)\rho_s(D)$. A second application
of LAUNCH_PROFILE (4) gives $w_s(D)$ with summed error smaller
than every power of $S^{-1}$. Combining with (7), the trit
error and the tail bounds proves (5).

## 4. Propagation from the average

On pairs $(r,d)$ with $r\ge2$ integral and signed integer d,
choose a fair bit p, and take the bit q congruent to $d-p$
modulo two. Move to
$$
           s=r+q-p,\qquad D=(3^q d+q+3^s p)/2 .                   \tag{8}
$$
This is the actual pair transition for a fresh binary Haar
start X and $Y=d-3^r X$. Indeed p and q are their first
parities and $T Y=D-3^s T X$ with $T X$ again fresh Haar.
The mean level increment is zero for either parity of d,
and its absolute value is at most one.

Use the transition K killed on leaving I. At levels s in the
interior of I the incoming mass from a family of weights w is
$$
 (Kw)_s(D)=\frac12\sum_{\substack{p,q\in\{0,1\}\\3^q\mid 2D-q}}
                w_{s+p-q}\left(\frac{2D-q-3^s p}{3^q}\right).
                                                                    \tag{9}
$$
The parity constraint in (8) holds automatically. PHYSICAL_PAIR
(7) at one letter on each arm says exactly $(Kh)_s=h_s$ here.
We claim also
$$
                  \|(Kw)_s-w_s\|_1\ll_A S^{-A}                    \tag{10}
$$
for every interior level. Substituting the model into (9)
gives real arguments $(2u-p-q/3^s)/3^p$, $u=D/3^s$, and
trit arguments $(2D-q)/3^q\bmod 3^{k_0}$. Delete $q/3^s$
in the real arguments at cost $O_A(S^{-A})$ by (2), (3)
on a sufficiently large polynomial interval and the decaying
envelopes outside it. The ternary factors including their
indicators are nonnegative of period dividing $3^{k_0+1}$
and bounded average. The expression after deletion is
$$
  3^{-s}
  \left[F(2u)+\tfrac13 F((2u-1)/3)\right]
  \left[\tfrac12\rho_{k_0}(2D)+
    \tfrac32\mathbf1_{D\equiv2\bmod3}\rho_{k_0}((2D-1)/3)\right].
$$
The first bracket differs from F in $L^1$ by $O_A(S^{-A})$
by (2) and the stationary real density equation for f. For the
second bracket, using $\rho_{k_0-1}$ in its last term would
give $\rho_{k_0}(D)$ exactly by ternary stationarity. The
period average of the absolute error is $O_A(S^{-A})$ by
LAUNCH_PROFILE (4). Apply (3) to the absolute differences
with polynomial cutoffs and use the corresponding decay
bounds on the tails. This proves (10).

Iterate for $n=1000S$ steps. The discrepancies in (10) cost
$O_A(S^{-A})$ in total even after summing over dates and
interior levels since K does not increase the total absolute
mass. At the two boundary levels both the h and w stationarity
errors have bounded mass per date. From there the probability
of reaching S at any prescribed date up to n is $O(e^{-c_2 S})$
by the bounded-increment martingale inequality applied with
the level stopped on exit. Thus by telescoping, the difference
$h_S-w_S$ agrees with $(K^n(h-w))_S$ up to $O_A(S^{-A})$
in $\ell^1$. Initial levels outside J cost $O_A(S^{-A})$
by the same martingale inequality.

From each fixed $(s,d)$ with $s\in J$ the probability of
arrival at level S after n steps is
$O(\log S/\sqrt S)$ uniformly in d. Indeed drop the killing
and use the original starts $X,Y=d-3^s X$. Arrival requires
$s+Q_n(Y)-Q_n(X)=S$. Outside a negligible binomial tail there
are only $O(\sqrt n\log n)$ possible count pairs, each of
probability $O(1/n)$ by TWO_LOCAL (1), since $n\ge200(1+s)$.
The killed paths form a subset of these, even though the
ordinary argument may continue through nonpositive levels.
Therefore (5) proves
$$
              \|h_S-w_S\|_1\ll S^{-c_1}\log S .                   \tag{11}
$$

## 5. Changing the digit cutoff

To pass to arbitrary k in (1), we may assume
$0<\epsilon<1$. Replace F in $w_S$ by
$F_*=f*K_{\lfloor S^{\epsilon/2}\rfloor}$. This costs
$O_{A,\epsilon}(S^{-A})$ by the same smoothing and
sampling argument as in (2), (3). Replace $\rho_{k_0}$ by
$\rho_k$ at the same cost by LAUNCH_PROFILE (4).
Indeed $|\rho_{k_0}-\rho_k|$ has period dividing $3^S$,
so its average times a constant bounds its normalized sum
against the decaying envelope for $F_*$.

For each $D=3^k b+a$ with $0\le a<3^k$, the product law in
(1) assigns it
$$
          3^{-k}\rho_k(a)
                  \int_{b\,3^{k-S}}^{(b+1)3^{k-S}} f(u)\,du .
$$
Replacing f by $F_*$ costs at most their $L^1$ distance
after summation. Sampling the integral at $D/3^S$ times
the mesh size costs $O_{A,\epsilon}(S^{-A})$ in total by
the Lipschitz bound $O(2^{S^{\epsilon/2}/20})$, the mesh
$3^{k-S}\le3^{-S^\epsilon}$ and the envelope on the tails.
This gives the desired model with $F_*$ and $\rho_k$.
Equation (11) proves (1), for instance with $c=c_1/2$.

The averaging step and the probability bound on a level do
not give a small **relative** error at each integer. In particular
they do not resolve an exponentially small term coming from
a prescribed ordinary trajectory in PHYSICAL_PAIR (3).
