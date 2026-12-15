# Integral cancellation and a family of exact cycle formulas

**Proposed elementary theorems.** The synchronization of [SYNCHRONIZED](../algebra/SYNCHRONIZED.md) has a signed lift with an identity already in the algebra of affine maps, **before testing integrality at any endpoint**. It allows changing the entire negative tree. For cycles one can read the answer at each pair of clocks in the resulting signed alphabet, even separately in every multiplicative orbit of the numerator residues. On ordinary inputs there is a finite-prefix equivalence for every such choice. We give explicit coefficients of both signs and an infinite family of choices with only positive coefficients. These identities leave the infinitely many required exclusions open.

## 1. The affine identity

Write products in chronological order, so that $ab$ acts by $b\circ a$. Use integer combinations of the affine maps, and the two central bookkeeping variables $o,v$ for odd and even departures. Define
$$
       U(x)=3x/2,\qquad W(x)=(x+1)/2,\qquad
       B_{j,w}(x)=(x+w)/2^j .
$$
In the shifted variable $x=n+1$ the positive shortcut takes whichever of $U,W$ is integral. We have
$$
   B_{j,w} B_{k,s}=B_{j+k,w+2^j s},\qquad
   B_{j,w} U=U B_{j,3w/2}.
$$
Use formal series with finite sums of maps in each bidegree. Start with **any**
$$
     E=1+\sum_{j\ge1}v^j\sum_{w} e_{j,w}B_{j,w},\qquad
       0<w\le \tfrac23(2^j-1),\quad w\in 2\mathbb Z .
$$
Put
$$
 \begin{split}
 L&=U^{-1} E U,\quad F=(1-vW)^{-1}E,\quad A=L^{-1}F-1,\\
 K&=(1-oU)^{-1}oU A
      =\sum_{i,j\ge1}\sum_w o^i v^j a_j(w)\ U^i B_{j,w}.
 \end{split}                                                        \tag{1}
$$
Conjugation in L simply replaces $w$ by $3w/2$. The coefficients of $A$ are supported on $0<w<2^j$ because the displayed concatenation rule preserves this bound. The signed mass $\sum_w a_j(w)$ equals one for every $j\ge1$, by sending all maps to one. In particular $A_1=B_{1,1}$.

**Identity.** With no specialization of $o,v$ or of the affine maps,
$$
          \boxed{\ E(1-oU)(1-K)F^{-1}=1-oU-vW.\ }                  \tag{2}
$$
Indeed $(1-oU)(1-K)=1-oU L^{-1}F$, while $EU=UL$ and $EF^{-1}=1-vW$.

## 2. The unique choice removing multiples of three

Choose
$$
                 E=1+\sum_{j\ge1} v^j
                        \sum_{m\in P_j,\ m\ {\rm odd}} B_{j,m-1}
$$
with $P_j$ as in [DETOUR](DETOUR.md), the negative tree used in [PR 238, TRANSFORM][T]. Odd $m>1$ here has $(3m-1)/2\in P_j$, hence $3(m-1)/2\le2^j-1$. The even members of $P_j$ are exactly $2P_{j-1}$, so F has **all** $m\in P_j$ with coefficient one. The series L keeps exactly those with $m\equiv1\bmod3$, including the constant term, by the bijection $m\mapsto (2m+1)/3$ to the odd members. Consequently
$$
                A=(1-(L-1)+(L-1)^2-\cdots)(F-L).                  \tag{3}
$$
Every coefficient has numerator $w$ prime to three. The initial factors contribute only shifts divisible by three, and the final factor has unit shift.

This is the **only** E giving this support. In degree j, after all smaller degrees are fixed, $A_j$ is a known combination plus
$$
                  \sum_w e_{j,w}( B_{j,w}-B_{j,3w/2}).
$$
If two choices first differ here, the largest changed w alters the coefficient at $3w/2$, a multiple of three. More constructively, clear each coefficient at a positive multiple r of three in descending order by transferring it to $2r/3$. This is allowed since $2r/3$ is even. One gets the whole negative-tree alphabet without enumerating that tree.

