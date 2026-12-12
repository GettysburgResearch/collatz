# Separating polynomial observations of a positive-entropy input

**PROPOSED written theorem.** Draw the ordinary bits of
$x\in\mathbb Z_2$, low to high, from any stationary ergodic
binary law $\mu$ with entropy rate $h>0$. Let $P_1,\ldots,P_d$
be nonconstant integral polynomials. Use
$$
 Tz=(3^e z+e)/2,\quad e=z\bmod2,\qquad
 s_i=v_2(P_i'(x)),\qquad Y_{i,t}=T^{t+s_i}P_i(x).
$$
Almost surely the $s_i$ are finite. Partition the indices at
this x by **actual meetings**, i.e.
$$
              i\sim j\quad\Longleftrightarrow\quad
                 Y_{i,t}=Y_{j,t}\text{ for some }t\ge0 .           \tag{1}
$$

We prove two assertions.

* If no two derivatives are proportional, then almost surely the
  joint empirical word law of the ordinary input bits and all the
  output parities converges to the product of $\mu$ and d independent
  fair iid processes. For example this holds for all of
  $x,x^2,\ldots,x^d$. Here the shifts $s_i$ can also be omitted.
* Without any restrictions on the polynomial list, almost surely
  for every $i\not\sim j$, the lower limiting proportion of aligned
  disagreements is **strictly positive**. In particular no pair
  that never meets can have a subsequence with disagreement density
  tending to zero. If two indices meet, they agree at every later date.

The input to the proof is the ordinary-digit assertion of
[TWINS](TWINS.md), including its written sources.
That theorem allows an arbitrary mixture of partitions in a
subsequential limit. We exclude any weight on a copy for
nonproportional derivatives, and full weight on a copy for
proportional derivatives without a meeting. The first step is
to decode common runs backwards. The second uses the number of
bits in sums of output pairs. These arguments concern a random
2-adic source. They do not apply to the eventually zero ordinary
digits of a positive integer.

## 1. Setup and large finite families

Take just two outputs for now. Write $e_t$ for the ordinary
input bit and $f_{i,t}=Y_{i,t}\bmod2$ for the output bits.
A date is mixed if $f_{1,t}\ne f_{2,t}$. Use
$$
 Q_i(t)=\sum_{u<t}f_{i,u},\qquad D_t=Q_2(t)-Q_1(t)
$$
with sums starting at zero. We use binary logarithms and entropy
in bits.

Localize on cylinders on which both $s_i$ and the first $s_i$
parities from $P_i$ are fixed. These cylinders cover almost
surely, since the input has no atoms and the derivatives have
only finitely many roots. On one such cylinder
$$
        Y_{i,0}=(3^{g_i}P_i(x)+c_i)/2^{s_i},\qquad
        V_i(x)=3^{g_i}P_i'(x)/2^{s_i}\ \text{ is a unit}.
$$
Here $g_i,c_i$ are fixed. For sufficiently large t, changing
$x$ by $2^t z$ preserves the first t output bits and changes
$Y_{i,0}$ by
$$
               2^t V_i(x)z \pmod{2^{2t-s_i}} .                   \tag{2}
$$
Indeed expand the integral polynomial. On each prefix cylinder
the shortcut parity map on the next bit is a permutation, by its
odd multiplier after clearing the binary denominator. Consequently
the first n input bits determine both n-bit output words, and
either one of those words determines the input prefix, for n
large, after further fixing a constant number of initial bits.
Also $e_t$ is specified by the earlier input and $f_{1,t}$ for
all sufficiently large t. We fix this initial information throughout.

By TWINS each output has the fair empirical law and every limit
of joint frequencies is a product of $\mu$ with a mixture of the
two output laws, copies and independent fair tapes. The assertion
applies to the whole sequence of prefix lengths. In particular
every such limit has the input independent of the pair.

We detail how to pass from bad subsequences to finite families.
At almost every x, input word frequencies converge to $\mu$ and
$$
           -n^{-1}\log\mu[e_0\ldots e_{n-1}]\longrightarrow h
$$
by the ergodic and Shannon–McMillan–Breiman theorems. Suppose a
bad subsequence of the kind specified below exists with positive
probability. We may localize on a fixed cylinder and fix positive
lower bounds on any strictly positive sample-dependent parameters
in that failure, using countably many choices. The parameters
will concern mass on copies and, where needed, lower mixed density.

For each accuracy $1/j$ require the corresponding finite frequency
conditions through word lengths j, typical input prefix probability
$\le2^{-(h-1/j)n}$, and the specified failure tests. For a mixture
with copy weight bounded below use neighborhoods of the compact
set of such laws. The limsup in n of these events has positive
probability for each j. Hence at arbitrarily large n the event
has probability at least $2^{-\sqrt n}$, by summability of the
latter thresholds. Select one such n per j, tending to infinity
as rapidly as necessary. Project to n-bit input prefixes, retaining
a witness extension for each. This gives a family $\mathcal A_n$
with
$$
                        |\mathcal A_n|\ge2^{hn-o(n)}.              \tag{3}
$$
The witness matters for the nonmeeting condition. All asymptotic
frequency conditions below may be taken uniform on these families,
by this diagonal procedure. One may impose any additional
almost-sure eventual tests used below by the same argument.

For later use, the number of possible input subwords on a
prescribed interval of length l in such a family is at most
$2^{hl+o(n)}$, uniformly in the endpoints. Every subinterval
of length comparable to n has empirical law tending to $\mu$:
otherwise take limits on the interval and its complement. Boundary
errors disappear, and ergodicity makes the stationary decomposition
of $\mu$ trivial. For the count, take the entropy of a uniform
word on the set of distinct subwords. For fixed b partition into
b-blocks, average over the b offsets and apply entropy subadditivity
and concavity. The result is at most l times the entropy of
the empirical b-block law averaged over these words, divided
by b, plus $O(b)$. Send b to infinity. Lengths $o(n)$ need
no estimate. In particular (3) is equality in the exponent.
All these properties remain true on subfamilies still satisfying
(3).

## 2. Bounds for the real carries

For a binary word W of length l and grade q write
$$
 C_W=\sum_{t:W_t=1}2^t3^{q-1-Q_W(t)},\qquad
              Q_W(t)=\sum_{0\le j<t}W_j .
$$
It satisfies $2^l T^l y=3^q y+C_W$ on this parity branch.
At fixed length and grade the carry specifies W by reduction
modulo $2^l$ and the parity bijection.

Write $\gamma=\log_2 3$. On either output define
$$
  H_t=\frac{3^{Q(t)}+C_{[0,t)}}{2^t}
             \le\sum_{j=0}^t 3^{Q(t)-Q(j)} 2^{-(t-j)} .
$$
These are real numbers even when y is purely 2-adic. The fair
empirical law implies
$$
 \max_{t\le n}H_t\le2^{o(n)},\qquad
 \lim_{K\to\infty}\limsup_n \frac{\#\{t<n:H_t>K\}}n=0 .            \tag{4}
$$
For the first statement the fair law is ergodic, so the same
interval argument as in §1 gives $Q(t)=t/2+o(n)$ uniformly,
and $\gamma/2<1$.

For the second choose $1/2<a<a'<1/\gamma$. For a large fixed b
only a small fraction of the sliding b-blocks have grade above
ab, by the fair law. Any interval of length $l\ge C b$ with
grade above $a'l$ contains at least $c l$ of those bad block
starts, where $C,c>0$ depend only on a and $a'$. This follows
by summing the grades of all its b-blocks: each position outside
the two b-end margins occurs b times. The number of t admitting
such an interval ending at t (interval $[t-l,t)$) is at most
$1/c$ times the bad block count. Indeed take the rightmost such
t, charge all endpoints in $(t-l,t]$ to its interval and continue
to the left, using disjoint intervals. Outside these endpoints
the short suffixes in the bound on $H_t$ cost $O_b(1)$, and
the long ones are bounded by a convergent geometric series.
This proves (4) uniformly, first taking n large then b large.

We will also use a grid version. For fixed m let
$$
              L_m(W)=\max(0,\log_2((1+C_W)/2^m))
$$
on m-bit words. Under the fair law its expectation is $o(m)$.
Indeed the normalized maximal prefix deviation tends to zero by
the law of large numbers, the same carry estimate applies, and
$L_m/m$ is bounded. Thus on sliding m-blocks, with m tending to
infinity sufficiently slowly along a diagonal of the families,
the average of $L_m$ is $o(m)$ for both outputs.

## 3. Full synchronization when the derivatives are proportional

Suppose $P_2'/P_1'$ is constant. In the fixed cylinder write
$$
                     A Y_{1,0}-B Y_{2,0}=C
$$
with fixed integers and $AB\ne0$. We first prove that almost
surely on nonmeeting,
$$
  \liminf_{n\to\infty}\frac1n\#\{t<n:f_{1,t}\ne f_{2,t}\}>0 .       \tag{5}
$$
Otherwise take families as in §1 with $o(n)$ mixed dates,
and with nonmeeting witnesses. For $m_t=\min(Q_1(t),Q_2(t))$
put
$$
 \begin{aligned}
 u_t&=A3^{Q_2(t)-m_t},\qquad v_t=B3^{Q_1(t)-m_t},\\
 E_t&=u_t Y_{1,t}-v_t Y_{2,t}\\
    &=2^{-t}\left(3^{Q_1(t)+Q_2(t)-m_t} C
                +u_t C_{1,[0,t)}-v_t C_{2,[0,t)}\right).
 \end{aligned}                                                     \tag{6}
$$
These $E_t$ are ordinary integers: the expression is dyadic and
integral at two. We have
$$
    |E_t|\le (1+|C|)\max(|u_t|,|v_t|)(H_{1,t}+H_{2,t}).
$$
As $|D_t|=o(n)$, giving $E_n$ costs $o(n)$ bits by (4).

Call t bad if some $H_{i,t}>K$ for large fixed K. Mark all mixed
letters with their two bits. In each maximal common run give also
the initial string of bad letters, stopping before its first good
letter, giving lengths as well. Give the length and grade of each
remaining common run. There are $o(n)+1$ runs, so these positions,
lengths and grades cost $o(n)$ bits by the binomial bound and
concavity of the logarithm. The additional common bits given
explicitly cost at most $\delta n$ for any fixed $\delta>0$ by
choosing K large in (4). All exponents and coefficients in (6)
at the cuts are known.

Decode backwards. Across given bits the previous E is specified
by the next one: with $i=f_{1,t}, j=f_{2,t}$,
$$
    2 E_{t+1}=3^{i+j-(m_{t+1}-m_t)} E_t +u_{t+1}i-v_{t+1}j .
$$
In a remaining common run of length l and grade q, the coefficients
$u,v$ are constant. Writing E and $E'$ at its ends, we have
$$
                  2^l E'=3^q E+(u-v) C_W .                        \tag{7}
$$
If $u\ne v$, then
$$
       |u-v|\gg_{A,B}\max(|u|,|v|),\qquad v_3(u-v)=O_{A,B}(1).
$$
Indeed $u/v$ varies over a fixed nonzero rational times integral
powers of three. Outside finitely many exponents the first
inequality is immediate and the second follows from unequal
valuations with the smaller bounded. By the good start, (7)
places $C_W$ in a real interval of length $O_K(3^q)$. It also
fixes $C_W$ modulo $3^{\max(0,q-v_3(u-v))}$. Thus only $O_K(1)$
words are possible, each determining E. Constants may depend on
the fixed cylinder and polynomials.

If $u=v$, this common coefficient has a fixed value, since
$D_t$ is fixed by the equality. By nonmeeting $E\ne0$.
The good start bounds $|E|$ by $O_K(1)$ and (7) implies $2^l\mid E$.
So even giving the whole run costs $O_K(1)$ bits.

This uses at most $\delta n+o_K(n)$ bits altogether to specify the
first output word, hence the input prefix. Taking $\delta<h$
contradicts (3), proving (5).

## 4. Fresh bits in short blocks

Here and in §5 take any two families $\mathcal A_n^{(j)}$,
$j=0,1$, satisfying (3) and the input typicality of §1. Draw
uniformly from each. The following fact concerns each family
separately. For any $\delta>0$ there is a fixed b such that for
large n, at a uniform $0\le t\le n-b$, except with probability
at most $\delta$ over t and the input prefix, no conditional
atom of $e_{[t,t+b)}$ given $e_{[0,t)}$ has mass greater than
$1-h/2$.

To prove this let $H_t^*$ be the entropy of the conditional law
on the realized prefix. By the chain rule
$$
  \sum_{t=0}^{n-b}\mathbb E H_t^* = nb h+o_b(n).
$$
Each single-letter conditional entropy away from the endpoints
occurs b times and the endpoints cost $O(b^2)$. Given small
$\eta>0$, take b large enough that a dictionary of at most
$2^{(h+\eta)b}$ words has $\mu$-probability at least $1-\eta$
by Shannon–McMillan–Breiman. The conditional probability p of
missing the dictionary has average $\le\eta+o(1)$ by empirical
typicality. In every prefix
$$
                  H_t^*\le 1+(h+\eta)b+pb .
$$
On the large-atom event this improves to $1+hb/2$, by first
giving the atom indicator. Comparison of the averaged bounds
gives probability at most $(2/h)(1/b+2\eta+o(1))$, proving
the assertion. We call the complementary prefixes fresh.

## 5. Sums of two-dimensional observations

Let an integer s, possibly varying with n, satisfy $0\le s\le n/2$.
For each input take the pair
$$
         Z(x)=(Y_{1,s},Y_{2,s})\pmod {2^{n-s}} .
$$
Put
$$
          L_i(x)=3^{Q_i(s)} V_i(x),\qquad R(x)=L_2(x)/L_1(x).
$$
Suppose that for an integer $K=o(n)$, $K\ge0$, and a common
integer a, every R in the two families is a modulo $2^K$, and
the two families lie in **opposite** lifts modulo $2^{K+1}$.

For any $\epsilon>0$ one can choose a fixed positive integer r
such that for independent draws, r from each family,
$$
           H\left(\sum_{j=0}^1\sum_{i=1}^r Z(x_{j,i})\right)
                        \ge 2(n-s)-\epsilon n                     \tag{8}
$$
for all large n. The addition is in the product of the indicated
two cyclic groups.

Here are details of the separation argument. On the sum, replace
the second coordinate by the second minus a times the first.
Take its least nonnegative representative and discard its lowest
K bits. Reduce the first coordinate to $n-s-K$ bits too. Denote
the resulting pair by $Z^*$, a deterministic function of the sum.
For a fixed m consider
$$
                  s+K+m+C_0\le t\le n-m-K ,
$$
where $C_0$ exceeds the fixed $s_i$ and the initial cylinder
length. Given all sampled input prefixes through t bits, the low
$t-s$ bits of $Z^*$ are determined. Its next m bits in each
coordinate equal a fixed vector plus a sum of independent input
m-blocks times vectors
$$
          \left(L_1(x),\ (L_2(x)-aL_1(x))/2^K\right)
                        \pmod {2^m}.                            \tag{9}
$$
Indeed (2) and the fixed first s branches on each prefix give,
under an input change $2^t z$,
$$
 Y_{i,s}(x+2^t z)-Y_{i,s}(x)
        \equiv 2^{t-s}L_i(x)z \pmod{2^{2t-s_i-s}} .
$$
This has the required precision even after discarding K bits.
The vector in (9) can be evaluated at any extension of the
prefix since the derivatives agree modulo $2^{m+K}$ and
the branch grades agree. Discarding bits on the aggregate
only introduces a fixed offset for fixed prefixes. Any two
vectors from opposite families have odd determinant, by
the two lift conditions and the unit first coordinates.

To prove (8), choose the freshness error $\delta$ small and b
accordingly in §4. Take m fixed much larger than b. Pair the
r draws from opposite families. On average over t and sampled
prefixes the fraction of pairs with some nonfresh prefix is
at most $4\delta+o(1)$, by restricting to the t-range above.
Thus except on an event of probability at most $8\delta+o(1)$
at least $r/2$ pairs are fresh.

For each such realization use characters of
$G=(\mathbb Z/2^m)^2$. A character nontrivial on $2^bG$ has
a frequency vector not divisible by $2^{m-b}$. In every
fresh pair its dot product with at least one of the vectors
(9) is not divisible by $2^{m-b}$, by invertibility. The
corresponding character of the input block distinguishes
any two block values with different b-bit prefixes. Its
conditional expectation has modulus at most $1-c_{m,h}$
for some positive constant. Indeed two independent draws
have different b-bit prefixes with probability at least
$h/2$ under freshness, and distinct $2^m$-th roots are
separated by a positive minimum distance. Apply the squared
modulus identity with the two draws.

Independence now bounds every such coefficient of the
conditional law of the observed m-block pair by
$(1-c_{m,h})^{r/2}$. The remaining characters number $2^{2b}$.
Fourier inversion bounds its largest atom by
$$
                   2^{-2(m-b)}+(1-c_{m,h})^{r/2}.
$$
Take r large so the sum is at most $2^{1-2(m-b)}$. Thus the
conditional entropy is at least $2(m-b)-1$ on the good
realizations. For each t, conditioning on the sampled prefixes
can only decrease the entropy relative to conditioning on the
low $t-s$ bits of $Z^*$. Summing the latter block entropies
over t costs at most $m H(Z^*)$ by the chain rule. This proves
(8), taking $\delta$ small and then $m/b$ large. In particular
r stays fixed in the limit in n.

## 6. A bound on sums when there is mass on copies

Suppose a positive probability of nonmeeting samples has a
subsequential empirical law with copy weight at least $w>0$.
Take families as in §1 realizing this assertion. For a sufficiently
slowly growing block length M, the fraction of sliding M-blocks
on which the two words coincide is at least $w-o(1)$, uniformly:
for each fixed M this follows from the copy component. Use the
same slow diagonal as in §2.

Choose a grid offset separately on each input, keeping the
complete M-blocks in $[0,n)$. There is a choice with at least
$w n/(2M)$ common blocks and sum of $L_M$ over both outputs'
grid blocks equal to $o(n)$. Indeed averaging the count over
offsets gives at least $(w-o(1))n/M$, while the average total
excess is $o(n)$. Markov's inequality permits excluding a
vanishing fraction of offsets for excess, and each offset has
at most $n/M$ blocks. We take $M\to\infty$ with $M=o(n)$.

Fix the grid offset, the common-block mask, the two grade
lists over complete blocks and the two grades on the initial
short piece. Also fix the ceilings of the $L_M$ on each complete
block for each output. These choices take $o(n)$ bits in total,
by the $O(n/M)$ blocks and the $O(\log(M+1))$ bits per block.
Keep a largest class, retaining (3). In particular the
$Q_i(t)$ are now fixed at every complete block end.

We use (8) with $s=0$. Consider any $2r$ inputs from the retained
class, and sum their pairs $Z$ modulo $2^n$. On each output,
with $I=[l,t)$ ranging over the full blocks and end pieces, we
have
$$
         Y_{i,0}\equiv
              -\sum_I 2^l3^{-Q_i(t)} C_{i,I}\pmod{2^n}.             \tag{10}
$$
Thus, to count sums, give the full words on the short pieces at
cost $O_r(M)$ bits, and the final grades at $O_r(\log n)$ bits.
For all complete blocks the coefficients in (10) are fixed across
the whole class. It suffices to give the ordinary sum of carries
for each output on each complete block. Each costs at most M
plus its frozen excess and $O_r(1)$ more bits. On a common block
the same scalar sum works for **both** outputs. The total cost is
at most
$$
                 (2-w/2)n+o_r(n).
$$
Consequently (8) with $\epsilon<w/2$ is impossible for any two
such subfamilies satisfying its hypotheses with $s=0$.

## 7. Separating the two directions

Suppose now the derivatives are nonproportional. An exact
meeting at fixed alignments and time implies a nonzero polynomial
equation on each branch, of probability zero by nonatomicity.
For $s=0$ the ratio $R(x)=V_2(x)/V_1(x)$ is a nonconstant
rational function. Apart from finitely many exceptional points
on the fixed cylinder, we may localize further so that
$$
  v_2(R(x)-R(y))=v_2(x-y)+c \quad (x\ne y)                         \tag{11}
$$
for one fixed integer c. Indeed the divided difference extends
continuously to the diagonal with value $R'(x)$, which is
nonzero except at finitely many points. Fix this cylinder
before extracting the families in §1.

On the retained class of §6, choose $k_0=o(n)$ tending to
infinity slowly enough relative to n, but large compared with
the $o(n)$ errors in (3) and the uniform subword upper bound
in §1. No input prefix of length $k_0$ covers half the class:
the number in any fiber is bounded by the count of suffixes,
at most $2^{h(n-k_0)+o(k_0)}$ by this choice. Among the
$\le2^{k_0}$ prefix fibers there are therefore two distinct
ones each of size at least $|\mathcal A|/(2\cdot2^{k_0})$,
where $\mathcal A$ denotes the retained class. For example
take the largest, then the largest on its complement. Both
satisfy (3).

If their first differing bit has index k starting at zero,
(11) shows that the two ratios have a common residue modulo
$2^{K}$ and opposite lifts modulo $2^{K+1}$, where $K=k+c$
is nonnegative and $o(n)$. This holds throughout each fiber,
since the first $k+1$ bits are fixed there. Thus (8) applies
with $s=0$, contradicting §6.

We have shown that no pair with nonproportional derivatives
can have positive copy mass in any empirical limit. In a fixed
finite list, each nonsingleton part of any partition contains
a pair, so the first assertion follows by TWINS. Distinct fixed
initial shifts of independent fair tapes do not affect this
conclusion, by taking a sufficiently large fixed window in
the joint frequency tests. For the second assertion use §3
on every proportional pair.

This does not decide whether a nonmeeting pair with proportional
derivatives can have a limit mixture with strictly intermediate
copy weight.


## Verification scope

[Meeting.lean](Meeting.lean) proves the integer update, common-word
identity, lattice description of decoder alternatives, and the
determinant test for characters. It takes the branch equations
on integers and Bézout coefficients as hypotheses.
[check_meetings.py](check_meetings.py) checks 109626 common
intervals across six affine relations and 15232 sheared increments
for $x,x^2$. The entropy, 2-adic and limiting arguments above
are written proofs.
