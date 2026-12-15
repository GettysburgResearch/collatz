# Sharp TV threshold for an entire remote block at each positive trit address

**Proposed theorem using [PR 230, PAIR (1)][p] and [TRIT_FIBRES](TRIT_FIBRES.md), with their research inputs.** At a fixed positive unit one can read an entire final block of the inverse tape, with no holes, up to a sharp proportion of the available time. One may also condition on an earlier prefix of linear length. The point is the error in total variation on exponentially many cells. For given central counts an absolute qualitative error from the progression theorem would appear insufficient. We remove that problem by fitting many candidate end dates inside a square-root window and using one common progression comparison.

Compare [PR 237, INTERIOR][i] for relatively accurate short prescriptions in strict cells, [PR 238, REMOTE_CLOCKS][r] for repeated fixed observations and [WINDOWS](WINDOWS.md) for information on individual samples. We make no claim on a trit address varying arbitrarily with time. The input in PAIR includes [FLOW][f], the smooth-modulus assumption, the Subspace Theorem and mixed-family merger estimates.

[p]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[f]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[i]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/INTERIOR.md
[r]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REMOTE_CLOCKS.md

## 1. Result

Take the ternary law $P=P_y^Z$ at a **fixed** positive integer y coprime to three. Write $E_i$ for the i-th tape letter, $I_a=(E_1,\ldots,E_a)$, $Q_n=\sum_{i\le n} E_i$, $B_{t,m}=(E_{t-m+1},\ldots,E_t)$ and $U_m$ for uniform probability on binary m-words. Use $\mu=1-\tfrac12\gamma$, $\gamma=\log_2 3$, and integers $0\le a\le t-m$. For every fixed $\epsilon>0$,
$$
 \boxed{\displaystyle
 d_{\rm TV}\big(\mathcal L(I_a,B_{t,m}),\mathcal L(I_a)\otimes U_m\big)
      \longrightarrow
 \begin{cases}
  0 & m\le\mu(t-a)-\epsilon t,\\
  1 & m\ge\mu(t-a)+\epsilon t .
 \end{cases}}                                                    \tag{1}
$$
Either conclusion also holds under **any fixed probability absolutely continuous with respect to P**, in particular the strict law at y. The assertions use average conditional TV over the revealed prefix. They do not hold uniformly on all possible prescribed prefixes by this argument.

For $a=0$ the sharp fraction of t is $0.207518\ldots$. Equivalently, with n unobserved letters and then m letters read, one can take $m/n$ strictly below $2/\gamma-1$. Furthermore under P if $t-a\gg t$ and $m=\mu(t-a)+z\sqrt{t-a}+o(\sqrt t)$, the lower limit in (1) is at least $\Phi(2z/\gamma)$. We have no matching upper bound at transition.

## 2. Finite trit weights at the source

For a legal outermost-first word w of length s at y, put $x_w=(y-B_w)/A_w$ in the affine convention of TRIT_FIBRES, $A_w=3^{q(w)}2^{-s}$. Then $x_w$ is a positive integer, $T^s x_w=y$, and its forward parities are precisely w in reverse order. Its cylinder has probability $A_w H(x_w)/H(y)$, allowing zero on multiples of three.

For every $\eta>0$ there is a bounded nonnegative function F of a fixed number J of trits, $F\le H$, such that the subprobabilities
$$
               P'_s(w)=A_w F(x_w)/H(y)                          \tag{2}
$$
on legal paths satisfy $\|P'_s-P|_s\|_1<\eta$ **uniformly in s**. Indeed, after a prefix sampled under P the remainder has exactly the corresponding law at its inverse site. Its relative last minimum is tight uniformly in s. By TRIT_FIBRES §5 we can couple the entire count process to a fair one with an almost surely finite supremum discrepancy D. A last minimum at some $j\ge k$ on the suffix forces either $D>c k$ or an iid upper deviation on some length $j\ge k$ starting at s, where c is sufficiently small. The latter costs $O(e^{-c'k})$, uniformly. Thus truncating the last-minimum formula for H to bounded length is enough. This finite sum of continuous nonnegative functions is continuous on the whole trit space and bounded below on units by $\Lambda\gg1$. Approximate it from below to uniformly small relative error there by a locally constant F, and set F to zero on nonunits. This proves (2).

## 3. One comparison for many end dates

Assume the lower range of (1), and put
$$
     h=\lfloor\sqrt t\rfloor,\quad b=m+h,\quad
     t\le s\le t+h,\quad n=s-b .
$$
Every last b letters at date s contain the desired m letters. At s split the word as vu of lengths n and b. Write $q=q(v)$ and $r=q(u)$. Fix $D_0$ large. Keep
$$
            |q-n/2|\le D_0\sqrt t,\quad |r-b/2|\le D_0\sqrt t.     \tag{3}
$$
The complement has arbitrarily small probability uniformly in s for large $D_0$ and large t by the count coupling. The same holds under the fair b-letter law for r. In (2) a given u requires $x=x_v$ in one class modulo $3^r$. On this class $x_{vu}$ runs through all classes modulo $3^J$ as x traverses the lifts modulo $M=3^{r+J}$, by the affine inverse formula. Hence
$$
 f_u(x)=3^r\mathbf1_{\{u\ {\rm legal\ at}\ x\}}F(x_u)
$$
has mean $\bar F$ modulo M, independently of u. Here $x_u$ denotes inversion of u starting at x. The factor for a particular u in (2) is precisely $2^{-b} f_u(x)$ in addition to $A_v/H(y)$.

