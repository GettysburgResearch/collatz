# A large total over all incoming times versus the entire future

**PROPOSED.** Take a uniformly sampled positive odd y in $[Y,2Y)$, let G count the squared odd-step multipliers from every positive odd ancestor at every depth, and condition on $G(y)>u$, where $u=u(Y)\to\infty$. Draw the incoming word W from [Clock](CLOCK.md). The following statements use different inputs. All are statements on ordinary integers.

1. There is an absolute $\kappa>0$ such that for $u\le Y^\kappa$ the conditional joint law of
$$
             \left(W,\ Q_l(y),\ (T^{l+j}y)_{j\ge0}\right),
                 \qquad l=1+\lfloor(\log_2 Y)/4\rfloor
$$
is within $o(1)$ in total variation of the product of the conditional W law and the **unconditioned** law of the rest on the same odd interval. Here $Q_l$ counts odd departures before l. This includes a test of *any* set of late trajectories, varying with Y. It even includes the joint law with a short initial parity word, as specified below. This assertion uses [Bands](BANDS.md) and the [Clock §5](CLOCK.md) truncation.
2. For the wider range $u\le Y^{1/25}$ take any fixed bounded f with $f(Tx)=f(x)$ above a fixed bound, and with ordinary natural mean $p_f$. Using the proposed [PR 230, Flow (1)][flow] in addition to Clock, we have
$$
          \mathbb E\!\left[\left|\mathbb E(f(y)\mid W,G(y)>u)-p_f\right|
                           \ \middle|\ G(y)>u\right]\ \longrightarrow 0 .
$$
In particular the conditional proportion that ever reach 1 tends to their ordinary density p. For the existence of that density see the separate proposed [Renewal §6](../flip_audit/RENEWAL.md). In this fixed-mark version one can also retain initial parities by the argument below.

The difference is important. The first result compares entire forward laws after a specified number of steps and needs no theorem giving the mean of an invariant mark. The second permits a larger conditioning exponent for a fixed observable. The first uses an extremely small $\kappa$. Neither conclusion evaluates p.

## 1. Conditioning on a rare infinite sum

For statement 1 take $\delta=\delta_1$ from Bands, decreasing it to at most $.01$ if needed. Put $\lambda=\delta/8$, $\kappa=\lambda m/(2\log 3)$ where $m=\log9-(4/3)\log4$. In statement 2 take $\lambda=1/5$. In both cases let $d=\lfloor\lambda\log_3 Y\rfloor$. Truncating the event and the sampler at depth d changes the conditional experiment by $o(1)$ in total variation, including any other functions of y. This follows exactly as in Clock §5 since $d>(1+\epsilon)\log(u)/m$ for a fixed $\epsilon>0$ and $d<.99\log_3 Y$. After truncation all conditioning and sampling operations depend only on $y\bmod3^d$ and extra randomness. In particular one can keep that residue and the full sampled word in the first assertion. Indeed sample the joint law with any auxiliary trit data through d and use a coupling of the samplers whose disagreement probability is bounded by the removed fraction of mass.

## 2. Arbitrary future tests

Allow the additional initial parity tape of length $t=\lfloor c\log_2 Y\rfloor$, $0<c<\delta/8$, as part of the forward experiment, with its first bit prescribed odd. Given a fixed trit class, its law differs from uniform on these tapes by $O(3^d 2^t/Y)$ in total variation. Indeed it fixes a low binary residue by lifting. For a fixed tape with q odd departures, the image $z=T^t y$ lies in an interval of length $H=Y3^q/2^t+O(1)$ and ranges uniformly in one class modulo $3^{d+q}$. This follows directly from $2^t z=3^q y+D(w)$. Without prescribing the initial trits, the **same** interval and the class modulo $3^q$ result. The endpoints can be rounded by the same real affine inequalities in both cases. Also
$$
             3^{d+q}\le Y^{\lambda+c\log_2 3}\le H^\delta
$$
for large Y. Thus Bands compares the two laws of the subsequent count and state after $l'=\lfloor(\log_2 H)/8\rfloor$ steps (with the adjustment below), uniformly over all tapes and residues. This gives the required comparison at the common time l whenever $t+l'\le l$.

For positive c use the following small adjustment to the time in **Bands**. Use $\lfloor(\log_2 H)/8\rfloor$ there, cutting the available exponent $\delta$ by a factor of two if necessary **before** choosing $\lambda,c$. The proof is identical, since the condition on a is still $a\le\eta l'$ for the same $\eta$ and the cost of the partial blocks decreases. Then $t+l'\le l$ for all tapes. The deterministic further evolution takes the comparison to (1)'s time l, adding the known initial count. Mixing the fixed-tape estimates gives the joint TV result including that tape. Finally mix over any conditional trit weights, keeping the auxiliary data as in §1. The forward law is the same to $o(1)$ for every class. This is why there is no amplification of a logarithmic error by a polynomially rare event.

## 3. Fixed labels on the full range

Take a tape through $t=\lfloor c\log_2Y\rfloor$ for any fixed $0<c<1-\lambda$ and condition as above. No trajectory can hit the fixed cutoff by time t for sufficiently large Y since $y/2^t\to\infty$. The image z has a uniform law on a class modulo $a=3^{d+q}$ in the interval
$$
                 [Y3^q2^{-t}+D(w)2^{-t},\
                    2Y3^q2^{-t}+D(w)2^{-t}).
$$
For a typical fair tape $D(w)/2^t\le \log^4 Y$ by the square-root moment in Bands (conditioning on the first bit costs at most two). The atypical tapes have probability $o(1)$ uniformly in the trit class by the relative CRT estimate. Thus, moving endpoints by a bounded number of progression positions plus $O(\log^4 Y)$ positions, we have a dyadic interval of indices $[V,2V)$ at $V=\lfloor Y/(2^t3^d)\rfloor\to\infty$. The displacement costs $o(1)$ in total variation. The multiplier a is a power of three bounded by a fixed power of V. Apply [Flow (1)][flow] to f with this progression and the indicated residue. Its limit holds along **every** sequence of admissible multipliers and residues, hence uniformly for these choices. The conditional expectation is $p_f+o(1)$ in mean absolute error over tapes, uniformly in the trit class. Mixing and using §1 proves statement 2, also with the initial tape adjoined to W. One may pass back from the truncated law by testing against arbitrary functions of W and the tape of modulus at most one.

## 4. What this leaves open

A trajectory reaching y after unusually strong growth can contribute a large summand to G. Conditioning on a large sum over *all* paths still permits the same eventual proportions on the full ordinary interval. The theorem cannot turn a statement holding with probability tending to one into a statement for a bounded prescribed source. The conditional probability of any particular path may itself tend to zero.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
