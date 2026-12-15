# Prescribing source digits inside one large finite component

**Proposed theorem with stated analytic inputs.** Even if the second
largest component of the finite height graph is large, its short
binary and ternary statistics must match those of the component of
one, including on each prescribed small cylinder. The ceiling changes
the binary law. The ternary digits remain uniform with relative error
smaller than every inverse log power in a suitable range.

Use [EXIT](EXIT.md) on $1\le x<Y$. Let $w$ be any word of $t$
shortcut parities, equivalently one prescribed class modulo $2^t$.
Write $A_j(w)=3^{Q_j(w)}2^{-j}$ and set
$$
 M_w=\max_{0\le j\le t} A_j(w),\qquad a_w=A_t(w)/M_w .
$$
Let $S$ be the supremum of these slopes over all dates for a fresh
sequence of independent fair bits, so $R=\mathbb E[1/S]$ is the
constant of EXIT. Define
$$
         G(a,v)=\mathbb E\min\{v,1/(aS)\},
                    \qquad 0<a\le1,\quad 0\le v\le1 .
$$
In particular $Rv\le G(a,v)\le v$.

Put $\kappa=1-H_2(22/35)$ in bits. For any component $H$ of size
$|H|\ge Y^{1-\kappa/4}$ count the vertices with the prescribed
word, a trit class and a size restriction:
$$
 N_H(w,h,r,v)=\#\{x\in H:w(x)=w,\ x\equiv r\pmod{3^h},
                                      \ x<vY/M_w\}.
$$
For every $P>0$ there is a constant $c_P>0$ such that uniformly
over **all** these components, words, residues and $v$, when
$t+h\le c_P\log Y$,
$$
 \boxed{\displaystyle
 \frac{2^t3^h M_w}{|H|}N_H(w,h,r,v)
                  =\frac{G(a_w,v)}{R}+o(1).}                    \tag{1}
$$
For the trit comparison within a given word one has the sharper
$$
 \frac{2^t M_w}{|H|}
   |3^h N_H(w,h,r,v)-N_H(w,0,0,v)|\ll_P (\log Y)^{-P}.            \tag{2}
$$
Thus the errors are relative to the atom size at $v=1$ even
for the least likely words. In particular a prescribed string
of $t$ initial odd departures has proportion
$(1+o(1))3^{-t}$ in every such component. At most
$O(2^t)$ vertices per component can exit in those steps by inverse
branching, negligible compared with this count.

Compare the earlier [joint source and label law](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-diagonal-frontier-20261127/linear/source_suffix_law.md)
and [local first-landing count](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-diagonal-frontier-20261127/linear/local_first_landing.md).
Here the target is a whole *finite* connected component, and the
comparison retains the ceiling throughout every path. The argument
also yields (1)–(2) with $H$ replaced by the set counted by
$N_Y(u)$ in [INTERIOR](INTERIOR.md) for any $3\nmid u$, $u\ge3$,
provided $Y/u\to\infty$; use $\log(Y/u)$ instead of $\log Y$ in
both the precision restriction and (2).

## 1. Relative trit control on a moving record cone

