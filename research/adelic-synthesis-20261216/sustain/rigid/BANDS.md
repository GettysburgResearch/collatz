# High multiplicative moments across arbitrary drops

**PROPOSED.** The number of halvings in a block may be arbitrarily
large. We obtain a bounded number of representations after partitioning
the dates, and a moment bound for the whole block. The arithmetic
inputs are [Moments §2](MOMENTS.md) and the classical two-logarithm
lower bound. They concern the ordinary integers.

Use consecutive positive odd states $X_0,\ldots,X_L$ with
$2^{e_i}X_{i+1}=3X_i+1$ and $s_i=\sum_{j<i}e_j$. Write
$$
 F_i=\log X_i-\log X_0-i\log3+s_i\log2
       =\sum_{j<i}\log(1+1/(3X_j)).
$$
All logarithms are natural. For an integer $h\ge2$ set
$$
       K=\left\lceil\sqrt{2\log(h+1)/\log3}\right\rceil.
$$
For a positive integer x use the character
$\chi_x(z)=\prod_p z_p^{v_p(x)}$ with one uniform circle variable at
each prime that occurs. Integrals and norms below use product Haar
probability.

## 1. The estimates

There is an absolute effective $C$ with the following property. Suppose
$L\ge1$ and
$$
             \min_{0\le j<L}\log X_j
                             \ge C(K L+\log(h+1)).                \tag{1}
$$
There is **no lower bound on the last state** in this condition.

* One can partition all $L+1$ dates into $O(K\log(2K))$ classes.
  Within any one class, an integer has at most $2^{h-1}$ unordered
  representations as a product of h observations, allowing repetitions.
  In fact the same bound with $h$ replaced by $k$ holds at every
  order $1\le k\le h$ on the same classes.
* Consequently, for all complex coefficients,
  $$
           \boxed{\quad
         \left\|\sum_{i=0}^L b_i\chi_{X_i}\right\|_{2h}^2
               \ll hK\log(2K)\sum_{i=0}^L |b_i|^2 .
                    \quad}                                      \tag{2}
  $$
* For any set A of $a\ge1$ observations chosen from N **distinct**
  consecutive odd states, with no height assumption, put $H=\min A$.
  Its ordered multiplicative energy satisfies
  $$
    \boxed{\quad E_\times(A)=\#\{(x,y,z,w)\in A^4:xy=zw\}
        \ll a^2\left(1+
           \frac{N\log(2a)\sqrt{\log\log(4a)}}{\log(2+H)}\right).
                \quad}                                          \tag{3}
  $$

