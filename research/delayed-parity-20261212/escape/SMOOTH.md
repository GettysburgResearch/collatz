# Rational blocks simultaneously in many bases

**PROPOSED written theorem.** On a path of distinct positive
odd states use $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, and put
$\gamma=\log_2 3$, $H_i=\log_3 x_i$. The bounds are ineffective.
We extend [G23](../grid/FULL_DIGITS.md),
[G24](../grid/RATIONAL_BLOCKS.md) and [G25](../grid/SUSTAINED.md)
using the same classical rational S-adic Subspace Theorem, now
at any fixed finite collection of places. Those three notes
are used at
[PR 237, d9b487bf](https://github.com/GettysburgResearch/collatz/tree/d9b487bf25dd975afe0392a36cfac3581cc0cad1/research/delayed-parity-20261212/grid).
No December 11 preprint is used. These tests do not exclude escape.

## 1. Consequences for ordinary digits

Given $0<\delta<1$ and small $\eta>0$, mark a date in a base
$b\ge2$ if **anywhere** in the unpadded numeral for x there is a
block of l digits with integer value w satisfying
$$
         l\ge\delta\log_b x,\qquad
         |w/b^l-a/D|\le b^{-l},\qquad
         0\le a\le D,\qquad 1\le D\le x^\eta                    \tag{1}
$$
for integers $a,D$. This includes every such block of period
at most $\eta\log_b x$, by taking $D=b^{\rm period}-1$.
The conclusion also applies when each base has a different
choice of witnessing position, block and rational.

On a fixed nonrepeating odd orbit, for every fixed finite list
of bases and arbitrarily small fixed $\xi>0$ one can choose
$\eta>0$ so that the following upper densities all hold.
Write $V=1-1/\gamma$, and
$$
       c_b=\log_b(3^{v_3(b)}),\qquad
       a_b=\log_b(2^{v_2(b)}) .
$$

* Among the bases coprime to three, the upper density marked
  in **at least one** is at most $(1-\delta)V+\xi$.
  This includes, for example, all the bases $2,4,5,7,8,10,11,13$
  **together** at the cost for base two alone.
* Among the odd bases, the corresponding bound is
  $\gamma(1-\delta)V+\xi$.
* For any individual base the bound is
  $$
                 \frac{(1-\delta)V}{1-c_b+c_b/\gamma}+\xi.        \tag{2}
  $$
  This also holds for the union of all bases in the list
  with the same value of $c_b$. In particular every base
  is covered, even a base divisible by 6 with extra prime
  factors such as 30.
* There is a lower density of at least
  $1-(1-\delta)(\gamma-1/\gamma)-\xi$ free of marks in every
  listed base **not divisible by six**. For $\delta\ge1/2$
  there is a lower density of at least
  $1-(3/2-\delta)(\gamma-1/\gamma)-\xi$ free of marks in **all**
  the listed bases. Both lower bounds are positive for small
  enough $\xi$.

With subpower denominators $D\le x^{o(1)}$ the same conclusions
hold without the added tolerance $\xi$. We prove the more
general path statement next. The main change is to count only
**distinct orders at one prime** separately in each rank
comparison. The time intervals belonging to coincident orders
are merged before counting dates.

## 2. The path bound with varying place values

For a partition $\mathcal P$ of the N dates into consecutive
nonempty intervals with starts $s_1<\cdots<s_m$, put
$$
     W_{\mathcal P}=H_0+\sum_{j<m}(H_{s_{j+1}}-H_{s_j})_+ .
$$
Fix a finite set S of primes including two and three. For an
integer B put $B_p=p^{v_p(B)}$ and
$B_{\rm out}=B/\prod_{p\in S} B_p$. Fix a prime $j=2$ or 3,
a fraction $0\le\rho\le1$ and a width $0\le\tau\le\delta$.
Write
$$
       I=[\rho(1-\tau),\,\rho(1-\tau)+\tau],\qquad
       m_3=1-\rho+\rho/\gamma,\qquad
       m_2=\rho+(1-\rho)/\gamma .
$$

Mark a date with $x=x_i>1$ if for some integers $B\ge2$,
$C,D\ge1$ one has
$$
 \begin{split}
       x^\delta\le B\le x^{1+\eta},\quad &
       B_{\rm out}\le x^\eta,\quad D\le x^\eta,\\
       \operatorname{dist}\big(\log_B B_j,I\big)&\le\eta,
                 \qquad |x-B C/D|\le 2 B x^{-\delta}.             \tag{3}
 \end{split}
$$
The place value B need not be a power of any fixed base. Count
the date only once even when many B work. For every fixed
$\xi>0$ and integer $r_0\ge1$ there are $\eta>0,N_0$ such that
on all simple paths of length $N\ge N_0$ and for **every**
partition with $|J|\le r_0+\eta\min_{i\in J}H_i$ for each part J,
the number A of marked dates satisfies
$$
              m_j A\le (1-\delta+\tau) W_{\mathcal P}+\xi N .    \tag{4}
$$

To see §1, include in S all prime divisors of the listed bases.
A block in (1) with positions $F-l,\ldots,F-1$ from the units
end gives (3) with $B=b^F$, $C/D=\lfloor x/B\rfloor+a/D$.
Indeed the digits below the block contribute an additional
error smaller than $b^{-l}$ in $x/B$. For sufficiently large
x this rational is positive and $B\le b x\le x^{1+\eta}$.
Exclude bounded x at bounded cost by distinctness. Use singleton
parts and
$$
   W_{\mathcal P}=H_0+V\#\{i<N-1:a_i=1\}+O(\log(N+1))
$$
by the product formula, since each $a_i\ge2$ gives no rise
and $\sum_{i<N}1/x_i=O(\log(N+1))$. Taking $j=3,\tau=0$
gives (2). Taking $\rho=\tau=0$ and respectively $j=3,2$
gives the two union bounds. For arbitrary bases note
$a_b+c_b\le1$, so at least one is in $[0,1/2]$. Thus when
$\delta\ge1/2$ use $\rho=0,\tau=1/2$ in both tests and add
the bounds. Reduce the starting tolerance for the finite list.

## 3. Local data

As in G25 §2 work on a chunk of at most $KM$ dates with
$M\le H_i<qM$, for fixed $1<q<K$, as $M\to\infty$ and
$\eta\to0$ jointly. Sample the chunk start and every start
of $\mathcal P$ inside it. Use $W_*$ for the first height
plus the upward variation of those samples. We prove
$$
            m_j A_{\rm chunk}\le (1-\delta+\tau)W_*+o(M).         \tag{5}
$$
All sample gaps including the final unsampled segment are $o(M)$.
Use local indices from zero and put
$$
 \begin{split}
     L&=\lfloor\log_2 x_0\rfloor,\qquad E_i=\sum_{l<i} a_l,
       \qquad t=i/M,\qquad y=H_i/M,\\
     e&=(E_i-L)/(\gamma M)=t-y+o(1),\qquad
     X_i=2^{E_i-L}3^{-i}x_i .
 \end{split}
$$
Here $X_i$ is bounded above and below by positive constants
by the product formula. As in G23 (5), between any two dates
connected above height $sM$, the two values of X differ by
at most $3^{-sM+o(M)}$.

Choose a single witness of (3) at each marked date. Write
$$
 \begin{split}
    f&=\log_3 B/M,\qquad
    Y=2^{E_i-L}3^{-i}B C/D,\qquad
    p(i,Y)=\min(y,-M^{-1}\log_3 |X_i-Y|),\\
    h&=v_2(Y)\log_3 2/M,\qquad
    \beta=-v_3(Y)/M,\qquad
    w_l=v_l(Y)\log_3 l/M\quad(l\in S\setminus\{2,3\}),\\
    r&=\beta-h-\sum_l w_l .
 \end{split}                                                       \tag{6}
$$
At equality cap the infinite precision at y. The rational Y is
bounded above and below and all normalized orders are bounded.
Indeed $X_i$ has these bounds and the relative error of Y is
$O(3^{-(\delta-\eta)yM})$. The integer exponents $E_i$ and the
logs of $B,C,D$ are $O_{q,K}(M)$. The denominator of Y outside
S divides D and is $3^{o(M)}$. Removing the S-factors from Y
therefore leaves a positive rational at least $3^{-o(M)}$.
Consequently $r\ge-o(1)$.

For $l\in S$ put
$$
       \rho_l=\log_B B_l,\qquad
       u_l=v_l(C/D)\log_3 l/M,\qquad u=\sum_{l\in S} u_l .
$$
Each $u_l\ge-o(1)$, and $\sum_l\rho_l=1-o(1)$ by (3).
Directly from (6),
$$
 \begin{split}
        h-e&=\rho_2 f+u_2,\qquad
        t-\beta=\rho_3 f+u_3,\qquad
        w_l=\rho_l f+u_l,\\
        r&=y-f-u+o(1),\qquad
        p(i,Y)\ge y-f+\delta y-o(1).
 \end{split}                                                       \tag{7}
$$
The last inequality uses $f\ge\delta y$ for the cap.
In particular $p(i,Y)-r\ge\delta-o(1)$.

Group by **identical rational** Y. For each group use a
representative maximizing $p(i,Y)$, denoting that maximum by p.
We will need the following bound at **every** occurrence:
$$
            u+\tau f\le (1-\delta+\tau)p-r+o(1).                  \tag{8}
$$
Indeed (7) gives $u\le p(i,Y)-r-\delta y+o(1)$ and
$f\le y+o(1)$. Now use $\tau\le\delta$ and $p(i,Y)\le y$.

## 4. Merging intervals at equal orders

There are boundedly many groups. To see this, assign each
group a point s of a fixed finite grid with
$r+\delta/8<s<p-\delta/8$. For two different groups at the
same s the product formula after factoring out all common
S-powers gives
$$
   \min(h_i,h_k)+\sum_l\min(w_{l,i},w_{l,k})-\max(\beta_i,\beta_k)
                                                 \le -s+o(1)      \tag{9}
$$
when their representatives lie in the same component above
$sM$. Indeed $|Y_i-Y_k|\le3^{-sM+o(M)}$ there, and the
nonzero rational left after factoring has denominator at
most the product of the two witness denominators. If all
the orders differed by less than $\delta/(16|S|)$, (9)
would contradict the upper bound on r. Hence there are
boundedly many in each component by packing. There are also
boundedly many such components meeting these representatives,
since each after the first must rise by $\delta M/8$ and the
rise per date is at most one.

Pass to a subsequence with a fixed finite number of groups,
ordered by representative date, and limiting values of all
the representative parameters, keeping the notation for
the limits. For a group define its order label to be $\beta$
when $j=3$, and h when $j=2$. For each distinct limiting
label z merge the intervals $[r,p]$ of groups with that
label by taking their union $U_z$. We claim
$$
            \limsup\,m_j A_{\rm chunk}/M
                          \le (1-\delta+\tau)\sum_z |U_z|.        \tag{10}
$$
Here bars denote length.

Indeed at each occurrence the quantity
$v=u_j+(\rho_j-\rho)f$ satisfies
$$
       -\rho(u+\tau f)-o(1)
           \le v-\rho u\le(1-\rho)(u+\tau f)+o(1).
$$
This follows from the definition of I, (3), and
$-o(1)\le u_j\le u+o(1)$. Write $\lambda=1-\delta+\tau$.
When $j=3$, the increasing clock $Z=(1-\rho)t+\rho e$
has $Z=\beta-\rho r+v-\rho u+o(1)$ by (7), hence by (8)
$$
           \beta-\rho\lambda p-o(1)
               \le Z\le\beta-r+(1-\rho)\lambda p+o(1).           \tag{11}
$$
For $j=2$, use $Z=\rho t+(1-\rho)e=h+\rho r-v+\rho u+o(1)$,
so
$$
             h+r-(1-\rho)\lambda p-o(1)
                    \le Z\le h+\rho\lambda p+o(1).               \tag{12}
$$
Each Z increases by at least $m_j/M$ per date. For any
connected component $[R,P]$ of $U_z$, every occurrence of
its groups lies in the interval in (11) or (12) with the
common limiting label, $p=P,r=R$, allowing vanishing errors.
Its length is $\lambda P-R+o(1)\le\lambda(P-R)+o(1)$.
Summing over the bounded list proves (10). Counting all
groups separately would generally give a larger right side.

## 5. Counting distinct active orders in a rank integral

We prove
$$
                       \sum_z |U_z|\le\liminf W_*/M .              \tag{13}
$$
Further extract limits of the minimum normalized heights
between representatives and of $W_*/M$, taking the lower
limit for the latter. For almost every $s\in(0,q)$ put
$$
 L_s=\{i:p_i>s\},\qquad B_s=\{i:r_i>s\},\qquad A_s=L_s\setminus B_s
$$
on group indices. Split $L_s$ into classes according to whether
the intervening minimum in the limit exceeds s. Write $c(s)$
for their count and $a(s)$ for the number of distinct order
labels in $A_s$. Thus $\int a(s)\,ds=\sum_z|U_z|$.
As in G25 §2, $c(s)$ is at most the lower limit of the
number of components of sampled heights above $sM$. Each
representative in $L_s$ has a preceding or coincident sample
above $sM$, since it has positive margin, sample gaps are
$o(M)$ and rises are bounded by one per date. After a dip
strictly below s in the limit, the next sample is still
below $sM$ and occurs before any representative in the next
class. This holds off the finite set of parameter and
pair-minimum boundaries. Integrating gives
$\int c(s)\,ds\le\liminf W_*/M$ by Fatou's lemma.

Choose a fixed rational subspace W of smallest dimension R
containing the vectors of all these Y's on an infinite
subsequence, and pass to it. The case of no groups is immediate.
Let $f_i$ be the coordinate forms on W, write $\mathrm{rk}$
for rank on W, and define
$$
       D_s=\operatorname{span}\{f_i-f_k:
                     i,k\text{ in the same class at }s\}.
$$
We need the following version of G23 (11):
$$
       \dim D_s\ge a(s)-c(s)+R-\mathrm{rk}(B_s^c).                 \tag{14}
$$

Project modulo the span of the coordinates with indices
outside $B_s$. In a class containing any active index from
$A_s$, every coordinate from $B_s$ is seen in the image of
the differences by subtracting that active coordinate. A
class with no active indices loses at most one dimension.
Thus the image contributes $R-\mathrm{rk}(B_s^c)$ less at
most the number of classes without active indices.

In the kernel, take in each other class **one active index per
distinct label in that class**, making this choice separately
at each s. Anchor the chosen indices of a class at the largest h
for $j=2$, or the smallest $\beta$ for $j=3$. Take differences
from the anchor to each of the other chosen indices. We show
all these differences together are independent. In a class
the limiting normalized j-adic order of each evaluated
difference is the non-anchor h for two, or the negative of the
non-anchor $\beta$ for three, since the two orders are distinct.

For separation between classes, let a dip between them have
limiting normalized date u and height $y_*<s$. In the earlier
class every $\beta\le u$. In the later class every
$h\ge t-y\ge u-y_*>u-s$ by (7) and the rise bound.
For any two active indices in the same class (9) still
holds in the limit, since both precisions exceed s. With
$w_l\ge0$ it gives
$$
                       \min(h_i,h_k)\le\max(\beta_i,\beta_k)-s.
$$
Thus at two every earlier non-anchor h is at most $u-s$.
At three every later non-anchor $\beta$ exceeds u. This
proves separation at the chosen prime in either case.
A fixed nontrivial rational relation among the differences
would have a unique term of least j-adic order along the
subsequence, impossible. The kernel therefore contributes
at least $a(s)$ less the number of classes with active indices,
which proves (14).

For completeness, the cost from the Subspace Theorem is
$$
         \int_0^q\dim D_s\,ds
               \le \min_{J\ {\rm coordinate\ basis}}\sum_{i\in J}r_i
               =\int_0^q(R-\mathrm{rk}(B_s^c))\,ds .               \tag{15}
$$
At infinity take a basis of differences in descending order
of their weights, completing by coordinates. Each weight is
the minimum of the two precisions and the intervening minimum
height in the limit. The real log product divided by
$M\log 3$ is at most $-\int\dim D_s\,ds+o(1)$ by the real
closeness used in (9) and the nested spans. At **all** finite
places in S take the same coordinate basis J minimizing the
sum of the limiting r's. Their combined normalized log cost
is $\sum_{i\in J}r_i+o(1)$ by (6). Clear denominators in a
fixed coordinate chart by a common S-unit of log height $O(M)$
and an integer of size $3^{o(M)}$ outside S, since only a
bounded number of witness denominators occur. This changes
the product by at most $3^{o(M)}$, with integral coordinates
of size $3^{O(M)}$. A strict violation yields exponentially
small product and contradicts the rational S-adic Subspace
Theorem and the minimal choice of W, as in G23 §3 or
[REALIZATION §2](../gates/REALIZATION.md). Bounded primitive
heights reduce to finitely many lines and dimension one to
the product formula. Greedy basis selection by increasing r
gives the equality in (15).

Integrate (14) and subtract the common rank term using (15).
We obtain $\int a(s)\,ds\le\int c(s)\,ds$, proving (13).

## 6. From chunks to the whole path

Combining (10) and (13) gives (5) on the extraction, and hence
uniformly as $M\to\infty,\eta\to0$, since any violating sequence
would admit this extraction. For each small $\kappa>0$ we can
therefore use $(1-\delta+\tau+\kappa)W_*$ on the right for
sufficiently small fixed $\eta$ and large enough $M\ge M_0$,
as $W_*\ge M$.

The summation of [G25 §3](../grid/SUSTAINED.md) now applies
verbatim to $m_j A$, using that the counts are additive on
chunks and the cost per date is at most one. In brief, we
may assume $H_0\le N/(1-\delta)$ since otherwise (4) holds
trivially. The total variation of H is then $O_\delta(N)$.
Bin by heights $[M,qM)$ with $M=q^{l+v}$, $l\in\mathbb Z$
and v uniform in $[0,1)$. Cut each interval in a retained bin
at lengths $\lfloor KM\rfloor$, discarding heights below
retained bins at bounded cost by distinctness. By G25 (4)–(5)
the expected sum of $W_*$ is at most
$$
 W_{\mathcal P}-H_0+
 (1+r_0/M_0+\eta q)
 \left(H_0+\frac{2qN}{K}+
            O_\delta(N/\log q)\right).
$$
Take $\kappa$ small, then q large, K large compared with q,
then $\eta$ small and $M_0$ large, and finally N large. This
gives (4). The sampled partition is useful when the height
fluctuates locally but has little sustained upward movement,
as in G25 §§4–5.
