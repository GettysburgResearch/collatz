# An eight-point channel passes .09

**Explore · PROPOSED, written proof with an [exact certificate](octet.py).**
This upgrades the arbitrary-omission lemma and both variable-date
statements of [Omission](Omission.md). For the ordinary shortcut
$T(x)=(3^b x+b)/2$, $b=x\bmod 2$, set $\Delta(j)=(\log_2 3)J_j-j$
where $J_j$ counts odd departures before date $j$.
On the same progressions $x=u+D z,\ 0\le z<2^k$ as there, we obtain
$$
 \boxed{\#\{x:\Delta(j)\ge-10^{-7}k\ (0\le j\le120k)\}
                                            \ll 2^{.90953 k}.}     \tag{1}
$$
This also gives $O(m^{.90953})$ distinct states of one orbit in
any interval of $m$ consecutive integers, by the same transfer.
All asymptotic constants involving the Subspace Theorem remain
ineffective. This does not settle the conjecture.

The idea is to read the biased parity word **three letters at a
time**. Their noise is additive in the cyclic group of order eight.
Only the parity frequency needs a norm loss. The other frequencies
can afford larger biases. A uniform random offset then shares the
benefit among all positions.

## 1. Substitutions

In [Omission §§1–5](Omission.md) take
$$
 \begin{aligned}
 (p_1,p_2,p_3)&=(.6165,.6245,.628), & c&=.00006,\\
 d_i&=\log_3(p_i/(1-p_i)), & d&=\tfrac13\sum_i d_i,\\
 B&=\tfrac13\bigg(c+\sum_i(-\log_2(1-p_i)-d_i)\bigg),\\
 \lambda&=.9,\qquad a=.45,\qquad \rho=20/11,\\
 C&=120,\qquad g=.09047 .
 \end{aligned}
$$
Then (2) of Omission holds as stated with these parameters.
In particular one may stop at the first end of a positive piece
at which the cumulative positive length reaches $(20/11)k$, on
any fixed linear horizon and imposing the prefix barrier only
through the stop. The other case uses the full $120k$ horizon.
These statements allow arbitrary nonnegative translates and odd
strides of size $2^{O(k)}$ supported on a fixed finite prime set,
with an additional odd factor of size $2^{o(k)}$ also allowed.

## 2. Noise on the octet

Take independent bits $b_0,b_1,b_2$ with one-probabilities
$p_1,p_2,p_3$. Set $L_t=\sum_{j=0}^t b_j$. In $\mathbb Z/8$ use
the law $\mu$ of
$$
                      V=\sum_{t=0}^2 b_t 2^t3^{-L_t}.
$$
Write $P h(x)=\mathbb E_\mu h(x-V)$ with uniform norms. We prove
$$
                          \|P h\|_{20}\le2^c\|h\|_2 .            \tag{2}
$$
Translation or multiplication of the noise by a unit preserves
this assertion. It suffices to consider real nonnegative $h$
by taking absolute values.

Write $\omega=e^{2\pi i/8}$ and use normalized Fourier coefficients
for $h$, so $h(x)=\sum_j\widehat h(j)\omega^{jx}$. The multipliers
have moduli $m_j=|\mathbb E\omega^{j V}|$. The certificate checks
$$
 m_4=D_0=.233,\qquad
 2m_1^2\le A=.027048,\quad
 2m_2^2\le E=.065367,\quad
 2m_3^2\le B_0=.046331 .
$$
In the expansion of the twentieth moment only terms with zero
total frequency modulo eight survive. Taking absolute values
termwise shows the moment can only increase if each coefficient
of $P h$ is replaced by $m_j|\widehat h(j)|$, even using the
displayed upper bounds for $m_j$. Thus it suffices to bound
the twentieth moment of
$$
 \begin{aligned}
 f(x)&=u+D_0 z(-1)^x+\sqrt E\,y\cos(\pi x/2),\\
 h_*(x)&=\sqrt A\,s\cos(\pi x/4)+\sqrt{B_0}\,t\cos(3\pi x/4),\\
 F&=f+h_* .
 \end{aligned}
$$
Here $u,z$ are the respective absolute coefficients of $h$ at
$0,4$ and $s,y,t$ are $\sqrt2$ times the absolute coefficients
at $1,2,3$. All variables are nonnegative with
$\|h\|_2^2=u^2+z^2+y^2+s^2+t^2$ by conjugate symmetry.

### Parity frequency

Put $H=u^2+z^2$ and $K=1.00083<2^{20c}$. Then
$$
 \tfrac12\big((u+D_0 z)^{20}+(u-D_0 z)^{20}\big)\le K H^{10}.
$$
Indeed in the difference the coefficients of $u^{20-2j}z^{2j}$
are $r_j=K\binom{10}j-\binom{20}{2j}D_0^{2j}$. The first three
give a nonnegative quadratic after removing $u^{16}$ since
$r_0,r_2>0$ and $4r_0r_2>r_1^2$. All later coefficients are positive.

