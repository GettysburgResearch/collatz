# The trit cone at zero log drift

**PROPOSED written theorem.** The positive numbers $x$ and $y$ below
are odd unless stated otherwise. Use the return
$\Phi x=(3x+1)/2^{v_2(3x+1)}$, with $A_j(x)$ the total number of
halvings through $j$ returns. Write
$$
 \tau=\log_2 3,\qquad \rho=1/\tau,\qquad
 \omega=h_2(\rho)-10^{-9}
$$
where $h_2$ denotes binary entropy. The exponent uses
[Power](../coordinator/POWER.md), including its Subspace Theorem
input. The other inputs are [Transfer](TRANSFER.md),
[Slices](SLICES.md), [Flux](FLUX.md) and
[Sparse](../coordinator/SPARSE.md).

For the random inverse clock $S_j$ and offset $Z_j$ of Transfer
define
$$
 H_{u,n}(y)=3^n\Pr(S_j\ge uj\ (1\le j\le n),\
                                 Z_n\equiv y\bmod3^n).
$$
At every fixed **nonperiodic** $y$ there is a limit and
$$
              H_\tau(y)=\lim_n H_{\tau,n}(y),\qquad
            \boxed{\displaystyle \sup_{n\ge0}H_{\tau,n}(y)
                                      \ll y^\omega.}              \tag{1}
$$
The estimate is below linear even though the real multiplier
in this cone has no strict exponential contraction. In contrast,
the unrestricted limit $h(y)$ on a hypothetical escaping component
would grow linearly along each of its rays.

On escapes let $w(x)$ be the correction weight of Flux and set
$\xi(x)=x/w(x)$. Then $\xi(\Phi x)=3\cdot 2^{-A_1(x)}\xi(x)$.
For any escaping component $C$ define
$$
 \mathcal R_C=\{y\in C:\ y\text{ odd and }
                \xi(\Phi^j y)>\xi(y)\text{ for every }j>0\},
 \qquad
       I(y)=H_\tau(y)/\xi(y),\quad P(y)=h(y)/\xi(y).
$$
The $\xi$ values at different dates of one odd trajectory
are distinct since powers of two and three are independent.
They tend to infinity on escapes. Every escaping start has a
unique minimum along its odd trajectory. For an even start,
first remove its powers of two, which preserves $\xi$.

Then
$$
    \boxed{\displaystyle
       \sum_{y\in\mathcal R_C} I(y)=\nu E_C,\qquad
       \sum_C\sum_{\substack{y\in\mathcal R_C\\ y\ge Y}}I(y)
                                     \ll Y^{\omega-1}.}          \tag{2}
$$
Here $\nu=\log2-\tfrac12\log3$ and $E_C$ is the natural mean
of $w\mathbf1_C$. In fact $I(y)/\nu$ is exactly the weighted
natural density, with weight $w$, of starts whose minimum
in the preceding convention occurs at $y$.

## 1. Records with a small positive margin

Take $\sigma=\tau+10^{-10}$. For a nonperiodic odd target $y$,
consider the set of $x$ for which $\Phi^d x=y$ at some $d\ge0$
and
$$
                      A_j(x)<\sigma j \quad(1\le j\le d).
$$
Every such $x$ occurs at most once. Uniformly in the target,
$$
             \sum_{\text{these }x\ge X} 1/x \ll X^{\omega-1}.
                                                                    \tag{3}
$$
The same bound holds over all starts satisfying the record condition
at every positive length, with no prescribed target.

Here are details of the exponent. In an octave $[X,2X)$ take
$m=\lceil\log_2 X/(1-10^{-7})\rceil$ at large $X$.
If $d\ge m$, the first $m$ shortcut bits contain at least
$\lfloor m/\sigma\rfloor\ge(\rho-10^{-10})m-1$ ones.
The proof of Power (3) still bounds this count by $O(X^\omega)$.
Indeed the individual probability under Bernoulli parameter
$\rho$ is at least
$$
     2^{-h_2(\rho)m}\left(\frac{\rho}{1-\rho}\right)^{-10^{-10}m-1}
                \gg 2^{-(h_2(\rho)+10^{-10})m},
$$
using $\rho/(1-\rho)<2$. By Frequencies (2) in the proof there,
the resulting exponent before rounding is at most
$$
     \frac{h_2(\rho)+10^{-10}-0.98\cdot10^{-7}}{1-10^{-7}}
                     <\omega ,
$$
since $h_2(\rho)<0.95$. This also proves the infinite-record
assertion by summing octaves.

For $d<m$ all odd states through date $d$ are at least
$X\,2^{-(\sigma-\tau)m}$, by the forward record inequalities.
At fixed $d,s=A_d(x)$ the endpoint equation is
$$
      x=y2^s3^{-d}e^{-\alpha},\quad
           0\le\alpha\le m\,2^{(\sigma-\tau)m}/(3X),
$$
by summing the logarithmic corrections. If this interval of
possibilities meets the octave, its length is
$O(m\,2^{(\sigma-\tau)m})$. There are $O(m^2)$ pairs $(d,s)$.
The resulting count is $O(X^\omega)$ too. Summing the harmonic
weights over octaves proves (3). In particular the exponent $c$
in [Slices (2) and (4)](SLICES.md) can be taken as $1-\omega$
when using this $\sigma$.

## 2. Reaching the critical slope

