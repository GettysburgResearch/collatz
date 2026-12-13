# Binary digits along short arcs of the logarithmic rotation

**Proposed lemma.** Write $\gamma=\log_2 3$, $e(x)=\exp(2\pi i x)$.
This argument uses $q\|q\gamma\|\ge q^{-o(1)}$ from
[CLOCK](../cycle/CLOCK.md) and the integer mean-value bound
in [MEAN](MEAN.md). It is ineffective in the lower threshold on M.

Let M consecutive integers m index $\theta_m=\{\theta+m\gamma\}$,
with arbitrary real shift $\theta$, and let $I\subset[0,1]$
be any interval of length at least $.001 M^{-.1}$.
Put $L=\log M$. For
$$
             M^{.30}\le B\le\exp(L^{1.01}),\qquad
                         0\le k\le L^{.8},
$$
the distribution of
$$
                   \lfloor B\,2^{\theta_m}\rfloor\bmod 2^k
                     \quad\text{over }\theta_m\in I
$$
has total variation distance at most $\exp(-L^{.85})$ from uniform
for all sufficiently large M. The statement concerns the finite
list of indices, with k integral. It holds for either choice of
including the endpoints of I.

## 1. A polynomial sum with a small leading term

Put $N=\lfloor M^{.1}\rfloor$. Let $3\le d\le 5 L^{.01}$ be
integral, and let P be a real polynomial of degree d whose leading
coefficient $\alpha$ satisfies
$$
              N^{1/2}/3\le|\alpha| N^d\le 3N^{1/2}.
$$
Then uniformly in all its lower coefficients,
$$
        \frac1N\left|\sum_{n=1}^N e(P(n))\right|
                          \le\exp(-L^{.92}).                      \tag{1}
$$

We give the mean-value argument to specify the dependence on d.
Write $r=d-1$, $s=10r^3$, $D=r(r+1)/2$. Define
$$
      F(\xi)=\sum_{j=1}^N e(\alpha j^d+\xi_1 j+\cdots+\xi_r j^r).
$$
Expanding the moment on the unit r-torus and taking absolute
values gives
$\int |F|^{2s}\le J_{s,r}(N)\le\exp(1000r^7) N^{2s-D+.05}$
by MEAN. The same holds for a linear change of the weight by
a phase, or a translation of any coefficient.

For $1\le u\le N$, let $\xi(u)$ be the vector of coefficients
of degrees 1 through r in $P(j+u)$. Its final coordinate has
spacing $d|\alpha|$ and the entire range there has length
$O(dN^{-r+1/2})<1/2$. Thus for any real z,
$$
 \sum_{u=1}^N |F(\xi(u)+(z,0,\ldots,0))|^{2s}
      \ll (C s)^r N^D \sqrt N \int |F|^{2s}.                     \tag{2}
$$
To verify this, the polynomial $|F|^{2s}$ in torus characters
has frequencies bounded by $sN^i$ in coordinate i. Reproduce
it by convolution with the product of kernels $2K_{2b}-K_b$
for $b=sN^i$, where $K_b$ is the Fejér kernel with coefficients
$(1-|j|/b)_+$. Each absolute kernel is bounded by
$C b/(1+b^2\|x\|^2)$ by the geometric sum formula. Bound
the first $r-1$ kernels by their maxima. In the last coordinate
at most $O(\sqrt N)$ points lie in any interval of length
$1/(sN^r)$ by spacing. Summing the inverse squares proves (2).

For each u rewrite the sum over n in (1) using $j=n-u$.
To use only positive j, average instead over $1\le u\le U$
with $U=\lfloor N^{.9}\rfloor$, dropping the at most U terms
with $n\le u$ at cost $U$ per sum. For $1\le j\le N-u$ insert
that cutoff by Fourier inversion on the N residues. The
coefficients are bounded uniformly by $C/(1+|v|)$ at frequencies
$|v|\le N/2$. Thus by Hölder in u and (2) with $z=v/N$ the
left side of (1) is at most
$$
     U/N+
     C\log(2N)
       \left(\frac{(Cs)^r\exp(1000 r^7)N^{.55}}{U}\right)^{1/(2s)} .
$$
This is at most $\exp(-L^{.92})$ for large M since $s=O(L^{.03})$
and $r^7=O(L^{.07})$.
## 2. Tuning a step

