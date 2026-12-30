# An extra equality creates a drift toward pair fusion

**Explore · PROPOSED.** This gives an independent route around the
ordinary fixed-pair comparison assumed in [Labels](Labels.md).
All analytic inputs for this route are proved in this directory.
Use the positive shortcut $T(2u)=u$, $T(2u+1)=3u+2$.
A Boolean f is invariant under T above a fixed cutoff. Suppose **both**
values occur at arbitrarily large integers coprime to three. This
last condition is automatic for any nonconstant, everywhere invariant
label. Indeed a positive orbit has an odd departure and its next
state is a unit modulo three. Doubling preserves both the label and
the unit property.

For every two distinct inputs $3^a n+b$ and $3^d n+c$ with
$a,d\ge0$ and b,c integral, the count
$$
 D(X)=\#\{1\le n\le X:f(3^a n+b)\ne f(3^d n+c)\}               \tag{1}
$$
is **not** $O_A(X/(\log X)^A)$ for all $A>0$. Omit any n giving
nonpositive inputs. In particular the two labels cannot be eventually
equal. By [Isolation](Isolation.md) this gives linear independence
of all the affine sections over **every field**, modulo eventual
constants. All coefficients and addresses in each relation are fixed.

We prove a contradiction from the supposed bounds for all A.
The argument first converts the proposed equality into a way to
reduce a large grade by a fixed amount with positive probability.
The cost of its possible errors can be controlled for a small
number of initial steps. The drift would make adjacent disagreements
summable across the ordinary octaves. [Predecessors](Predecessors.md)
then excludes both labels occurring on arbitrarily large units.

## 1. The extra rule

We may suppose $d>a$ and $3\nmid c$. To see this, first put the
grades in nondecreasing order. If $d>a$, restrict the input n to a
parity which makes the higher arm odd. One shortcut on each arm
keeps the grade gap positive and gives a unit high intercept.
If $d=a$ and $b\ne c$, choose low bits making the first arm even
at every step through date $v_2(b-c)$ inclusive. This is possible
by solving one congruence modulo a power of two. The other arm
takes its first odd step at that last date, by the parity bijection.
In both cases we get the desired pair on a tail. A restriction
$n=2^l m+r$ of fixed length preserves the bounds assumed for (1),
as does any fixed number of shortcut steps by tail invariance.

Put $h=d-a>0$ and $K=b-3^{-h}c$. At an arm
$Y=3^q m+z$ with $q\ge d$ and $z\equiv c\pmod{3^d}$ the additional
operation is
$$
                          Y\longmapsto 3^{-h}Y+K.                 \tag{2}
$$
This produces an integer affine arm of grade $q-h$. Its label
agrees with the old one except when $(Y-c)/3^d$ belongs to the
exception set in (1), provided both inputs are large. For now use
(2) as a purely arithmetic operation on charts and keep track of
its effect on ordinary labels separately in §3.

## 2. A pair process on a fair binary tape

Start the two arms at $n,n+1$. Use the grade and intercept update
of [Ties](Ties.md) on a common fair binary tape. Take a fixed block
length $L=d+e$ with $e\ge0$ such that $-2^{-e}\equiv c\bmod3^d$,
possible since two generates the units. For any arm the prescribed
pattern of d odd departures then e even departures has probability
$2^{-L}$ conditionally on the past. Its final grade is at least d
and its intercept has residue c modulo $3^d$. Indeed d iterations
of the odd formula give $(3/2)^d(x+1)-1$ and the even steps divide
by $2^e$.