### Frequencies of order four

In the mean of $f^{20}$, the terms containing $y$ are exactly
$$
      \tfrac12\sum_{j=1}^{10}\binom{20}{2j}
                         (u+D_0 z)^{20-2j} E^j y^{2j}.
$$
By Cauchy–Schwarz $(u+D_0z)^2\le (1+D_0^2) H$.
For each $j\ge1$ the certificate checks
$\binom{20}{2j}(1+D_0^2)^{10-j}E^j/2\le\binom{10}j$.
Hence $\mathbb E f^{20}\le K (H+y^2)^{10}$.

### Frequencies of order eight

Write $U=H+y^2$, $W=s^2+t^2$, $M=1+D_0^2+E$.
The odd powers of $h_*$ cancel under $x\mapsto x+4$. For $j\ge1$
the exact mixed term before the binomial coefficient is
$$
 \begin{aligned}
 4\mathbb E f^{20-2j}h_*^{2j}
  ={}&(u+D_0 z+\sqrt E\,y)^{20-2j}
                               (\sqrt A\,s+\sqrt{B_0}\,t)^{2j}\\
     &+2^{1-j}(u-D_0 z)^{20-2j}
                               (\sqrt A\,s-\sqrt{B_0}\,t)^{2j}.
 \end{aligned}
$$
The two powers involving $u$ are at most $(M U)^{10-j}$ and
$U^{10-j}$ respectively. The latter uses $u,z\ge0$.
For $j=1$ we have
$$
 19\Big(M^9(\sqrt A\,s+\sqrt{B_0}\,t)^2+
                   (\sqrt A\,s-\sqrt{B_0}\,t)^2\Big)\le4W.
$$
The certificate checks positive definiteness of the difference
by its diagonal and determinant. For $j\ge2$ use Cauchy–Schwarz
on each remaining power and the checked comparisons
$$
       \binom{20}{2j}(M^{10-j}+2^{1-j})(A+B_0)^j
                                                    \le4\binom{10}j .
$$
This bounds each mixed term including its binomial coefficient
by $\binom{10}j U^{10-j}W^j$. Consequently
$\mathbb E F^{20}\le K(U+W)^{10}$, proving (2).

## 3. Using the norm

Use the group version of [Three §4](Three.md) at $b=2$.
For any joint law of an input $Y$ and a triple of letters $w$,
with $V(w)$ as in §2 and $Q$ the product reference on the triple,
the variational argument yields
$$
 D(Y-V(w)\Vert u_8)
   \le .1\,D(Y\Vert u_8)+2\,\mathbb E D(w\mid Y\Vert Q)+2c
$$
where $u_8$ is uniform on the octet. Indeed, after charging
the conditional divergence, the remaining term for a test $g$
is $2\mathbb E\log_2(P 2^{g/2})(Y)$. Charging $.1D(Y\Vert u_8)$
leaves $2\log_2\|P 2^{g/2}\|_{20}$, at most
$2c+\log_2\mathbb E_{u_8}2^g$ by (2).

For each retained piece choose an offset uniformly from the three
possibilities, independently of everything. Use one-probabilities
cycling through $p_1,p_2,p_3$ from that offset. At fixed offset
read complete triples starting at a $p_1$ position, with at most
four leftover letters per piece charged at full bit cost.
With the total weight of the piece fixed and the preceding letters
exposed, its next three numerator bits arise from $V(w)$ by a
known translation and unit multiplication. Indeed the three
new terms after shifting down by their start position carry
the common factor $3^{q-q_{\rm prev}}$, where $q$ is the total
and $q_{\rm prev}$ counts preceding ones. Terms from the past
are already determined and later terms vanish in the octet.
This also works when the actual count excludes some triples.

Apply the preceding inequality in the interleaved chain rule
of [Replacement §2](../compression/Replacement.md), charging
the extra $2c$ once per complete triple. Thus the charge in
[Omission §3](Omission.md) for the random half $J$ becomes
$$
        2D(W_J\Vert Q_J)+\lambda R(J)
                   +(2c/3)\ell(J)+O(\log k).
$$
First average over the split at fixed offsets, so the divergence
still combines with the mutual information to give the retained
divergence with coefficient one. Then average over offsets.
The cross entropy per letter now uses the average of the three
negative log probabilities, with no hypothesis on the distribution
of letters across positions. The extra charge is at most
$(c/3)\ell(A)$ for retained list $A$. This gives precisely §1's
substitutions in Omission (2). The check verifies
$d(1-\rho/C)>a$ and $\rho(1-B)-2\cdot10^{-7}>.09047$.
The selection, observation and stopping proofs carry over unchanged.
