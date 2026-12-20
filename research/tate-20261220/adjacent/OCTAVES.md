# From ordinary rotations to a local change of one bit

**PROPOSED, source-qualified.** This proves (3) of [Ordinary](ORDINARY.md). The new issue relative to [Current](CURRENT.md) is that a specified binary prefix at an ordinary integer produces a restriction modulo a power of three. [PR 248, Renewal §7][ren] lets us average that restriction away inside a common block.

## 1. Comparison lemma

Use the notation of Ordinary. A record at common date N is the current state and the grade, which advances by one at each odd departure. Assume the symmetric tests $\Psi_n$ are bounded by one, use grades only by their difference and vanish on identical records. Assume also that a **common** further advance of up to $C\sqrt n$ shortcuts changes the value by $o(1)$ uniformly for each fixed C when the states are at least $2^{n/3}$. The grades are advanced too. For the tests of interest this follows from the exact invariance or the smoothing in Ordinary §4. For every comparison below the states at these dates are that large by the worst-case halving bound.

Assume the angular comparisons in Ordinary §3 satisfy
$$
              \mathbb E\Psi_n(Z_0,Z_r)\longrightarrow L(c)
           \quad\text{whenever}\quad r/\sqrt n\to c>0 ,
           \qquad \ell=\lim_{c\downarrow0}L(c)/c
$$
with finite $\ell$. We claim that for fixed $d,h\ge0$, any fixed residue class $a\bmod3^d$, integer D and bounded interval I of positive length with positive lower endpoint, taking x uniform in $2^n I$ in that class, the pair
$$
           x,\ 3^h x+D\qquad\text{at grades }0,h
$$
satisfies
$$
              \sqrt n\,\mathbb E\Psi_n\longrightarrow
                         (\ell/\mu)H(h,D).                         \tag{1}
$$
Both arms start together and are recorded at N. The same formula averaged over finitely many fixed prefix charts holds after restarting at a bounded common date with their new grade gaps and intercepts.

### Basic estimates

Conditional on the indicated trit class, the first $\lfloor3n/4\rfloor$ bits of x differ from uniform in total variation by $O_{I,d}(2^{-n/4})$, by counting binary residues. The same holds after splitting a fixed prefix and using the remaining progression, at a cost in the constant. The **classes** at a given date mean identical state and grade. Their equality is determined by these low bits because the unread common term cancels at a grade tie. Class fusion is permanent. Ties (1) bounds the scaled expected absolute test by
$$
                  C(1+h+\sqrt{\log(2+|D|/3^h)})
$$
in limsup, independently of the fixed I, d and a. For three fixed arms all three classes remain distinct at N with probability $o(1/\sqrt n)$ by Ties §4.

Use also the antisymmetric test $\Phi_n=\operatorname{sgn}(q_2-q_1)\Psi_n$ with the recorded grades q. A bounded common change of the observation date affects the scaled expectation of either test by $o(1)$. For $\Psi_n$ this follows from stability times the probability of nonfusion at the earlier date. For $\Phi_n$ a sign change additionally requires a bounded gap and nonfusion there. This last event has probability $o(1/\sqrt n)$: for any fixed bound B, at date N with gap at most B and classes distinct, the conditional probability of fusion by $N+\lfloor\epsilon n\rfloor$ tends to one on bounded displacements as n grows. More explicitly, the part surviving this extra interval has scaled mass $o(1)$ by the uniform tail of Ties applied at N and Cauchy–Schwarz using the bounded second moment of $1+\sqrt{\log(2+V_N)}$ from Ties §4. Here one multiplies by the indicator of nonfusion at N. The part fusing during the interval has scaled limsup $O_{h,D}(\epsilon)$ by the exact survival limit in [Tail](TAIL.md). Send $\epsilon$ down to zero. The same reasoning works at any bounded shift of N.

On any triple the signed comparisons add along a chain,
$$
                  \Phi_n(1,2)=\Phi_n(1,3)-\Phi_n(2,3),              \tag{2}
$$
unless the three classes at N are distinct. This is why the test is taken directly on the common records. After a bounded prefix of t bits, the next base state at grade q has the form $3^q U+c$ for $x=2^t U+r$. If the prefix fixes $x\bmod2^t$ and the input is in one trit class, this state ranges over a full interval in a class modulo $3^{q+d}$, up to endpoints. After sorting by grade every other state equals this base times the relevant power of three plus an integer. The statements about triples and cuts hold separately on the finitely many prefixes.

## 2. Removing a translation at equal grades

We show
$$
             \lim_n\sqrt n\,\mathbb E\Phi_n(x,x+D)=0               \tag{3}
