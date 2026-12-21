# A gap in the exponential rates of single arithmetic layers

**PROPOSED, SOURCE-QUALIFIED.** This uses the uniform upper estimate in [Rate (4)](RATE.md) from [PR 248, Fourier §4][fourier], and [Flux](../records/FLUX.md), [Octaves §1](../records/OCTAVES.md) and [Concentration](../records/CONCENTRATION.md). The main result of §§1–3 does not use the supplied-state lower bound of Fourier §5. Use the ordinary positive shortcut.

## 1. Either zero exponent or the entire entropy cost

Fix $1/2<p<.55$. At each length t choose $j=\lfloor pt\rfloor$, $h=2j-t$ and use $x(w)$ from [Law](LAW.md). Form
$$
             W_t=\sum_{|w|=t,\ |w|_1=j}\frac1{x(w)},\qquad
             B_t=\sum_{\substack{|w|=t,\ |w|_1=j\\
                          b_i<h\ (0\le i<t)}}\frac1{x(w)}.
$$
Finitely many t with nonpositive h are ignored. There is no terminal test. Put $I(p)=p\log(2p)+(1-p)\log(2(1-p))>0$.

* If a single constant bounds $\tau(x)/(1+\log x)$ for **all** positive x, then for every fixed p in some open interval immediately to the right of $1/2$,
$$
               \lim_t\frac{\log B_t}{t}
                  =\lim_t\frac{\log W_t}{t}=-I(p).              \tag{1}
$$
* If no such constant exists, then for **every** $1/2<p<.55$,
$$
             \limsup_t\frac{\log B_t}{t}
                 =\limsup_t\frac{\log W_t}{t}=0.                \tag{2}
$$
If a positive input fails to reach 1 then the limsups in (2) are limits.

In particular even a strict exponential upper bound at one such bias, at all sufficiently large lengths, forces the exact entropy cost throughout a possibly different neighborhood. The conclusion holds with any nearest-grade convention $j=pt+O(1)$. The positive size of that neighborhood has no effective lower bound in the proof. Formula (1) requires a time hypothesis. It is not an unconditional exponential upper bound.

## 2. Proof of the sharp side

Ballot counting gives $W_t\ge B_t\ge(h/t)2^{-t}\binom tj$, giving both lower rates. To bound $W_t$ above write $w_p(t,j)=(2p)^j(2(1-p))^{t-j}=\exp(tI(p)+O_p(1))$. This weight is multiplicative under concatenation. Each letter costs at most $\exp(\ell)$ where $\ell=\log(2p)$ tends to zero.

Consider any launch contributing to $W_t$, and take the last strict record date v **at or before t** above 2 with state y, using the score $11i-20Q_i$. Include the empty record for starts above 2. The two smaller launches give nothing for large t. Write $l=t-v$. The prefix with its tilt has total harmonic weight at most $C_\epsilon e^{\epsilon v}/y$ by Rate (4). That bound holds at every odd y by its proof. For a fixed even unit y choose an **odd unit** $y'$ with $y'\equiv y\bmod 3^v$. For every prefix grade $q\le v$ its integrality test is exactly a congruence on the endpoint modulo $3^q$. All strict-record inequalities are parity tests. Positivity is automatic for legal inverses of positive targets, and the number of paths at each grade is unchanged by the replacement. The weight $y/z$ on a launch z is uniformly comparable to $3^q/2^v$ by Flux (6), as is $y'/z'$ at $y'$. Choose $y'>2$. Thus Rate (4) holds at all $y>2$ by a constant-factor comparison, with nonunits admitting only the all-even path.

If y is terminal, the remaining centered increment $2Q_l(y)-l$ is bounded above by $\tau(y)+1$. Since
$$
         \log w_p(l,k)=\tfrac l2\log(4p(1-p))
                         +\tfrac{2k-l}{2}\log(p/(1-p)),
$$
the suffix costs at most $\exp(C_p(\tau(y)+1))$ with $C_p\to0$ as $p\downarrow1/2$. Using the assumed time bound and Flux (3) shows that this cost times $1/y$ is summable over terminals for p sufficiently close to half.