**Comparison.** [Weaver 160](https://rstation.ai/problems/collatz/papers/160)
obtains exact uniqueness of two-factor products under its unrestricted
local height condition. [Weaver 163, §§3–5](https://rstation.ai/problems/collatz/papers/163)
obtains uniqueness of h-factor products with bounded total division
and transfers it to a sample energy estimate. We use its strategy
of cutting off a high initial part, then a mixed-moment inequality.
The two changes here are the low order of the first nonzero power sum
from [Moments](MOMENTS.md) and the partition by **past** minima
for (2). In particular (3) uses a loss of
$\log(2a)\sqrt{\log\log(4a)}$ in the term involving $N/\log(2+H)$.
At bounded h our result across arbitrary drops is a moment bound,
leaving open both uniqueness of higher products on the whole block
and the [unrestricted first-correction gap](https://rstation.ai/r/collatz/posts/81#comment-SHs2TGtlUywzsFu4).
No priority claim is made.

## 2. Every product fixes the sum of corrections

If two lists of the same length $k\le h$ have equal products, let
$c_i$ be their signed multiplicity differences. Then
$$
         \sum_i c_i F_i=0,\qquad
                     \sum_i i c_i=\sum_i s_i c_i=0.              \tag{4}
$$
In fact the first sum is $J\log2-I\log3$, where $I=\sum i c_i$
and $J=\sum s_i c_i$. Its absolute value is at most
$hL\exp(-\min_{j<L}\log X_j)$, and $|I|\le hL$.
Since this upper bound is less than one, $|J|\le 4hL$ regardless of
the individual division counts. By the fixed-base case of
[Baker's theorem, Evertse Theorem 5.2](https://pub.math.leidenuniv.nl/~evertsejh/dio12-5.pdf),
a nonzero value is at least $(4ehL)^{-C_1}$ for an absolute effective
$C_1$. Taking C sufficiently large in (1) proves (4), using unique
factorization for the last step.

## 3. Partition by the history before each observation

For $1\le i\le L$ define
$$
    T_i=\min_{0\le j<i}\log X_j,\quad
         \eta=\frac{1}{100(K+1)},\qquad R=8K .
$$
Assign i to the band $T\le T_i<(1+\eta)T$ with
$T=(1+\eta)^b$ and $b\in\mathbb Z$. Put all bands of the same
index b modulo $r=\lceil\log R/\log(1+\eta)\rceil$ into a single
class. Give date zero its own class. The number of classes is
$O(K\log(2K))$. Each band occupies an interval of dates, since
$T_i$ is nonincreasing. In any such band,
$$
                       e^{-2T}/4\le F_i\le L e^{-T}.             \tag{5}
$$
Indeed a term at the minimum gives the lower bound, and the upper
bound uses every term. Earlier bands of the same class have their
lower endpoint at least $RT$.

We need separation of sums **inside** a band. For any two distinct
multisets from it of equal size at most h, we claim
$$
                       \left|\sum_i c_i F_i\right|>e^{-3KT}.    \tag{6}
$$
Take $a+1$ to be the first date of the band and $a+m$ the last.
Restart the clock at a and use the offsets $B_j$ of Moments for this
segment. We have
$$
 T\le\log X_a\le (1+\eta)T+L\log2\le(1+2\eta)T .
$$
For the upper bound use a date attaining $T_{a+1}$ and the fact
that a step increases log height by at most $\log2$. For every
$j<m$, $\log X_{a+j}\ge T$, since the minimum before the last date
is at least T. We have no need for the last height in these estimates.
It follows that
$$
 \log(1+B_m/X_a)=F_{a+m}-F_a\le L e^{-T}/3,\qquad
             B:=\max(1,B_m)\le L e^{2\eta T}.
$$
With $M=3^{K(K+1)/2}>h$, these bounds imply
$$
       \log(4(m+1)M B^{K+1}3^{Km})
           \le 2\eta(K+1)T+O(K L+\log(h+1))<T
$$
after enlarging the absolute C in (1). Thus Moments (4) applies
because the coefficients sum to zero and have absolute value
below M. The common $F_a$ cancels in the difference, and
$$
     \left|\sum_i c_i F_i\right|\ge
           (2K X_a^K3^{Km})^{-1}>e^{-3KT}.
$$
This proves (6). Assigning by the minimum **strictly before i**
avoids losing the date at which a large drop takes place.

## 4. Determining the last occupied band

Fix a class other than the singleton date zero, an order $k\le h$
and a product with at least one representation. By (4), the value
of $\sum F_i$ on the multiset is determined. If the last occupied
band has parameter T, this value lies between $e^{-2T}/4$ and
$hL e^{-T}$. These intervals are disjoint across the class since
successive T parameters differ by at least a factor R and
$T\ge C(KL+\log(h+1))/(1+\eta)$.

Now prescribe the number of factors in that last band. Its
multiset is determined. Otherwise (6) gives a difference greater
than $e^{-3KT}$, whereas the earlier bands in the two representations
together can contribute at most $2hL e^{-RT}<e^{-3KT}$.
Divide out the determined factors and repeat. Thus a representation
is specified by its ordered composition of k into the positive
occupancies of the successively recovered bands. There are
$2^{k-1}$ such compositions.

For any single class J, orthogonality groups the $2h$-th moment by
equal h-products. Cauchy–Schwarz within each product and the
multiplicity bound give
$$
  \left\|\sum_{i\in J} b_i\chi_{X_i}\right\|_{2h}^{2h}
   \le 2^{h-1}\!
     \sum_{\sum a_i=h}
           \binom{h}{(a_i)}^2\prod_{i\in J}|b_i|^{2a_i}
   \le 2^{h-1}h!\left(\sum_{i\in J}|b_i|^2\right)^h .
$$
Here the sum uses nonnegative multiplicities on J. Taking roots,
adding the class norms and using Cauchy–Schwarz on the classes
proves (2).

## 5. Transfer to arbitrary samples

We first record the sharper local conclusion when the total
division count is at most D. If $s_L\le D$ and
$$
                 \log X_0\ge C_2(KD+\log(h+1)),                  \tag{7}
$$
all h-products determine their multiset of dates. Indeed $L\le D$,
$\log X_i\ge\log X_0-D\log2$, and the offsets of Moments are at
most $D 2^D$. For large enough absolute $C_2$ these give (1)
and Moments (3). A collision would contradict (4) and the separation
in Moments (4). For this conclusion no band partition is needed.
Singletons are automatic.

To prove (3), cut the N states just before the first with log
height below $C_3 N$, where $C_3$ is large enough in terms of C
for the prefix to satisfy (1) at $h=2$. Either side of the cut
may be empty. For the selected prefix the fourth moment is $O(a^2)$
by (2). On the suffix, the total division count is $O(N)$, since
multiplying the transition equations gives
$$
              2^{\sum e_i}\le X_{\rm start} 4^N.
$$
The crossing edge is omitted. All suffix log heights are $O(N)$.

For a nonempty selected suffix put
$h=\max(2,\lceil\log(2a)\rceil)$ and use the corresponding K.
Write $W=\log(2+H)$, which is $O(N)$ because at least one selected
state is in the suffix. For $W\le C_4\log(2a)$, (3) follows from
$E_\times(A)\le a^3$ and $a\le N$. Otherwise put
$D=\lfloor W/(4(C_2+1)K)\rfloor$, so $D\ge1$ for sufficiently
large absolute $C_4$. Cut the suffix greedily into blocks of
internal division count at most D. Each nonterminal block together
with the following cut edge costs more than D. Thus the number
of blocks is $O(1+N/D)=O(NK/W)$.

If a block contains a selected observation then its first
log height is at least $\log H-D\log2$ by the growth bound.
This suffices for (7), increasing $C_4$ if necessary. Let $A_j$
be the contribution from block j to the selected suffix $A_+$,
and put $S_B=\sum_{x\in B}\chi_x$. The local uniqueness and
interpolation between $L^2$ and $L^\infty$ respectively give
$$
        \|S_{A_j}\|_{2h}^2\le h |A_j|,\qquad
        \|S_{A_+}\|_{2h/(h-1)}^2\le a^{1+1/h}.
$$
By Cauchy–Schwarz over the blocks and then Hölder,
$$
 \begin{aligned}
 E_\times(A_+)&=\|S_{A_+}\|_4^4
   \ll\frac{N K}{W}\sum_j\int |S_{A_j}|^2|S_{A_+}|^2\\
    &\ll\frac{N K}{W}\,h a^{2+1/h}.
 \end{aligned}
$$
Combining the prefix and suffix by the fourth-norm triangle
inequality proves (3). Indeed $a^{1/h}=O(1)$ and
$K=O(\sqrt{\log\log(4a)})$.

The estimates bound multiplicative coincidences, with a stronger
conclusion at large heights. They do not force low growth or
a contradiction on an escaping orbit.

[check_bands.py](check_bands.py) checks the band construction,
finite products, correction identities and the order of the
mixed-moment comparison on small instances.
