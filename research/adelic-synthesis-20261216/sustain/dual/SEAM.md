# Gluing growing-rank local lifts through branch discrepancies

**PROPOSED theorem.** We strengthen [Local](LOCAL.md) to growing slice rank, with errors and unrelated prime powers. The decisive point is that a short interval where the parity differs from a periodic model produces a triangular matrix whose diagonal is the **same return defect** times powers of two and three. Its last Smith order controls that defect even at high powers of small primes. We only have to compare two defects at a time. The final ordinary-launch deduction uses the fixed-dimensional p-adic Subspace Theorem through [Compression](../bridge/COMPRESSION.md). All steps up to that deduction are elementary.

## 1. Statement

Write $N=3n-3$, use positive shortcut states $x_t$ with $x_0=X$, and let $u_t=x_t\bmod2$,
$$
   2x_{t+1}=3^{u_t}x_t+u_t,\qquad A(i,j,k)=x_{i+j+k},\quad 0\le i,j,k<n.
$$
Take one precision $p^{a_p}$ at each prime in a finite list, total weight
$W=\sum_p a_p\log p\ge\eta N$ for fixed $\eta>0$. Use any fit of slice rank at most r at each prime in the models of [Budget §1](../../BUDGET.md), with completely unrelated failures, and set $\epsilon=W^{-1}\sum_p a_p(\log p)\epsilon_p$. Assume $r\ge1$.

If $X\to\infty$, $N/\log_2 X\to c>1$ finite, and the states stay at or above X through date N, then
$$
             \boxed{\qquad r\gg_{c,\eta}
                      \min\{N^{1/4},\,\epsilon^{-1/16}\} .\qquad} \tag{1}
$$
Omit the second term for exact fits. The weaker assumption (2) of Local also suffices. In particular (1) holds at every sufficiently high future minimum on a fixed escaping orbit. It is an individual result for **each** modulus of exponential size, including powers of two and three. There is no positive-density assumption about the primes.

The proof is by contradiction along a sequence on which the ratio to the proposed lower bound tends to zero. Enlarge the rank cap to integers R tending to infinity with
$$
                r\le R,\qquad R^4=o(N),\qquad R^{16}\epsilon=o(1).
                                                                    \tag{2}
$$
All limits below refer to this sequence. Constants in intermediate bounds may depend on $\eta$. The proof also gives a structural conclusion before invoking the floor, in §6.

## 2. A common algebraic seed on each local cube

Give every cell its failure probability for the prime distribution $a_p\log p/W$. Call it unusable if that cost exceeds $\zeta=10^{-6}(R+1)^{-4}$. The global unusable fraction is $O(R^4\epsilon)$. Set
$$
             m=\lfloor\kappa N/R^2\rfloor
$$
for a sufficiently small constant $\kappa>0$ depending only on $\eta$. We have $m/R^2\to\infty$, $m/N\to0$. On **every** consecutive m-subcube the unusable fraction is at most
$$
                    O_\kappa(R^{10}\epsilon)=o(R^{-6}).            \tag{3}
$$

Fix such a subcube at offset sum s. As in [Local §2](LOCAL.md) evolve the true affine word on it from one indeterminate seed. Use lag lists of length $l=R+1$ with any common nonzero step on the first two legs, and any l third coordinates. On wholly usable boxes take all l-square sum-row minors, multiplying each entry by $2^{3m}$ before taking determinants. Each resulting integer polynomial has degree $\le l$ and log coefficient bound $O(lm+l\log l)$. If no common complex zero exists, the shifted-polynomial minor construction there gives a nonzero integer combination of at most $2l+1$ shifted polynomials equal to an integer D with
$$
                     \log|D|\le C_0 R^2m
$$
for an absolute $C_0$. Indeed the coefficient matrix has size at most $2l+1$ and the factorial from expansion costs $O(l\log l)$. The participating cells have total failure probability at most $(2l+1)l^3\zeta<1/8$. Evaluation at $x_s$ gives $\log|D|\ge7W/8$ by the sum-row factorization of Budget §2. Take $C_0\kappa<\eta/2$. Thus a common complex seed exists on this cube.

The resulting path Y uses the actual affine branches. Its sum-row matrices on usable arithmetic lag lists and any number of wholly usable columns have rank at most R. Applying the argument of [Local §3](LOCAL.md) with the quantitative bounds of [Rigidity §§2–3](../../RIGIDITY.md) gives, on the translated interval
$$
                 I_s=s+[m/8,3m/4],
$$
a two-sided sequence Z of invertible shift dimension at most R agreeing with Y outside
$$
                         E=o(m/R^2)
$$
dates. We use global date indices and round intervals inward. In detail, (3) multiplied by $O(R^4 m)$ gives this bound. The sparse test needs only the sum-row matrix bound because its derived columns are obtained by a single third-leg operation on the union of the usable columns. All these estimates are uniform in s, including when the order drops or the reconstructed sequence is zero.

