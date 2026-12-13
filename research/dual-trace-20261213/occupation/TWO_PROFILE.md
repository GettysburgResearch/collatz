# A uniform local limit for two numerators, including the diagonal

**Proposed written theorem.** Let
$S=(\mathbb R\times\mathbb Z_3)/\Delta\mathbb Z$,
write $\pi$ for its quotient map, and use
$\tau(z/2^n)=\pi(z/2^n,z/2^n)$ for integers z. Let
$U,V$ be independent with the stationary projected law
$\nu$ in [SOLENOID](SOLENOID.md). Fix coprime integers $a,d$
with $d>0$, $\gcd(ad,6)=1$ and $a\ne d$. In particular we can
take $a=-1$, $d=1$ for sums. For each integer $g\ge0$ the law
of
$$
                              d V-a3^g U
$$
has a **continuous** density $f_g$ against Haar probability,
and
$$
                   \|f_g-1\|_\infty\ll_{a,d}\frac1{1+g}.            \tag{1}
$$

Use the notation of [TWO_STARTS](TWO_STARTS.md), with
$\alpha=a/d$. Thus $X$ is uniform modulo $2^n$,
$Y=\alpha 3^e X+b$ and $P_n(i,j)$ is the probability of
counts i and j on the two starts. Uniformly in the indicated
parameters, for every $\epsilon>0$,
$$
 \begin{split}
   |e|&\le n^{4/5},\qquad g=e+j-i\ge0,\qquad b\bmod 2^n,\\
   P_n(i,j)&=p_n(i)p_n(j) f_g\big(\tau(-d3^j b/2^n)\big)
                +O_{a,d,\epsilon}(n^{-1-1/6+\epsilon}).             \tag{2}
 \end{split}
$$
For $g<0$ interchange the two arms, with reciprocal slope
and the translation obtained by solving the affine relation.
For two independent length-n parity words with numerators
$C,C'$ and counts $Q,Q'$, respectively, this says
$$
 \boxed{\displaystyle
 2^n\Pr\{Q=i,Q'=j,\ d C'-a3^g C\equiv z\pmod{2^n}\}
     = p_n(i)p_n(j) f_g(\tau(z/2^n))
                 +O_{a,d,\epsilon}(n^{-1-1/6+\epsilon})}            \tag{3}
$$
whenever $g\ge0$ and $|g+i-j|\le n^{4/5}$. Indeed take
$e=g+i-j$ and $b\equiv-(d3^j)^{-1}z$. The two start
residues are $-3^{-i}C,-3^{-j}C'$ at the prescribed counts.
The affine relation for independent starts has probability
$2^{-n}$.

The proof uses [TWO_LOCAL (1)](TWO_LOCAL.md), including its
dependence on the Subspace Theorem, and the counted merger
estimate cited in §1. The point of a shorter final block
is that almost all its relevant starting grade differences
already have the off-diagonal estimate. For each such difference
the incoming offset has an unknown part. Its effect on one
pair of exact suffix counts is bounded by multiplying the
merger failure probability by a local upper bound.

## 1. Perturbing an integer offset

Let $s\in\mathbb Z$, $A_s=a3^{\max(s,0)}$,
$D_s=d3^{\max(-s,0)}$. They are coprime odd integers. At
length h denote by $F_{h,s}(u,v;c)$ the probability of
counts u,v for Haar X and
$$
                     D_s Y=A_s X+c,\qquad c\in\mathbb Z .
