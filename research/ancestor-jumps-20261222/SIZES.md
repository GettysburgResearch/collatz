# The winning date and the size of each jump

**PROPOSED.** The prerequisites are [Walk](WALK.md),
[Matching](MATCH.md) and [Windows](WINDOWS.md). This proof is about
the history measure. The [guide](README.md) specifies the additional
input for physical counts.

## 1. Statement

Write $\Phi(s)=\nu\{M<s\}$ and
$$
        F(x)=\kappa\sum_{r\ge1}\rho^{r-x}\Phi(r-x),
                        \qquad 0\le x<1.                        \tag{1}
$$
Here $M$ is the largest eligible score at the endpoint of the history,
$I$ the length attaining it, and $J_n=\int_{I=n}\rho^M\,d\nu$.
Since $C\le M<\infty$ almost everywhere,
$\Phi(s)\le U^+(s)$ and $\Phi(s)>0$ for all sufficiently large $s$
(use $\eta$). Thus $F$ is bounded above and away from zero.
There is a finite constant $\mathcal B>0$, independent of the phase,
such that
$$
        n^{3/2}J_n=\mathcal B F(\{pn\})+o(1).                    \tag{2}
$$
In particular $J_n\asymp n^{-3/2}$ for **every sufficiently large**
$n$. A formula for $\mathcal B$ is given in §4.

The function $\rho^x F(x)$ is nonincreasing, right-continuous
and purely atomic in its variation on $[0,1)$. Indeed $\Phi$ is the
strict distribution function of a measure supported on the countable
score set. The weighted sum converges uniformly, with summable total
variations, by the linear bound on $U^+$. For $n>0$ the downward jump
of $F$ itself at $x_n=\{pn\}$ is
$$
                   F(x_n-)-F(x_n)=\kappa J_n.                   \tag{3}
$$
At a positive score $r-x_n$ a maximizing word must have length $n$
by irrationality. Conversely every maximum at that length appears in
this sum. The same identity at zero uses the periodic left limit
$F(1-)$ and $J_0$ by reindexing. No other discontinuities occur.
Thus the discontinuities are dense and their relative sizes satisfy
$$
           n^{3/2}\frac{F(x_n-)-F(x_n)}{F(x_n)}
                           \longrightarrow \kappa\mathcal B.    \tag{4}
$$

## 2. Count candidates first, then test rivals

Fix a positive score $s=q-pn$, initially bounded above by $A$.
We want the unweighted mass $a_n(s)=\nu\{I=n,M=s\}$. Count candidates
$v$ as in Matching §2, including $C\le s$, and first restrict their
count difference $g$ and first fusion $j$ to $0\le g,j\le J$.
By Matching (6) this loses at most $\epsilon_J(1+s)L_n$ in winners.
For each fixed history there are at most
$\sum_{g,j\le J}(2j+1)$ such candidates, by (2)–(4) of Matching.
At fixed score we want to retain the best one only if there is no
strictly better word at any length. For a tie at the same length
prefer larger $D$.

Use the following two rejection tests with parameter $L\ge J+1$,
for $n>4L$. The first concerns the right end of the word, the second
the left end and the older past.

1. **Terminal.** For $b$ the final $L$ letters, check all positive
   words $w$ of length at most $L$ with $q(w)\le q(b)$. Reject if
   eligible and $\sigma(w)\ge s$. This is determined by $b$, since
   $F_b$ specifies the endpoint through $q(b)$ trits. The lengths
   are shorter than $n$ so equality is impossible.
