# Concentration at a specified frequency center

**PROPOSED written theorem.** Use [ENERGY](ENERGY.md) §§2–3
and [PACKETS](PACKETS.md) §§2–3 with their dependencies, including
the rational Subspace Theorem. This estimate is available at
**every** real moment $d>1$, regardless of summability of the
moments. It compares a small exceptional part to a shorter full
moment. It does not bound the full moment by itself.

We use the shortcut map, iid Bernoulli-$p$ parity digits,
$0<p<\log_3 2$ and the positive Fourier convention of ENERGY.
For odd $v\bmod 2^n$ write $x=v/2^n$ with its representative
in $(-1/2,1/2]$. In particular x is trit integral.
Define two kinds of exceptional sets for integers $h\ge1$:
$$
 \begin{array}{ll}
 E_h^{\rm real}(u)=\{x:|x-u|\le 2^{-h}\},
             &u\in\mathbb Z[1/3]\setminus\mathbb Z,\\
 E_h^{\rm trit}(u)=\{x:x\equiv u\bmod3^h\},
             &u\in\mathbb Z\setminus\{0\}.
 \end{array}
$$
The center u is fixed. Let $E_h$ be either of these sets and
$l=2\lfloor h/8\rfloor$. For $n>l$, every $A>0$ and every
$d>1$,
$$
 \boxed{\displaystyle
  \sum_{v\ {\rm odd},\ x\in E_h}|F_n(v)|^d
                            \ll_{A,d,p,u} h^{-A} U_{n-l}(d) .}    \tag{1}
$$
All sums are over residue classes. Also (1) holds with
$A_n(v)$ in place of $|F_n(v)|$ and
$\mathcal A_{n-l}(d)$ of [BOOTSTRAP](BOOTSTRAP.md) in place
of $U_{n-l}(d)$. In particular on any record of the primitive
sixth moment each of these sets carries a fraction smaller than
every inverse power of h, with ineffective constants.

The exclusions on u matter. For example the unshifted Gaussian
packets of PACKETS (1) can approach zero in both coordinates
exponentially fast when $p\ne1/2$. They have only polynomially
small mass at a fixed power. At any sufficiently large power
they rule out (1) with u zero in either coordinate by ENERGY (1).

## 1. The prefix mask

Write
$$
 P^{[n]}_{l,j}(v)=
        \mathbb E[1_{Q_l=j} e_2(-3^{-j}x D_w)],
                       \qquad g(x)=\sum_j |P^{[n]}_{l,j}(v)|.
$$
Here $Q_l$ and $D_w$ are the grade and integer numerator of the
chronological word, and $e_2$ reads the dyadic argument. We
claim that uniformly on either exceptional set,
$$
                      g(x)\ll_{A,p,u} h^{-A}                      \tag{2}
$$
for every $A>0$. It suffices to treat large h.

Use $J=l/2$ pairs with successive counts $r_i$ and
$R_i=\sum_{j<i}r_j$. Take centered representatives in the
dyadic pairing
$$
 x_i=4^i3^{-R_i} x\bmod1,\qquad 3^{r_i}x_{i+1}=4x_i+a_i.
$$
The integer labels satisfy $|a_i|\le7$.
Under iid bits, except with probability smaller than every
inverse power of J, $R_i=2pi+o(i)$ uniformly for
$\sqrt J\le i\le J$. For example allow errors
$i J^{-1/10}$ and use the binomial tail bound.

On every such regular path the number of nonzero labels divided
by $\log J$ tends to infinity. We check the exact alternatives
of the jump proof in PACKETS §3, allowing fixed changes in the
constants. By expansion,
$$
                 3^{R_i}x_i=4^i x+Z_i,\qquad Z_i\in\mathbb Z .
$$