The first lists, writing only shifts and using a minus sign for coefficient $-1$, are
$$
 \{1\},\ \{2\},\ \{5\},\ \{10\},\ \{14\},\
 \{28,29,-53\},\ \{38,58,-106\}.
$$
All shifts themselves are positive. Coefficients need not even be in $\{0,\pm1\}$, for instance $a_{23}(750901)=-2$.

Act on rows indexed by integers $x\ge2$, retaining a map when its output is an integer at least two. This respects products of the maps in (1) apart from the auxiliary $U^{-1}$ which is eliminated before acting. A nonintegral intermediate value has denominator a positive power of two and cannot return to the integers by any of the allowed operations. A value of one cannot return to the retained range either. Thus $U^i B_{j,w}$ can act only if $2^i\mid x$. In (3) the intermediate shifts divisible by three keep the index divisible by three, and the final shift exits it. Restrict to the even indices prime to three, discarding odd outputs since those have no K row. Modulo two this is exactly the weighted recursion of SYNCHRONIZED. Over the integers a path through r internal multiples-of-three factors in (3) carries sign $(-1)^r$.

## 3. Trace separately in every arithmetic orbit

Fix $p,q\ge1$, $n=p+q$, $D=2^n-3^p$. In bidegree $(p,q)$ all maps are of the form
$$
                       x\mapsto(3^p x+C)/2^n .
$$
On the residues modulo $|D|$, let $\Omega$ be any orbit under multiplication by two and three. For a combination of maps of this degree write $[\Omega]$ for the sum of coefficients at $C\bmod |D|\in\Omega$. In particular $[0]$ tests divisibility. When $|D|=1$ there is one orbit. Then
$$
 \boxed{\quad
  \frac1n[\Omega][o^p v^q](oU+vW)^n
    =\sum_{\ell=1}^{\min(p,q)}
           \frac1\ell [\Omega][o^p v^q]K^\ell .
           \quad}                                                    \tag{4}
$$
This holds for **every** choice in §1. The left side uses plain binary words. On the right choose positive compositions $\sum i_r=p,\ \sum j_r=q$ with the same number $\ell$ of parts. Select $w_r$ with weight $a_{j_r}(w_r)$. The numerator to test is
$$
 C=\sum_{r=1}^\ell 2^{\,\sum_{s<r}(i_s+j_s)+i_r}
                           3^{\,\sum_{s>r}i_s} w_r .                \tag{5}
$$
There is no end-state variable in this formula.

**Proof.** In a product of the stated bidegree a cyclic rotation does not change $[\Omega]$. Indeed if the first factor has slope $3^i/2^t$, the numerator after moving it to the end is congruent to $3^i2^{-t} C$ modulo $|D|$ by direct composition. Thus $[\Omega][o^p v^q]$ kills additive commutators. Modulo their linear span the formal logarithm of a product of series with constant term one is the sum of the logarithms. To verify, insert a variable scaling both clocks. The derivative of $\log H$ is $H'H^{-1}$ modulo commutators by cyclic rotation in each power. Use the product rule and integrate coefficientwise in characteristic zero. Apply this to (2). The logarithms of E and F involve only v, and that of $1-oU$ only o, so the mixed-degree terms give (4).

**Positive cycle interpretation.** If $D>0$, the value of (4) at $[0]$ equals
$$
              \sum_{\gamma:\ k(p_\gamma,q_\gamma)=(p,q)}
                           \frac1k ,
$$
where $\gamma$ ranges over primitive positive shortcut cycles, up to rotation, with the indicated odd and even counts and $k\ge1$. Indeed for an ordinary binary word the only fixed point is $C/D>0$. If integral, every intermediate value is integral by the denominator argument. The shifted point one cannot occur in a mixed word, so we have an ordinary positive cycle. A k-fold repetition has $n/k$ distinct words by rotation. Conversely every such cycle contributes those words. For $D<0$ the same test sees the negative integer cycles in the shifted coordinate $x<0$.

