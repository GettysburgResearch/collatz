# A lower bound for every fixed fraction of the Fourier energy

**PROPOSED written theorem.** Use the terminal parity law
$p_{n,b}$ of [ENTROPY](../trace/ENTROPY.md) and [LISTS](LISTS.md).
In addition to their inputs we use the **joint count** estimate
[FUSION (1)](../probe/FUSION.md) and the classical S-adic
Subspace Theorem. All constants in the lower bounds can be
ineffective.

## 1. Statements and method

Let $Q_n(x)$ be the number of odd departures through n
shortcut steps, $|b_q|=1$ arbitrary complex phases. Write
$$
 p_{n,b}(h)=\left|\mathbb E_{x\bmod2^{n+1}}
            b_{Q_n(x)}(-1)^{T^n x}e(-hx/2^{n+1})\right|^2,
                   \qquad e(t)=\exp(2\pi i t).
$$
All these probabilities are supported on odd frequencies.
Denote by $\pi_i h$ the projection onto
$\mathbb Z/2^{i+1}$. Write $\mathsf H$ for entropy in bits.
We claim the following.

**Theorem.** Fix any $0<\delta<1$. For sufficiently large
n, uniformly over b, **every** set A with
$p_{n,b}(A)\ge\delta$ satisfies
$$
                     \boxed{\log_2|A|\gg_\delta\sqrt n.}          \tag{1}
$$
The same conclusion holds for the three probabilities
$\rho_n,\omega_n,\nu_n$ in ENTROPY (2). Thus the optimal
list size carrying any fixed fraction in $(0,1)$ is
$2^{\Theta_\delta(\sqrt n)}$, by the upper bound there.
This applies also to the least number of Fourier modes
needed for an approximation of the sign to **any** fixed
root mean square error strictly below one in $(0,1)$,
by orthogonality.

We will prove that for some $0<\eta<1/4$ depending on
$\delta$, if $i=\lfloor\eta n\rfloor$ and a set B of
residues satisfies $p_{n,b}\{\pi_i h\in B\}\ge\delta$,
then
$$
       \mathsf H_{p_{n,b}}(h\mid\pi_i h\in B)\gg_\delta\sqrt n .    \tag{2}
$$
The conditioning in (2) is on one event. It does not
give the entropy conditioned on knowing the precise
residue within B.

To see why (2) is enough, suppose instead that there
are lists of $2^{o(\sqrt n)}$ frequencies of mass at
least $\delta$. Project such a list A to $B=\pi_i A$.
The expectation of $-\log_2 p_{n,b}(h)$ on this larger
event, without dividing by its probability, is
$\gg_\delta\sqrt n$ by (2). Its contribution from A is
at most $\log_2|A|+O(1)=o(\sqrt n)$ by conditioning on A.
By the second moment of [LISTS (1)](LISTS.md) and
Cauchy–Schwarz the projected event has mass at least
$p_{n,b}(A)+c_\delta$, for some $c_\delta>0$.

Use $b^{+d}_q=b_{q+d}$ and write $\tau$ for tripling the
frequency. By ENTROPY (5),
$$
        (\pi_i)_*p_{n,b}
             =\sum_d P_{n-i}(d)(\tau^d)_*p_{i,b^{+d}},
              \qquad P_m(d)=2^{-m}\binom md .                    \tag{3}
$$
Thus for some d the list $3^{-d}B$ at i, with phases
$b^{+d}$, has gained at least $c_\delta$ in mass and
still has size $2^{o(\sqrt i)}$. Iterate a fixed number
of times larger than $1/c_\delta$, keeping the same
$\delta$ and $\eta$. This is impossible. This proves
(1) assuming (2). Averaging gives (1) for $\rho_n$.
Projecting lists to $\rho_n$ with the polynomial cost
of LISTS §5 gives the claims for the other two measures.

## 2. A sparse set of powers of three

We use the classical rational S-adic Subspace Theorem
at $S=\{\infty,2,3\}$, as in
[SEPARATED §2](../slopes/SEPARATED.md). Here is the
specific consequence needed. Given $0<\lambda<1$
and $C>0$, for all sufficiently large k and every odd
h modulo $2^{k+1}$, the set
$$
        \left\{ D\in[-Ck,Ck]\cap\mathbb Z:
                   \|3^D h/2^{k+1}\|\le2^{-\lambda k}\right\}
                                                                    \tag{4}
