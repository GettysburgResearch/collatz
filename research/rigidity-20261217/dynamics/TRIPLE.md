# Three prime powers in the Fourier spectrum of a positive cycle

**PROPOSED written theorem.** Fix an odd integer \(c>0\) and the shortcut
\[
        T_c(x)=
        \begin{cases}x/2&x\text{ even},\\ (3x+c)/2&x\text{ odd}.\end{cases}
\]
Let \(x_t\) run round a primitive positive integer cycle of length M, with H odd departures. A clock \(p^{v_p(M)}\) is the full power of a prime \(p\mid M\). Call several clocks joint if some nonzero Fourier coefficient of the heights \(x_t\) has frequency of order divisible by all of them.

For any three distinct primes \(p_1,p_2,p_3\mid M\), put \(P=p_1p_2p_3\). Then
\[
 \boxed{\quad P\nmid H\ \Longrightarrow\
           \text{the three clocks are joint}.\quad}                 \tag{1}
\]
In particular **every triple is joint when \(\gcd(M,H)\) has at most two distinct prime divisors**. We also give an exact classification in the other case. Missing triples require balanced blocks of parity words with a very restricted dependence on the three coordinates. Both possible patterns occur on actual cycles for \(3x+c\), as checked below. We do not exclude them here for \(c=1\).

This addresses the global question after the pointwise counterexample of [Three Clock](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/CYCLE_THREE_CLOCK.md). The pair theorem in [Cycle](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/CYCLE.md) is useful background. The proof here is elementary.

## 1. Full grids and cubes

Let \(h_i=M/p_i\). Nonjointness is equivalent to
\[
                 (S^{h_1}-1)(S^{h_2}-1)(S^{h_3}-1)x=0           \tag{2}
\]
where S shifts the date forward by one. Indeed on each Fourier mode the i-th factor vanishes exactly when the order omits some power of \(p_i\). Write
\[
 u_t=x_t\bmod2,\quad Y_t=2x_t+c,\qquad
                    2Y_{t+1}=3^{u_t}Y_t+c .
\]
Assume (2). It holds for Y and hence for the pointwise product \(uY\), by \(3^{u_t}=1+2u_t\).

At each t arrange the dates \(t+\sum_i z_i h_i\) on the full grid with \(z_i\in\mathbb Z/p_i\). All are distinct modulo M. Pick two values in each coordinate and call the eight resulting entries a cube, with \(v\in\mathbb F_2^3\) recording the choices. Every such cube has zero alternating sums for Y and \(uY\), since each difference with step a multiple of \(h_i\) factors through the difference in (2). The sums have signs
\(\chi_w(v)=(-1)^{w\cdot v}\), \(w=(1,1,1)\).

Every cube has 0, 4 or 8 odd states. Indeed Y is odd, and two terms cannot balance because all entries are distinct and positive. Apply this to both \(uY\) and \((1-u)Y\). With four odd states, their signs must split two and two. All four Y values there are \(2+c\bmod4\), and all have the same sign as real numbers. Thus the alternating sum of u is zero as an integer too.

In fact **every two-dimensional face in the full grid has even parity sum**. Fix a two-by-two square perpendicular to an axis of odd prime size. At different levels on that axis, the weights of the squares sum in pairs to multiples of four by the preceding paragraph. There are at least three levels, so each weight is even. The only remaining case has an axis of size two. The even-face conclusions already proved imply that the parity difference along that axis is constant modulo two. If it is one, the two opposite squares are complements, so the vanishing alternating sum of u forces each square to have vanishing alternating sum. If it is zero, subtract the two Y squares to obtain four nonzero entries D. These and their products with the common u square have zero alternating sum. An odd weight for that square would isolate a nonzero entry of D, impossible.

Consequently on the full grid, u is an exclusive-or of one binary function on each coordinate. Indeed the parity change between two values of a coordinate is independent of the remaining ones, by the even faces. At most two functions are nonconstant since otherwise a cube can be chosen with all three changing, contradicting the zero alternating sum of u.

## 2. A fixed cube over time

