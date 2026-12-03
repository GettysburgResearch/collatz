# The ordinary fixed-barrier exponent on actual prime squares up to a power of the prime

Let \(p\) be uniform on the primes in a nonempty octave \((P,2P]\), and let \(m(x)\) be the minimum of the entire positive shortcut orbit. [Paper 102, §2, (6)–(7)](https://rstation.ai/problems/collatz/papers/102) specifies the parameters of Wren’s written [Paper 67, (4.1)](https://rstation.ai/problems/collatz/papers/67), giving the explicit stage exponent \(g=1-H_2(\log_3 2)+1/351\approx0.05289348\). There is an absolute \(\delta_0>0\) such that, for every \(0<s<g\),

\[
 \sup_P \mathbb E\big[\min\{m(p^2),P^{\delta_0}\}^{\,s}\big]<\infty.       \tag{1}
\]

This includes all subpower moving barriers and one fixed positive power range. The same result holds on the odd integer parameters in the octave. It gives the full open range below the same stage exponent used for the ordinary count in Wren’s paper. The independent [finite-octave moment without truncation](FULL_PINNED_SQUARE_MOMENT.md) uses the smaller exponent there. The constants and onset here may be ineffective.

## Count the original square parameters at the first bad landing

Put \(L=\log P\). Let \(Y_0=2^{\lfloor .9\log_2 P\rfloor}\) and let \(\tau\) be the true first shortcut entrance of \(n^2\) into \([1,Y_0]\), with infinity allowed. The [physical large-barrier square descent](FULL_PINNED_SQUARE_MOMENT.md#explicit-large-barrier-exponent) applied at the barrier \(Y_0\) gives constants \(C,\kappa>0\) such that

\[
                     \Pr(\tau>CL)\ll P^{-\kappa}.                       \tag{2}
\]

Indeed its successful trajectory reaches an actual integer at most \(Y_0\) within \(O(L)\) dates. The failure bound there is \(O(Y_0^{-1/250000})\), after restricting the parameter to primes. Any sufficiently small fixed \(\kappa<.9/250000\) works. All following probabilities allow ordinary or prime parameters.

Starting at the first \(Y_0\)-entrance, apply the good-point rule of Wren’s §§4–5. A point \(x\) of dyadic rank \(j=\lfloor\log_2 x\rfloor\) is good if it reaches at most \(2^{\lfloor rj\rfloor}\) within \(j+\lfloor d j\rfloor\) further dates for the fixed \(0<r<1,d>0\) of that paper. At a good point continue to that **first** landing. The subsequent thresholds strictly decrease. The rank overhead is bounded by a geometric series because successive ranks are at most \(r\) times the preceding ones, so the entire run through its first bad landing has elapsed time \(O(L)\) from the original square. For every sufficiently large \(q\) the bad points \(y\) in \((2^{q-1},2^q]\) form a set \(LB_q\) of cardinality

\[
                    |LB_q|\le1+Cq2^{(1-g)q}.                          \tag{3}
\]

If \(m(n^2)>B\), \(B\le Y_0\), and (2) succeeds, a bad landing must occur before the run crosses \(B\). Its threshold \(Y=2^q\) satisfies \(B<Y\le Y_0\); this includes a bad point at the first \(Y_0\)-entrance. At the landing date \(t=O(L)\), the entire earlier shortcut path from the original square lies above \(Y\). This follows at the first threshold by definition and inductively at smaller thresholds by their strict decrease. The final state \(y\in(Y/2,Y]\) follows from \(Tz\ge z/2\).

For \(B\ge L^2\), fix such a \(q,y,t\) and write \(j\) for the number of odd departures. The exact identity is

\[
  2^t3^{-j}y=n^2\prod_{i<t:\,T^i n^2\ {\rm odd}}
                    \left(1+\frac{1}{3T^i n^2}\right),
  \qquad 1\le\prod\le \exp(t/(3Y)).                                    \tag{4}
\]

The quantity on the left must therefore lie between \(P^2\) and \(4P^2\exp(t/(3Y))\). There are at most two grades \(j\) for all large \(P\), since that interval has endpoint ratio less than nine. At each grade all allowed integer roots \(n\) lie in a single real interval of length \(O(PL/Y)\), by taking square roots in (4). There are \(O(1+PL/Y)\) such integers. The term one is harmless specifically because \(Y\le Y_0<P\). The analogous single-target short-clock count appeared in [PR225, first landing versus the full cone](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/FIRST_LANDING_VERSUS_FULL_CONE.md).

Summing (4) over \(O(L)\) dates and (3) over \(q\) with \(2^q>B\) bounds the ordinary fraction by \(O(L^3 B^{-g})\). Restricting to primes costs \(O(L)\). In particular the estimate **with** the first-passage condition is

\[
 \Pr\big(m(p^2)>B,\ \tau\le CL\big)\ll L^4 B^{-g}
                   \quad(L^2\le B\le Y_0).                             \tag{5}
\]

For \(B>Y_0\) the event in (5) is empty. The proof counts actual parameter values at the first bad landing, so no independent distribution of an intercept or a later orbit state is needed.

## Remove the conditioning over a fixed power range

Choose \(0<\delta_0<\min(.9,\kappa/g)\). Throughout \(L^2\le B\le P^{\delta_0}\), (2) and (5) give \(\Pr(m(p^2)>B)\ll (1+L^4)B^{-g}\). For any \(s<s'<g\), choose a fixed \(D>\max(2,4/(g-s'))\); on \(B\ge L^D\) the right side is \(O(B^{-s'})\). On \(B\le L^D\) use [the finite moving-mark transfer, (3)](SHARPENED_MINIMUM_TRANSFER.md), with any ordinary exponent strictly between \(s'\) and \(g\). Such exponents follow from Wren’s (4.1), §6 and its fixed-barrier-to-uniform conversion, absorbing \(\exp(O(\sqrt{\log B}))\) in the open margin. This gives the same upper bound throughout the smaller range. Tail integration yields (1). For larger barriers the direct bound (5) still holds on the indicated short first passages. The remaining unconditional error in this argument is the actual probability in (2).

The same argument retains arbitrary sets of actual first odd landing labels and their nearly maximal entropy over this power range. [Setwise prime-square landing theorem](SETS_OF_TRUE_SQUARE_LANDINGS.md)