$$
even inside a specified trit class. Fix a large m and split x into blocks $x=2^m R+r$, $0\le r<2^m$. Discard partial end blocks at negligible cost for fixed m. Introduce the common reference arm **starting at date m** in state R, grade zero. Each first arm at that date has grade $q=Q_m(x)$ and state $3^q R+c$ with $c=T^m r$. This gives finitely many fixed triple charts after conditioning on the low word. Use (2) to reduce to the difference of two comparisons against R. For the translated arm replace R by its own block index. A change requires a boundary crossing, on at most $|D|$ residues out of $2^m$ for $2^m>|D|$. On each such word the two comparisons have scaled limsup cost $O_D(1+m)$ by §1, since $q\le m$ and intercepts are bounded by $\exp(O_D(1+m))$. This replacement costs $O_D((1+m)2^{-m})$ in scaled limsup. Translating the whole physical interval by D changes only boundedly many points at its ends.

It remains to compare one arm against its own R, between initial classes a and $a+D$ modulo $3^d$. Split R itself into classes modulo $3^d$. For each such class r runs through a specified class modulo $3^d$ inside its block. By [Renewal §7, translated comparison][ren] the two laws of **$(q,c)$** have total variation $O_{B,d}(m^{-B})$ for every B. Indeed translate the length-$2^m$ block once to positive integers, use time m, and subtract the known translation times $3^q$ in the output for a translation by a multiple of $2^m$. This also handles $r=0$. The allocation of block-index classes under either sampling differs from uniform by $O_d(2^{-m})$ in the n limit, by the count of r in each class. Conditional on that class and $(q,c)$ the remaining R is uniform on the same progression interval.

Given $(q,c)$ and the class of R the averaged test costs only $O(1+m)/\sqrt n$ in limsup after restoring the scale, again by §1. All the comparisons use finite sums for fixed m. Thus the scaled difference is bounded in limsup by
$$
                    O_{D,d,B}((1+m)(2^{-m}+m^{-B})).
$$
Let m grow. Applying an unscaled block distribution estimate directly at the final horizon would have lost the required rate.

## 3. A single scalar

From any sequence take a subsequence giving limits for the scaled signed comparisons on all fixed charts and rational intervals. The bound of §1 times interval length gives a Lipschitz primitive for each interval measure. Thus limits exist on all fixed real intervals by approximation and are averages of bounded densities. As usual endpoints cost exponentially little. Denote these densities by $K_{d,a,h,D}(s)$ at physical position $s=x/2^n$.

Use (2) for $x,3^h x+D,3^h x+D'$ and (3) on the last two arms, in the induced trit class. This removes D. Use it for $x,x+e,3^h(x+e)$ to remove a, since translation by fixed e changes only the trit class at the same limiting s. Averaging over a then removes d. The chain of powers of three yields
$$
            K_h(s)=\sum_{i=0}^{h-1} b(3^i s),\qquad b=K_1 .
$$
All equalities of densities hold almost everywhere for Lebesgue measure. The function b is bounded globally by §1. Take one common shortcut on $x,3x$. The even branch has new base $x/2$, the odd branch has new base $v=(3x+1)/2$ and second arm $3v-1$. Their weights tend to half. The trit restriction in the second branch is already allowed. The observation shift costs $o(1)$ in the scaled expectation by §1. Consequently
$$
                     b(s)=\tfrac12 b(s/2)+\tfrac12 b(3s/2).
$$
Iterate j times. The formula for $b(3s)$ differs from that for $b(s)$ by translating a binomial law one unit, of sum-norm cost $O(j^{-1/2})$. Therefore $b(3s)=b(s)$, and the equation gives invariance under two as well. In log coordinates the resulting periods generate a dense subgroup. Continuity of translations in local $L^1$ implies constancy almost everywhere. Denote the constant by z. Every signed limit on this subsequence is $zh$. The preceding integral bounds also allow fixed continuous sampling densities on compact positive intervals, by uniform approximation.

## 4. Calibration at larger angular separations

Apply [Octave §3][oct] to the angular columns of Ordinary. At activation of r, the signed grade gap is
$$
             d=r-Q_{l_r}(X_0),\qquad \mathbb E d\to\mu r
