# A height ceiling in the dyadic packing problem

**PROPOSED written theorem.** We determine the order of the
maximum in [PACKING](PACKING.md) when all positive integer
seeds must be at most M. The result is uniform for polynomially
many seeds, including a single seed. The transition in M is
described by an elementary sum of binomial probabilities.
There is an intermediate scale involving $\log\log n$.

## 1. Statement

Use the unrestricted affine letters $F_e(x)=(3^e x+e)/2$
and $U_n(a)$ consisting of all distinct n-letter outputs
from a lying in $[1,4)$ with exact denominator $2^n$.
Let $\nu=\log 2-(\log3)/2$, where logs without a marked
base are natural. Take positive integers M and m, with
$m\le n^A$ for any fixed A. Put
$$
 \begin{split}
      M_0&=\min(M,\lfloor e^{\nu n}\rfloor),\qquad
      h=\lfloor\log_3(2^n/M_0)\rfloor,\\
      \pi_n(q)&=2^{-n}\binom nq,\qquad
      P_d=\sum_{j=0}^{d-1}\pi_n(h-j),\\
      D&=\min\{d\ge1:m\sqrt d\, P_d\ge1\}.
 \end{split}
$$
Missing binomial probabilities are zero. Then
$$
 \boxed{\displaystyle
     \max_{1\le a_1,\ldots,a_m\le M}
                    \left|\bigcup_i U_n(a_i)\right|
                         \asymp_A 2^n/\sqrt D .}                 \tag{1}
$$
Independent uniform seeds $a_i$ in
$[\lceil M_0/2\rceil,M_0]$ give that order in expectation,
and for $L\ge1$ satisfy
$$
    \Pr\left\{\left|\bigcup_i U_n(a_i)\right|
                         <\frac{2^n}{L\sqrt D}\right\}
                                      \ll_A 1/L .                \tag{2}
$$
The location in (1) of the ceiling for the unrestricted
order thus depends on the number of seeds. This result
uses PACKING including its named inputs. In particular
the common-grid estimate from PR 232 is used for the
deterministic upper bound, and [PROGRESSIONS (1)](../local/PROGRESSIONS.md)
for the same-seed collisions.

For example take $m\asymp n^a$ with $a\ge0$ and
$$
       h=n/2+c\sqrt{n\log n}+O(1),\quad c\ge0,\qquad
       c_*=\sqrt{1/8+a/2}.
$$
We obtain
$$
 \begin{array}{ll}
   c<c_* :& D\asymp \max(1,n^{(1+4c^2-2a)/3}),\\[2mm]
   c=c_* :& D\sim \displaystyle\frac{3}{16c_*}
                          \sqrt{\frac n{\log n}}\log\log n,\\[3mm]
   c>c_* :& D\sim (c-c_*)\sqrt{n\log n}.
 \end{array}                                                     \tag{3}
$$
At $c=c_*$, the order of the count in (1) is therefore
$2^n n^{-1/4}(\log n)^{1/4}/\sqrt{\log\log n}$.

## 2. Two preliminary bounds

