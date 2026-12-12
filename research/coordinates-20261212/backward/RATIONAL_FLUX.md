# Rational flux, individual depths and an entropy bound

**PROPOSED written results, conditional only on (S) of
[DENOMINATORS §1](DENOMINATORS.md).** We use its notation
\(X_q,M_j,K_j,K,F,D_j(q),D(q),J_j(q)\),
including the real cutoff in K. Thus q is positive and prime
to six, and \(X_q\) consists of all positive \(m/q\) with m
odd, allowing unreduced fractions. The shortcut map uses the
parity of m, and \(S\) goes from one odd state to the next.

Put
\[
  \rho=\log_3 2,\qquad h=H_2(\rho)
   =-\rho\log_2\rho-(1-\rho)\log_2(1-\rho).
\]
We prove
\[
 \boxed{\begin{gathered}
 D_j(q)\longrightarrow D(q),\qquad
 J_j(q)/j\longrightarrow\Delta(q):=q\nu-D(q),\\
 \Delta(q)>0\quad\Longleftrightarrow\quad
                     \text{some start in }X_q\text{ escapes},\\
 0\le\Delta(q)\ll q^h\sqrt{1+\log q}.
 \end{gathered}}                                                   \tag{1}
\]
Here \(\nu=\log2-(\log3)/2\), and escape means that the
trajectory tends to infinity, equivalently that it has no
repeated state. Any fixed denominator has only finitely many
positive states up to each height. The constant in the last
bound is independent of q. For \(q=1\) compare the first-order
identities in [PR 231, FLUX](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md).
The power bound is for the whole denominator lattice and uses
a new choice of the record cutoff.

## 1. Moving the slope cutoff

In a reverse bit word w of length t with d ones, the slope is
\(A_w=3^d/2^t\). Use a threshold
\[
        \theta_0=22/35\le\theta<\rho,\qquad
                       \delta=\rho-\theta.
\]
Call a word strict at \(\theta\) if \(d<\theta t\) at
each nonempty prefix. Write \(\mathcal N_\theta\) for words
where \(\theta t-d\) attains a weak minimum at the end, including
the empty word. Let \(V_{j,\theta}^z\) denote the strict marked
column stopped at its j-th one, with weight \(A_w\) on each
mark \(\beta_w\) legal at z. The marks of these strict words
are at most \(C/\delta\). Indeed at a prefix of length i
the slope is at most \(3^{-\delta i}\), and each one adds
a third of the new slope to the mark.

For every fixed \(\theta\) these columns converge in bounded
Lipschitz norm uniformly in z to measures \(\mu_{\theta,z}\).
We have the quantitative bound
\[
        \sup_{z,j} V_{j,\theta}^z(1)\ \ll\ \delta^{-2}.           \tag{2}
\]
To see this, cut each word at the last minimum for the original
threshold \(\theta_0\). Its initial piece w belongs to
\(\mathcal N_{\theta_0}\) and is strict at \(\theta\). The
suffix only needs strictness at \(\theta_0\), since this
ensures strictness at \(\theta\) after the cut. The empty
initial piece is allowed. Thus the suffix measures are exactly
the columns of (S), transformed by \(F_w\), with outer
multiplier \(A_w\).