Fix a typical u. Group the pairs $(n,q)$ by
$$
     l=\lfloor n-\gamma q\rfloor,\qquad
             R=2^n3^{-q}\in[2^l,2^{l+1}).
$$
There are $O_{D_0}(\sqrt t)$ l's, all equal to $\mu(t-b)+O_{D_0}(\sqrt t)$. In one group take $1\le x\le X$, with X the least multiple of M at least $2y\,2^l$. This contains **all** relevant positive x by $x\le y R$. We have $X/2^l=O_y(1)$ and
$$
   \log_2(X/M)=\mu t-b+O_{y,D_0,J}(\sqrt t)\gg_\epsilon t,\qquad
   \mu(t-b-a)-\log_2 M=\mu(t-a)-b+O_{D_0,J}(\sqrt t)
                                  \gg_\epsilon t .                \tag{4}
$$
In particular $M=3^{r+J}$ is at most a fixed power of $X/M$. Apply [PAIR (1)][p] on this one interval at the common date $j=t-b-a$. The law of $(Q_j(x),T^j x)$ for x uniform in **any** class modulo M is within $o(1)$ of its law on the whole interval. This is uniform over the choices above by the sequence formulation of PAIR. Mixing the classes with nonnegative weights $f_u$ therefore permits replacement of $f_u(x)$ by $\bar F$ against any bounded test of this pair with error $o(1)$ after division by X.

For each $(n,q)$ in the group we need the events
$$
                Q_n(x)=q,\quad T^n x=y,\quad
                 \text{the last a forward bits in reverse order equal }I .
$$
All are determined by the pair at j since $j\le n-a$. Their indicators, summed over $(n,q,I)$ within the group, are bounded by a constant depending only on y. For a nonperiodic y there is at most one hit. For a periodic y of period p each additional lap increases $n-\gamma q$ by $p-\gamma Q_p(y)>0$, by the fixed point identity at a positive site. The permitted range has width one. Thus arbitrary signs on **all** these events, with weights $2^l/R\le1$, give a bounded single test.

Consequently replacing $f_u$ by $\bar F$ in their sums with weights $1/R$ costs $o(1)$ in **sum norm over the entire group**, by $X/2^l=O_y(1)$. Multiply by $2^{-b}/H(y)$, sum over u, sum over l, then divide by $h+1$. The total cost averaged over s is $o(1)$. This is why no rate of order $o(t^{-1/2})$ is required in PAIR.


## 4. Projecting back to the original window

After the replacement the law on $(I_a,q,u)$ for each s factors into a nonnegative measure on $(I_a,q)$ and uniform mass $2^{-b}$ on u satisfying (3). For the true law on the retained event the error in sum norm, averaged over s, has upper limit at most $\eta$ by (2) and §3. The total mass of the replacement is thus bounded on average, even if some individual terms are large. Completing the fair law on u costs at most its omitted probability divided by its retained probability times that mass. Discarding (3) in the true law costs arbitrarily little. It follows by taking the prefix marginal too that
$$
 \frac1{h+1}\sum_{s=t}^{t+h}
     \|\mathcal L(I_a,B_{s,b})-\mathcal L(I_a)\otimes U_b\|_1
                                       \longrightarrow0 .
$$
Here one first takes the limit superior in t, then sends $D_0$ to infinity and $\eta$ to zero. Projecting each term onto the same m dates proves the lower-range assertion in (1).

## 5. Separation and changes of measure

Let $J_s=-\log_2 P(I_s)$ at the sampled word, with $J_0=0$. In this notation
$$
              J_s=s-\gamma Q_s+O_{\Pr}(1)
$$
uniformly in s. Indeed $J_s-(s-\gamma Q_s)=\log_2(H(y)/H(x_{I_s}))$. The lower bound on H at units and the uniform tightness used in (2) show that this logarithm is tight. More explicitly $\mathbb E[1-F(x_{I_s})/H(x_{I_s})]<\eta$ and F is bounded. Therefore the conditional information of the sampled final m letters given $I_a$ is at most
$$
       J_t-J_a=(t-a)-\gamma(Q_t-Q_a)+O_{\Pr}(1).
$$
Under the product comparison the event of conditional information $\le m-t^{1/4}$ has probability at most $2^{-t^{1/4}}$ by counting for each prefix. Under P the count coupling bounds the actual probability below by $1-o(1)$ in the upper range of (1), and by $\Phi(2z/\gamma)-o(1)$ at the stated transition, by the ordinary binomial CLT. This proves the assertions for P.

For a change of measure the upper-range separating event remains typical by absolute continuity, and its product-measure bound was conditional on every prefix. In the lower range approximate the Radon–Nikodym derivative in $L^1(P)$ by a bounded nonnegative function of a fixed finite prefix. Include this prefix in $I_a$ by increasing a if necessary, halving the margin in (1). Multiply the comparison by the prefix function, project, and let the approximation error tend to zero. The strict law qualifies by the empty-initial-word term of the last-minimum mixture.

## 6. Where the result stops

This proves a block result with a fixed proportional margin. It does not replace a moving inverse address of size $2^{\Theta(t)}$ by a fixed address. The factor $X/2^l$ and the multiplicity in §3 explain the limitation. Even at a fixed y the theorem does not assign an accurate relative probability to an exponentially rare individual reading. The ordinary forward parity path of a specified x can be exactly such a reading.

[contiguous_check.py](contiguous_check.py) tests the inverse-word factor, the class mean and the grouped multiplicity with exact arithmetic.