The rotation on M consecutive indices has interval discrepancy
$M^{-1+o(1)}$, with normalization by M. Indeed consecutive
convergent denominators satisfy $q_{i+1}=q_i^{1+o(1)}$ by
the clock input. A block of length $q_i$ has bounded absolute
error in interval counts by comparison with the translated
grid at its convergent. Splitting M greedily into such blocks
uses at most $M^{o(1)}$ blocks since there are $O(\log M)$
denominators and the digit bounds are $M^{o(1)}$.

We claim
$$
 \left|\frac1{M|I|}\sum_{\theta_m\in I} e(W\,2^{\theta_m})\right|
                    \le \exp(-L^{.91})                            \tag{3}
$$
for $M^{.29}\le W\le \exp(2L^{1.01})$.
For $W\le M^{.7}$ the discrepancy bound gives normalized error
$O((1+W)M^{-1+o(1)}/|I|)$ by partial summation. The integral
divided by $|I|$ is $O(1/(W |I|))$ by one integration by parts.

Otherwise set $R=(\log W)/L$ and
$$
  d=\lceil 2R\rceil+1,\qquad
  h=\frac1{N\log 2}\left(\frac{d!\sqrt N}{W}\right)^{1/d}.
$$
Here $3\le d\le 5 L^{.01}$.
Write $h=M^{-a}$. Uniformly
$$
 a=.1+(R-.05)/d+o(1),\qquad .30<a<.61 .
$$
Indeed $(R-.05)/d$ is at least .65/3 for $.7<R\le 1$ and
at least $(R-.05)/(2R+2)$ for $R>1$.
Choose a convergent denominator $q_0$ just above $M^{a+.02}$,
so $q_0=M^{a+.02+o(1)}$ and
$\|q_0\gamma\|=M^{-a-.02+o(1)}$. Multiply it by the nearest
integer to $h/\|q_0\gamma\|$. We obtain a positive q with
$$
     q\le M^{.66},\qquad
     q\gamma\equiv u\pmod1,\qquad |u|=h(1+O(M^{-.015})) .
$$
All the convergent estimates are uniform because the exponents
lie in a fixed compact subinterval of the positive reals.

Average the original sum over translations of its index range
by $jq$, $1\le j\le N$. This costs at most $2Nq$ terms.
Except within distance $N|u|$ of an endpoint of I or a wrap
point, membership is fixed. The total number of these boundary
indices is $O(MN|u|+M^{o(1)})$ by discrepancy. Both errors
divided by $M|I|$ are $O(M^{-.09})$.

For each remaining $\theta_m\in I$ the phase at $m+jq$ is
$W 2^{\theta_m}\exp((\log 2)u j)$. The Taylor polynomial in j
to degree d satisfies the leading coefficient condition of §1
by the choice of h and $d M^{-.015}=o(1)$. The remainder is
$O(\sqrt N\,N|u|)=O(M^{-.14})$. Apply (1) and sum over m to
prove (3).

## 3. Recovering the bits

For each integer $1\le v\le\lfloor\exp(L^{.9})\rfloor$ use (3)
with $W=vB/2^k$, in its stated range for large M. The number
of selected m is $(1+o(1))M|I|$. The Erdős–Turán inequality
on the selected indices gives discrepancy for
$\{B2^{\theta_m}/2^k\}$ at most $O(\exp(-L^{.9}))$.
Each desired residue corresponds to a half-open interval of
length $2^{-k}$. Summing the errors over those intervals proves
the lemma.
## 4. Fixed powers, more digits

For any fixed $A\ge .3$ and $M^{.30}\le B\le M^A$ the same
arc estimate holds for $k\le c_A L$ with total variation at
most $M^{-\delta_A}$, for suitable $c_A,\delta_A>0$.
Indeed for $W\le M^{A+1}$ the degree d in §2 is bounded in
terms of A alone, so the last bound of §1 is at most a fixed
negative power of M. All errors of §2 are then bounded by
$O_A(M^{-\eta_A})$ for some $0<\eta_A<.005$.
Use frequencies $v\le M^{\eta_A/2}$ in §3 and
$k\le \eta_A L/10$. This yields the stated conclusion.