2. **Initial.** For $|d|\le L$ compare with length $m=n+d$.
   Use the actual suffix $u_m$ and its preceding endpoint $Z_m$.
   Try every $0\le g',j'\le L$ and integer
   $|c'|\le j'3^{g'}$, $c'\equiv Z_m\bmod 3^{g'}$.
   Generate the rival from the first $j'$ letters of $u_m$ by
   (3) of Matching, using these parameters in place of $g,c$.
   Require fusion at $j'$ and append the common tail. Reject for
   $g'+\sigma(u_m)>s$, or for equality with $c'>c$.
   The equality case forces $m=n$, $g'=g$, and greater $c'$ is
   exactly greater $D$ by (2) of Matching.

The second test need not check positivity of the rival. Every
constructed word is eligible, and a nonpositive word matching or
exceeding the candidate score can be strictly improved by deleting
a prefix. Both tests are therefore sound.

For fixed $J,A$ the mass of falsely retained candidates, divided by
$L_n$, tends to zero as $L\to\infty$ after taking a limsup in $n$,
uniformly in the allowed scores. In detail, first fix $D$ large and
use [Windows §1](WINDOWS.md) with $G=J$ to discard histories with a
rival outside $m\le D$ or $|m-n|\le D$. Pay the bounded candidate
multiplicity and sum over $g\le J$. In the latter window every
winning rival has score $h\ge s\ge C$. Thus Matching (6) with its
tail applies to it. To sum over unbounded $h$, note $g'\ge h-A$,
so retain a factor $\rho^{(h-A)_+/2}$ as in Windows §2. For fixed
$D$, the omitted portion with $g'>L$ or $j'>L$ is then $o_L(L_n)$
as $n\to\infty$ in the stated order of limits. All other such rivals
are tested.

For $m\le D$ the terminal test suffices once $q(b)\ge D$.
For fixed $D,J,A$ the exception costs
$O_{D,J,A}((1+L)^{D+1}(1-p)^L L_n)$ for $n>4L$.
Indeed $b$ is also the last block of $v$. Conditional on this block,
the positive prefix must reach height $s-\sigma(b)\le A+L$ at a
specified count. Apply Walk (1) and sum over blocks with $q(b)<D$,
paying the bounded initial parameter costs in Matching §3.
This proves the asserted approximation, choosing $D$ before $L$.

## 3. Separate the ends

Here is the precise initial factor. For each $0\le g,j\le J$ integrate
the older past $\omega$ before $u_n$ against $\bar\nu_g$ and call
its endpoint $Z$. Sum over $|c|\le j3^g$ with $c\equiv Z\bmod 3^g$.
Use an initial block $a$ of $v$ of length $k=2L$, of weight $P(a)$.
Require all of the following.

* $a$ is positive. Generate the actual initial block from $a$ by
  (3) of Matching, with first fusion exactly at $j$.
  Through $j$ the actual prefix scores must be at least $-g$.
* Apply the initial rejection test of §2 and require passage.

These conditions are independent of $n,s$. Indeed $\sigma(u_n)=s-g$
by fusion. To compute $\sigma(u_m)-\sigma(u_n)$ use only the extra
$d$ letters from $\omega$ if $d\ge0$, or the deleted $-d$ initial
letters if $d<0$. The same cut supplies $Z_m$ by taking an older
endpoint or applying the deleted branch maps. Each initial fusion
test reads at most $2L$ letters of the actual block. After $j$ the
actual prefix score equals the candidate prefix score minus $g$.
Thus for a positive completed $v$ the conditions on the actual prefix
and on $\omega$ are exactly $C\le s$.

Define $\mathcal B_{J,L}$ by the above sum and integral with integrand
$$
             \rho^g P(a)\,\mathbf1_{\{\text{requirements pass}\}}\,
                                      U^-(\sigma(a)).            \tag{5}
$$
The factor $\rho^g$ changes the candidate mass to the actual mass.
For fixed $J,L$ the parameter measure is finite. These factors decrease
with $L$ for fixed $J$ in the weak sense of nonincrease. Indeed
$P(a)U^-(\sigma(a))$ on positive prefixes is consistent on extension
by the forward counterpart of Walk (4), and the list of initial
rejections only grows. The total mass on positive prefixes is one,
by the weak harmonic equation at zero and irrationality. Hence
$\mathcal B_J=\lim_{L\to\infty}\mathcal B_{J,L}$ exists. These limits
are nondecreasing in $J$ because the rival test does not depend on $J$.

For the terminal factor let $D_b$ be the maximum of the suffix scores
of $b$ (including zero) and scores tested for eligibility and found
eligible in the terminal test. Put
$$
              \Phi_L(s)=\sum_{|b|=L}P(b)
                 \mathbf1_{\{s>D_b\}}U^+(s-\sigma(b)).           \tag{6}
$$
By (5) of Walk this is exactly the mass under $\nu_s$ passing the
terminal test. It converges to $\Phi(s)$ uniformly for $0<s\le A$.
Indeed under $\bar\nu_A$ almost surely there are only finitely many
positive eligible words and the terminal count tends to infinity.
Eventually all those words are tested, simultaneously for all $s$.
Dominated convergence on this finite measure proves uniformity.

For fixed $J,L$ the mass of retained candidates at score $s$ is
$$
          n^{-3/2}\left(\kappa\mathcal B_{J,L}\Phi_L(s)+o(1)\right)
                         \quad (0<s\le A).                       \tag{7}
$$
To see the product explicitly, at the ends $a,b$ the remaining
$n-k-L$ letters of $v$ must go from height $\sigma(a)$ to
$s-\sigma(b)$ at prescribed count, staying positive. Positivity on
the final block, including its entering height, is exactly the strict
suffix part of $s>D_b$. The two heights are bounded at fixed $L,A$.
Walk (3) gives (7) with uniform error. Conversely every such filling
gives a candidate: the older past supplies (2) of Matching and fusion
gives an identical remaining tail. There is no entropy cost for
choosing a different actual path after the fusion date.

## 4. Removing the cutoffs

The preceding estimates give, uniformly on the score grid $0<s\le A$,
$$
 \limsup_{n\to\infty}\ \sup_s
 |n^{3/2}a_n(s)-\kappa\mathcal B_J\Phi(s)|
                           \ll (1+A)\epsilon_J.                  \tag{8}
$$
Here $L$ has been sent to infinity at fixed $J$. A supremum over the
empty grid is zero. Take $A$ large enough to contain a full unit
interval where $\Phi$ is bounded below. By Matching (6) the constants
$\mathcal B_J$ are bounded. Consequently
$\mathcal B=\lim_{J\to\infty}\mathcal B_J$ is finite. Taking this
limit in (8) gives a local mass formula even at scores approaching a
discontinuity. Multiply by $\rho^s$ and sum over $s=r-\{pn\}$,
$r\ge1$. The discarded tails are uniformly small by Matching (7) and
$\Phi\le U^+$. This proves (2). Finally $\mathcal B=0$ would imply
$J_n=o(L_n)$, contradicting (6) of Windows in a fixed window.
This establishes strict positivity and completes the proof.