For completeness bound the legal weight of these initial
pieces at fixed d,t. Take \(B=C/\delta\ge1\) bounding their
marks. As in [BARRIER §1](BARRIER.md), choose an integer target
above B in the prescribed trit class. The distinct physical
starts lie in an interval of length \(B/A_w\); their first i
parity bits have at least \(\theta_0 i\) ones for all
\(i\le t\). In detail, legality fixes \(2^t\beta_w\) modulo
\(3^d\), and distinct words at d,t have distinct such integers
by reading their lowest powers of two. Reversing w gives the
ordinary parities of the integer start. Applying the parity
bijection at \(i=\min(t,\lfloor\log_2(B/A_w)\rfloor)\)
and the binomial upper tail gives a weight at most
\[
             C B\{e^{-c t}+(A_w/B)^\sigma\}
\]
for absolute \(c,\sigma>0\). For fixed d, sum over the relevant t
with \(t>d/\theta\). The sum of \(A_w^\sigma\), one slope
per length, is \(O(e^{-c'\delta d})\) by a geometric progression.
The sum over d costs \(O(B/\delta)\). The empty word costs
one. This proves (2), and a summable majorant at fixed
\(\theta\) proves the convergence by (S). In particular
\(\Lambda_\theta(z)=\mu_{\theta,z}(1)\) is continuous, and
is at least \(c_0\) on the trit units by inclusion of the
original strict columns.

## 2. The left side of a rational endpoint

Define for \(x\in X_q\)
\[
  s_{j,\theta}(x)=V_{j,\theta}^{x}([0,x)),\qquad
                 s_\theta(x)=\mu_{\theta,x}([0,x)).
\]
We claim convergence \(s_{j,\theta}(x)\to s_\theta(x)\) at
**every** x. The point is to exclude concentration near x
from the left. The upper endpoint cannot simply be included.

Each legal mark \(\beta<x\) decodes to an actual positive
odd rational start z in \(X_q\). Indeed \(z=(x-\beta)/A_w\)
has denominator dividing q by trit legality. The last bit
of w is a one, forcing an odd numerator, and the fixed odd
target gives the exact gaps in physical order. Conversely every
such path gives one of the marks. At grade zero use z equal
to x. Put \(c(y)=3y/(3y+1)\) and
\(c_j(z)=\prod_{i<j}c(S^i z)\). Then
\[
                          (x-\beta)/x=c_j(z).
\]

On a simple segment the product is at least a constant
\(b_q>0\) depending only on q. Here is the extension of
[STRIP §3](STRIP.md) to this grid. In an octave \([R,2R)\)
of large real heights take \(r=\lfloor\log_2 R\rfloor\)
shortcut steps. Except for \(O_q(R^{1-\eta})\) possible
sources, at most \(0.55r\) departures are odd by the parity
bijection on numerators and a binomial tail. For the other
sources the endpoint is at most \(O(R^{1-\eta'})\), since
the linear term is at most \(2R\,3^{0.55r}/2^r\) and the
intercept at most \((3/2)^r\). On a simple shortcut segment
the r-step endpoints are distinct; add its last r starts as
exceptions. This gives summable reciprocal mass across the
octaves. The bounded range has only finitely many grid
points. A simple odd segment is simple in shortcut steps
up to a possible repetition in its last halving run, which
would force the same next odd state. For distinct odd states
through the terminal point, no such repetition occurs.
Thus the product bound follows from
\(-\log c(y)\le1/(3y)\).

If x is nonperiodic, every contributing segment is simple.
For periodic x, any repetitions amount to complete laps
immediately before x. With the number of such laps bounded
the product is still bounded below, by the same packing with
a bounded number of extra states. With arbitrarily many laps
we need a uniform estimate on their weight. For a periodic x
only the original threshold \(\theta_0\) will be needed below
to prove individual-depth convergence, but the following
argument works at any fixed \(\theta<\rho\).

Let p be the reverse word of one lap. If
\(D=\theta |p|-\#1(p)\le0\), strictness forbids even one
complete lap. Otherwise a prefix of k laps contributes
\(A_p^k\), and its continuation is constrained by the score
floor \(-kD\). For \(s>0\) the total weight of legal
continuations stopped at any specified grade and obeying
\(\theta t-d>-s\) at every prefix is
\[
     O_\theta\big((1+s)^C e^{\kappa_\theta s}\big),
                        \qquad
              \kappa_\theta=\log(3/2)/(1-\theta).                 \tag{3}
\]
This is the finite-grade calculation of BARRIER §1 with
the score rescaled and (2) in place of the original strict
bound. Explicitly cut at the last minimum for \(\theta\).
For the initial pieces and all their prefixes of grade i,
\[
 A\le\min\{(3/2)^i,\exp(\lambda_\theta s-\gamma_\theta i)\}
           \le e^{\kappa_\theta s},
 \qquad \lambda_\theta=\log2/\theta,\quad
             \gamma_\theta=\lambda_\theta-\log3>0 .
\]
The two exponents cross at \(i=s/(1-\theta)\). The marks
are bounded by \(B=C_\theta(1+s)e^{\kappa_\theta s}\)
by summing slopes through and beyond the crossing.
At grade i there are \(O_\theta(1+i)\) possible lengths
in \(\mathcal N_\theta\), each with legal weight \(O(B)\)
by spacing. Beyond \(i>C_\theta'(1+s)\) the slopes decay
exponentially, so the parity test of §1 with threshold
\(\theta\) gives \(O_\theta(B e^{-c_\theta i})\) per length.
Multiply by the strict suffix bound (2) to get (3).

Since \(\lambda_\theta>\kappa_\theta\),
\[
      A_p e^{\kappa_\theta D}
            =e^{-\gamma_\theta\#1(p)
                         -(\lambda_\theta-\kappa_\theta)D}<1 .
\]
Thus the weight of the paths with k or more laps is uniformly
exponentially small by (3). This proves that the strict
masses in \([x-\epsilon,x)\) go to zero uniformly in grade
as \(\epsilon\downarrow0\). Continuous cutoffs increasing to
\(1_{[0,x)}\) on the nonnegative axis now prove the claim.

## 3. A convergent sum of losses

For \(x\in X_q\), let \(l_i(x)\) be the shortcut time at
\(S^i x\), and put
\[
 E_{d,\theta}=\{x\in X_q:\theta l_i(x)\le i\ (1\le i\le d)\},
                 \qquad E_{\infty,\theta}=\bigcap_d E_{d,\theta}.
\]
The first \(l_d\) shortcut bits of these starts have at least
\(\theta j\) ones through every prefix j. Indeed the score
first decreases at an odd step, then increases until the next
odd date, where the constraint holds again.

Cut the inverse words for \(M_j\) at their last minimum at
threshold \(\theta\). This gives exactly
\[
 D_j(q)=\sum_{d=0}^j\ \sum_{x\in E_{d,\theta}}
   \frac{s_{j-d,\theta}(x)}x
                      \big(c_d(x)-c_{d+1}(x)\big).                \tag{4}
\]
The initial reverse piece has d ones, starts in physical order
at x and ends at \(S^d x\). Its slope divided by that target
is \(c_d(x)/x\). The real threshold on the remaining strict
piece is precisely \(\beta<x\). This proves the formula also
when d or \(j-d\) is zero.

For fixed q and \(\theta\), the sum on the right with the
strict masses replaced by 1, extended to all d, is finite.
Take \(a>0\) small enough that \(a\gamma_\theta<1\). For
\(x\ge2,\ d\le a\log x\) one has \(S^d x\ge e^{-\gamma_\theta d}x\)
on \(E_{d,\theta}\), since \(l_d\le d/\theta\). Thus the
total is bounded by a constant times
\(\sum_{x\ge2}(1+\log x)x^{-2+a\gamma_\theta}\).
For the remaining d telescope the c differences at each x.
The eligible x on a large octave \([X,2X)\) must be in
\(E_{\lfloor a\log X\rfloor,\theta}\). Their reciprocal mass
is \(O_{q,\theta}(X^{-\eta})\) for some \(\eta>0\), by
testing \(\min(\lfloor a\log X\rfloor,\lfloor\log_2 X\rfloor)\)
parities as in §1. The finitely many small x also cost finitely
by telescoping.

Consequently (2), §2 and dominated convergence apply to (4).
At \(\theta=\theta_0\) its limit is exactly \(D(q)\), by
the nonnegative infinite sum defining K in DENOMINATORS §1
and the same decoding of the outer piece. This proves the
first limit of (1) and its validity with any of our cutoffs
in (4). The flux identity
\(J_{j+1}(q)-J_j(q)=q\nu-D_j(q)\) of DENOMINATORS gives the
second limit.

## 4. The exact escaping part

Write \(c_\infty=\lim_d c_d\). For every fixed
\(\theta_0\le\theta<\rho\) we have
\[
 \boxed{\displaystyle
       \Delta(q)=\sum_{x\in E_{\infty,\theta}}
                           \frac{s_\theta(x)c_\infty(x)}x.}       \tag{5}
\]
Here are details of the height comparison. Use \(Y=e^{Bj}\)
with fixed \(B>\log3\). By DENOMINATORS §2 the tail in
\(J_j(q)\) above Y is \(o_q(1)\). As for (4), the exact
formula is
\[
 \sum_{y\in X_q,\ y\le Y} M_j(y)
   =\sum_{d=0}^j
      \sum_{\substack{x\in E_{d,\theta}\\ S^d x\le Y}}
                       s_{j-d,\theta}(x)c_d(x)/x.                \tag{6}
\]
For fixed d the sum over x on the right, divided by j,
tends to \(qB/2\) times the Haar mean of
\[
    \sum_{\substack{w\in\mathcal N_\theta\ {\rm legal\ at}\ z\\
                          \#1(w)=d}} A_w\Lambda_\theta(z_w).
\]
Indeed there are finitely many words w at this grade. On large
legal targets y the decoded x exceeds \(C/\delta\), so the
strict mass is the full mass and tends uniformly to
\(\Lambda_\theta(x)\). The factor \(c_d(x)/x=A_w/y\) is
exact. The trit function is continuous and may be approximated
by finite-cylinder tests, with the mean on odd numerators equal
to the Haar mean. Bounded y cost \(O_{d,q,\theta}(1)\).
The displayed means sum to one over d. To see this integrate the
finite last-minimum decomposition and pass to the limit. The
outer words of grade d have Haar weight \(\sum_w2^{-|w|}\)
bounded by an exponentially small binomial tail for \(d\ge1\)
since \(|w|\le d/\theta\), and the strict mass is bounded by
(2).

For \(d\ge D,\ x\ge L\ge2\) in (6) the cost is
\(O_{q,\theta,B}(j(e^{-cD}+L^{-c}))\). Indeed the possible
inputs are at most \(Y e^{\gamma_\theta d}\). On a single
octave \([X,2X)\) the reciprocal bound is
\(O_q(e^{-c d}+X^{-c})\) by testing the first
\(\min(d,\lfloor\log_2 X\rfloor)\) bits. Sum over the \(O_B(j)\)
octaves and over d, using geometric summation in one variable
for each of the two terms.

For each fixed \(x<L\), all dates through j are below Y for
large j, since \(S^d x+1\le (3/2)^d(x+1)\). Only
\(E_{\infty,\theta}\) contributes after division by j, and
then ordinary Cesàro averaging gives the term in (5) by §2 and
convergence of \(c_d\). Let D and L grow. The fixed-d terms
cancel \(\sum_{y\in X_q,\ y\le Y}1/y=qBj/2+O_q(1)\).
This proves (5), including convergence of its nonnegative sum.

A nonescaping trajectory repeats a cycle and has
\(c_\infty=0\). An escaping trajectory has \(c_\infty>0\)
by §2. After its first odd step its trit class is a unit.
On such a trajectory the score \(\theta l_i-i\) tends to
minus infinity. Indeed for \(x\) fixed,
\(2^{l_i} S^i x=3^i x/c_i(x)\) and \(S^i x\ge1/q\).
Start sufficiently late that all subsequent states exceed
\(C/\delta\), then take an odd date attaining the maximum
score over the remaining tail. Its state belongs to
\(E_{\infty,\theta}\), and its strict mass is
\(\Lambda_\theta(x)\ge c_0\). This proves the equivalence in
(1). Restricting the positive sum (5) to reduced denominators
also identifies each primitive deficit in DENOMINATORS (10).

## 5. Counting the eligible numerators

Uniformly for \(\theta_0\le\theta<\rho\), the number of
length-k binary strings with at least \(\theta i\) ones through
each prefix of length i is
\[
                   O\big(2^{k H_2(\theta)}(1+k)^{-3/2}\big).      \tag{7}
\]
We include a proof. Use iid bits of mean \(\theta\) and center
their partial sums. For either sign of these centered increments
the chance to stay nonnegative through m steps from a height
\(a\ge0\) is \(O((1+a)/\sqrt{m+1})\), uniformly here.
Indeed the maximum atom at time m is \(O((1+m)^{-1/2})\) by
Fourier inversion of the binomial law, bounding
\((1-4\theta(1-\theta)\sin^2(t/2))^{m/2}\) by a Gaussian on
\([-\pi,\pi]\). For the survival probability \(p_m(a)\), the
expected final height on survival is at most \(a+1\) by stopping
at the first crossing below zero or at m, with overshoot at
most one. For a small fixed \(\epsilon>0\) split the final
height at \(\epsilon\sqrt m\). The upper part costs at most
\((a+1)/(\epsilon\sqrt m)\). For the lower part require
survival to \(\lfloor m/2\rfloor\) and then use the maximum
atom, costing \(C(\epsilon+m^{-1/2})p_{\lfloor m/2\rfloor}(a)\).
Choose \(\epsilon\) small and induct, absorbing bounded m in
the constant.

Now split k into three nearly equal consecutive blocks. For
survival with centered endpoint in \([u,u+1)\), \(u\ge0\),
the first block must survive from zero and the last reversed
block with reversed sign must survive from \(u+1\). Given those
two blocks, the middle block has endpoint probability
\(O((1+k)^{-1/2})\). The total cost is
\(O((1+u)(1+k)^{-3/2})\). Changing to counting measure on
each such endpoint interval multiplies by at most
\(2^{kH_2(\theta)}((1-\theta)/\theta)^u\). Sum over
nonnegative integral u to obtain (7).

For \(m\in[M,2M)\) with \(m/q\in E_{\infty,\theta}\),
test the first \(\lfloor\log_2 M\rfloor\) bits. The parity
bijection and (7) give at most
\(C M^{H_2(\theta)}(1+\log M)^{-3/2}\) such m, with no
dependence on q. In (5) use \(c_\infty(x)/x\le\min(3,1/x)\)
and (2). Summing over the octaves below and above q gives
\[
          \Delta(q)\ll\delta^{-2} q^{H_2(\theta)}
                                    (1+\log q)^{-3/2}.
\]
Here both the entropy and its gap from one are bounded below
uniformly, so the geometric bounds absorb the logarithmic factor
toward smaller octaves. Take \(\theta=\rho-1/\log q\) for
sufficiently large q. Bounded derivative of entropy in this
range gives (1), enlarging the constant for the bounded range
of smaller q.

The exponent \(h\) is about 0.950. The bound permits a fixed
positive integer contribution at every q. It gives no absolute
decay of the deficits.