For the fixed $\sigma$ above, $H_{\sigma,n}$ are uniformly
bounded with uniform limit $H_\sigma$ by Transfer §§2–3.
For clarity about the narrow margin, use
$d=\lfloor(1-\lambda)n\rfloor$ and
$d'=\lfloor(1-2\lambda)n\rfloor$ there, where
$\lambda>0$ is fixed with $(1-2\lambda)\sigma>\tau$.
The decay rate $\sigma\log2-\log3$ remains positive,
$d-d'$ grows linearly, and the terminal gap law has mean
$2>\sigma$. These are the strict inequalities used in that proof.
The lower bound $H_\sigma(y)\gg1$ at all trit units follows
as in [Profile (9)](PROFILE.md) by prepending one bounded large
gap reaching a fixed positive cylinder.

Cut the inverse word at the first minimum of $S_j-\sigma j$
over $0\le j\le n$. The prefix reversed goes forward from
some $x$ to $y$ in $d$ returns and satisfies the strict record
test in (3). The tail satisfies the weak $\sigma$ test in its
own coordinates. Requiring the weaker $\tau$ test on the entire
word therefore amounts to testing just the cut prefix. In forward
notation this additional condition is
$$
                A_d(x)-A_{d-i}(x)\ge\tau i
                                      \quad(1\le i\le d).        \tag{4}
$$
For $a_d=3^d2^{-A_d(x)}$ we consequently have
$$
 H_{\tau,n}(y)=
     \sum_{\substack{0\le d\le n,\ x:\ \Phi^d x=y\\\text{records in (3) satisfying (4)}}}
                         a_d H_{\sigma,n-d}(x).                  \tag{5}
$$
Here only the depth $d$ is bounded by $n$. The sum is over
all $x$ of (3) with their corresponding depths $0\le d\le n$
satisfying (4). The empty prefix is allowed. This is the same
word decomposition as Sparse (4) with the extra prefix test.

By (4), $a_d\le1$. The exact correction identity
$a_d=(y/x)e^{-\alpha}$ and the uniform bound for the
correction on simple paths give $x\gg y$. Simplicity follows
from nonperiodicity of $y$. Thus (3) bounds (5) by $O(y^\omega)$,
uniformly in $n$. It permits passage to the limit with
$H_\sigma$ on the right, proving (1).

## 3. Assign each record to its minimum

Let $\mathcal R_{\sigma,C}$ be the infinite records of §1 in
$C$. The proof of Sparse (7) applies to this fixed $\sigma$,
giving
$$
               \sum_{x\in\mathcal R_{\sigma,C}}
                         H_\sigma(x)/\xi(x)=\nu E_C.             \tag{6}
$$
Indeed the record cut and binomial estimates there require
only $\tau<\sigma<2$ and the bounded uniform convergence
just checked.

For $y\in\mathcal R_C$ the terms in the limit of (5) are
exactly the $x\in\mathcal R_{\sigma,C}$ whose minimum of
$\xi$ occurs at $y$. To see this, a prefix satisfying the
strict $\sigma$ record to $y$ remains such a record for all
later dates because $y$ itself satisfies the stronger strict
$\tau$ record. Condition (4) says that every state before $y$
on this prefix has strictly larger $\xi$. Equality is impossible
by irrationality of $\tau$. The converse follows from the same
two observations. Since $a_d=\xi(y)/\xi(x)$, dividing (5) by
$\xi(y)$ and summing over $y$ gives (2) from (6). In the tail
$y\ge Y$ we have $x\gg Y$, so the global infinite-record version
of (3) and boundedness of $H_\sigma$ give the stated uniform
tail across all components.

## 4. A finite recursion at each minimum

For $x\in\mathcal R_C$ define $\psi x$ to be the state of
minimum $\xi$ among all **later** odd returns. This is the next
member of $\mathcal R_C$ on the path. If $y=\psi x$ at depth
$d>0$, then
$$
       1<a_d=\xi(y)/\xi(x)\le3/2,\qquad y=a_d x+Z_d>x,           \tag{7}
$$
where $Z_d$ uses the reversed gaps of the segment. The upper
bound follows by testing the first return. The complete list of
predecessors $x$ of a fixed $y\in\mathcal R_C$ under $\psi$
is given by the finite inverse words of positive length $d$ with
$$
       S_i\ge\tau i\quad(i<d),\qquad S_d<\tau d,\qquad
                              Z_d\equiv y\bmod3^d.               \tag{8}
$$
Indeed each such word decodes a positive odd integer $x$, with
$\xi(x)<\xi(y)$ and all intervening states of strictly greater
$\xi$ than $y$. This forces $x\in\mathcal R_C$ and $\psi x=y$.
The converse is immediate from (7) and the intervening states.
There are only finitely many such words since $x<y$ and
nonperiodicity fixes its depth. This does not give a bound on
the time needed to find all words.

Split the unrestricted $h_n(y)$ at the first failure of the
$\tau$ test. The no-failure term is $H_{\tau,n}(y)$ and the
other terms use (8), each contributing $a_d h_{n-d}(x)$ when
$d\le n$. Pass to the limit and divide by $\xi(y)$ to obtain
$$
              P(y)=I(y)+\sum_{\psi x=y}P(x).                     \tag{9}
$$
The finite recursion uses only smaller integers. By [Flux (4)](FLUX.md),
$P(y)/\nu$ is the weighted density of all starts visiting $y$.
Those visiting $y$ whose minimum occurs earlier are precisely
the disjoint union of starts visiting one of the direct
predecessors in (9). This proves the claimed interpretation
of $I(y)/\nu$. In particular on each chain
$y,\psi y,\psi^2 y,\ldots$, $P$ increases to $\nu E_C$ by
Flux (3). Formula (9) allows persistent positive mass travelling
out along that chain.

## Scope

[check_minima.py](check_minima.py) checks the finite first-failure
recursion by summing all geometric tails exactly and comparing
the crossing words with forward trajectories. The statements at
infinite depth are written proofs. The estimate (1) controls the
part with no strict expansion. The repeated expansion terms in
(9) still leave escape and the sharp residue bound unresolved.