For a nonterminal y there is a next record above 2, and it occurs after l. Hence $y\ge\kappa^{-l}$ by Flux (5) and $Q_i(y)\ge.55i$ for all $1\le i\le l$. In each octave of exponent $a\ge l\log_2(1/\kappa)-1$ take the first $\lfloor c_0l\rfloor$ letters for small fixed $0<c_0<\min(1,\log_2(1/\kappa))$. The parity bijection on full periods and the binomial tail give harmonic mass $O(e^{-c_1l})$ in that octave, adjusting the constant for small l. Also $y\le x(w)<2^t$ since each retained record decreases the state. There are at most $t+1$ octaves. The suffix costs at most $e^{\ell l}$, so choose p close enough that $\ell<c_1$. The total over v and y in both cases is $O_\epsilon((1+t)^2e^{\epsilon t})$ after tilting. Dividing by the tilt and letting $\epsilon\downarrow0$ proves (1). Notice that simply bounding the number of records does not bound the intervening incomplete block. The exponential no-crossing estimate pays for it.

## 3. Proof of the zero side

If the logarithmic bound fails, there is a failed unit terminal y or a sequence of successful unit terminals y with $\tau(y)/(1+\log y)\to\infty$. Indeed a multiple of 3 reaches a unit at most twice its size in $O(1+\log x)$ steps and a unit reaches its terminal in that time with no increase in size, by Flux (5). A failed unit cannot end in the cutoff.

For a failed y let t range over all large integers. For the successful sequence take $t=\lfloor\tau(y)/2\rfloor$. In both cases $y=\exp(o(t))$ and the terminal has no next crossing for at least t steps for large t, because any crossing from it reaches at most 2 and is followed by at most one step to 1. Consequently $b_s(y)\ge s/10$ for $s\le t$ and each level k through $h+\sqrt t$ is first attained at some $k\le s_k\le10k<t$. The strict inequality with a linear margin uses $p<.55$.

For each $|k-h|\le\sqrt t$ take all incoming records to y at $v=t-s_k\asymp_p t$ with $b_v=h-k$. Their total harmonic weight is $\gg_p1/(y\sqrt t)$ by Octaves (3) and the unit minimum of Flux. All launches are below $2^t$ since $x\le2^v y$ and $s_k\gg_p t$. These are disjoint last records. Remove any launches that have already reached h by v. The cost is $O_p(e^{-c_p t})$ summed over all octaves through t by Concentration (1) because h grows linearly. The remainder contributes to $B_t$, giving $W_t\ge B_t\gg_p1/y$. The upper bound $W_t\le 1+t\log2$ is elementary. This proves (2).

## 4. Exact grades for fixed record endpoints

Under the additional lower input of Rate §2, at **every** grade $j/t\to p$ in an open neighborhood of half, the incoming harmonic mass to 4 at a strict record with this exact t and j has log divided by t tending to $-I(p)$. The upper bound follows from Rate (4). For the lower bound use $d=j-1$ odd returns at endpoint 5, with fixed parameter $p'>p$ close to p. Retain totals within $\epsilon d$ of $d/p'$ for small $\epsilon<1/p-1/p'$. Append $5\to8\to4$ and prepend precisely enough even departures to make length t. The number of leading halvings added is $O((|p'-p|+\epsilon+o(1))t)$ and nonnegative for large t. Strict-record inequalities remain true. Distinct inverse gap words give distinct starts since the initial halving run is determined by the launch and the remaining launch is odd. In the $p'$ tilt each added halving costs $1-p'$, while the two appended steps cost a bounded positive factor by the harmonic ratio. The retained mass before padding is at least $\exp(-o(t))$ by Rate §2. Remove the tilt, then take $\epsilon\downarrow0$ and $p'\downarrow p$. This gives the claimed lower bound.

Consequently the same lower exponential rate holds for actual first hits at that grade by appending $4\to2\to1$ after starting two steps earlier. The upper limit for first hits can be higher in the presence of unusually long terminal times. This last assertion is only a lower bound.

[fourier]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/FOURIER.md
