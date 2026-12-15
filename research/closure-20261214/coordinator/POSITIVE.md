# Classification of the nonnegative changes of coordinates

**Proposed elementary theorem.** In the affine identity of [AFFINE](AFFINE.md), every change leaving nonnegative coefficients merely redistributes the lengths of runs of even steps. With integral coefficients these are exact recodings of the ordinary periodic words. In particular the ability of the negative-tree transformation to go beyond such a recoding requires **negative signs** in characteristic zero. We pinpoint the first forced sign as well.

## 1. Statement

Use the alphabet, supports and chronological multiplication of AFFINE §1. Allow **real** coefficients in E, including either sign. Write
$$
       \widehat W=U W U^{-1},\qquad
       \widehat W^s=B_{s,2(2^s-1)/3}.
$$
Only even s will be used for these powers. Keep
$$
         L=U^{-1}E U,\quad F=(1-vW)^{-1}E,\quad 1+A=L^{-1}F .
$$
Then A has only nonnegative coefficients if and only if there are nonnegative real sequences $e_s,r_b$ with $e_0=r_0=1$ such that
$$
 \begin{gathered}
       e_s=0\quad(s\ \text{odd}),\qquad
                  \sum_{b+s=j} r_b e_s=1\quad(j\ge0),\\
       E=\sum_{s\ge0}e_s v^s \widehat W^s ,
       \qquad
       1+A=\sum_{b,s\ge0}r_b e_s v^{b+s} W^b \widehat W^s .          \tag{1}
 \end{gathered}
$$
For integer E all coefficients $r_b,e_s$ are zero or one. Their supports form an additive direct sum decomposition of the nonnegative integers, with zero in both supports. The example of AFFINE §5 allocates binary digit positions to the two sets. Other examples come by allocating positions in mixed radix, provided each position given to the e-set has even place value.

## 2. Positivity forces the negative tree

Assume A is nonnegative. First E is nonnegative too. Compare
$$
             E+vWF=F=L(1+A)
$$
at a positive degree j and an even shift w. The contribution from $vWF$ vanishes since its shifts are odd. Thus $e_{j,w}$ equals
$$
      {\bf1}_{3\mid w}\,e_{j,2w/3}
          +[B_{j,w}]\sum_{i=0}^{j-1} L_i A_{j-i}                   \tag{2}
$$
where subscripts denote v degrees, and missing coefficients are zero. Induct first on j and then on w. Consequently both L and F are nonnegative, and F dominates L coefficientwise.

We claim that every $B_{j,m-1}$ with a positive coefficient in F has $m\in P_j$. Recall that $P_j$ consists of the positive integers first reaching 1 under $S_-$ with j even departures. For j zero this is immediate. If m is even the term must come from $vWF$, giving $m/2$ in F one degree earlier. If m is odd and $j>0$, it comes from E. Its conjugate in L has index $(3m-1)/2$ and occurs in F, **at the same degree**. This odd departure increases m strictly, since $m>1$. The indices are bounded by $2^j$, so after finitely many such odd steps there must be an even one. This proves the claim by induction on j. The identical conclusion applies to L.

This much uses positivity only through the grade under discussion. An additional **one grade** forces rigidity.

## 3. A pair of lifts

For $j\ge1$ one has
$$
     m\in P_j,\qquad m+2^j\in P_{j+1}
                   \quad\Longrightarrow\quad m=2^j.                 \tag{3}
$$
To see it, let $y=m+2^j>2^j$. A member this large in $P_{j+1}$ can use at most one odd departure. Reverse its path from 1, excluding the loop. An odd inverse sends $u\equiv1\bmod3$ to $(2u+1)/3$. Relative to the input this is a factor $2/3+1/(3u)\le3/4$ since $u\ge4$. If there are two or more odd inverses, the first must act at a power of two at least 16, since the inverse at 4 gives the multiple of three 3, from which no more odd inverses are possible. The first factor is therefore at most $11/16$, and the next at most $23/33$ since its input is at least 11. The product is less than $1/2$, impossible with just $j+1$ doublings.

Zero odd steps give $y=2^{j+1}$ as desired. With one odd step and $m<2^j$, write $b=v_2(y)<j$. Then
$$
             y=2^b(2^{j+2-b}+1)/3,\qquad
             m=2^b(2^{j-b}+1)/3 .
$$
The odd part of m either equals one or goes to $2^{j-b-1}$ in one odd step. In both cases m belongs to $P_{j-1}$, a contradiction. This proves (3).

Now let $B_{j,m-1}$ occur in L. Since $A_1=W$, the product $L_j A_1$ places $B_{j+1,m-1+2^j}$ in F, by nonnegativity. Apply (3). Thus **the only possible term at degree j in L is $W^j$**. Its shift $2^j-1$ must be divisible by three, forcing even j. This uses positivity of A only through $j+1$.

## 4. Completion and the exact recoding