## 3. Periodic words of small reference height glue

There is a run of $(R+1)(R+2)/2+1$ agreements inside $I_s$ since $m/R^2\to\infty$ and $E=o(m/R^2)$. Hence the quadratic branch identity holds for Z everywhere by its symmetric-square recurrence. By [Continuation §1](../../powers/CONTINUATION.md) a periodic word v can be chosen giving the affine branches of Z. We need no numerical bound on its period.

Write P for one period, q for its ones and $A_0=3^q/2^P\ne1$. The unique rational periodic reference b following v is
$$
                         b=(S^P-A_0)Z/(1-A_0),
$$
where S shifts by one. It is the sequence of fixed points of the one-period affine maps. Thus it has shift dimension at most R. By [Lifting §4](../bridge/LIFTING.md) each $b_t$ is 2-integral of logarithmic rational height at most $R\log 6$. The argument uses only the shift dimension and the rationality of b, so complex Z is allowed. It includes $b=0$ for the all-zero reference.

By [Return §2](RETURN.md) on the smaller interval
$$
                          J_s=s+[m/4,5m/8]
$$
the bits of v and the true bits differ only inside one interval of length
$$
                       o(m/R).                                   \tag{4}
$$
In fact the bounds are $E+O(1+\log(E+1))$ between the first and last agreements in $I_s$, which cover $J_s$. If there is a wrong bit in $J_s$, then $Z\ne b$. Otherwise Z would be 2-integral at every date and could not have the first split described by Return (1). A wrong bit while Y and Z differ also requires such a split after the first agreement.

All the periodic references from these cubes coincide as globally indexed two-sided sequences. For adjacent offsets the $J_s$ overlap on an interval of length $\gg m$. Removing the two intervals in (4) leaves a run of $\gg m$ equal reference bits. If two rational references share h bits, the difference of their initial values has 2-order at least h by the affine identity and 2-integral endpoints. A nonzero such difference has numerator at most $2\cdot6^{2R}$ in absolute value when written over the product of the denominators. Here $h\asymp m$ and $h/R\to\infty$, so the values coincide. The next branch on a 2-integral rational is unique if its output is to be 2-integral. This gives equality in the future and, by periodicity, also in the past. All integer s from 0 through $3(n-m)$ are available. Chaining gives one b and one v. There is no accumulation of approximate errors in this step.

## 4. A short discrepancy creates an integer witness