* For the real set write $u=m/3^b$ with $b\ge1$ and $3\nmid m$.
  Define $x'_i=x_i-4^i3^{-R_i}(x-u)$. Then
  $I_i=3^b3^{R_i}x'_i=4^im+3^b Z_i$ are nonzero integers
  and $|x'_i|\le1/2+2^{l-h}$. The modified path satisfies the
  same recursion with the same labels. This is the trit case
  of PACKETS (8), with fixed $c=3^b$ in place of one or three.
  Its argument uses only $I_i\ne0$, the stated integer expansion
  and $|I_i|\ll_u3^{R_i}$, which all hold here.

* For the trit set put
  $L_i=4^i3^{-R_i}(x-u)-x_i$. These numbers have denominator
  dividing $3^{R_i}$ by expansion and are trit integral since
  $R_i\le l<h$. They are integers. Also
  $1/2\le|x-u|\le |u|+1$, so uniformly for $i\ge\sqrt J$,
  $$
          \log |L_i|=(\log4-2p\log3+o(1))i.
  $$
  This is the real case of PACKETS (8). The only change to
  the initial factor is the fixed upper bound $|u|+1$,
  harmless in this log estimate.

In both cases the disjoint interval argument proving PACKETS
(7) applies with $\rho=2p\log 3$ strictly between zero and
$\log 4$. This proves the jump assertion, uniformly by passing
to a contradicting sequence if needed.

Now reveal the pair counts. Conditional averaging over mixed
pairs bounds $g(x)$ by the expected product of the masks in
DYADIC §3, since the total grade is fixed by the counts.
An active date $|x_i|\ge 1/18$ is known before reading the
pair. It has fixed positive chance of a mixed pair giving
a mask at most $\cos(\pi/54)$. Thus for some $\delta>0$,
the expectation of the mask product times
$\exp(\delta\,\#\text{active dates})$ is at most one by
successive conditioning. Every jump forces at least one
active incident phase and each active phase covers at most
two jumps, allowing the final phase as one extra. The jump
assertion on the regular paths and the bound on the
exceptional probability give (2).

## 2. No loss from summing over the short interval

For each fixed prefix grade $0\le j\le l$, the map
$$
                    v\mapsto 3^{-j}v\bmod2^{n-l}
$$
is injective on the indicated set when h is sufficiently
large. Indeed equal outputs imply $x-x'\in 2^{-l}\mathbb Z$.
In the real set $|x-x'|\le2^{1-h}<2^{-l}$. In the trit set
$2^l(x-x')$ is an integer of absolute value at most $2^l$
divisible by $3^h>2^l$.

Use the split of ENERGY (8), now summing over grades without
absolute values within the suffix, to get
$$
 |F_n(v)|^d\le
    g(x)^{d-1}\sum_j |P^{[n]}_{l,j}(v)|\,|F_{n-l}(3^{-j}v)|^d.
$$
Bound the individual weight by $\Pr(Q_l=j)$ and sum first
over v by injectivity. Apply (2) to the power $d-1$.
This proves (1), with bounded h included by bounded
multiplicity. The graded version follows by summing over
suffix grades absolutely before applying convexity.

For instance, the result applies to the unbounded coordinate
in a frequency lift of fixed length L,
$$
               x=3^k(y+j)/2^L-b,\qquad
                 |x|,|y|\le1/2 ,
$$
where $j,b$ are integers and $0\le k\le L$. If $j\ne0$
and $b=0$, large trit order $v_3(x)\ge k+h$ forces
$y\in E_h^{\rm trit}(-j)$. If $3^k\nmid b$, a small real
$|x|\le 2^{-h-L}$ forces
$y\in E_h^{\rm real}(2^Lb/3^k-j)$. In particular on records
one cannot concentrate a positive fraction of the incoming
moment on either type of increasingly close coincidence
for fixed L and fixed lift indices. This does not control
arbitrarily many successive lifts.

[check_exceptional.py](check_exceptional.py) checks the
integer alternatives and the injectivity assertion on
finite samples.