$$
is contained in at most $O(1/\lambda)$ intervals of length
$4k$. Negative powers are inverted modulo the denominator,
and $\|\cdot\|$ denotes distance to an integer. Crucially,
the **number** of intervals does not depend on C. The
onset can depend on C.

Indeed if this fails take $r=\lceil2/\lambda\rceil$
exponents $D_a$ separated pairwise by at least $2k$,
using a maximal separated subset. Let $u_a$ be the
centered representative of $3^{D_a}h$ and
$x_a=3^{\max D-D_a}u_a$. Then $1\le|u_a|\le
2^{k+1-\lambda k}$ and all $x_a$ are congruent
modulo $2^{k+1}$. Use the coordinate forms at infinity
and three, and $x_1,x_2-x_1,\ldots,x_r-x_1$ at two.
The product of absolute values is bounded above by
$$
        2^{-(k+1)(r-1)}\prod_a |u_a|
                                 \le 2^{1+(1-r\lambda)k}.
$$
The ordinary maximum norm of x is at most $2^{O_C(k)}$.
Thus the left side is bounded by a fixed negative
power of that norm. If necessary divide out the common
gcd first, which does not increase this product by
the product formula. The Subspace Theorem puts all
these vectors for large k in finitely many proper
rational subspaces. Yet in each fixed nontrivial
linear relation the term with smallest $D_a$ among
its nonzero coefficients dominates all others for
large k, since $3^{2k}/2^{k+1}\to\infty$. This
contradiction proves (4).

## 3. Small overlap of two shifted spectra

Fix a positive integer translation c. For binary Haar
input X use the two prefix grades
$d=Q_m(X),d'=Q_m(X+c)$, and let $\sigma$ be the
fusion date as in FUSION, meaning equality of both
grades and states. Write
$$
       L_m(d,d')=\Pr(\sigma>m,\ Q_m(X)=d,\ Q_m(X+c)=d').