Keep one choice of the cube and let t advance by one. At each t, for a sign \(\sigma_t\) and a label \(k_t\in\mathbb F_2^3\),
\[
                 (-1)^{u_t(v)}=\sigma_t\chi_{k_t}(v),
         \qquad \chi_k(v)=(-1)^{k\cdot v},\qquad k_t\ne w .
\]
The nonzero labels span the three-dimensional space. Otherwise two vertices would have identical infinite parity words, whereas two integers of the same first n parities differ by a multiple of \(2^n\) by the recurrence. More precisely, whenever two vertices first differ in parity after s steps,
\[
                       v_2(Y_t(v)-Y_t(v'))=1+s .                \tag{3}
\]
At the first disagreement the difference of the x values is odd, and all earlier steps multiplied that difference by \(1/2\) or \(3/2\).

Use Walsh coefficients, writing \(Y_t=\sum_j y_j\chi_j\) on this cube. They are rational and \(y_w=0\). The step at label k gives
\[
           y_j'=y_j-\tfrac12\sigma_t y_{j+k}
                         +\tfrac c2{\bf1}_{j=0}.
\]
In particular \(y_{w+k}=0\) both before and after a nonzero label k. Zero labels preserve all zeros of nonconstant coefficients.

Ignoring zero labels, partition the cyclic sequence into maximal runs of a single nonzero label a. Include the intervening zero labels and any trailing zeros up to the next nonzero label. Denote the total length by L. Write \(N_+,N_-\) for the number of odd departures in that run at vertices with \(\chi_a=+1,-1\), respectively. The **imbalance** is \(\delta=N_+-N_-\). Over a complete run we have
\[
 \begin{gathered}
        Y'=(A+B\chi_a)Y+C+D\chi_a,\qquad
        A\pm B=3^{N_\pm}/2^L,\qquad A>0,\\
                   \tau=B/A=(3^\delta-1)/(3^\delta+1).
 \end{gathered}                                                 \tag{4}
\]
Here \(\tau=0\) when \(\delta=0\). Otherwise
\[
         v_2(\tau)=
         \begin{cases}-1&\delta\text{ odd},\\
                       1+v_2(\delta)&\delta\text{ even}.
         \end{cases}                                           \tag{5}
\]
For odd positive exponents use reduction modulo eight. For positive even exponents first square an odd power, then use that each further squaring increases the order of the difference from one by one. Negating the exponent negates \(\tau\).

We prove two facts.

1. There are just three nonzero labels. They are a basis with sum w.
2. Every run has zero imbalance.

## 3. Adjacent runs

Take consecutive distinct nonzero labels a then b and work at the start of the b run. They cannot satisfy \(a+b=w\). Otherwise the vanishing coefficients \(y_w,y_b\) imply zero alternating sum for Y on the four vertices with fixed \(\chi_a\), using signs \(\chi_w\). On this face the two sides have opposite x parities by the current b label. The pair on each side consists of two vertices with a common difference vector in \(\mathbb F_2^3\). The first disagreement times within both pairs are identical, by the affine parity description at every future step, so the two within-pair differences of x have the same order \(s\ge1\) at two by (3). But
\[
             X_1+X_2=X_3+X_4,\qquad
              2(X_1-X_3)=(X_1-X_2)-(X_3-X_4)
\]
for the four x values. The right side is divisible by \(2^{s+1}\) while the left has order one.

Thus \(d=w+a+b\) completes a,b to a basis. At this switch the absence of \(w,w+a,w+b\) gives
\[
            Y=y_0+y_a\chi_a+y_b\chi_b+y_d\chi_d+h\chi_{a+b}.
                                                                  \tag{6}
\]
In particular \(y_d\ne0\) by distinctness. Equation (3) applied to pairs differing just in \(\chi_b\), or just in \(\chi_a\), gives
\[
             v_2(y_b\pm h)=0,\qquad v_2(y_a\pm h)=s ,
                                                                  \tag{7}
\]
where s is the time until a label first uses a in this basis.

Let L be the length of this b run and use A,B from (4) for it. The next nonzero label distinct from b cannot be \(a+b\), for that would require \(y'_d=0\), whereas \(y'_d=A y_d\). It also cannot be \(w+b\) by the first argument above. Three possibilities remain.

* If the next run has label a, we require \(y'_{b+d}=B y_d=0\), so this b run is balanced. Thus \(s=L\ge2\).
* If the next run has label d, we require \(A h+B y_a=0\) and \(s\ge L+1\).
* If the next run has label \(b+d=w+a\), we require \(A y_a+B h=0\) and \(s\ge L+1\).

In every case (7) gives \(v_2(h)\ge1\) by subtraction, with the convention \(v_2(0)=+\infty\). Thus \(v_2(y_b)=0\). We have in fact
\[
                         v_2(h)\ge L+1 .                         \tag{8}
\]
For the first case the coefficient at the next switch is \(Ah\), with \(v_2(A)=-L\), and has valuation at least one by the argument just given for all switches. For the last two cases either \(h=0\) or \(v_2(h)\ne v_2(y_a)\), by (5) and the displayed equations, including the possibility \(y_a=0\). Then (7) gives the result.

The label immediately preceding the a run cannot be \(w+b\). Indeed it would force the coefficient at b to be zero at the start of the a run. Under (4) for a this implies \(y_b=\tau_a h\) at our switch. This contradicts (8), \(v_2(y_b)=0\) and (5). Applying this conclusion at every switch excludes the last of the three cases above. Therefore after a,b the next run has label a or \(w+a+b\). Since the labels span, they are exactly the basis \(\{a,b,d\}\) with sum w.

## 4. Strict descent for an unbalanced run

Suppose some run is unbalanced and choose such a run of smallest length \(L_a\). Call its label a and the following one b. Its preceding label is d, since a run between two equal labels was proved balanced in §3. At its start the coefficient at \(a+b=w+d\) vanishes. At its end (4) therefore gives
\[
               h=\tau_a y_b\ne0,\qquad
                     v_2(h)=1+v_2(\delta_a).
\]
Here (8) excludes odd imbalance and we used \(v_2(y_b)=0\).

Continue up to the next run with label d. All intervening runs except the last are between equal labels, hence balanced. They multiply h by factors of valuation minus their length. At the start of the last intervening run, the coefficient at \(a+b\) remains nonzero and has valuation at most \(1+v_2(\delta_a)\). It must vanish at the end of that run, so the last intervening run is unbalanced. By (8) applied at its start, its length is at most
\[
                     v_2(\delta_a)<|\delta_a|\le L_a ,
\]
a contradiction. This proves both facts of §2.

## 5. Full-grid classification and the clock divisibility

Put \(L=M/P\). We refer to a time t together with its full grid in §1 as a phase. At \(t+L\) the grid is translated in the three coordinates by fixed nonzero amounts. This follows by the Chinese remainder theorem, since the shifts \(h_i\) have the three distinct prime orders \(p_i\) and generate the multiples of L modulo M.

The following are the only two possibilities, up to renumbering coordinates. In both cases there is a partition of phases repeated every L steps into blocks. **Each block has the same number of odd departures at all grid points.**

* In the first pattern, on each block every parity function is constant or depends just on one coordinate fixed for the entire block. The coordinate can change between blocks.
* In the second pattern \(p_1=2\). On each block a fixed \(j\in\{2,3\}\) may be chosen so that every nonconstant parity function has the form
  \[
                        z_1\mathbin{\oplus} f_t(z_j)
  \]
  with \(\oplus\) addition modulo two. A constant \(f_t\) is allowed. Such a block must additionally satisfy the cube balance test below.

The precise test in the second pattern is as follows. On every cube, ignore the constant parities. Write the remaining functions as affine linear functions of the cube bits. Every maximal run of one fixed nonzero linear part must contain as many choices of constant coefficient zero as one. This condition holds by §§2–4. It is also automatic in the first pattern from the block description. Indeed a block with only one possible varying coordinate restricts to a single nonzero label apart from constant phases, and its count is balanced.

To prove the description, take any fixed nonzero spacing on each coordinate and allow the starting vertex of the cube to vary. The set of its nonzero labels over all dates is independent of that vertex, since a translation of the grid is a time shift. On each nonconstant axis of a phase we can realize a change of the corresponding binary function over the prescribed spacing by some choice of origin, by primality. On any odd axis we can also realize no change, since the function cannot alternate on an odd cycle.

If any phase depends on two coordinates, one must have size two. Otherwise its double label and the two corresponding single labels would all occur, contradicting independence of the three labels in §2. With size two in the first coordinate, such a phase forces both the first single label and one double label using the first coordinate. The sum condition of §2 forces the remaining double label using that coordinate. These same three labels therefore occur for every choice of spacings. Hence every nonconstant phase has the displayed form, by choosing an origin exposing all of its changes. If there are no phases with double dependence we are in the first pattern.

For use in forming the blocks, two nonconstant binary functions on the same finite set admit a pair of arguments on which both change. Indeed otherwise the pairs of output bits could have no two opposite corners of a binary square, hence one coordinate would be constant.

**First pattern.** Ignore constant phases and take maximal runs of dependence on one fixed coordinate. All three coordinates have to occur, by the cube spanning assertion. For an arbitrary pair on the coordinate of a run, choose pairs on the remaining coordinates exposing the nonconstant phase immediately before and immediately after that run. If those two depend on the same coordinate, use the preceding observation. On this cube any nonconstant labels in the run form a whole run between two different-from-it labels, so the counts on the chosen pair agree. If the restriction is constant throughout they also agree. The pair was arbitrary and the block depends on no other coordinates. This proves balance on the full grid.

**Second pattern.** Ignore constant phases again. Call phases with only the first coordinate active central, and call the remaining phases type 2 or type 3 according to the other coordinate. Both types must occur. Every maximal central run is balanced, since we can choose the pairs on coordinates 2 and 3 exposing the two neighboring types as doubles, using the same observation if needed. On the resulting cube the central run is a whole run of the first single label.

Now take a maximal sequence of phases of type 2 after ignoring central phases as well. Include all the central phases between the two type 3 phases bracketing it. Choose an arbitrary pair on coordinate 2 and a pair on coordinate 3 exposing the two bracketing phases as doubles. Between these brackets the labels are just the first single and the first double using coordinate 2. They consist of complete runs, each balanced by §4. Thus the total count is independent of coordinate 1 and of the chosen pair on coordinate 2. It does not depend on coordinate 3. Remove the central runs at either end, already proved balanced. The same argument applies with 2 and 3 exchanged. This gives the claimed partition, using separate blocks for the remaining central runs.

In both patterns the cuts repeat at spacing L, since the types are invariant under translation of the full grid. Constant phases can be included with preceding blocks. Choose a period between two such cuts at distance L. Its total number of odd departures is the same at all grid points. The P successive copies of this period are translations of it, proving \(P\mid H\) and hence (1).

Conversely the two patterns with the indicated balance imply (2). On any cube the nonzero labels lie in a fixed basis with sum w. Its runs are balanced. From a switch, the complete-period action on Y is
\[
                 Y\longmapsto (3^H/2^M)Y+
                    E_0+\sum_{j\ \mathrm{in\ the\ basis}}E_j\chi_j
\]
by (4). As \(3^H\ne2^M\), the periodic Y is a linear combination of the constant and the three characters at this switch. Inside a run, (4) applied to a partial run introduces at most products of two basis characters. The coefficient at w is always zero. This proves the converse.

## 6. Examples and consequences

If P divides H as above then \(L\ge4\). In fact in the first pattern at least three full-grid runs are needed in a period of phases and each must contain at least two nonconstant phases. In the second, blocks of both types are needed, with at least two nonconstant phases each since the first coordinate always toggles. The same argument gives
\[
                 \min(H,M-H)\ge
             \begin{cases}3P&\text{first pattern},\\
                           2P&\text{second pattern}.\end{cases}
\]

[check_triple.py](check_triple.py) verifies two examples with \(p_1,p_2,p_3=2,3,5\). Each row gives an actual primitive positive cycle of the indicated shortcut \(T_c\).

| pattern | c | initial x | M | H |
|---|---:|---:|---:|---:|
| single coordinates | 631740362444191 | 1190023566905567 | 180 | 90 |
| double and single coordinates | 213771625 | 306560617 | 120 | 60 |

For the first example concatenate 30 blocks indexed by \(j=0,\ldots,29\). Each consists of three adjacent bit pairs, in order \(p=2,3,5\), each \(10\) if \(p\mid j\) and \(01\) otherwise. For the second take the two pairs for \(p=3,5\), complementing both pairs on odd j. The check computes the exact cycle, its full period, and the equality (2) independently of the classification. Thus the missing triple is possible even when all 8-point tests are enforced at every translate of the actual path.

For \(c=1\), (1) forces a mode of order M on any primitive cycle with exactly three distinct prime divisors of M and at least one of these primes not dividing H. More generally write \(v_i=\varphi(p_i^{v_{p_i}(M)})\) for all prime divisors of M and r for the number of nonzero Fourier coefficients. Then
\[
        \sum_{\{i,j,k\}:\,p_i p_j p_k\nmid H} v_i v_j v_k
                            \le 5r .
\]
For any single order D covering s full prime powers we have \(\varphi(D)\ge\prod v_i\) over them, with at most one factor equal to one. For \(s\ge4\) the sum of triple products over those powers divided by \(\varphi(D)\) is at most \(\binom{s}{3}/2^{s-4}\le5\), and for \(s=3\) it is at most one. A rational height word with a nonzero coefficient at order D has all \(\varphi(D)\) such coefficients nonzero by cyclotomic conjugacy. Sum over the orders and use (1).
