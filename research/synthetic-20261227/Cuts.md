# Exact identities across translated cuts

**PROPOSED written result.** Use the same shortcut map, hypotheses,
normalization, finite instructions and destination union $D$ as in
[Windows §§1–3](Windows.md). The main conclusion of this note is
an **exact** obstruction to
$$
                   |D|\le P([0,1]\setminus D).                    \tag{1}
$$
The construction uses the rational Subspace Theorem and the
independence of different monomials at one real grade proved in
[Windows §4](Windows.md#4-charging-all-the-high-intervals-at-once).
The two arguments can be read separately. Here we pair the start
and end of the **whole** path even when it has arbitrarily many low
returns. We keep track of relations among the formal generators
*before* identifying their numerical values.

## 1. A finite-dimensional cut bound

Start with input labels $b_s$ and pairs $L_i,R_i$ of rational
sequences integral away from 2 and 3, all of bit height $O(N)$.
Use the stabilized local logs of Windows §2. Suppose
$$
           R_i=L_i+\sum_s a_{is}b_s,\qquad a_{is}\in\mathbb Q.
$$
Let $F$ be the free rational vector space on **symbols**
$\mathbf b_s,\mathbf L_i$. Define $\mathbf R_i$ by the same
formula in $F$. Write $K$ for the kernel of evaluation to sequences
modulo eventual equality. Zero and duplicate inputs are allowed.

Give each path index left and right bounds $l_i,r_i$ and each
label bounds $l_s,r_s$, satisfying
$$
 \begin{array}{ll}
 \lambda_\infty(L_i)+\lambda_3(L_i)\le l_i,
       & -\lambda_2(R_i)\ge r_i,\\
 \lambda_\infty(b_s)+\lambda_3(b_s)\le l_s,
       & -\lambda_2(b_s)\ge r_s .
 \end{array}
$$
We will use $l_i\le r_i$ and $l_s\ge r_s$.
For every cut $u$ let $F_-(u)$ be spanned by the left symbols
$\mathbf L_i,\mathbf b_s$ with $l<u$, and $F_+(u)$ by the
right symbols $\mathbf R_i,\mathbf b_s$ with $r>u$. Then
$$
 \boxed{\displaystyle
  \sum_i(r_i-l_i)\ \le\ \sum_s(l_s-r_s)+
               \int \dim(K\cap F_-(u)\cap F_+(u))\,du .}           \tag{2}
$$

**Proof.** Choose a basis of evaluated left symbols minimizing
the sum of $l$, and of evaluated right symbols maximizing the sum
of $r$. Use the former basis at **both** infinity and 3, and
the latter at 2. By the Subspace Theorem argument in Windows §2,
$\min\sum l-\max\sum r\ge0$. There is no requirement that three
different filtrations share a basis. Greedy basis selection thus
gives
$$
  \int\left(\dim\overline{F_-}+\dim\overline{F_+}
                         -\dim(F/K)\right)\,du\le0,
$$
with bars denoting images modulo $K$. The integrand is at least
$$
  \dim F_-+\dim F_+-\dim F-\dim(K\cap F_-\cap F_+),
$$
by applying the dimension formula to $K\cap F_-$ and $K\cap F_+$.
Each of the two full symbol lists is a basis of $F$, since the
change is triangular. Hence integration gives (2). The last term
in (2) is a joint kernel, not a sum of two separate rank defects.

## 2. The exact obstruction

Repeat the finite unfolding of Windows §3 on $[0,N)$, without
trimming any heights. We obtain finitely many intervals partitioning
the path. They can be described using two kinds of references.

* An ordinary piece is copied from a disjointly subdivided portion
  $[a,b)$ of the complement of the destination union. The same
  reference may be used many times, including its original occurrence.
  Even an all-even reference is retained. Its input is $U_b-U_a$.
* A short-period piece uses a repeating parity word of period
  $o(N)$ from a diagonal instruction, perhaps after translations.
  At the actual endpoints $a,b$ of the occurrence, use the two
  labels $-M_a z_a,M_b z_b$ for the periodic rational phases.
  They sum to the increment. Multiply all sequences by a common
  clearing factor as in Windows §3. Such a piece can occur only
  in $D$ and its interior has positive limiting height.

Here integer endpoints depend on $N$. Write $[A,B]$ for their
scaled limiting interval. If an ordinary piece occurs at $[p,q)$,
the multiplier taking its input to the actual increment is
$H=M_p/M_a$, a product of the instruction ratios. Throughout
the piece
$$
               M_{p+j}=H M_{a+j}.                               \tag{3}
$$
For an unshifted occurrence take $H=1$.
Cuts added in subdividing the reference are also made in each
occurrence. All lengths, numbers of pieces and products are
understood after the finite extractions in Windows §3.

Use representatives of the boxes $F_R$ of monomials modulo
eventually constant ratios from Windows §4, writing $m=2^{d_m}3^{-e_m}$
and $\beta_m=\lim d_m/N$. Distinct representatives always mean
distinct classes. The precise conclusion is the following.

**Exact cut theorem.** If (1) fails, in some fixed box there
are a nonempty finite set of distinct representatives $m$,
nonzero *fixed* rational numbers $c_m$ and a nonempty open interval
$J$ such that for all sufficiently large $N$ on the subsequence and
all integers $k$ with $k/N\in J$,
$$
 \boxed{\qquad
  \sum_m c_m\,m M_{k-D_m}
           \big(x_{k-D_m}-z_{m,k}\big)=0 .\qquad}                \tag{4}
$$
Here $D_m=d_m+O(1)$ is an integral shift with fixed integer adjustment to align the reference phases. Each $k-D_m$ lies in the interior of a single fixed occurrence for
that representative. Put $z_{m,k}=0$ in ordinary pieces and use
the corresponding rational phase in short-period pieces.

For the ordinary terms group representatives by their **common
reference piece and class of $mH$**. In each group $G$, take a
representative $n_G$ of that class. Then
$$
              \sum_{m\in G}c_m(mH/n_G)=0 .                       \tag{5}
$$
The ratios in parentheses are fixed positive rationals. Moreover
the terms of **maximal real grade** $w=\max_m\lambda_\infty(m)$
must involve at least two different positive components of $f$,
at dates $u-\beta_m$ for $u\in J$ after shrinking $J$.
Consequently they satisfy the arithmetic and geometric restrictions
of Windows §§1 and 5.

**Immediate use.** In the absence of diagonal instructions every
group has at least two members. A single two-member group alone
is impossible. Thus there must be at least three terms referring
to one common word or at least two groups of simultaneous matches.
To see the two-member exclusion, (3)–(5) give
$$
                      U_p/H=U_{p'}/H'
$$
at the starts of the matched pieces, using equality of the
scaled partial increments (choose each occurrence at the same
reference phase). Hence $x_p=x_{p'}$. If $p=p'$ as actual dates,
the two representatives are the same class. Otherwise simplicity
fails. The same argument excludes an isolated one-term
short-period identity, since a positive integer following that
rational phase for more than a period would repeat.

For example, take **one** macroscopic copy instruction, anywhere
in the path, of limiting displacement of magnitude at least
$1/2$. There are at most two powers of the ratio active on any
open interval of cuts because $0<u-\beta_m<1$. Thus (1) holds
without any height profile hypothesis. More generally the same
argument applies whenever the map $m\mapsto\beta_m$ is injective
on the quotient group and the spacing is at least $1/2$.
For one instruction of any nonzero displacement the same conclusion
holds if the source and destination interiors are disjoint and the
length is no larger than the displacement. Indeed the only possible
nontrivial groups then pair a source with its destination. Their
supports in the cut coordinate are translates of the source interval
by integer multiples of the displacement, disjoint up to endpoints.
The point of (4) is the *simultaneous* requirement for several
instructions. A dependence among differences at unrelated cuts
does not suffice.

## 3. Proof of the exact cut theorem

Use one pair $m U_0,m U_N$ for each $m\in F_R$. The bounds can
be taken as $l_m=\beta_m$ and $r_m=\beta_m+1$, since $x_0$
has subexponential size. Each ordinary input, labeled by its
reference piece and by a class $n\in F_{R+D_0}$, is
$n(U_b-U_a)$. Here $D_0$ is a fixed bound on all instruction
products in the unfolding, as in Windows §4. Take
$$
         r_s=\beta_n+A,\quad
         l_s=\beta_n+B+f(B)-\min_{[A,B]}f .
$$
These bounds follow from the step sum and the local logs in
Windows (10). Use the stated bounds even when the label evaluates
to zero. For a short-period piece use two separate inputs for
each $m$, multiplied by $m$ and with $l_s=r_s$ respectively
$\beta_m+A$ and $\beta_m+B$. This follows from the bit heights
of the periodic phases, since the real log of $M_a$ is $-f(A)$
and its ternary log is $A+f(A)$. Omit neither label if it is zero.
All symbols are distinct except for the intentional sharing of
the ordinary inputs.

Use in $F$ the exact expansion
$$
             \mathbf R_m=\mathbf L_m+\text{sum of the piece symbols}.
$$
The coefficient of a translated ordinary input is $mH/n$ for
the representative of its class, a fixed rational on the stabilized
subsequence. Short-period labels appear with coefficient one.
Thus (2) gives
$$
 |F_R| \le |F_{R+D_0}|\big(1-|D|+P([0,1]\setminus D)\big)
                  +\int\dim(K\cap F_-\cap F_+)\,du .              \tag{6}
$$
If (1) fails we can fix the box size with the integral strictly
positive. In fact its value divided by $|F_R|$ is bounded below
by the excess in (1) up to an arbitrarily small tolerance.

Choose a nonzero vector in the joint kernel on an interval avoiding
the finitely many cut boundaries and translated piece endpoints.
Shrink this interval to have closure inside the same cell.
Comparing its two formal expressions shows that a coefficient $c_m$
on $\mathbf L_m$ must equal the one on $\mathbf R_m$, and it vanishes
unless $\beta_m<u<\beta_m+1$. Once these coefficients are known the
label terms are forced because the two sets of permitted labels
are disjoint ($r_s\le l_s$). Hence not all $c_m$ vanish.

The left expression is the sum, with coefficients $c_m$, of the
initial symbols plus all completed increments up to the cut, with
the initial negative endpoint of a short-period piece included if
it is current. To verify this, an occurrence of an ordinary label
has translated time interval exactly
$[\beta_n+A,\beta_n+B]$ by (3). A completed label has $r_s<u$
and cannot appear in the right expression except inside
$\mathbf R_m$. Its full expanded coefficient must therefore occur
on the left, possibly zero when also forbidden there. A future
label has $l_s>u$ and cannot appear on the left. A current label
is forbidden on both sides as a separate input. Its total
coefficient in the expansion must vanish, which is exactly (5).
The same reasoning at the two endpoint coordinates applies to
short-period labels.

Evaluate the left expression. An ordinary current term starts
with $m U_p$. By (5) and (3) we may advance **every occurrence
in a group by the same number of steps** without changing the sum.
Choose the reference date $k-d_{n_G}$ and advance to its occurrence
at $k-d_{n_G}+p-a$, so $D_m=d_{n_G}-p+a$. Since $mH/n_G$ is
constant, $D_m-d_m$ is constant. On a short-period piece, the
current value $m M_p(x_p-z_p)$ is invariant throughout the piece
by the branch recurrence. Take $D_m=d_m$ there. We have proved
(4), with the common clearing integer canceled.

Finally, a maximal-grade term occurs at positive limiting height.
For short periods this was already observed. In an ordinary group,
(3) and the common multiplier class say that
$$
               \lambda_\infty(m)-f(u-\beta_m)
$$
is constant over the group. Maximal grade therefore gives maximal
height in that group. It has at least two distinct occurrences
because an occurrence can use a given class only once. At a
common interior reference position there is a positive remaining
fraction of the same parity word. Distinct departing integers
there differ by a multiple of the corresponding power of two.
The maximal limiting height is therefore positive, uniformly on a
smaller interval.

For the top terms, the short-period subtraction is exponentially
smaller by that positivity. All terms of smaller grade in (4) are
also exponentially smaller. If every top term were in one
positive component, take a closed interval in that component
containing all their scaled dates at one interior cut. The $U_i$
can all be replaced by one of them with exponentially small error
by the step sum on this interval. This contradicts the real
independence of the different representatives at one grade
(Windows §4). There must be at least two components, proving the
last assertion. Intersect the interval with a smaller open interval
if necessary to keep the components fixed.

## 4. Remaining gap

The argument rules out a two-state equality on a single ordinary
reference. A signed relation among three distinct integer states
with coefficients summing to zero is arithmetically possible.
The theorem needs such coefficients fixed across growing scales,
or simultaneous cancellations involving several references.
There is no exclusion of all such configurations. The integral in
(6) requires a positive amount of this behavior if (1) fails by
a fixed amount. No conclusion about convergence follows from the
finite replay in [check_cuts.py](check_cuts.py).