Write $L=\sum e_s v^s W^s$ and invert in the single commuting symbol $vW$. Define
$$
          \sum r_b z^b=\frac{1}{(1-z)\sum e_s z^s}.
$$
Then $1+A=L^{-1}(1-vW)^{-1}E$ gives precisely (1). The coefficient at the largest shift $2^b-1$ in degree b is $r_b$, since a positive s yields a smaller shift. So $r_b\ge0$. Conversely (1) gives an admissible E and nonnegative A. For integral E the recurrence gives integral r, and the convolution with constant term one gives $r_b,e_s\le1$. This proves the classification.

To see the recoding, work on cycles in the alphabet $U(1+A)$, allowing zero-length gaps. Choose pairs $(b_i,s_i)$ at each of p odd sites. Up to cyclic rotation the underlying affine word is
$$
         \prod_{i\bmod p} U W^{b_i}\widehat W^{s_i}
             \ \sim\ \prod_{i\bmod p} U W^{s_{i-1}+b_i}.
$$
This follows by $\widehat W^s U=U W^s$. It preserves all clocks and the numerator orbit of AFFINE (4). Write the first product as $B D$ with $D=\widehat W^{s_{p-1}}$. The second product is $D B$. A fixed point x of $B D$ gives the fixed point $B(x)$ of $D B$, and $D$ is the reverse map between these two fixed points. Integrality in both directions follows by clearing the powers of two as in AFFINE. For every fixed list of physical gaps $l_i$ the total weight of its recodings is
$$
            \prod_i \left(\sum_{b_i+s_{i-1}=l_i}r_{b_i}e_{s_{i-1}}\right)
                 =1.
$$
In the integral case there is exactly one recoding. The K alphabet groups successive odd steps through the next nonempty transformed gap, recovering the same circular data with those groups marked.

## 5. The first sign

For the unique A with all shifts prime to three, L comes from the negative tree of AFFINE §2. In grade five, $m=22\in P_5$ contributes to L since it is $1\bmod3$. Its path is $22,11,16,8,4,2,1$. The shift 21 differs from $2^5-1$. Thus nonnegativity has to fail by grade six. In fact the product with $A_1$ would put 54 in $P_6$, which is impossible by (3). The actual coefficient of shift 53 in $A_6$ is $-1$, with positivity through grade five as listed in AFFINE. This identifies the obstruction before enumerating high grades. The argument depends on the prescribed support of E and does not classify unrestricted matrix conjugacies.
## 6. The sign survives every positive power and the full inverse

In the trit-normalized alphabet of AFFINE §2 take any $h\ge1$. In **both** $K^h$ and $(1-K)^{-1}$ the affine map
$$
                        x\longmapsto 2+\frac{3^h}{2^{2h+5}}(x-50)
$$
has coefficient $-1$ at $o^h v^{h+5}$. This also gives actual entries above any fixed lower cutoff on the row indices, including deleting the standard index 2. In particular neither taking a long power nor summing over **all** depths at fixed clocks restores nonnegativity.

Here are the complete rows on the small set used to prove this. Write $(d,i,j)$ for $o^i v^j$ in column d and put the sign outside the triple. Only even indices prime to three are retained.

| Input | Terms |
|---|---|
| 50 | $(38,1,1)$, $(10,1,3)$, $-(2,1,6)$ |
| 38 | none |
| 10 | $(8,1,1)$ |
| 8 | $(14,3,1)$, $(4,3,3)$ |
| 14 | none |
| 4 | $(2,1,2)$ |
| 2 | $(2,1,1)$ |

To check the table only the first six shift lists of AFFINE are needed. Require $1\le i\le v_2(x)$, then test $(3/2)^i x+w=2^j d$. A grade at least seven is impossible since $(3/2)^i x\le75$ on these rows and $0<w<2^j$. From 50 there are two first arrivals at 2. Their clocks are $(1,6)$ with sign minus and $(6,9)$ with sign plus. Repeating the loop preserves $j-i$, so the requested clocks select only the first, with $h-1$ loops.

This calculation determines the **formal affine coefficient**. Indeed all terms of those clocks have the same slope, so the affine map is specified by its value at 50. Any term taking 50 to 2 is seen by the table, since integrality propagates backwards, each intermediate input to U is even, and every output in a K step is prime to three. Now replace the input by
$$
              x=50+2^{2h+5}t,\qquad d=2+3^h t
$$
for any positive multiple t of six. The contributing word is integral throughout, by the same denominator argument. All its intermediate values tend to infinity with t. For a fixed cutoff take t sufficiently large. No other map with those clocks can take x to d, by equality of slope. This proves the assertion with the cutoff as well. For the specialization $o=v$ the same negative entry persists for sufficiently large t depending on h, since only finitely many affine maps of total length $2h+5$ exist and maps with different odd counts intersect the displayed line at most once.

[positive_check.py](positive_check.py) checks the small rows, a range of lifts, and (3) directly on negative first visits.