Use $Q_s$ for the shortcut count on binary integers and for
the grade of a fair affine word through s letters. Recall
that a fair length-n word corresponds to the parity word
of binary Haar X. Call a grade r at length $s\asymp n$
central if $|r-s/2|\le C\sqrt{n\log n}$, where any fixed
C may be used with constants depending on it. On this
range $\pi_s(r)\ge n^{-C'}$ by Stirling. Also
$$
       \pi_{s-t}(r-u)\ll_C \pi_s(r)
                  \qquad(0\le u\le t\le n^{1/3})                \tag{4}
$$
by Stirling, or by multiplying neighboring ratios. For
$t>n^{1/3}$ the same estimate holds with a factor
$(1+t)^{3C'}$ on the right, by the trivial bound one.

Consequently there is a relative version of PACKING (5).
Let a be uniform on an interval of J consecutive integers,
Z any binary integer, $p_{s,r}(Z)=\Pr_a(Q_s(Z+a)=r)$.
If r is central and $\log(J3^r2^{-s})\ge K\ge1$, for
every $B>0$ we have
$$
      p_{s,r}(Z)\ge (1-O_B(K^{-B}))\pi_s(r),\qquad
      \mathbb E_Z |p_{s,r}(Z)-\pi_s(r)|
                          \ll_B K^{-B}\pi_s(r)                   \tag{5}
$$
with Haar Z in the second bound. Indeed at t remaining
letters in the one-sided recursion of PACKING §2, the
possible prefix grades have total fair probability
$O((1+t)^{1+3C'}\pi_s(r))$ by (4). Apply this to the
local errors there, taking their exponent large enough
to absorb the extra polynomial. At a stop with a fixed
large-deviation suffix use (4) for the required prefix
grade before summing the exponentially small costs.
The mean over Z is exactly $\pi_s(r)$, proving (5).

Also for the real intercept $B_i=F_{w[1:i]}(0)$ of
any prefix, at any central grade r of the full s letters,
$$
                \mathbb E[\sqrt{B_i}\mid Q_s=r]\ll_C 1.          \tag{6}
$$
Indeed in PACKING (3), a contribution depending on the last
$t+1$ bits of that prefix costs $O(\rho^t)$ in expected
square root with $\rho<1$. Imposing the required grade on
the other bits costs at most the polynomial times $\pi_s(r)$
from (4), still summable in t. For any $a\le M_0$ we infer
a deterministic lower bound
$$
       |U_n(a)|\gg 2^n/\sqrt n.                                   \tag{7}
$$
Take $q=\lfloor n/2\rfloor$, so the seed contribution
$3^q2^{-n}a$ is at most one. Prescribe the first bit
to be wrong and the last R bits to be zero except for
the final two ones. Take R large and fixed. The last
R letters add $5/4$ and multiply the preceding intercept
by $9\,2^{-R}$. By (6) and the binomial ratios, a fixed
positive fraction of grade q words therefore qualifies.
At fixed grade the word is determined by the output,
giving (7). The same argument supplies a fixed positive
fraction at **each central grade $q\le h$**, uniformly.
Here the constants in the moment bound for the remaining
$n-R$ letters can be chosen independently of fixed R for
large enough n, using a slightly enlarged central range.
The initial bit restriction costs a bounded factor.

## 3. Away from the transition

If $M>\lfloor e^{\nu n}\rfloor$, the upper bound in (1)
follows from PACKING (1), since $h=n/2+O(1)$ gives
$D\asymp\max(1,(\sqrt n/m)^{2/3})$. For the lower bound
the sampling range already uses $M_0$. Thus we can assume
$M=M_0$. Put $z=h-n/2$ and choose a sufficiently large
constant $C_A$ depending on A. First suppose
$$
                       z\ge C_A\sqrt{n\log n}.
$$
Then $D\asymp z$ since $P_{\lfloor z/2\rfloor}\le n^{-A-3}$
by the binomial tails and $P_{\lceil 2z\rceil}\gg1$.
All grades above $h-z/2$ cost a negligible fraction of
$2^n/\sqrt z$ for all m seeds together. For the remaining
words group $H_a-Q_n\in[l,2l)$ with $H_a=\log_3(2^n/a)$,
starting at $l=\lfloor z/2\rfloor$ and doubling l as in
PACKING §1. Their common supports cost
$O(2^n/\sqrt z)$ and the prefix exceptions there are
exponentially small in z, absorbing the polynomial m.

For $z\ge n/100$ the lower bound follows from (7).
Otherwise use just one uniform seed a. Retain qualifying
words with $Q_n\in[n/2-\sqrt n,n/2]$ and prefix count
$r=Q_s$ with $|r-s/2|\le R_0\sqrt n$, where
$l=\lceil 20z\rceil$ and $s=n-l$. There are $\gg 2^n$
such words for every a, by §2 and the marginal prefix
tails with $R_0$ sufficiently large. Set J to the length
of the seed interval. Then for each retained r,
$$
           \log(J3^r2^{-s})
             =\nu l+(r-s/2-z)\log3+O(1)\gg z .                   \tag{8}
$$
For each positive grade difference $b\le 2\sqrt n$ the two
possible representing words come from
$X,\ 3^b(X-a)+a$ as in PACKING (8). Each pair of retained
prefix grades has probability $O(1/n)$ by PACKING §4.
In detail the progression there has odd step with log
$O(\sqrt n)$, interval length with log
$\log M+O(\sqrt n)\asymp n$, and time $s-O(\log n)$
at least a quarter of the binary log of that length.
Equation (8) gives a terminal width with log at least
a constant times z, even before multiplying by $3^b-1$.
The error terms there are smaller than every inverse
power of n. For any pair $r_1,r_2$ of these grades the
conditional probability of the required final difference
is at most $C\exp(-c(r_1-r_2-b)^2/l)$ by the two marginal
binomial tails. **Summing first over b** costs $O(\sqrt l)$
for each pair. There are $O(n)$ pairs with the stated
joint upper bound. Thus the expected number of ordered
coincidences is $O(2^n\sqrt z)$, including the diagonal
at zero difference. Cauchy–Schwarz and Markov prove (2)
in this range.

## 4. The central range and the deterministic upper bound

Suppose now $-1\le z\le C_A\sqrt{n\log n}$.
We have $D\ll_A\sqrt{n\log n}$ by the binomial law.
For $D\ge2$,
$$
                    mP_D\asymp_A 1/\sqrt D.                       \tag{9}
$$
Indeed the lower bound is its definition. The last new
atom is at most twice the preceding one by centrality,
so minimality gives the upper bound.
For grades $q\ge h-D$ a band of up to $D+4$ consecutive
grades always has mass $O(P_D)$. To see this, when
$z\ge2\sqrt n$ one has $D\le\lfloor z\rfloor+1$ since
that many terms already carry a fixed positive mass.
The binomial is decreasing above the center and the
bounded extra grades cost $O(P_D)$ by neighboring ratios.
When $z<2\sqrt n$, $D=O(n^{1/3})$ by the local binomial
bound, so $P_D\asymp D/\sqrt n$.

If $D=1$ use the grid bound. Otherwise for seed a first
count grades in $(H_a-D,H_a+\log_3 4)$.
Their total cost over the seeds is $O(2^n/\sqrt D)$
by (9) and the preceding band bound. Split the remaining
grades as in PACKING §1, starting at $l=D$. Its common
grids cost $O(2^n/\sqrt D)$ in union. To bound the prefix
exceptions, discard all noncentral final grades with
the constant in centrality chosen large enough that their
total fair probability is $O(n^{-A-3})$ per seed.
For the others use (6) to bound the conditional exceptional
probability by $O(e^{-c l})$ for each l as there. Every
grade in the band satisfies $q\ge h-2l$. Its mass is at most
$$
         C\pi_n(h)\exp(C' l\sqrt{\log n/n})
$$
by the binomial ratios, since $\pi_n(q-1)/\pi_n(q)=q/(n-q+1)$
increases with q and the mass for $q\ge h$ is $O(\pi_n(h))$.
There are $O(l)$ grades in the band. As
$m\pi_n(h)\le mP_D\ll 1/\sqrt D$, the exceptional
probabilities sum within the desired bound. This proves
the upper half of (1).
## 5. Retained words in the central range

Fix a sufficiently large constant $D_0$ depending on A.
We may assume $D\ge D_0$. Otherwise thin the seed list to
$\lfloor(2\sqrt{D_0}P_{D_0})^{-1}\rfloor$ seeds. For large n
this is positive and no larger than m. Its new D is between
$D_0$ and $16D_0$ by monotonicity and $P_{D_0}=o(1)$.
The size target changes by at most a constant factor.

Put $l=40D,\ s=n-l$, and take
$$
           I=[h-D+1,h],\qquad
           I'=\{r:\operatorname{dist}(r+l/2,I)\le D\}.
$$
All these grades at their respective lengths are central.
For $r\in I'$,
$$
        \log(J3^r2^{-s})
             = \nu l+(r+l/2-h)\log3+O(1)\ge D .                  \tag{10}
$$
As before J is the number of seed choices in the sampling
interval. Retain qualifying words with $Q_n\in I$ and
$Q_s\in I'$. These have fair probability at least $c P_D$
for every seed by §2. Indeed given the central final
grade, failure of the prefix restriction requires a
last-l count differing from $l/2$ by more than D and
costs $O(e^{-c'D})$ by the binomial tails multiplied by
the polynomial loss in (4). Here use (4) with $t=l$,
allowing that polynomial also when $l>n^{1/3}$.

As in PACKING (6) impose the additional prefix condition
$$
                      p_{s,r}(X-a)\le 2\pi_s(r)
                           \quad(r=Q_s(X)).                      \tag{11}
$$
The loss averaged over the seed, at prefix grade r, is
bounded by $C_B D^{-B}\pi_s(r)$ by (5) and (10), since
$Z=X-a$ is Haar independent of a. The last l bits are
still marginally fair, so multiply this bound by
$\Pr({\rm Bin}(l,1/2)+r\in I)$ before summing over r.
The total loss is $O_B(D^{-B}P_D)$ by binomial convolution.
It is also deterministically at most $P_D$ per seed.
By independence over seeds and the argument of PACKING
§3, except with probability smaller than every fixed inverse
power of n there are at least $c' 2^n mP_D$ retained
representations. Indeed $mD^{3/2}\gg\sqrt n$ by
$P_D\ll D/\sqrt n$. Use Markov on losses for $m\le n^{1/4}$
and Hoeffding for larger m, fixing $D_0$ sufficiently
large for the expected loss bound first.

## 6. Collision energy with nonconstant binomial weights

Count ordered coincidences of these representations.
Take nonnegative final grade difference $b\le D$ and
orient as in PACKING §4. In units of $2^n$ the count
for a given seed pair $a,a'$ and b is bounded by a
probability involving X and $3^b(X-a)+a'$, with prefix
grades $r_1,r_2\in I'$.

* For distinct seed indices, conditional on $X-a$ the
  two prefix events with (11) use independent seeds.
  Their joint probability is at most
  $4\pi_s(r_1)\pi_s(r_2)$.
* At the same seed $b=0$ costs at most $P_D$ per seed.
  For $b>0$ drop (11). We get a joint upper bound
  $C\pi_s(r_1)\pi_s(r_2)$ plus nonnegative errors
  summing over $r_1$ to $O_B(D^{-B}\pi_s(r_2))$ for
  each $r_2$.

For the second assertion use the progression calculation
of PACKING §4 with $e=v_2(3^b-1)=O(\log n)$. The new odd
step has log $O(D+\log n)$ and the length has log
$\nu n+O(\sqrt{n\log n})$. The time and modulus conditions
of PROGRESSIONS (1) hold. The terminal width in (10)
is multiplied by $3^b-1$. Thus (5) applies with
$\pi_{s-e}(r_2-u)$ in place of $\pi_s(r_2)$ for the
known e-bit count u. These two masses are comparable
by the central estimates in (4). The progression error
can be taken smaller than any inverse power of n and
absorbed since $\pi_s(r_2)\ge n^{-C'}$. Conditional on X
modulo $2^e$ the true average is the shifted binomial.
Hence as in PACKING the total positive surplus is bounded
as stated. On this surplus just impose the final second
grade in I using its fresh marginal binomial. Summing over
$r_2$, then b, thus costs $O_B(D^{1-B}P_D)$ per seed.

To sum the main bound define
$$
        \Psi(r)=\exp\left(-c\,
                \frac{\operatorname{dist}(r+l/2,I)^2}{l}\right)
$$
with a sufficiently small fixed c. The conditional probability
of both final grades in I and of the required difference
is at most
$$
             C\Psi(r_1)\Psi(r_2)
                  \exp(-c(r_1-r_2-b)^2/l).
$$
Indeed bound by each individual Hoeffding estimate from
the fair last-l marginal counts, then take the geometric
mean. We use
$$
                  \sum_{r\in I'}\pi_s(r)\Psi(r)\ll P_D .          \tag{12}
$$
On $I'$ we have $\pi_s(r)\asymp\pi_n(r+l/2)$ by Stirling
since $l=O(\sqrt{n\log n})$ and the centered grade is
unchanged. Inside I this suffices. At distance j outside
I, the probability is at most
$C\max_I\pi_n\cdot\exp(C' j\sqrt{\log n/n})$ by the
central binomial ratios. Summing against $\Psi$ costs
$O(\sqrt D\max_I\pi_n)$ since
$\sqrt{D\log n/n}=o(1)$. This is $O(P_D)$ by taking
$\lfloor\sqrt D\rfloor$ grades of I closest to the
maximizer and again using the ratios. This proves (12).

Now sum over b first, at cost $O(\sqrt D)$, then over
$r_1,r_2$ using (12). The total expected number of ordered
coincidences is
$$
           O\left(2^n(m P_D+m^2\sqrt D\,P_D^2)\right)
                                     =O(2^n/\sqrt D)
$$
by (9). Apply Cauchy–Schwarz, the retained count and
Markov as in PACKING. This proves (2) for $L\le n^2$,
and (7) suffices for larger L. Taking L a large constant
completes the lower bound of (1).

## 7. The example at logarithmic deviations

For (3), if $c<c_*$ then
$\pi_n(h)\asymp n^{-1/2-2c^2}$ and the proposed order
for D is $O(n^{1/2-\epsilon})$ for some $\epsilon>0$.
Through constant multiples of that order all terms in
$P_d$ are asymptotic to $\pi_n(h)$ by the neighboring
ratios. The first line follows from $m\sqrt d\,P_d$
by taking small and large constants, using the lower
bound one for D itself in the bounded case.

For $c=c_*$ try $d\sim C\sqrt{n/\log n}\log\log n$
at any fixed $C>0$, and put
$\xi=4c_*\sqrt{\log n/n}$. Uniformly for $0\le j<d$,
$$
          \pi_n(h-j)=(1+o(1))\pi_n(h)e^{\xi j}
$$
by Stirling since $d^2/n=o(1)$. Thus
$P_d\sim\pi_n(h)e^{\xi d}/\xi$ and
$m\sqrt d\,P_d=(\log n)^{4c_* C-3/4+o(1)}$.
This gives the second line by bracketing.

Finally for $c>c_*$ try
$d\sim C\sqrt{n\log n}$ with $0<C<c$.
Then $P_d=n^{-2(c-C)^2+o(1)}$ by the local binomial
estimate at the left endpoint, using the entire band
for the upper bound and its first $\lfloor\sqrt{n/\log n}
\rfloor$ terms for the lower bound. The exponent of n
in $m\sqrt d\,P_d$ changes sign at $C=c-c_*$,
giving the last line.