$$
Keep $H(c)$ for the displacement capacity of ENTROPY §1.
For this pure translation $H_+=H_-=H(c)/2$ in FUSION,
so its (1) gives in sum norm
$$
  L_m(d,d')=\frac{2H(c)}{m+1}|d-d'|
              P_{m+1}(d)P_{m+1}(d')+o_{\ell^1}(m^{-1/2}).         \tag{5}
$$
The full survival probability is
$2H(c)/\sqrt{\pi m}+o(m^{-1/2})$.
Write $W_m(d,d')$ for the main term normalized to total
mass one, $w_m$ for either marginal. Thus
$$
       W_m(d,d')=\frac{|d-d'|P_{m+1}(d)P_{m+1}(d')}{Z_m},
                 \qquad Z_m\asymp\sqrt m .
$$
These probabilities do not depend on c. We will use
$$
   w_m(d)\gg P_m(d),\qquad
   \sum_d |w_m(d)-w_m(d-1)|\ll m^{-1/2}.                        \tag{6}
$$
Indeed with $D\sim P_{m+1}$ the factor
$\mathbb E|D-d|$ in $w_m(d)$ is at least a fixed
multiple of $\sqrt m$ uniformly in d by the maximal
binomial atom bound. Also $P_{m+1}(d)\ge P_m(d)/2$.
For the difference bound the factor changes by at
most one per step. Sum its product with the absolute
binomial differences using unimodality: the weight
is $O(\sqrt m+|d-(m+1)/2|)$ and the weighted sum
of differences is $O(1)$ by telescoping on each side.
Divide by $Z_m$.

For each possible grade d let $p_{i,d}$ be a law of
type $p_{i,b}$, with completely arbitrary phases even
depending on d, and put $u_d=(\tau^d)_*p_{i,d}$.
In this section take $i=\lfloor\eta n\rfloor$ with
$\lceil n/2\rceil\le j\le n$, $m=j-i$. We claim
$$
 \boxed{\displaystyle
 \lim_{\eta\downarrow0}\limsup_{n\to\infty}
    \sup_{j,\{p_{i,d}\}}
   \sum_{d,d'}W_m(d,d')
       \sum_{h\bmod2^{i+1}}\sqrt{u_d(h)u_{d'}(h)}=0.}             \tag{7}
$$

Here is the argument. Write $M=\lfloor(m+1)/2\rfloor$.
Except for weight tending to zero as a fixed A increases,
$|d-M|,|d'-M|\le A\sqrt m$. This follows from the
binomial tails and Cauchy–Schwarz applied to the weight
$|d-d'|/Z_m$. On this range
$$
                    W_m(d,d')\ll_A P_{m+1}(d)/\sqrt m .           \tag{8}
$$
Choose a small fixed $a>0$ and set $k=\lfloor a\sqrt m\rfloor$.
For any fixed $\eta>0$ eventually $1\le k<i$. By (3)
a random frequency under $u_{d'}$ projects modulo
$2^{k+1}$ to a variable of the form
$$
                     3^{d'+e}h_k,
           \qquad e\sim P_{i-k},\quad h_k\sim p_{k,\widetilde b}
                                     \ \text{given e}.
$$
Let $D_0=\lfloor(i-k)/2\rfloor$. For any fixed small
$\lambda>0$, on taking $\eta$ sufficiently small after
a and $\lambda$, with arbitrarily high probability we
have $|e-D_0|\log_2 3\le\lambda k/4$. This is the
binomial tail bound since $k/\sqrt i\gg a/\sqrt\eta$.
Also by ENTROPY (4)
$$
             \Pr\{\|h_k/2^{k+1}\|>2^{-2\lambda k}\}
                                     \ll\sqrt\lambda+o(1).
$$
In particular for each $d'$ the event
$$
  E_{d'}=\left\{h:\left\|
      \frac{3^{-d'-D_0+\lceil\lambda k/(4\log_2 3)\rceil}\, h}
           {2^{k+1}}\right\|\le 4\cdot2^{-\lambda k}\right\}
$$
has $u_{d'}$-probability at least $1-O(\sqrt\lambda)-o(1)$
when the binomial failure probability is at most
$\sqrt\lambda$. Indeed the remaining multiplier on $h_k$
is an ordinary integer at least one and at most
$3\cdot 2^{\lambda k/2}$. The ceiling in this definition
ensures that no division by three modulo the denominator
is needed after substituting the projected variable.

For any fixed odd h the number of central $d'$ with
$h\in E_{d'}$ is $O(k/\lambda)$ by (4) with
$\lambda/2$, after absorbing the factor four for large
k. Indeed absorb the fixed tripling shift with $d'=M$
into h and take $C>2A/a$. By Cauchy–Schwarz the inner
sum in (7) is at most
$$
             u_d(E_{d'})^{1/2}
                          +u_{d'}(E_{d'}^c)^{1/2}.
$$
By (8) the weighted average of $u_d(E_{d'})$ over the
central pair of grades is $O_A(a/\lambda)$, integrating
the count just obtained against each $u_d$ separately.
The other term is uniformly small, taking the binomial
failure probability below $\sqrt\lambda$ by decreasing
$\eta$. Choose A large, then $\lambda$ small, then a
small, then $\eta$ small, before sending n to infinity.
This proves (7).
## 4. The translated difference on a prescribed set

Keep $i,j,m$ as in §3, fix the phases b of length at
least n (extending them arbitrarily by unit phases)
and a set B modulo $2^{i+1}$. For $s\ge0$ define
$$
    B_s=3^{-s}B,\qquad
    l_s=p_{i,b^{+s}}(B_s),\qquad
    L_{j,s}=p_{j,b^{+s}}\{\pi_i h\in B_s\}.
$$
Thus
$$
     L_{j,s}=\sum_d P_m(d) l_{s+d},\qquad
     R_{j,s}:=\sum_d w_m(d)l_{s+d}\gg L_{j,s}
$$
by (3),(6). Both $L_{j,s}$ and $R_{j,s}$ change by
$O(m^{-1/2})$ on increasing s by one, by unimodality
of $P_m$ and (6).

For each fixed positive integer c put
$$
   D_{j,s}(c)=\sum_{\pi_i h\in B_s}
            p_{j,b^{+s}}(h)\sin^2(\pi c h/2^{j+1}).
$$
We claim uniformly over b, B, s and the indicated j
that
$$
       D_{j,s}(c)=
          \frac{H(c) R_{j,s}+o(1)}{\sqrt{\pi m}} .               \tag{9}
$$
Here $o(1)$ means arbitrarily small by first choosing
$\eta>0$ sufficiently small, then n sufficiently large.
We only use a **fixed finite** set of c's.

As in LISTS §2 project the squared Fourier transform
of the translated difference divided by two. With a
uniform prefix residue modulo $2^m$ and its translate,
the fused portion vanishes. On survival, keep the two
squares and the cross term. For prefix grades $d,d'$,
the first square after summing over $B_s$ contributes
$l_{s+d}$, the second $l_{s+d'}$, before the factor
$1/4$. The diagonal part is therefore
$$
      \tfrac14\sum_{d,d'} L_m(d,d')(l_{s+d}+l_{s+d'})
          =\frac{H(c)R_{j,s}}{\sqrt{\pi m}}+o(m^{-1/2})
$$
by (5). Here $L_m(d,d')$ is the survival law in §3,
distinct from the event mass $L_{j,s}$. In fact both
projected arm transforms in this calculation have
squared moduli $u_d,u_{d'}$ as in (7), using the laws
$p_{i,b^{+(s+d)}}$ for grade d. The intercepts only
affect their phases. Thus the absolute value of the
cross part is at most
$$
            \tfrac12\sum_{d,d'} L_m(d,d')
                            \sum_h\sqrt{u_d(h)u_{d'}(h)} .
$$
This is $o(1)/\sqrt m$ in the specified sense by
(5),(7). This proves (9). In particular no cancellation
of signs in the grade law is needed on the large
residue set.

## 5. An entropy increment after conditioning

Let $P_{j,s}^*$ denote the conditional law of
$p_{j,b^{+s}}$ on $\pi_i h\in B_s$, with entropy
$H_{j,s}$. Assign zero entropy when the conditioning
event is null. By ENTROPY (5), on projecting down
one bit the law $P_{j+1,s}^*$ becomes a mixture of
$$
                     P_{j,s}^*,\qquad \tau_*P_{j,s+1}^*
$$
with weights proportional to $L_{j,s},L_{j,s+1}$.
Their average before normalization is the event mass
$L_{j+1,s}=(L_{j,s}+L_{j,s+1})/2$. Let $G_{j,s}$
be the entropy gain of this mixture over the weighted
average of the two entropies. Use zero at a null
event. Projection cannot raise entropy, so
$$
   L_{j+1,s}H_{j+1,s}
     \ge\tfrac12(L_{j,s}H_{j,s}
             +L_{j,s+1}H_{j,s+1})+L_{j+1,s}G_{j,s}.             \tag{10}
$$
Always $G_{j,s}\ge0$. For $L_{j+1,s}\ge\delta/2$,
we claim
$$
                    G_{j,s}\gg_\delta n^{-1/2}.                 \tag{11}
$$

Indeed fix c with $H(3c)\ne H(c)$ as in ENTROPY §4,
using the same input of [PR 230, LOGCAPACITY (1)][C].
Use the randomized indicator with success probability
$\sin^2(\pi c h/2^{j+1})$. Under the two laws in the
mixture its success probabilities are respectively
$$
           D_{j,s}(c)/L_{j,s},\qquad
                      D_{j,s+1}(3c)/L_{j,s+1}.
$$
Both denominators are at least $\delta/3$ for large n
by the first difference bound. The two probabilities
after multiplication by $\sqrt{\pi m}$ are
$$
          H(c)\frac{R_{j,s}}{L_{j,s}}+o(1),\qquad
          H(3c)\frac{R_{j,s}}{L_{j,s}}+o(1),
$$
using (9) and the same first difference bounds.
The common ratio is bounded below by a positive
absolute constant and above by $3/\delta$. Choosing
$\eta$ sufficiently small then n sufficiently large,
the scaled probabilities are bounded and differ by
a positive constant. The weights in the mixture
stay bounded away from zero and one. The entropy
gain after this test is $\gg_\delta m^{-1/2}$ by
strict convexity as in ENTROPY §4. Equivalently the
binary entropy has negative second derivative of
magnitude at least a constant times $\sqrt m$ throughout
the interval between these two probabilities, and
their difference is $\gg m^{-1/2}$. The test cannot
increase the mutual information with the branch
choice, proving (11).

Iterate (10) from n down through $\lceil n/2\rceil$.
The weights of the shifts s at date $j+1$ before
multiplying by event masses are $P_{n-j-1}(s)$.
By (3)
$$
       \sum_s P_{n-j-1}(s)L_{j+1,s}=L_{n,0}\ge\delta .
$$
At least $\delta/2$ of the displayed sum comes from
$L_{j+1,s}\ge\delta/2$, where (11) applies. The
accumulated gains give $L_{n,0}H_{n,0}\gg_\delta\sqrt n$.
This is (2), completing the proof.

[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/LOGCAPACITY.md