$$
This is periodic in c with period $2^h$. For
$|s|\le4\sqrt h\log h$ and h large, we have
$$
 \begin{split}
    F_{h,s}(u,v;c)&\ll_{a,d} h^{-1},\\
    |F_{h,s}(u,v;c')-F_{h,s}(u,v;c)|
       &\ll_{a,d,B} h^{-1-1/4}\sqrt{\log h}
               \qquad\big(\log(2+|c'-c|)\le B\sqrt h\log h\big).
                                                                    \tag{4}
 \end{split}
$$
The first line follows from TWO_LOCAL. For the second write
$c'-c=D_s y-A_s x$ with x,y integers. We may take
$|x|\le D_s$ by coprimality and
$|y|\le |A_s|+|c'-c|$, so their log sizes are
$O_{a,d,B}(\sqrt h\log h)$. Couple the second pair by shifting
the first starts by x and y respectively.

For a Haar start and its translate by an integer w,
[the growing additive gap bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)
gives probability $O((1+\sqrt{\log(2+|w|)})/\sqrt h)$
of failure of a counted merger by $l=\lfloor h/2\rfloor$.
Specifically use its proof with initial level zero and offset w,
and the [oriented process and absorption bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/THREE_RAY_UPPER.md).
Absorption at $(0,0)$ means equality of both counts and
current states. Its test depends only on the first l input
bits, which is why the complete-block estimate applies on Haar.
The union of the two failure events has probability
$O_{a,d,B}(h^{-1/4}\sqrt{\log h})$.

Conditional on the low l bits of X, on either pair the
remaining tape has a fresh Haar base with level s shifted
by the current count difference. Except with probability
$O(\exp(-c_0 h))$ on the original space, both new levels
are at most $h/1000$ in magnitude by marginal binomial tails.
For each history satisfying these bounds, TWO_LOCAL applies
at length $h-l$ to bound the probability of the prescribed
final pair of counts by $O_{a,d}(1/h)$ on each copy. Summing
this over failure histories proves (4). The argument uses no
independence between the two merger tests.

## 2. A continuous comparison function at scale h

Extend $F_{h,s}(u,v;\cdot)$ to a continuous periodic function
on the real line by linear interpolation. For $0\le g\le\sqrt h$
and $y=\pi(x,z)\in S$, put
$$
 \begin{split}
   \mathcal W_h&=\{(u,v): 0\le u,v\le h,\
                |u-h/2|,|v-h/2|\le\sqrt h\log h\},\\
    s&=g+u-v,\qquad r=\min(v,g+u),\\
   \Phi_{h,g}(y)&=\sum_{(u,v)\in\mathcal W_h}
          F_{h,s}\left(u,v;-\frac{2^h(x+q_r)}{3^r}\right),
         \qquad q_r\in\mathbb Z,\quad q_r\equiv-z\pmod{3^r}.
                                                                    \tag{5}
 \end{split}
$$
Changing $q_r$ by a multiple of $3^r$ leaves each argument
unchanged modulo $2^h$. Translating both x and z by an integer
has the same property. This makes (5) well-defined and continuous.
It uses the ternary coordinate only through depth h, and in x
its Lipschitz constant is at most $(h+1)^2 2^h$ by the trivial
bound on probabilities.

For $n^{2/3}/2\le h\le3 n^{2/3}$, $|e|\le n^{4/5}$ and
$0\le g=e+j-i\le\sqrt h$, we will prove
$$
    P_n(i,j)
       =p_n(i)p_n(j)\Phi_{h,g}(\tau(-d3^j b/2^n))
                      +O_{a,d}(n^{-1}h^{-1/4}(\log h)^4).          \tag{6}
$$
It suffices to consider $n/4\le i,j\le3n/4$, since otherwise
the marginal binomial tail absorbs even the trivial bound on
(5).

Take an integer representative of b, put $m=n-h$, and expose
the low m bits of X. Each arm individually has fair parity
bits, so the omitted suffix counts outside $\mathcal W_h$
cost $O_L(n^{-L})$ for every fixed L. For each retained
$u,v$, impose the prefix counts $i-u,j-v$. Let $C_m,C'_m$
be the two integer prefix numerators. The suffix starts obey
$$
     D_s Y_m=A_s X_m+c,\qquad
     c=\frac{d3^{j-r}b+D_s C'_m-A_s C_m}{2^m}.                     \tag{7}
$$
Indeed this follows by substitution in
$2^m X_m=3^{i-u}X+C_m$ and its second-arm analogue,
since $v-r=\max(-s,0)$ and $g+u-r=\max(s,0)$.
The displayed c is an ordinary integer, as it is binary
integral with only a power of two in the denominator.

In (5) take both representatives equal to $-d3^j b/2^n$,
so $q_r=0$ is allowed since $r\le v\le j$. The argument
of F in (5) is $d3^{j-r}b/2^m$. Its difference from c in
(7) has magnitude at most $(D_s+|A_s|)n^{20}$ except where
one normalized numerator exceeds $n^{20}$. That event
has probability $O(n^{-10})$ by the uniform half moment
of [TWO_STARTS §3](TWO_STARTS.md), before any conditioning
on the counts. Even summing it over $O(h^2)$ pairs is harmless.
Thus (4) for each of the two neighboring integers in the
interpolation gives error $O_{a,d}(h^{-5/4}\sqrt{\log h})$
in each conditional suffix count probability.

The mass of its associated prefix count pair is
$O_{a,d}(1/n)$ by TWO_LOCAL. Consequently this step costs
$O_{a,d}(n^{-1}h^{-1/4}(\log h)^{5/2})$ after summing.
The resulting expression is (5) with each summand multiplied
by $P_m(i-u,j-v)$ for the original e and b.

## 3. Removing the prefix weights

At this prefix pair the final level is s. By TWO_LOCAL,
$$
 \begin{split}
 |P_m(i-u,j-v)-p_n(i)p_n(j)|
   \ll_{a,d}
      n^{-3/2}\sqrt h\log h+ |e|n^{-2}
                                      +\frac1{n(1+|g+u-v|)}.       \tag{8}
 \end{split}
$$
For the change of binomial weights use
$p_n=p_m*p_h$, the maximum first difference $O(1/n)$
for $p_m$, and the maximum atom $O(n^{-1/2})$.
For example replacing $p_m(i-u)$ by $p_n(i)$ costs at most
$C n^{-1}(|u-h/2|+\sqrt h)$.

Each multiplier F is $O_{a,d}(1/h)$ by (4).
For the last term of (8), sum first over v at fixed u,
using the harmonic sum bound. The total change is at most
$$
   C_{a,d} n^{-1}\left(
       \sqrt{h/n}(\log h)^3+
       \frac{|e|}{n}(\log h)^2+
       h^{-1/2}(\log h)^2\right).
$$
This proves (6). The few suffix count pairs leaving the
prefix close to the diagonal require only an upper bound.

## 4. Uniform passage to the limit

Take an integer H large and set $n=\lfloor H^{3/2}\rfloor$,
$i=j=\lfloor n/2\rfloor$, $e=g\le\sqrt H$. Then
$p_n(i)p_n(j)\asymp1/n$. Apply (6) at two arbitrary scales
$H\le h,h'\le 2H$ with the same b. Since $d3^j$ is odd, the
arguments in (6) cover the entire grid
$\{\tau(q/2^n): q\bmod2^n\}$ as b varies. On this grid
$$
        |\Phi_{h,g}-\Phi_{h',g}|\ll_{a,d} H^{-1/4}(\log H)^4 .
$$
The same estimate holds on S. Indeed for any representative
$(x,z)$ take an integer q nearest to $2^n x$ in the class
$2^n z\bmod3^{2H}$. Then the ternary digits through depth
$2H$ agree and $|q/2^n-x|\le3^{2H}2^{-n}$. The Lipschitz
bound following (5) makes the extra cost exponentially small.

Summing these estimates on dyadic scales gives continuous
functions $f_g$ on S with
$$
               \|\Phi_{h,g}-f_g\|_\infty
                  \ll_{a,d} h^{-1/4}(\log h)^4
                  \qquad(0\le g\le\sqrt h).                         \tag{9}
$$
For each fixed g, (6) and TWO_LOCAL at the same central counts
give (1) upon letting H grow. The constants are uniform in g,
and the same grid argument gives the estimate on the whole
group.

Using $h=\lfloor n^{2/3}\rfloor$ in (6) and (9) proves (2)
for the small final levels. For $g>\sqrt h$, replace the
density by 1 using (1) and apply TWO_LOCAL directly.
This proves (2), and hence (3), for the entire stated range.

## 5. Identification of the limiting density

For fixed g take $Q=Q'=\lfloor n/2\rfloor$ in (3). Dividing
by the count probabilities shows that the conditional grid
density with respect to uniform probability differs from
$f_g$ on that grid by $O_{a,d,\epsilon}(n^{-1/6+\epsilon})$.
The grids tend weakly to Haar probability. Indeed their
averages annihilate each fixed nonconstant character
$r\in\mathbb Z[1/3]$ for all sufficiently large n, by the
character formula in [SOLENOID](SOLENOID.md). Thus the
conditional projected sum has limit $f_g$ times Haar.

For completeness, the law of $\tau(C/2^n)$ conditional on
this central count tends to $\nu$. In outermost-first order
the unprojected pair of coordinates is obtained by composing
the maps $x\mapsto(3^b x+b)/2$ on both coordinates, starting
from zero. With fair bits, the infinite composition converges
almost surely by the strong law in the real and ternary
coordinates. The contribution of the tail after the first
$k=\lceil B\log n\rceil$ letters has expected real square
root at most $C\rho^k$ where
$\rho=(1+\sqrt3)/(2\sqrt2)<1$, by the uniform half moment.
Its ternary valuation is at least the number of ones in
those k letters. Conditioning on the central count costs
$O(\sqrt n)$ in these moment and tail bounds, so for B
large the omitted pair tends to zero in probability under
the conditioning. The law of the first k bits under this
conditioning is within $O(k^2/n)$ in total variation of
fair bits by sampling without replacement, or by multiplying
the successive conditional probabilities. This proves the
asserted convergence.

The two words stay independent under the separate count
conditions, so the limit just identified is the law of
$dV-a3^g U$. In particular all $f_g$ are nonnegative and
have integral one. See [PAIR_BOUNDS](PAIR_BOUNDS.md) for
lower bounds and extensions of the finite estimates.

This is an estimate at every prescribed residue for two
independent words. A single prescribed start is a different
conditioning. No individual positive orbit conclusion is
drawn here.
