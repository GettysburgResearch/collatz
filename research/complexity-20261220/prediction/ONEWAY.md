# Linear one-way communication on ordinary and survivor launches

**PROPOSED.** For a uniform positive $n$-bit integer $X$ split off its highest $d=\lfloor n/3\rfloor$ digits. Alice has the remaining low digits. Bob has the high digits and must predict the parity of $T^n X$. Any **one-way** message from Alice to Bob giving fixed positive average advantage requires $\Omega(n)$ bits or qubits. This allows randomness and arbitrary finite prior entanglement. A single low-to-high streaming pass therefore requires linear space even for average prediction of one bit.

On the [global least ancestor distribution](ANCESTORS.md) at $r=n-h$ with $h\ge c n$ for fixed $c>0$, the result still holds with $d=\lfloor h/3\rfloor$. In this version both parties may know the lowest $r$ digits.

The main input is the separated-count cancellation [Terminal (3)](TERMINAL.md), which uses RATES and WIENER of PR 233. No deterministic flip theorem or small-list estimate is needed here. For unrestricted interaction the separate [spectral argument](APPLICATIONS.md) has a weaker exponent.

## 1. Exponentially few large autocorrelations

Write $f_j(y)=(-1)^{T^j y}$, $M=2^{j+1}$, and set
$$
           C_j(t)=\mathbb E_{y\bmod M} f_j(y) f_j(y+t).
$$
For every fixed $\epsilon>0$, there exists $a>0$ such that for all sufficiently large $j$,
$$
             \#\{t\bmod M: |C_j(t)|\ge\epsilon\}\le M e^{-aj}.     \tag{1}
$$
The threshold is fixed. This does not assert exponentially small typical correlations.

Suppose instead along some sequence there is a set $E$ of $M\exp(-o(j))$ such shifts. Draw $t$ uniformly on $E$, and independently $y$ uniformly modulo $M$. Use the ordinary sum $y+t$ with any fixed representatives. Periodicity allows reduction of that sum modulo $M$. Put $m=\lfloor j^{1/3}\rfloor$, $k=j-m$ and
$$
          D_u=Q_u(y+t)-Q_u(y),\quad B_u=\sum_{i=1}^u (D_i-D_{i-1})^2
$$
where $Q_u$ counts the odd departures among the first $u$ steps.

Under **independent uniform** inputs $y,y'$ modulo $M$ their two departure strings of length $k$ are independent fair strings. This follows from the triangular parity bijection, since exposing the next input bit toggles the next parity. Thus the number of dates with different departures is binomial with parameters $k,1/2$. Our law of $(y,y+t\bmod M)$ is this product law restricted to a fraction $\exp(-o(j))$ of all pairs. The exponential tail bound for every fixed linear deviation implies $B_k/j\to1/2$ in probability under our law too.

With $t$ known and the first $u$ low bits of $y$ exposed, both next parities have the form of a fixed bit XOR the **same** fresh bit. Hence a hold or a jump of $D$ is determined before that bit arrives, and at a jump its sign is conditionally fair. Generate the fresh bits at holds from one independent queue of fair bits and the jump signs from another, choosing the unique corresponding input bit at each jump. Thus $D_k=S_{B_k}$ on this coupling, with $S$ a simple symmetric walk. Dependence between the clock and walk is allowed. For every $\xi,\eta>0$,
$$
 \Pr\big(|D_k-S_{\lfloor j/2\rfloor}|>\xi\sqrt j\big)
 \le \Pr(|B_k-\lfloor j/2\rfloor|>\eta j)
       +O((\eta+1/j)/\xi^2),
$$
by the maximal inequality for the forward and backward windows of the walk. Sending $\eta$ to zero gives $D_k/\sqrt j\Rightarrow N(0,1/2)$ and in particular $\Pr(|D_k|\le2m)=o(1)$.

Conditional on $t$ and the low $k$ bits, both residual states are affine on the same fresh $m+1$ bits, with slopes $3^{Q_k(y)}$ and $3^{Q_k(y+t)}$. The carry from adding $t$ goes into the second intercept. Outside the small-gap event, [Terminal (3)](TERMINAL.md) bounds the conditional correlation in modulus by $O(j^{-c_0})$. Taking absolute values before averaging gives
$$
           \mathbb E_{t\in E} |C_j(t)|\le
                    \Pr(|D_k|\le 2m)+O(j^{-c_0})=o(1),
$$
contradicting the definition of $E$.

## 2. A one-way information bound

Let $A$ be Alice's classical input. A function of it gives $b\bmod M$ with
$$
                        \max_s\Pr(b=s)\le e^{o(j)}/M.              \tag{2}
$$
Bob receives an independent challenge $Z$ uniform on a subset of size at least $\kappa M$, with $\kappa>0$ constant. The label is $L=f_j(b+uZ)$ for a fixed odd integer $u$ known to both parties. Any one-way protocol with success at least $1/2+\nu$, fixed $\nu>0$, costs $\Omega_{\kappa,\nu}(j)$ qubits.

Indeed for any distribution of $b$ with maximum atom at most $e^{aj/2}/M$ and $a$ from (1), take independent copies $b,b'$. We have
$$
 \mathbb E_Z\left|\mathbb E_b f_j(b+uZ)\right|^2
 \ \le\ \kappa^{-1}\mathbb E_{b,b'} C_j(b'-b)
 \ \le\ \kappa^{-1}(\epsilon+e^{-aj/2}).                            \tag{3}
$$
The first inequality extends the nonnegative square to all residues and uses the odd multiplier. For the second, condition on $b$ and apply (1) to $b'$.