Work away from the two ends, on $[3m,N-3m]$. A wrong bit here can be centered inside some $J_s$ at distance at least $m/8$ from its endpoints. In this $J_s$ the whole discrepancy is in a short interval by (4). Write $[a,b')$ for the smallest interval containing its wrong bits. In particular a is a split of the **words**. Its length $D_0=b'-a$ is $o(m/R)$ and on either side there is a buffer of at least $m/9$ correct bits. We allow the short interval to cross the boundary of $[3m,N-3m]$.

Start at the actual integer $x_a$. Subtract the endpoint under v from that under the true word and clear $2^{D_0}$. The result is
$$
               D=A_1 x_a-B_1,\qquad
               |A_1|,|B_1|\le3^{D_0},\quad B_1\ \text{odd},
                                                                    \tag{5}
$$
with $A_1$ a difference of two powers of three, both odd (allow exponent zero). In particular D is odd and nonzero. In the right buffer the difference from the continuation using v is precisely
$$
                         2^{a-t}3^{q(b',t)}D                     \tag{6}
$$
at date t, where $q(b',t)$ counts template ones from $b'$ through $t-1$.

We need a **single short recurrence for all trajectories using v**, including arbitrary initial values. On this cube $Z\ne b$. Thus $Z-b$ is a nonzero homogeneous solution $L_{t+1}=3^{v_t}L_t/2$ and is nowhere zero. It belongs to the shift span of Z. Dividing by its value at one date gives a rational homogeneous trajectory L. All trajectories of v are $b+\gamma L$. The minimal polynomial for b divides $T^P-1$, that for L divides $T^P-A_0$, and both have degrees at most R over the rationals, since rational sequences have the same finite shift dimension over $\mathbb C$. Use the product polynomial F, monic of degree $d\le2R$. For the L factor of degree e, its substitution $2^e F_L(T/2)$ divides $T^P-3^q$ and is monic integral. The corresponding substitution on the b factor is also integral. Thus $2^d F(T/2)$ is monic integral. This includes the unit polynomial for a zero component.

For any integer $h\ge d$ reduce $T^h$ modulo this last polynomial. Applied to $2^t$ times a reference trajectory it gives integers $c_j$ such that
$$
                     f(t)=2^h x_{t+h}-\sum_{j=0}^{d-1} c_j x_{t+j}
                                                                    \tag{7}
$$
vanishes on any uninterrupted v-trajectory. Explicitly, $c_j$ is $2^j$ times the degree-j coefficient of the remainder. In particular the coefficients are integral even at two. They need not have small real size. If $t,\ldots,t+d-1$ are in the left buffer and $t+h$ is in the right buffer then
$$
                        f(t)=2^{a-t}3^{q(b',t+h)}D.               \tag{8}
$$

## 5. The last Smith order charges the whole defect

Take $h=\lfloor m/20\rfloor$ and $Q=\lfloor m/(1000l)\rfloor$, so $D_0=o(Q)$, $d=o(m)$, $Q\to\infty$. Choose initial offsets i,j,k in the m-cube such that
$$
              t_0=s+i+j+k,\qquad b'\le t_0+h\le b'+Q/2 .
$$
Use the two lists $i+Qu,j+Qv$ for $0\le u,v<l$ and third positions $k-2Qw$ for $0\le w<l$, with every third-leg shift in (7). There are $\gg m^2Q$ possible triples with all these positions valid. Indeed $a-s$ lies between $m/4$ and $5m/8$ with ample margins, and the target sums after subtracting h lie between $.19m$ and $.60m$ for large m. Splitting each sum nearly equally and varying two coordinates by at most $m/200$ suffices.

We may choose the triples with every participating cell usable. For any of at most $l^3(d+1)$ positions, translating the starting triple is injective. The excluded proportion is bounded by
$$
                      O(l^3(d+1)m/Q)\,o(R^{-6})=o(1)
$$
using (3). On the resulting box, the union of failed-prime events has weight at most $l^3(d+1)\zeta W<W/16$.

Read the derived l-square matrix in (7) on equal lag positions $u=v$ against w. Its base dates are $t=t_0+2Q(u-w)$. They and the first d dates starting there are in the left buffer. If $u<w$, then $t+h<a$, so the entry is zero. If $u\ge w$ it is given by (8). Thus the matrix is $D B$ with B integral triangular and
$$
             |\det B|=2^\alpha3^\beta,\qquad
                        \alpha+\beta=O(lm).                     \tag{9}
$$
Both buffers have more than enough length since $2Ql\le m/500$.

For each wholly successful prime the original sum-row matrix modulo $p^{a_p}$ factors through at most $R=l-1$ coordinates. This holds on the union of all shifted third positions. Restricting rows and applying (7) preserves the factorization. Thus at least one Smith order of $D B$ is $\ge a_p$ by [Profile §3](../../PROFILE.md). Its largest order is at most $v_p(D)+v_p(\det B)$. Therefore
$$
                \sum_p\min\{a_p,v_p(D)\}\log p
                    \ge (15/16) W-O(lm).                         \tag{10}
$$
The loss $O(lm)=o(N)$ includes all effects of 2 and 3. Using just the valuation of the determinant of $DB$ without taking the last Smith order would lose a factor l.

## 6. Boundedly many intervals, then the launch obstruction

Take two wrong dates in $[3m,N-3m]$ separated by at least $m/8$ and at most $\rho N$ for some sufficiently small fixed $\rho=\rho(\eta)>0$. Their two intervals from §4 are disjoint, with starts at distance $h_0$ in $[m/9,2\rho N]$. By (10), the two D values have a common divisor of log at least $(7/8)W-o(N)$, by taking the smaller retained depth at each prime. The divisor is odd. Choose $\rho$ so small that the size hypothesis in [Return §3](RETURN.md) holds for these two short intervals and distance $h_0$. The transport between starts is the **actual** word, regardless of any other discrepancies in between. Formula (2) there forces the second interval to have length at least $2^{h_0-1}$, impossible. If either $A_1$ vanishes the same modular test is already impossible by (5) and size.

Partition the central date range into $O_\eta(1)$ consecutive intervals of length at most $\rho N$. Within each the wrong bits have diameter less than $m/8$. The two outer margins have combined length $O(m)$ as well. Consequently:

**Structural conclusion, without any floor or launch hypothesis.** Under (2) and $W\ge\eta N$, the actual bit word agrees with a single periodic affine reference of height $O(R)$ at every phase except on boundedly many intervals of total length $O_\eta(m)=o(N)$. Here (2) refers to the rank and error condition in this note. No bound on the period itself is required.

Use this reference on the remaining intervals and use $0\mapsto C/2^j$ on an exceptional interval of length j. There are boundedly many pieces with total endpoint log height $O_\eta(m+R)=o(N)$. This contradicts [Compression §2](../bridge/COMPRESSION.md) for the stated ordinary launch under the floor, or under Local (2). This proves (1).

This does not exclude escape. It rules out simultaneous cheap approximations as soon as their total precision is linear, in a regime where height alone allows a linear budget. One still needs a reason for failure of descent to produce such approximations, or a different contradiction.