$$
for each fixed r. Indeed conditional on each real piece the count is asymptotically binomial with $l_r$ trials, and $\int_0^1 l_r\,dv=\gamma r$. Splitting by the low bits of $X_0$ and the fractional part of U gives finitely many charts for fixed r, with continuous sampling densities up to piece endpoints. To see this explicitly write $U=2^{l_r}V+e+\theta$ with e integral in $[0,2^{l_r})$ and $0\le\theta<1$. The later arm is $3^r V+\lfloor3^r(e+\theta)/2^{l_r}\rfloor$. Split $\theta$ at the finitely many changes of the floor. The density of each cell is obtained from $1/(U\log2)$ with relative error $O_r(2^{-n})$ by replacing the fractional part there by zero. The earlier arm is $3^{Q_{l_r}}V+T^{l_r}e$. This justifies the progression and density conditions of §3, including when the order reverses. Hence the scaled signed expectation tends to $z\mu r$ on the extracted sequence.

We record an estimate for removing signs. For a fixed chart the scaled limsup probability of a grade tie by N with classes still distinct at N is at most
$$
                       C(1+\sqrt{\log(2+V_0)}),                   \tag{4}
$$
where $V_0$ is its initial normalized displacement. Subtract the first-tie tail from the nonfusion tail in Ties (1). For angular arms at activation $\mathbb E\sqrt{V_0}=O(1)$ uniformly in r by the residual contraction in Octave §3. On initial negative gaps the entire scaled test has limsup bounded by the mean of $C(1+|d|+\sqrt{\log(2+V_0)})$ restricted to them. The negative part of d has bounded expectation uniformly in r by its positive linear drift and binomial tails. It follows for fixed r that the scaled **unsigned** expectation differs from $z\mu r$ in limsup by an absolute constant independent of r.

We need the angular expectation for $r\to\infty$, $r=o(\sqrt n)$. In fact
$$
                   \frac{\sqrt n}r\mathbb E\Psi_n(Z_0,Z_r)
                                         \longrightarrow \ell.   \tag{5}
$$
Here is the chaining detail. At activation $|d|/r\to\mu$ in mean, with $|d|=O(r)$, and the same uniform residual moment holds. With $N'\sim N$, the limsup of $\sqrt N/r$ times the nonfusion probability by $N'$ is at most $\kappa\mu$, $\kappa=2/\sqrt\pi$. The first-tie estimate is uniform for $1\le h=o(\sqrt N)$ by the stopping argument of [Small shifts §2](SMALLSHIFTS.md). Count all paths not tied by $(1-\epsilon)N'$ and use Ties (1) after earlier ties for a total extra $O_\epsilon(1/\sqrt N)$, then send $\epsilon$ down. Tape approximation errors for the angular sample are exponentially small by Octave §3.

Take $m=\lfloor c\sqrt n/r\rfloor$ and use columns $0,r,\ldots,mr$. At common date N let F count links without fusion, and J indicate distinct extreme classes. Then
$$
           \limsup_n\mathbb E(F-J)
             \le\sqrt2\kappa\mu c-\operatorname{erf}(\sqrt2\mu c)
             =O(c^3).
$$
Indeed rebasing each link leaves at least $N-O(\sqrt n)$ dates. On the extremes use the lower bound of no grade tie with initial absolute gap divided by $\sqrt N$ tending to $\sqrt2\mu c$. At the common date the sum of tests differs from the extreme test by at most $3(F-J)$ by the single-change argument of Small shifts. After rotation an individual link is stationary with the observation date shortened by $l_i\le O(\sqrt n)$ and grades shifted by a common i. Replacing this earlier date by N costs $o(1)$ times the probability of nonfusion at the earlier date, bounded using the deterministic earliest date. Thus the error summed over links tends to zero even though the shortening depends on the rotated sample. The extreme test has limit $L(c)$. Divide by c and send c down to obtain (5).

Choose r growing successively sufficiently slowly on the extracted subsequence that the fixed-r scaled unsigned estimate holds within a constant and $r=o(\sqrt n)$. By (5), $z=\ell/\mu$.

## 5. Fixed bits

For the original chart stop after m fixed steps. On surviving prefixes order the arms by grade and apply §3 in this order, using symmetry for the unsigned test. The scaled signed expectation in the new order tends to $z\,\mathbb E|d_m|$ averaged over the prefixes. Its difference from the unsigned expectation has scaled limsup at most
$$
            C\mathbb E[\mathbf1_{\sigma>m}(1+\sqrt{\log(2+V_m)})]
$$
by (4). This tends to zero by Tail §1. Send m to infinity for (1). All extracted subsequences give the same answer.

For a fixed bit a exchange the arms when needed so the bit in x is zero. Each of the $2^a$ lower prefixes is then equally likely. At date $a+1$ use §1 on the remaining trit progression, including the bounded change of observation date. Averaging (1) gives the factor $A_a$ of Ordinary. This completes the proof.

[ren]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/flip_audit/RENEWAL.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/ec2fe24dcfd3870ef579f813bc02d95d527fbae0/research/inverse-circuits-20261220/OCTAVE.md