One can therefore test **all** nontrivial positive cycles by requiring (4) at $[0]$ to vanish for $0<q<p$ and $D>0$. Indeed an extra positive cycle has $2^n=\prod_{\rm odd\ sites}(3+1/s)<4^p$. The standard cycle has $p=q$. The mixed signs of (5) prevent replacing the signed sum by the mere existence of a word.

[T]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/TRANSFORM.md
## 4. Polynomiality on ordinary inputs for every choice

Use all rows and columns $x\ge2$, including the standard cycle. Simply dropping index 2 inside an arbitrary product would be invalid since $U(2)=3$. Put $R=(1-oU-vW)^{-1}$, $J=(1-K)^{-1}$. By (2),
$$
        (1-ov)J= F^{-1} (1-ov)R E(1-oU),\qquad
        (1-ov)R= F(1-ov)J(1-oU)^{-1} E^{-1}.                       \tag{6}
$$
Thus at each integer $Y\ge2$ the following are equivalent over the integers, or modulo **any** prime.

* All $1\le n<Y$ reach 1.
* Every row of $(1-ov)J$ through Y is a polynomial of finite support in the clocks and output columns.
* The same polynomiality holds with $o=v$, or with $o=1$ and v still formal.

Here we keep the column at 2. For the proof E, F and both inverses have row-finite polynomial actions with no increase of the row index. Indeed their positive v degrees have $0<w<2^j$, so $B_{j,w}(x)-1\le2^{-j}(x-1)$. Also $U$ can be iterated at x at most $v_2(x)$ times and $(1-oU)^{-1}$ has finite rows. These arguments also justify $o=1$ in (6), since a fixed number of W steps has only finitely many intervening U steps and every K step costs at least one v. Hence the corresponding tests on $(1-ov)R$ and $(1-ov)J$ are equivalent through the same Y.

In R each row is the single physical orbit, recording all its times. An orbit reaching the standard cycle has a periodic tail with multiplier $ov$, giving polynomiality after multiplication. Conversely after $o=v$, polynomiality would force equality at times t and $t-2$ for all sufficiently large t. The only such positive orbit tail is the standard cycle. At $o=1$ instead, group an orbit into successive stretches of odd departures followed by one even departure. No stretch is infinite. In shifted coordinates each stretch consists of an even initial value followed by its successive $3/2$ multiples until the first odd value, or a lone odd value. All entries in a stretch are distinct, and its first value is its least. Polynomiality forces the same set in each sufficiently late stretch, hence the same first value. A repeating stretch with a odd departures followed by one even gives $2^{a+1}>3^a$, so $a\le1$. There is no positive all-even cycle, and the single-odd case is the standard cycle. These arguments are valid in every characteristic.

## 5. A positive family

For every subset S of $\{1,2,\ldots\}$ select
$$
       L=\prod_{k\in S}(1+v^{2^k}W^{2^k}),\qquad E=U L U^{-1}.
$$
Each nonconstant term of L is $v^j B_{j,2^j-1}$ with even j, so $3\mid2^j-1$ and E is admissible. Write $j=b+c$ by placing its binary digits in positions in S into c and all other digits into b (the units digit always stays in b). Since
$$
        (1-vW)^{-1}=\prod_{k\ge0}(1+v^{2^k}W^{2^k}),
$$
we get a single positive term at each grade,
$$
       A_j=B_{j,w_j},\qquad
       w_j=2^b-1+2^b\frac{2(2^c-1)}{3}.
$$
This gives different deterministic shifts with exactly the same cycle count (4), now without signs. In a closed word it just moves the selected piece of each run of W across one U, by $W^c U=U B_{c,2(2^c-1)/3}$. The signed normal form of §2 has additional freedom from cancellations. Neither construction supplies an exclusion at all clocks.

## Replay

[affine_check.py](affine_check.py) compares the two ways of computing the signed alphabet, tests the integer lift coefficient at grade 23, and compares the orbit-by-orbit traces in (4) in both slope regimes for several choices in (1). These checks supplement the written arguments.
