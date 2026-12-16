# A Gaussian cutoff for past trits, with ordinary binary futures

**PROPOSED.** The singular limiting law in [Law](../dual/LAW.md)
describes a growing number of ternary digits of a large inverse gain.
The transition to failure has a Gaussian profile. In the counting
range of [Tail](TAIL.md) the same profile holds on positive integers,
jointly with a growing number of future parity bits. The proof uses
the scalar limit and positive branch loss of Law, elementary stopping
and the classical central limit theorem for independent, identically
distributed variables of finite nonzero variance.

## 1. Notation and statements

Use the shortcut map and the maximum incoming gain D of
[Inverse](../dual/INVERSE.md). Let $\mu$ be Haar probability on
$\mathbb Z_3$, $t=\log s$ and
$$
   \nu_t=s^2{\bf1}_{D>s}\mu,\qquad G(t)=\nu_t(\mathbb Z_3)\to c>0 .
$$
Write $\sigma$ for the stationary law of
$F_0(z)=z/2$, $F_1(z)=(3z+1)/2$ with reverse weights $1/4,3/4$.
Use a superscript $[d]$ for reduction modulo $3^d$. For positive
finite measures on a finite space put
$$
                \Delta(\lambda,\rho)=\sup_B|\lambda(B)-\rho(B)|.
$$
For probability measures this is total variation distance.
Set
$$
 \kappa=1-\tfrac43\log_3 2,\qquad
 m=\kappa\log3>0,\qquad v=\tfrac23\log2,\qquad
 d_*=\frac{t}{m}=\frac{\log_3 s}{\kappa}.
$$
With $\Phi$ the standard normal distribution function, as
$t,d\to\infty$ independently,
$$
 \boxed{\quad
     \Delta(\nu_t^{[d]},c\sigma^{[d]})
         =c\,\Phi\!\left(\frac{md-t}{v\sqrt d}\right)+o(1).
 \quad}                                                         \tag{1}
$$
In particular at $d\sim d_*$ the transition width is of order
$\sqrt{\log s}$. Well below the transition the distance tends
to zero. Well above it the distance tends to c.

For integer X define the finite measure on pairs of residues
$$
 \Lambda_{X,s,k,d}
       =\frac{s^2}X\sum_{\substack{1\le z\le X\\D(z)>s}}
                 \delta_{(z\bmod2^k,\ z\bmod3^d)} .
$$
Write $U_k$ for the uniform law modulo $2^k$. Binary residues can
equivalently be replaced by the k future shortcut bits, since the
residue-to-word map is a bijection. Assume
$$
  s\to\infty,\qquad
  s=o\!\left(X^{(1-\theta)/2}(1+\log X)^{3/4}\right),
  \qquad 2^k s^{(1+\delta)/\kappa}\le X                           \tag{2}
$$
for any fixed $\delta>0$, where $\theta=h_2(\log_3 2)$.
For $d\to\infty$ the integer result is
$$
 \boxed{\quad
  \Delta(\Lambda_{X,s,k,d},\,c\,U_k\otimes\sigma^{[d]})
       =c\,\Phi\!\left(\frac{md-t}{v\sqrt d}\right)+o(1).
 \quad}                                                         \tag{3}
$$
At bounded d the distance tends to zero. Normalizing by the
actual count of large-gain endpoints gives the same assertions
for probabilities with the factor c omitted.

For example, $s=X^{0.024}$, $2^k\le X^{0.84}$,
$3^d\le X^{0.14}$ give convergence to the product law in total
variation. Thus even joint tests depending on all these bits and
trits are allowed. This is a statement on a growing population,
with a distinct stronger conditioning result for shorter prescribed
futures in §5.

## 2. A lower bound from the probability of one history

Read independent bits backwards with probability $3/4$ of one.
Let $n_j$ be the position of the j-th one, counting from one,
and set
$$
       S_j=j\log3-n_j\log2,\qquad S_0=0 .
$$
The increments of $n_j$ are independent geometric waiting times
on $1,2,\ldots$ with mean $4/3$ and variance $4/9$. Thus the
increments of $S_j$ have mean m and standard deviation v. The
central limit theorem gives
$$
       \Pr(S_d>t)=\Phi((md-t)/(v\sqrt d))+o(1),                   \tag{4}
$$
also for a varying standardized threshold since the limiting
distribution function is continuous. Moving t by $o(\sqrt d)$
does not change the right side by more than $o(1)$.

Stop after d ones. The resulting composition fixes one depth-d
cylinder and has probability
$$
                    3^d4^{-n_d}=3^{-d}e^{2S_d}.
$$
The stationary mass of its cylinder is at least this probability.
Choose $A\to\infty$ with $A=o(\sqrt d)$ and $A\le t/2$.
Let B be the union of the cylinders obtained from histories with
$S_d>t+A$. Each has stationary mass above
$3^{-d}e^{2(t+A)}$, so there are at most $3^de^{-2(t+A)}$
distinct such cylinders. Consequently
$$
  \sigma(B)\ge\Pr(S_d>t+A),\qquad
  \nu_t(B)\le e^{2t}\mu(B)\le e^{-2A}.
$$
This proves the lower bound in (1). It remains valid with arbitrary
overlap among the histories.

## 3. Matching upper bound by stopping the positive loss

For a remaining threshold u the branch relation of Law §3 is
$$
   \tfrac14(F_0)_*\nu_{u+\log2}
    +\tfrac34(F_1)_*\nu_{u-\log(3/2)}-\nu_u\ \ge0
                       \qquad (u\ge0).                          \tag{5}
