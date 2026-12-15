# A polynomial-time expanding subgraph of the actual shortcut

**PROPOSED elementary results.** Fix a rational $1<\lambda<3/2$. There is a proper function $U_\lambda$ on the positive integers and a partial injection obtained by **deleting edges** from the shortcut graph. On each retained edge,
$$
                   U_\lambda(Ty)=\lambda U_\lambda(y).
$$
Evaluation of the function and the deletion decision costs polynomial time in the **bit length** of $y$. Every escaping component of minimum date growth $A>\log_2\lambda$ contains exactly one maximal infinite ray of this graph. Components below the threshold have none, with an exact test at equality. In particular the absence of all such rays, even just for $\lambda=1+1/m$ with integers $m\ge3$, would force $A=0$ on every escape. That exclusion remains **OPEN**.

The proof gives a polynomial-time method of finding the least inverse origin with a prescribed time budget. A version in §4 gives a second family of polynomial-time tests which can work at $A=0$, even if the date minima are very slow but one actual orbit eventually grows at a stretched exponential rate.

## 1. Discounting ordinary size

Use $T(2x)=x,\ T(2x+1)=3x+2$. Define
$$
       (U_\lambda(y),b_\lambda(y))
            =\min_{r\ge0,\ T^r x=y}(\lambda^r x,x)               \tag{1}
$$
in lexicographic order. The winning path is unique since the pair fixes $x,r$. The empty path gives $U_\lambda(y)\le y$, so only $r\le\log_\lambda y$ need be considered. Also
$$
              U_\lambda(y)\ge\tfrac12(y+1)^{\log_{3/2}\lambda}
$$
by $y+1\le(3/2)^r(x+1)$. Thus sublevel sets are finite.

Write $u\to y$ for an actual edge $Tu=y$. Retain it precisely when
$$
  (U_\lambda(y),b_\lambda(y))=(\lambda U_\lambda(u),b_\lambda(u)).
                                                                    \tag{2}
$$
Every prefix of a winner is a winner, since continuing two competitors along the same suffix multiplies their first coordinates by the same factor and leaves the tie rule unchanged. Hence the retained incoming edge at $y$ is exactly the last edge of its winning path, if nonempty. This proves the partial injection statement. Each vertex has a finite backward path terminating at its winning origin. Along a retained path the label $b_\lambda$ is constant and the first coordinate expands strictly.

On an escaping component $C$, assign dates $d(Tx)=d(x)+1$. This is consistent by the common future of any two members and the absence of repeats. All integer dates occur, using even predecessors for the past. Let
$$
        m_j=\min_{x\in C,\ d(x)=j} x,\qquad
        A=\liminf_{j\to\infty}(\log_2 m_j)/j .
$$
Then the exact criterion for an infinite ray in $C$ is attainment of
$$
                       \inf_{x\in C}x\lambda^{-d(x)} .             \tag{3}
$$
Choose the smallest minimizing integer in case of ties. Its entire forward path wins from that start since the discounts at a common target differ from those in (3) only by the same date factor. Conversely, on an infinite ray the fixed label must beat every single $x\in C$, since that $x$ arrives at all sufficiently late targets on the ray. It therefore realizes (3) with the tie rule. This proves uniqueness of the maximal ray. Cyclic components admit no infinite rays by strict expansion. For $A>\log_2\lambda$, the quantity in (3) diverges at both ends of the date axis and hence has a minimum. For $A<\log_2\lambda$ it has infimum zero. This proves the stated threshold, with (3) itself resolving the equality case for a supplied component.

The use of ordinary $x$ here differs from the corrected-height optimization in [LENGTH](LENGTH.md). In particular the test is on the actual terminal integer, and comparison uses the exact affine intercepts.

## 2. Computing the winner in polynomial time

Let $T^r x=y$ be a winner. At each intermediate date $i$ the empty path competes, so $T^i x\ge\lambda^i x$. For $q=Q_r(x)$ odd departures the ordinary product formula gives
$$
     L_{r,q}=\frac{2^r y}{3^q}
       =x\prod_{\substack{i<r\\T^i x\ {\rm odd}}}
                 \left(1+\frac1{3T^i x}\right)
       \le x\exp(B/x),\qquad B=\frac{1}{3(1-\lambda^{-1})}.       \tag{4}