Imagine drawing $s=\lfloor aj/(8\ln 2)\rfloor$ independent challenges $Z_1,\ldots,Z_s$ for the same Alice input. Write $\mathbf Z$ for the full list, and $L_i=f_j(b+uZ_i)$. These labels are defined mathematically, with no simultaneous measurement assumption. For fixed previous challenges, the previous labels $L_{<i}$ partition Alice's inputs into at most $2^s$ cells. Cells of probability below $e^{-aj/4}$ have total probability at most $e^{-aj/8}$. On all other cells the conditional law of $b$ satisfies the hypothesis of (3) by (2), and $Z_i$ is still an independent challenge. The later challenges give no extra information. By (3), Cauchy–Schwarz and $h_2((1+t)/2)\ge1-|t|$ for binary entropy in bits,
$$
            H(L_i\mid\mathbf Z,L_{<i})
                   \ge 1-\sqrt{\epsilon/\kappa}-o(1).               \tag{4}
$$

Fix public randomness to achieve at least the stated average success. Bob's register $R$ before choosing a measurement consists of his prior register and the $q$ transmitted qubits. His prior register alone remains independent of $A$ by no-signalling. Thus $I(A;R)\le2q$ by the chain rule and the bounds $-q\le H(\text{message}\mid B)\le q$ for any conditioning register $B$. Bob can postpone his own local processing until the message arrives. Measuring only for challenge $i$ gives error at most $1/2-\nu$ in the marginal experiment. Data processing and the binary error entropy bound imply
$$
                  H(L_i\mid R,\mathbf Z,L_{<i})\le h_2(1/2-\nu).
$$
Here one can discard previous labels and other challenges, then measure and use that the true label is determined by the guess and the error bit. This argument uses the same pre-measurement state in each separate entropy inequality. For the quantum entropy facts see [these lecture notes, §§8–9](https://qi.rub.de/courses/qit21/qit22.pdf#page=103), in particular the Araki–Lieb inequality and data processing.

Since $\mathbf Z$ is independent of $(A,R)$ and the labels are determined by $(A,\mathbf Z)$, we get
$$
 \begin{aligned}
   2q &\ge I(A;R\mid \mathbf Z)\ge I(L_1,\ldots,L_s;R\mid\mathbf Z)\\
      &=\sum_{i=1}^s I(L_i;R\mid\mathbf Z,L_{<i})\\
      &\ge s\big(1-\sqrt{\epsilon/\kappa}-h_2(1/2-\nu)-o(1)\big).
 \end{aligned}
$$
Choose $\epsilon$ sufficiently small in terms of $\kappa,\nu$ before fixing $a$. This proves the information bound, including classical messages.

## 3. From an ordinary launch to the label problem

Use $p=n-d$ and $X=v+2^p Z$, so $v$ is uniform on $[0,2^p)$ and $Z$ independently uniform on the ordinary $d$-bit interval. Put $j=d$, $q=Q_p(v)$, $b=T^p v\bmod M$. The exact sign is $f_j(b+3^q Z)$. By [Applications §2](APPLICATIONS.md) one may discard rows of total probability $o(1)$ such that on retained rows
$$
                    \Pr(q=l,\ b=t,\ \text{retained})\ll n^{10}/M
$$
for every $l,t$. Discard also count classes whose retained probability is below $n^{-3}$, losing at most $(p+1)n^{-3}$. On every remaining class (2) holds uniformly with a polynomial numerator. Conditional on that class the high word is still uniform on a quarter of all residues. A protocol with fixed positive advantage overall must have at least half that advantage on some remaining class, so §2 applies even if the count is revealed for free.

The same argument works on a uniform $h$-bit word $z=v+2^p Z$ with $d=\lfloor h/3\rfloor$, $p=h-d$, predicting $f_h(3^A z+b_0)$ for fixed $0\le A\le Ch$ and arbitrary $b_0\in\mathbb Z$. Replace the row bound by [Ancestors §5](ANCESTORS.md) with its Subspace Theorem input. There $q=Q_p(3^A v+b_0)$, $b=T^p(3^A v+b_0)\bmod M$ and $u=3^{A+q}$. The bound is uniform in the initial affine data for fixed $C$. The plain launch proof above did not need the Subspace Theorem for the row bound.

## 4. Conditioning on least ancestry

Use (1)–(4) of [Ancestors](ANCESTORS.md), fixing a large $K$ for the moment. Fix any admissible low $r$-bit word $x$. Write $X=x+2^r z$. The target then has the affine form of §3 with $A=Q_r(x)\le h/c$. The approximating population selects an arbitrary subset of $z\bmod 3^K$ depending only on $x$. Bob can enforce this restriction if Alice adds $v\bmod 3^K$ to her message, for $O(K+1)$ extra bits. Both parties know $x$. Bob tosses a fair coin outside the selected residues.

Consequently any $o(n)$-qubit protocol has signed correlation $o_K(1)$ on the ordinary high word $z$ after multiplication by the selector indicator, uniformly in $x$. Otherwise this modified protocol, possibly negating the output, would contradict §3. Sum over the $O(M_r)$ possible low words in the notation of Ancestors. Its estimates (2) and (4) bound the correlation on the true population by $o_K(1)+O(e^{-c_2K})$. Sending $K$ to infinity concludes the proof by subsequences.

Classical expected cost also obeys the linear bound by truncating at a constant multiple depending on the advantage and sending an abort flag. The quantum statement is for bounded message dimension. A low-to-high streaming reader sends its memory across the cut once, so the same lower bound holds for its memory in this model. The reverse direction needs additional control of the distribution of offsets, supplied in [Reverse](REVERSE.md). There is no direct-sum theorem for several passes here.