$$
Start at t and iterate until either d ones have been read or
the running log gain first exceeds $t-A$. Denote the stopped
composition by F, in endpoint-first order, and the stopped log
gain by S. A crossing is possible only at a one. Every remaining
threshold at a leaf is at least $A-\log(3/2)$. Thus
$$
     \rho=\mathbb E F_*\nu_{t-S}\ \ge\nu_t,\qquad
     \|\rho-\nu_t\|_{\rm mass}
          =\mathbb E G(t-S)-G(t)=o(1).                           \tag{6}
$$
For an unbounded stopping time first truncate the number of bits.
The omitted probability tends to zero since $n_d$ is finite almost
surely, and G is bounded. The estimate uses the *total* positive
loss, with no multiplication of a one-step error by d.

On histories reaching d ones before any crossing, the composition
is constant modulo $3^d$. The pushed mass in (6) there is
$G(t-S)=c+o(1)$ uniformly. Those paths thus contribute the same
projected measure up to $o(1)$ as the same paths in $c\sigma$.
For histories crossing by the d-th one, both remaining positive
measures have mass at most
$$
                    c\,\Pr(\max_{j\le d}S_j>t-A)+o(1).
$$
Their distance $\Delta$ is at most the larger of the two masses.
To compare this probability to (4), reverse the independent
increments. Then $\max_{j\le d}S_j-S_d$ has the distribution
of $\max_{j\le d}(-S_j)$ and is tight, since the strong law gives
$S_j/j\to m>0$. The crossing probability is at most
$\Pr(S_d>t-2A)+o(1)$. Together with (4) and the lower bound,
this proves (1).

## 4. Transfer to positive integers

For any integer $Q\ge d$ take the union of the strict stopping
cylinders in Tail §3 with at most Q ones. Denote the union by E.
It is measurable modulo $3^Q$ and has at most $3^Q/s^2$ residues
there. Its omitted part satisfies
$$
       s^2\mu(\{D>s\}\setminus E)\le\Pr(S_Q\le t).                \tag{7}
$$
Indeed bound by the sum of masses of stopped words with more than
Q ones. Multiplying by $s^2$ gives at most their total tilted
probability. Failure to cross by the Q-th one requires $S_Q\le t$.

For the portion E the Chinese remainder theorem compares the
integer and Haar masses on any joint event with error at most
$2^k3^Q/X$ after normalization. There are at most
$2^k3^Q/s^2$ participating residue pairs, each with raw rounding
error at most one. Put
$$
  e_X=\left|\frac{s^2}{X}\#\{1\le z\le X:D(z)>s\}-G(t)\right|.
$$
Subtracting the counted portion from the **total** also bounds
the omitted positive integer mass by
$e_X+\Pr(S_Q\le t)+2^k3^Q/X$. Therefore
$$
 \Delta(\Lambda_{X,s,k,d},U_k\otimes\nu_t^{[d]})
        \le e_X+2\Pr(S_Q\le t)+2^{k+1}3^Q/X.                     \tag{8}
$$
In (2), $e_X=o(1)$ by [Tail (1)](TAIL.md). Take
$Q=\lceil(1+\delta/2)t/m\rceil$. Then (4) and (2) drive the
other two terms to zero. Tensoring both measures by $U_k$
preserves $\Delta$, by taking sections for the upper bound and
cylinder events for the lower bound. Thus (1) gives (3) at
$d\le Q$, including bounded d by weak convergence in Law.
At $d>Q$ project to Q. The lower bound at Q tends to c and
the larger total mass is $c+o(1)$. The right side of (3)
also tends to c, completing the proof.

## 5. Uniformity over particular futures and a sharpness check

For a chosen k-bit word, restrict to the corresponding binary residue
and normalize by $2^k s^2/X$ per hit. If
$$
    s\to\infty,\qquad s\le X^\xi,\qquad 2^k\le X^\lambda,
                    \qquad 2\xi+\lambda<1-\theta ,
$$
the trit law for **each** such word has the profile (1), uniformly
in the word. Indeed use [Tail (5)](TAIL.md) for all events at depths
up to $Q=\lceil 2t/m\rceil$. Here $3^Q 2^k/X=o(1)$ since
$2\xi/\kappa+\lambda<1$ under the displayed assumptions.
At larger depths project to Q as above. This inference uses a
count for the prescribed word itself. Small joint distance in (3)
alone would allow exceptional binary words.

The binary range of (2) is sharp in leading log scale as
$d/d_*\to1$. Suppose the scalar counting range of (2) still holds
but $2^k\ge Xs^{-(1-\delta)/\kappa}$ for some fixed $\delta>0$.
Then
$$
            \Delta(\Lambda_{X,s,k,d},c\,U_k\otimes\sigma^{[d]})
                            \longrightarrow c.                  \tag{9}
$$
In fact the support of the integer measure has size $O(X/s^2)$
by Tail (3). Put $\beta=1-2\kappa$. By [Law (2)](../dual/LAW.md),
apart from a set of $\sigma$-mass $o(1)$ each depth-d cylinder
has mass at most $3^{-(\beta-\varepsilon)d}$, for any sufficiently
small $\varepsilon>0$. Hence the product law gives this integer
support mass at most
$$
 o(1)+O\left(\frac{X}{2^k s^2}3^{-(\beta-\varepsilon)d}\right)
     =o(1)
$$
when $\varepsilon<\delta$. This proves (9). In particular the
leading binary threshold applies even when d is below $d_*$
by a diverging number of transition widths but $d/d_*\to1$.

The cutoff describes typical high-gain endpoints under a specified
sampling rule. None of the arguments extrapolates it to a single
positive endpoint with gain comparable to its own size.