$$
Thus for each possible $(r,q)$ the complete candidate list is contained in
$$
                 [1,B]\ \cup\ [L_{r,q}-2B,L_{r,q}].             \tag{5}
$$
Indeed $e^v\le1+2v$ for $0\le v\le1$. The second interval contains the winner whenever $x\ge B$. There are $O_\lambda((1+\log y)^2)$ pairs to scan, each with only $O_\lambda(1)$ positive integer candidates. Check each by forward iteration, discarding failures, and take the lexicographic minimum (1). All integers including the intermediate ones have $O_\lambda(1+\log y)$ bits and the path lengths are $O_\lambda(1+\log y)$. Comparisons for rational $\lambda$ are exact. This proves bit-polynomial time and linear space in input bits. Equation (2) requires only two such evaluations.

The number of **potential initial labels** up to $H$ surviving $n=\lfloor\log_2 H\rfloor$ successive edges is
$$
                       O_\lambda(H^{H_2(\log_3(2\lambda))}).
$$
Here the initial label must be the initial vertex. Indeed (4) at length $n$ and $T^n x\ge\lambda^n x$ force $Q_n(x)\ge n\log_3(2\lambda)-B/\ln3$. Use the parity bijection and binomial bound of [RAYS](RAYS.md). The exponent tends to zero as $\lambda\uparrow3/2$, still leaving the possibility of a fixed surviving start.

## 3. Least ordinary ancestor with a time cap

For integer $R\ge0$ define
$$
               D_R(y)=\min_{0\le r\le R,\ T^r x=y}(x,r)
$$
again in lexicographic order. This is computable in time polynomial in $R+\log(1+y)$, with that order of space in bits. On the winning path $T^i x\ge x$, since a smaller intermediate site could reach $y$ in the same budget. Thus (4)–(5) apply with $B=R/3$. The number of candidates per $(r,q)$ is $O(1+R)$ and forward checking takes $O(R)$ steps on $O(R+\log(1+y))$ bits. The first-arrival tie rule avoids any issue with periodic targets.

## 4. An alternative at slow date growth

Fix $a\ge1$ integral and write $R(y)=(1+\lfloor\log_2 y\rfloor)^a$. Decode $(x,t)=D_{R(y)}(y)$ and use only vertices with $2t\le R(y)$. Retain an edge $y\to Ty$ between used vertices if the next decoding is $(x,t+1)$. This is a polynomial-time partial injection, since the decoding at the target fixes the predecessor $T^{t-1}x$ when $t>0$. The proper integer $x2^t$ doubles on every retained edge. It has finite sublevel sets since a pair determines at most one vertex.

An infinite ray forces a fixed escaping start $x$. Its decoded times increase by one forever, which excludes periodicity by the first-arrival rule. Every smaller start $v$ in the same component would eventually reach the same targets at times $t+O_v(1)$, fitting the budget $R(y)\ge2t$. Thus $x=m_C=\min C$. Conversely there is exactly one maximal infinite ray for this component if and only if
$$
           R(T^t m_C)\ge 2t\qquad\text{for all large }t.           \tag{6}
$$
Indeed on these dates the least start necessarily wins and there is no repeat. This captures every component having an orbit with $\log_2 T^t x\gg t^\epsilon$ eventually for any fixed $\epsilon>0$, by taking $a>1/\epsilon$ and using eventual meeting. This condition concerns a single actual orbit. It does not require a bound of this form for **all** the date minima.

The test of §4 can omit escapes that spend time at low heights infinitely often. [RAYS](RAYS.md) gives a universal construction with expanding first exits, allowing longer jumps. Neither construction proves extinction.

[check_discount.py](check_discount.py) compares both inverse algorithms with exhaustive incoming trees on bounded examples, checks prefix optimality and verifies the retained edges, with exact rational comparisons.

