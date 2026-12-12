# The exact trajectory on any translated progression

**PROPOSED written theorem.** Apply [OVERHANG](OVERHANG.md)
to the ordinary population. The physical transfer follows
[PR225 (1)–(4)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
The range of extra moduli is subpower in the interval length
here. Within that range the error improves from arbitrary
negative powers of the bit length to
$\mathcal E_A(m)=\exp(-A(\log m)^2)$ for **every** $A>0$.
We retain the erasure mark of [MARKED](../section/MARKED.md)
and give a joint version with real tests.
For earlier bounds of this precision on the unmarked scalar
trit characteristic function see the references in [HOT](HOT.md).

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ on the whole
integer line. Write $Q_t$ for the odd count. Let V be uniform
on any H consecutive integers and $V_r$ uniform on the subclass
$r\bmod q$ there. For integer $t\ge1$ put
$m=\min(t,\log_2 H)$. For each fixed $0<\delta<1$ and $A>0$,
uniformly for large m, any odd $1\le q\le\exp(m^{1-\delta})$
and every r, we obtain
$$
 \boxed{\qquad
   \left\|\mathcal L(T^t V_r,Q_t(V_r))-
           \mathcal L(T^t V,Q_t(V))\right\|_1
                            \ll_{A,\delta}\mathcal E_A(m).
 \qquad}                                                        \tag{1}
$$
The norm of a signed atomic measure is its full sum of
absolute masses. All later trajectory data can be retained.
In particular for $|\psi|\le1$ periodic modulo q with
mean zero,
$$
       \left\|\mathbb E\left[\psi(V)
                      \delta_{(T^t V,Q_t(V))}\right]\right\|_1
                       \ll_{A,\delta}\mathcal E_A(m).              \tag{2}
$$
This follows by disintegration using the class probabilities
$1/q+O(1/H)$. The same estimates hold if H is the real length
of a half-open interval instead, with its integers sampled
uniformly.

## 1. Complete gaps

Take odd integers in a half-open interval I of length D,
with weight $2/D$ each or weight $2q/D$ on a prescribed
class $r\bmod q$. Use n complete odd gaps, that is, iterations
of $Sx=(3x+1)2^{-v_2(3x+1)}$ on odd integers. All gaps are
finite since $3x+1\ne0$. Write $Y=S^n x$ and let W include
the histogram of gaps and positions of the large gaps as in
OVERHANG. The reversal of the position labels is understood
when reading from the output. In particular $s$, the sum of
the gaps, is determined by W. Put
$$
        M=3^n,\qquad
        \beta=Y-M2^{-s}x .
$$
The pair $(W,Y)$ can be tested as in (1) if
$\log_2 D\ge 6n$ and $q\le\exp(n^{1-\delta})$,
with error $O_{A,\delta}(\mathcal E_A(n))$.
One may multiply the test, separately at every $(W,Y)$, by
a function of $\beta$ of supremum norm and total variation
at most one, or by $e(\lambda\beta)$ at a common real
$|\lambda|\le e^{n/100}$. The measures used here have mass
$1+O(q/D)$, so this holds under probability normalization too.

To prove it, use n independent geometric gaps from the
output, as in OVERHANG, with offset $Z_n$. At a fixed gap
word of sum s, an odd output y gives an odd integer source
exactly when $y\equiv Z_n\bmod M$. It is then
$x=2^s(y-Z_n)/M$. Integrality follows by successive decoding
since each division by three is on a trit-legal branch.
Equivalently start at y and use the inverse maps
$z\mapsto (2^g z-1)/3$ in order. Any uncancelled factor
of three in a denominator would persist through all remaining
steps. Every decoded input is odd, so the recorded valuations
are exact. This argument works for negative inputs as well.
For the additional source class the condition is
$$
                       Z_n\equiv y-M2^{-s}r\bmod Mq .             \tag{3}
$$

Discard $s>4n$ at cost $O(e^{-c n}+q2^{4n}/D)$.
Indeed the independent geometric law has that tail.
For honest odd inputs, the next $4n$ parities after the
initial odd departure are fair on a complete set of index
residues modulo $2^{4n}$, since the first image of $2u+1$
is $3u+2$. The gaps are the times until new odd states.
Thus these bits decide the tail. The indices in either
population traverse full periods up to the stated error.

For smaller s replace the true source cutoff by the
nominal condition $y\in M2^{-s}I$. The change is confined
to sources within $2^{4n}$ of an interval boundary, because
$$
       0\le 2^s Z_n/M
           =\sum_{i=1}^n3^{i-1-n}2^{s-S_i}<2^s .
$$
The error is $O((2^{4n}+q)/D)$ even for the newly admitted
words, by their unique decoding. For any of the allowed
multipliers f of the real offset and fixed $(w,y)$, the
difference of the nominal weighted masses is exactly
$$
 \frac{2q\,2^s}{D}1_{\{y\in M2^{-s}I,\ y\ {\rm odd}\}}
  \mathbb E\left[f(Z_n)1_{W=w}
             (1_{z=a}-1_{z'=a})\right],                          \tag{4}
$$
where $a=y-M2^{-s}r$ modulo $Mq$, $z=Z_n\bmod Mq$, and
$z'$ is a uniform lift retaining the first n trits of z.
Indeed each word in the expectation has probability $2^{-s}$,
and the second indicator averages to $1/q$ exactly on
the unconditioned trit-legal class.

Each residue a occurs at most $1+D/(q2^s)$ times at fixed w
up to an absolute factor. Thus summing the absolute values
of (4) costs at most $C(1+q2^{4n}/D)$ times the bound in
OVERHANG, using its option to retain all n trits. For the
multipliers depending on y one uses the supremum **inside**
its sum in (4) of OVERHANG. This proves the odd-population
claim.

## 2. Arbitrary starts and the erasure count

Now set $n=\lfloor m/16\rfloor$ for the original interval.
Discard the starts divisible by $2^{n+1}$, including zero
if present, at cost $O(2^{-n}+q/H)$ under either sampling
rule. On the rest write the source as $2^a x$, $0\le a\le n$,
with x odd. Apply §1 to that odd interval of length
$D=H/2^a$, prescribed class $2^{-a}r\bmod q$, and weights
diluted by $2^{-a-1}$ for both populations. The original
class weights $q/H$ and true probability normalization
differ in sum norm by $O(q/H)$. The hypothesis of §1
holds with $\delta/2$ for all sufficiently large m.

For $s\le4n$, the odd endpoint Y is reached at date
$a+s\le5n\le t$ with n odd departures. Directly iterate
from there for $t-a-s$ steps, adding n to the further
grade. This gives (1), even retaining $a,W,Y$ and the
multipliers in §1. On excluded events use a cemetery value
for any additional observation that is undefined. Subsequent
arbitrary functions of those discrete observations may
be included in the signed estimates.

For the odd population with unrestricted source residue
we can keep that residue **as an observation** by summing
(4) over r with weights $1/q$. Thus the joint law with
the residue is close to its uniform-independent replacement
to the indicated accuracy. Furthermore one can replace
all trits above $l=\lfloor n/2\rfloor$ by independent uniform
trits as in MARKED §4, even for the joint observation.
To see this in (4), use the measure of the prescribed class
itself in place of the difference, then replace z there
by the uniform lift from $3^l$ using OVERHANG (1).
For each $w,a$ the odd $y$ in the nominal window in the
required class modulo $Mq$ number $D/(2^{s+1}q)+O(1)$.
Consequently the new sampling rule uses independent gaps,
the indicated lifted z, then a uniform odd y in its
shifted class modulo $Mq$ in the nominal window,
up to $O(q2^{4n}/D)$ and the large-total exclusion.
Averaging over r equivalently chooses y in its trit class
modulo M and decodes r by (3), with the same size error.

In particular for the erasure count
$D_*=\sum_{i\le n}\lfloor(G_i-1)/2\rfloor$, the estimate
of MARKED (5) becomes
$$
   \left|\mathbb E[v(s,Y,x\bmod q)e(\theta D_*)]\right|
              \le C e^{-c n\|\theta\|_{\mathbb R/\mathbb Z}^2}
                         +O_{A,\delta}(\mathcal E_A(n))           \tag{5}
$$
for $|v|\le1$ and any real $\theta$. Indeed after lifting,
the gaps beyond the first l in outermost-first order
can be grouped in pairs, hiding the orders and splits
of those whose sum is four. Conditional on the disclosed
data, including the total and the sampled output, the
hidden splits are uniform and independent. Each contributes
a Bernoulli variable of parameter $2/3$ to the erasure
count, and except with exponentially small probability
there are at least c n of these pairs. This proves (5)
with the observation in that formula, which omits W.

## 3. Strict-column consequences

Use [PR231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and [TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md)
with the conventions of [DENOMINATORS](DENOMINATORS.md).
In RECORD_CONES (4) and (8), and TERNARY_TRACE (3),
the polynomial weights of the corresponding summable
bounds can all be replaced by
$$
                 \exp(A(\log(2+t))^2),\qquad A>0.
$$
Here are the details of the rate change. In RECORD_CONES
§2 the low-score cells already cost exponentially little.
Otherwise the translated-interval estimate is used at
$t'\asymp t$ on intervals of length at least
$\exp(c_0 t)$ for fixed $c_0>0$. Apply (2) above with
$q=3$. After division by the cell scale and partial
summation, each signed error is $O_B(\mathcal E_B(t))$
for every B, uniformly in the target. Shorter pieces
there have exponentially small relative length.
The signed recursion for the Lipschitz row has only
exponentially small further errors. The change of real
test in TERNARY_TRACE §1 uses the same interval supremum
and a uniformly bounded variation multiplier within
each cell. Summing the $O(t+1)$ terms at each date
with $B>A+2$ gives the stated bounds.

In particular the strict row masses and strict real
measures converge with error $O_A(\mathcal E_A(j))$
at the j-th one, uniformly in the trit argument, in
bounded Lipschitz norm. Indeed for time rows summed over
the grades this is the tail of the signed source by the
binomial convolution. To stop at grade j instead, use the
total change in mass from that stopping section to a
later one. More explicitly, summing
$J(t,i)=U(t,i)-\tfrac12 U(t-1,i)-\tfrac12 U(t-1,i-1)$
of TERNARY_TRACE over $t\ge0$ at fixed i gives
$$
       \tfrac12\sum_t U(t,i)-\tfrac12\sum_t U(t,i-1)
                                                  =\sum_t J(t,i).
$$
Every word in the left sum for grade i consists of its
prefix to the i-th one and trailing zeros. In outermost
order appended zeros leave the intercept fixed, preserve
strictness and trit legality, and multiply weight by a
geometric factor of total two on summing all suffixes.
This also proves convergence of the sum at fixed i, since
there are at most $\binom ti$ words of weight $3^i2^{-t}$.
Thus the increment of the stopped measure at i is the
right side. Summation over $i>j$ uses only $t>j$, giving
the same bound. This proves the rate assertion in the
strict input (S) of DENOMINATORS. The stated uniform
positive floor on units uses the lower-bound argument
of RECORD_CONES §4 and is unchanged. These results concern
strict columns. No such uniform error over arbitrary
unrestricted ternary arguments follows.
