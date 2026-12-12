# Simultaneous normality from a stationary family of affine relations

**Proposed written theorem.** This is the stationary part of
[POLYNOMIAL](POLYNOMIAL.md). The main consequence there is that
the shortcut parities of $x,x^2,\ldots,x^r$ look jointly like
independent fair bits on typical long finite inputs, with a
stretched exponential exceptional fraction. We give the argument
for any fixed number of coordinates. An independence assertion
for each pair by itself would give no such conclusion.

The entropy idea of recovering a slope from two different inputs
is adapted from [rStation 301 v1, §4](https://rstation.ai/problems/collatz/papers/301/v1),
which credits paper 297 for the original entropy argument.
That setting uses noise in the source digits. Here our observations
are several affine functions of the **same** fresh variable, and
their slopes change by signed differences of the observed parities.
The argument uses a discrete maximum principle on a torus to
control all the slopes together. We supply its proof.

## 1. Stationary statement

Take $Tz=(3^e z+e)/2$, $e=z\bmod 2$ on $\mathbb Z_2$. Denote by
$\nu_p$ the law whose successive T-parities are iid Bernoulli p,
$0<p<1$. The first m parities permute the residues modulo $2^m$,
since changing the m-th bit switches the next parity with the
previous ones fixed. Thus $\nu_{1/2}$ is Haar. All entropies
here are in bits.

Take a stationary process on dates $t\ge0$ with states
$$
    U_t,\quad Y_{i,t}=A_{i,t}U_t+B_{i,t}\quad(1\le i\le d)
$$
in $\mathbb Z_2$, with every $A_{i,t}$ a unit. Put
$Y_{0,t}=U_t,\ A_{0,t}=1,\ B_{0,t}=0$ and
$e_{i,t}=Y_{i,t}\bmod2$. All the $Y$ follow T. Require
$$
 A_{i,t+1}=3^{e_{i,t}-e_{0,t}} A_{i,t},\qquad
 \Pr(A_{i,0}=A_{j,0})=0\quad(0\le i<j\le d).                     \tag{1}
$$
An additional stationary finite-alphabet tape C can be included.
At date zero require $U_0$ to have law $\nu_p$ independent of the
entire vector $(A_{i,0},B_{i,0})_{i\ge1}$ and the whole one-sided
tape C, jointly. By stationarity this is true at each date for
the corresponding future. No assumption about independence of
the coefficients and C is needed.

* For $p=1/2$ and arbitrary finite d, the joint law of the
  $d+1$ parity tapes is the product of independent fair bit
  laws, also independent of C.
* For general p and $d=1$ the two tapes have the product law
  with parameters p and $1/2$, also independent of C.

[DIRECTIONS](DIRECTIONS.md) extends the stationary theorem
to arbitrary p and d using the two cases proved here.

We first prove that enough entropy of the slopes suffices. We then
derive that entropy, first for one slope and then for the vector.

## 2. Recovering one whole vector from one change

Write A for the vector of d slopes at date zero, $A^{(m)}$ for
its reduction modulo $2^m$. Suppose
$$
                       H(A^{(m)})=dm-o(m).                       \tag{2}
$$
Let $W_m$ be the word of all $d+1$ tapes and C through m dates,
and h its entropy rate per date. For every m and b,
$$
               I(A^{(b)};W_m)\le H(W_m)-mh=o(m),                 \tag{3}
$$
uniformly in b. Indeed bound the entropy of r successive m-blocks
by the entropy of the initial slope residues plus the sum of the
conditional entropies of those blocks given the initial residues
and previous blocks. The current residues are determined by that
data using (1). Thus
$H(W_{rm})\le db+r H(W_m\mid A^{(b)})$ by stationarity.
Divide by r and send r to infinity, for each m and b.

For a fair U one may replace $U_0$ by $U_0+1$, keeping A, B
and C. This preserves the law at date zero with the future C.
Write $W'_m$ for the word generated after replacement and
$Y'_m$ for its d output words, excluding the input and C.
Then $Y_{i,0}'-Y_{i,0}=A_{i,0}$. The two sets of output words
therefore recover $A^{(m)}$. Equations (2)–(3) imply
$$
 dm-o(m)\le H(Y'_m\mid W_m)
         \le H(Y'_m\mid U_0+1\bmod2^m,\ C_{[0,m)})\le dm .
$$
The middle inequality uses that the new input residue is
determined by the old one. By preservation this is full conditional
entropy rate of the original d output tapes given the simultaneous
input and C blocks. The conditional block entropy is subadditive
by stationarity and the chain rule. Hence at **each** finite block
length it equals the maximum. This proves the desired product law.

For biased U, the same conclusion holds whenever (2) holds.
Fix a length r. For every nonconstant r-bit parity word w choose
another word v of the same weight. Condition the input on v
and replace v by w without changing the suffix. By the affine
formula for the inverse parity branches this shifts $U_0$ by a
fixed nonzero 2-adic number D. In detail, for words of common
weight q the inverse maps have slope $2^r/3^q$ and their constant
terms are distinct modulo $2^r$ by the parity permutation.
The input and the new input therefore differ by D in every
realization, and the latter has law $\nu_p$ conditioned on w.
The conditional law of the coefficients and C is unchanged.
The event of v has fixed positive probability and is readable
from $W_m$ for $m\ge r$. Thus (3) gives $o(m)$ mutual information
even conditional on this event, by the chain rule. Now the two
output words together recover each slope modulo $2^{m-v_2(D)}$.
Run the previous inequalities conditionally. The output entropy
given the input and C blocks has rate d on conditioning the
input on w. Sum over w and let r grow. The discarded probability
is at most $p^r+(1-p)^r$. Subadditivity finishes as before.

## 3. One slope

For $d=1$ abbreviate $A=A_{1,0}$, $B=B_{1,0}$. At date zero
let M be the event of a mixed departure $e_{0,0}\ne e_{1,0}$.
It is known given the coefficients, since both slopes are odd.
On M the slope exponent jumps by $+1$ with probability $1-p$
and by $-1$ with probability p, conditionally on the coefficients.
Otherwise the slope stays fixed. If $\sigma$ is the subprobability
law of A restricted to M, stationarity gives
$$
           \sigma=(1-p)(\times3)_*\sigma+p(\times3^{-1})_*\sigma.
$$
On every finite quotient this is uniform on each orbit of
multiplication by three, by the maximum principle on a cycle.
For $m\ge3$, the powers of three have order $2^{m-2}$ modulo
$2^m$ and index two in the units. Indeed
$v_2(3^{2^i}-1)=i+2$ for $i\ge1$ by successive squaring.
Thus $\sigma$ is absolutely continuous with respect to Haar
measure on the units, even with bounded density.

The full slope law is also absolutely continuous. Until the
first mixed date the slope does not change. There is such
a date almost surely, since otherwise the identical infinite
parity words force $Y_{1,0}=U_0$, an event of probability zero
by the independence of the nonatomic input and $A,B$, with
$A\ne1$ almost surely. For any Haar null set the probability
of landing in it at a mixed date is zero by stationarity and
a countable union. This proves absolute continuity.

An absolutely continuous vector law has (2), by first restricting
to an arbitrarily large fraction on which its density is bounded.
This proves the single-slope statement. In the fair case every
pair of the original coordinates therefore has independent fair
parity tapes. Indeed take $Y_{i,t}$ as new input. Conditionally on
the original coefficients it is Haar, and the relative slope
$A_{j,t}/A_{i,t}$ and new intercept are determined by those
coefficients. The slope update has the required form for this
pair. No conditioning on the other output tapes is claimed here.

## 4. A maximum principle for a stationary martingale on a finite torus

Let X take values on $(\mathbb Z/R\mathbb Z)^d$ and D be an
integer vector of norm at most L, $L\ge1$. Suppose
$X+D$ has the law of X and $\mathbb E(D\mid X)=0$ in real
coordinates. A mark G, possibly on a larger probability space,
satisfies for some $\epsilon>0$
$$
   \mathbb E(DD^\top\mid X=x)
                      \ \succeq\ \epsilon\Pr(G\mid X=x) I_d.     \tag{4}
$$
For every set S of sites,
$$
       \boxed{\quad \Pr(G,\ X\in S)
               \le C_{d,L,\epsilon} (|S|/R^d)^{1/d}. \quad}       \tag{5}
$$
The covariance may vanish outside the marked part. In particular
one can take a union over different choices of the parameters
after applying the estimate.

Use the transition probabilities given by the conditional law
of D at X, retaining the **integer increments**, including any
wrap. Work on one closed irreducible class of positive stationary
mass and normalize there. Such classes exhaust the stationary
law by finite Markov chain decomposition. Put
$$
       g(x)=1_S(x)\Pr(G\mid X=x),\qquad \bar g=\mathbb E g(X)
$$
on that class. We may assume $\bar g>0$. For the corresponding
transition matrix P solve
$(I-P)u=g-\bar g$: the kernel consists of constants by the
maximum principle and the stationary law annihilates the image.
Lift u periodically to all integer representatives of the class
and set
$$
        a=\bar g/(2L^2),\qquad V(x)=u(x)-a|x|^2 .
$$
For any slope z the function $V(x)-z\cdot x$ attains a maximum
there by quadratic decay. At such a contact x,
$$
  0\le V(x)-V(x+D)+z\cdot D,\qquad
  \mathbb E_x[V(x)-V(x+D)+z\cdot D]
      =g(x)-\bar g+a\mathbb E_x|D|^2\le g(x)-\bar g/2.            \tag{6}
$$
Here $\mathbb E_x$ uses the increment law at the residue of x.
Consequently only points of S with $g(x)>0$ can be contacts.
If z and w share a contact, subtract the two nonnegative gaps
to obtain $\mathbb E_x|(z-w)\cdot D|\le 2g(x)$. If $z\ne w$,
(4) gives the opposite inequality
$$
       \mathbb E_x|(z-w)\cdot D|
        \ge \frac{\mathbb E_x[((z-w)\cdot D)^2]}{L|z-w|}
        \ge \epsilon g(x)|z-w|/L .
$$
Thus each contact's slope set has diameter at most $2L/\epsilon$.
It is closed by the defining linear inequalities.

Translating the contact x by $Rk$ translates its entire slope
set by $-2aRk$, since u is periodic. The slope sets of one
representative per residue therefore cover the slope torus of
side $2aR$ after projection. Each contributes volume bounded by
$C_d(L/\epsilon)^d$, and only sites of S contribute. This gives
$(2aR)^d\le C_d(L/\epsilon)^d |S|$. The bound (5) follows on
each class and then on averaging. It requires no mixing rate
or uniform lower bound at all sites.

## 5. Why the vector has all its dimensions

Now p is one half. For the coefficient process the vector of
integer exponent increments is
$$
       D_t=(e_{i,t}-e_{0,t})_{1\le i\le d}.
$$
It is a martingale difference given the initial coefficients
and all previous input parities. Indeed, the current intercepts
are determined by that data, as follows by applying the two
branches to the affine identities. Each mixed pair jumps by
the same current fair sign, and other pairs relative to the
input do not jump. In particular
$$
     \mathbb E\left[\left(\sum_{t<h}D_t\right)
                 \left(\sum_{t<h}D_t\right)^\top\Bigm|A,B\right]
                     =\sum_{t<h}\mathbb E[D_tD_t^\top\mid A,B].    \tag{7}
$$
For each pair of distinct tapes, §3 gives an iid fair pair
process. By the strong law applied to finitely many pairs,
$$
          h^{-1}\sum_{t<h}D_tD_t^\top
                \ \longrightarrow\ (I_d+\mathbf1\mathbf1^\top)/4
                                    \qquad\text{almost surely}.
$$
The diagonal entries are $1/2$ and the off-diagonal ones $1/4$.
The same convergence holds almost surely after conditioning on
$A,B$ by bounded convergence for the conditional probabilities.
In particular the events $G_h$ that the left hand side of
(7) is at least $(h/8)I_d$ exhaust the probability space
up to null sets as h ranges over positive integers.

Fix h and reduce every slope modulo $2^m$, $m\ge3$. Their cosets
modulo the powers of three never change. Within a vector of
cosets use the discrete exponents to identify the slope space
with the torus of side $R=2^{m-2}$. Its h-step increment has
length at most $h\sqrt d$, has conditional mean zero and satisfies
(4) with $\epsilon=h/8$ and $G=G_h$, by conditioning (7) again
on the exponent residues. Apply (5) within each coset vector
and sum. For fixed h this bounds the law of A restricted to
$G_h$ on every union of m-digit cylinders by a constant times
the d-th root of their product Haar mass. The bound is uniform
in m. Open sets are increasing unions of such cylinder sets,
so by regularity this law is absolutely continuous. The union
over h gives absolute continuity for the full law of A.

This proves (2) and hence the joint assertion by §2. There is
also a consequence for the slopes themselves. Without the
extra tape C, the word entropy is now exactly its limiting
rate times its length. Thus (3) gives independence of A and
the entire vector of parity tapes. Its law, within each vector
of cosets, must be uniform on every finite torus by stationarity,
since the possible exponent increments include each positive
and negative coordinate vector with positive probability. The
vector of cosets itself can have any dependence.

## 6. Finite contact count and Lean scope

[Contact.lean](Contact.lean) checks a discrete replacement for
the volume argument in §4. The theorem Erasure.Contact.pack
takes a finite nonempty closed class, weighted transitions,
a set of good sites containing the positive support of g,
and $K^d$ real test functions. For each test, its one-step
drops must have upper bounds called gaps with mean strictly
below $g(x)$ at every site. Between any two tests at a site
where $g(x)>0$, the difference of their gaps must be bounded by
$Lr$ in magnitude and have second moment at least
$\epsilon g(x)r^2$ for some $r>0$ with $\epsilon r\ge2L$.
Under precisely these finite conditions Lean proves
$K^d\le\# S$. It finds a maximum of each test and proves that
the maximizing sites belong to S and must be distinct.

To apply this formulation, take all grid points z of step
$2aR/K$ on the slope torus and use the real test
$$
     W_z(x)=\max_{y\equiv x\bmod R}
                         (u(y)-a|y|^2-z\cdot y).
$$
For each test and site choose any maximizing lift y in that
definition. Use the gap $V(y)-V(y+D)+z\cdot D$ of (6).
It upper bounds the drop because $y+D$ is an available lift
at the next site. Its conditional mean is below $g(x)$.
At a common site, subtracting two such expressions cancels
the periodic u differences and the $a|D|^2$ terms, leaving
$(z-z'+2a(y-y'))\cdot D$. The length r of the coefficient
vector is at least $2aR/K$, since $y-y'$ is a multiple of R
coordinatewise. This gives the two moment conditions by (4)
when $K\le aR\epsilon/L$. Taking the integer part gives the
bound of §4 when $aR\epsilon/L\ge2$. In the other case the
same estimate follows from $|S|\ge1$ if $\bar g>0$.
The construction of u and the tests, the stationary law and
the entropy argument are written mathematics.