If the initial absolute grade gap g in a block is at least $L+h$,
mark the higher arm. After L steps, apply (2) to this arm if it had
the prescribed pattern and an independent fair coin says yes. There
is no other use of (2). The order of the two grades cannot strictly
reverse in such a block. Before the optional reduction the expected
signed gap is unchanged, as each bit on each arm is marginally fair
given the past. Thus
$$
     \mathbb E(g'-g\mid\text{past})=-h2^{-L-1}
                             \quad(g\ge L+h),\qquad
                    |g'-g|\le L+h .
$$
Consequently there are $\theta>0$, $\lambda<1$, $C<\infty$ such that
$\mathbb E(e^{\theta g'}\mid\text{past})\le\lambda e^{\theta g}+C$.
This follows by Taylor expansion at zero with bounded increments,
absorbing the bounded starting gaps into C.

Evolve auxiliary real numbers $R_1,R_2$ from 0,1, respectively,
by the sampled shortcut formulas and by (2) whenever used. After
l individual bits, the actual affine states along the chosen branch
have the form $3^{q_i} n/2^l+R_i$, with n the original full input.
This identity persists through (2) because its linear factor is
$3^{-h}$. By [Ties (6)](Ties.md) with $p=1/2$, the expected square
roots of the absolute auxiliary values contract up to a constant.
The optional operation adds at most $\sqrt{|K|}$ to these bounds.
It follows at block boundaries that
$$
 V=e^{\theta g}+\sqrt{|R_1|}+\sqrt{|R_2|},\qquad
               \mathbb E(V'\mid\text{past})\le\lambda' V+C'
                              \quad(\lambda'<1).                  \tag{3}
$$

There is an exponential tail in the number of blocks to fusion.
Here are details. Outside $V\le M$ for a sufficiently large fixed M,
(3) has right side at most $\rho V$ with $\rho<1$. The first return
time J to this set has $\Pr(J>j)\le\rho^j V$ from the current state,
by induction and $V\ge1$. Inside the set there are only finitely
many possible gaps and integer displacements
$D=R_{\rm high}-3^g R_{\rm low}$. On the tape, for a fixed such
pair, the lower state is uniform modulo each power of two because
its slope is odd, and the upper state equals $3^g$ times it plus D.
The ordinary pair estimate [Ties (2)](Ties.md) thus guarantees a
uniformly positive chance of fusion within a fixed number of blocks
if we disable (2). The independent coins permit exactly this with
positive probability. Fused arms stay fused. At the end of the trial
the expected V is uniformly bounded by (3). Return to $V\le M$
after a failed trial therefore takes a time with uniform exponential
tail, counting the failure indicator. As in Ties §1, for some
$r>1$ the expected $r^{\text{trial plus return time}}$ times the
failure indicator is uniformly below one. This follows by continuity
at one using the uniform tail. Summing over successive failures
proves the claimed exponential tail, say $C_1 e^{-c_1 k}$ after k
blocks, starting from our fixed initial state.

## 3. Use only a short prefix on ordinary inputs

Let $X=2^N$ and take n uniform in $[X,2X)$. Use
$k=\lceil B\log(N+2)\rceil$ blocks with fixed B so large that
$C_1 e^{-c_1 k}=O((N+2)^{-3})$. For large N these $kL<N$ bits
have the required exact fair distribution. The coins may be sampled
independently of n.

Every intermediate value lies between $X/(N+2)^{C_2}$ and
$X(N+2)^{C_2}$ for a fixed $C_2$. Indeed at sufficiently large y
every operation has ratio to y between two fixed positive constants.
Induction for $O(\log(N+2))$ steps proves the claim including the
large-value condition. All uses of the shortcut therefore preserve
f, and the potential exception inputs $(Y-c)/3^d$ in (2) are
positive and at most $X(N+2)^{C_3}$.

Condition on a complete coin string. At any potential reduction,
fix the low input bits already read. Then $(Y-c)/3^d$ is an injective
affine function of the unread high integer, whenever the reduction
is used. There are at most $2^{kL}$ prefixes per date, polynomial
in N. The global bounds assumed on (1), with A sufficiently large,
therefore give probability $O((N+2)^{-3})$ of **any** exception
through the k blocks, by a union bound after dividing the counts
by X. This is uniform in the coins and requires no estimate of an
exceptional set conditioned on a particular progression.

If the pair fuses without exception its two original labels agree.
Averaging over the coins gives
$$
           2^{-N}\#\{2^N\le n<2^{N+1}: f(n)\ne f(n+1)\}
                                  =O((N+2)^{-3}).                 \tag{4}
$$

## 4. Summable disagreement and the two basins

On $x>0$ put $F_N(x)=f(\lfloor2^N x\rfloor)$, assigning any value
at zero. On every compact interval away from zero, the integral
of $|F_{N+1}-F_N|$ is $O((N+2)^{-3})$. Indeed the two finer
values over each cell of index m are $f(2m)=f(m)$ and $f(2m+1)$
for large N, so (4) applies on finitely many octaves. The summable
bound gives almost everywhere convergence to a measurable Boolean
function F. The exact relation $F(2x)=F(x)$ holds almost everywhere.
Likewise $F(3x)=F(x)$: for $m=\lfloor2^N x\rfloor$, compare
$f(m)$ to $f(2m+1)=f(3m+2)$ as above and then to any of
$f(3m),f(3m+1),f(3m+2)$ by (4). These comparisons are in integral
on the same compact intervals.

Hence $u\mapsto F(2^u)$ is periodic of period one and invariant
under translation by the irrational number $\log_2 3$ almost
everywhere. All nonconstant Fourier coefficients vanish, so F is
constant almost everywhere. The exceptional value of f has density
zero on the ordinary octaves and therefore lower logarithmic density
zero.

Both values, however, occur at arbitrarily large integers prime
to three by hypothesis. From such an x choose e sufficiently large
that $2^e x\equiv4\bmod9$. Then $y=(2^e x-1)/3$ is odd, prime to
three and can be arbitrarily large, with $f(y)=f(x)$ by the shortcut
identities. For either label take y larger than the fixed cutoff
plus $C_0+3$ from [Predecessors (5)](Predecessors.md). In the
proof of (1) there, every retained inverse prefix has odd state
at least $y-C_0$, by the barrier and (5). The intervening even
states also stay above the cutoff, since they are obtained by
doublings in the inverse direction. Thus the entire retained
family has label $f(y)$ and positive lower logarithmic density.
This contradicts the vanishing for one value proved above, and
establishes the claim.

## 5. Scope

For an exactly invariant nonconstant label, the all-fields
independence in §1 now follows without postulating the ordinary
fixed-shift or fixed-affine asymptotic. For a tail-invariant label
the hypothesis about arbitrarily large units matters. The indicator
of visiting 3 is supported on $3\cdot 2^j$ and violates the
conclusion. In the other direction the indicator of visiting 5
satisfies the hypothesis, since the odd targets 5 and 85 have
disjoint basins and doubling preserves their visits.

For the indicator of ever reaching 1 it would suffice to prove
even one extra eventual equality between distinct affine inputs,
or a superpolynomial logarithmic disagreement saving as in §1.
The proof gives an obstruction to such an equality under failure.
It does not construct the equality or prove Collatz.