Take the record notation of INTERIOR. Our analytic inputs are
[PR 231, RECORD_CONES (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its dependencies, and the extra trit estimate of
[Weaver–Wren 48, Theorem 6](https://rstation.ai/problems/collatz/papers/48)
in the form used in
[PR 242, SPARSE_ARMS §1](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/SPARSE_ARMS.md).
Specifically if $e_i$ are independent positive gaps of probabilities
$2^{-e_i}$, $s_i=\sum_{j\le i} e_j$, the joint law of
$$
      s_k,\qquad \sum_{i=1}^k 3^{i-1}2^{-s_i}\pmod{3^{k+h}}
$$
changes by $O_P(k^{-P})$ in sum norm on averaging uniformly over the
$3^h$ lifts of each class modulo $3^k$, for $h\le c_P k$.
We can decrease $c_P$ at each use.

Write $B_u(X)=\#(A_u\cap[1,X))$ with no ceiling and let $Z=X/u$.
The first input gives $B_u(X)=(\lambda_u/\nu+o(1))Z$ uniformly as
$Z\to\infty$, with $\nu=\log2-\tfrac12\log3$ and
$\lambda_u\asymp1_{3\nmid u}$. We need
$$
  \left|3^h\#\{x\in A_u:x<X,\ x\equiv r\pmod{3^h}\}-B_u(X)\right|
             \ll_P Z(\log Z)^{-P},\qquad h\le c_P\log Z .         \tag{3}
$$

Here are details to retain both translation and the marked pair.
In any interval of length $L$ and any subinterval of it, one can
test $3^h1_{x\equiv r\ (3^h)}-1$ against any function bounded by
one of $(Q_j(x),T^j x)$, with sum $O_P(L(\log L)^{-P})$ when
$j\ge c\log L$ for fixed $c>0$ and $h\le c_P\log L$. This is
the translated version of the calculation in SPARSE_ARMS.
Take $k$ a sufficiently small constant times $\log L$, rounded
down, with $5k\le j$. Write $x=2^i x'$ for odd $x'$. Discard
$i>k$ and words of the next $k$ odd-map gaps with total $s>4k$.
The binomial tail on $4k$ shortcuts and complete periods modulo
$2^{i+4k+1}3^h$ give cost
$O(L e^{-c'k}+(k+1)2^{5k+1}3^h)$. On the retained words the odd
endpoint is $z=3^k2^{-s-i}x+\beta$, with $\beta$ the above gap
offset in reverse chronological order. It is odd in one residue
modulo $3^k$ for each word. The extra class prescribes
$z\equiv\beta+3^k2^{-s-i}r\pmod{3^{k+h}}$. These conditions on the
odd endpoint suffice by inverse decoding. For fixed $i,s$ the test
depends just on $z$, by advancing $j-i-s$ more shortcuts.

Dropping $\beta$ from the real interval boundaries costs $O(1)$
sites per word before weighting by $3^h$, since $\beta<3^k$.
There are at most $2^{4k}$ retained words for each $i$. On the
common interval each fine class has at most
$1+L2^{-i-s}3^{-h}$ sites. The count of words in the class is
$2^s$ times its joint probability with total $s$. Thus the
extra-trit error in sum norm is multiplied by at most
$O(2^s3^h+L2^{-i})$ after the residue weight. Translation by
$3^k2^{-s-i}r$ preserves the averaged vector, which gives exactly
the unrestricted count after normalization. Summing over $s,i$
proves the claimed test estimate.

Apply this on each record cell $(n,p)$ of ratio $L=2^n/3^p$
from INTERIOR (5). There are $O((1+\log Z)^2)$ cells and
$L\ll Z$. For a small fixed $\epsilon>0$, those with
$n<\epsilon\log Z$ contain at most $O(2^{\epsilon\log Z})$
sources by inverse branching. On the rest $\log L\asymp\log Z$.
As in RECORD_CONES §2, cells with score $0<D_n\le\delta n$
have $O(L e^{-c' n})$ sources for some sufficiently small fixed
$\delta>0$: the early prefix of length
$\lfloor\delta n\rfloor$ has odd fraction above $.55$, and its
period fits in $L$. For larger score the first
$j=\lfloor\delta n/44\rfloor$ dates cannot match the final
$D_n$. Hence membership is a test of $(Q_j,T^j x)$ alone.
Apply the translated estimate on the enclosing interval of length
$O(L)$ at exponent $P+3$. Decrease $c_P$ to absorb the factor
$3^h$ on all discarded cells. This proves (3).

## 2. The ceiling on a prescribed input

Now set $Z=Y/u$. Write $N_u(w,h,r,v)$ for the count in (1) inside
the ceiling record cone at $u$. For units we prove
$$
        2^t3^h M_w N_u(w,h,r,v)/Z
                  =(\lambda_u/\nu)G(a_w,v)+o(1),                 \tag{4}
$$
and (2) with $Z$ in place of $|H|$ and $Y$. The latter comparison
also holds on nonunits.

First enforce the ceiling only through a longer word $W$ of
length $d=\lfloor c_0\log Z\rfloor$, with $c_0>0$ sufficiently
small. Suppose $W$ extends $w$ and put
$$
       b_W=\min(v/M_w,1/M_W),\qquad q=Q_d(W),\quad A=A_d(W).
$$
The first $d$ slopes give the upper cutoff $Yb_W$ on $x$, up to
an additive error $O(3^d)$ since each affine offset is at most
$(3/2)^d$ and each slope at least $2^{-d}$. At $z=T^d x$ the
prescribed class becomes one residue modulo $3^{q+h}$. Indeed
on the fixed binary word the progression has step $3^q$, and
adding the trits multiplies the step by $3^h$.

Up to an absolute count $O(Z^{1-c})$ for some fixed $c>0$, the
desired count with this longer word and the partial ceiling equals
the number in $A_u$ below $A Y b_W$ in that residue. To see this,
the additive cutoff errors cost $O(5^d)$, including the lower
endpoint. Records at or before $d$ cost $O(2^d)$. A suffix record
from $z$ gives a full record as soon as its own score is greater
than $22d$. For smaller scores, split suffix lengths at
$\epsilon\log Z$, with $\epsilon$ as in §1. The shorter ones
cost $O(2^{\epsilon\log Z})$. On longer ones choose $c_0$ small
so $22d\le\delta\epsilon\log Z$ and apply the same small-score
estimate, using $A Y b_W\le Y$. These power errors permit $c_0$
and the range of $h$ to be decreased further.

Choose $0<\tau<\min(c/4,1/8)$ and decrease $c_0$ in terms of $\tau$.
For $v\ge Z^{-\tau}$ we have $A b_W\ge3^{-d}Z^{-\tau}$, so (3)
applies at the new cutoff for small $c_0$ and $h\le c_0\log Z$.
The resulting count for this longer word is
$$
       2^{-d}3^{-h}Z b_W(\lambda_u/\nu+o(1)),
$$
with the factor $3^{-h}$ alone giving a relative-scale error
$O_P((\log Z)^{-P})$ on comparison with the same binary word
without the trit prescription. For $v<Z^{-\tau}$ both estimates
follow with additive errors $o(2^{-d}3^{-h}Z/M_w)$ and
$O_P(2^{-d}3^{-h}Z(\log Z)^{-P}/M_w)$ respectively, by (4)
of INTERIOR at the initial cutoff, decreasing $c_0$ if needed.

Sum over all extensions. The fair mean of $M_w b_W$ is the
finite-horizon version of $G(a_w,v)$ with $d-t$ fresh bits. Its
uniform error is at most $\rho^{d-t+1}/(1-\rho)$ by EXIT §4.
Finally, enforcing the ceiling after $d$ removes $O(Z e^{-c d})$
in total, by INTERIOR (6) and its §3. Choose $t+h\le c_P\log Z$
with $c_P$ sufficiently small **relative to $c_0$**. The last error
is then negligible even after normalization by $2^t3^h M_w/Z$.
This gives (4) and the trit comparison. At the empty word with
$v=1$ this proves $N_Y(u)/Z=R\lambda_u/\nu+o(1)$.

## 3. Summing the roots

Use the disjoint partition in INTERIOR (2). For the standard
component omit $1,2$ and stop at the first visit to 4, since every
other member reaches 4 before 1. Use roots with no positive $D$
up to that visit. There is no earlier visit to 4 in a record cone
ending at $u\ge3$ since the next state after 4 is 2. This gives
the same disjoint partition. In every case the reciprocal sum of
roots $u>\sqrt Y$ is $O(Y^{-\kappa/2})$ by EXIT §1, using 4 as
target in the standard case.

Thus those roots contribute at most $O(Y^{1-\kappa/2})$ vertices
by INTERIOR (4). This is negligible at our relative precision since
$|H|\ge Y^{1-\kappa/4}$ and $2^t3^h M_w\le3^{t+h}$, taking $c_P$
sufficiently small. For $u\le\sqrt Y$ we have $\log Z\ge(\log Y)/2$.
Nonunit roots supply at most $O(\sqrt Y\log Y)$ vertices in all
since only pure doublings reach them. Sum (4) and the trit comparison
over the remaining roots, using $N_Y(u)\gg Y/u$ there. Normalization
by the empty-word result proves (1)–(2).


[check_digits.py](check_digits.py) compares the suffix construction
to direct record arrivals with the ceiling and verifies the finite
survival-factor identity. These checks are independent of the analytic
estimates.
