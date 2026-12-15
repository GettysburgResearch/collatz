# How long is the random part of an ordinary inverse word?

**Proposed theorem with research inputs.** An ordinary target can move with the observation time. A subexponential *ratio* of target to density is enough for a sharp formula away from a boundary layer. This includes every subexponential positive unit target, and also targets arbitrarily far along an escaping path should one exist. A long initial delay leaves almost no random information in the observation up to that delay. This is stronger than the one-sided error accounting in [JOINT_WINDOW](JOINT_WINDOW.md).

We use that note and its inputs for strict-word mixing, [WINDOWS](WINDOWS.md) for information, [TRIT_FIBRES](TRIT_FIBRES.md) for weak minima, and the elementary reciprocal estimate in [LINEAR](../weights/LINEAR.md).

## 1. The delay controls the entire transition

Use the notation of JOINT_WINDOW under the unrestricted harmonic law $P_y^Z$ at an ordinary positive trit unit y. Write L for the last minimum time of the score $22i-35Q_i$, including date zero. Given the inverse prefix W ending there, the rest has the strict law at $u=X_L$. Put
$$
      b=m+\gamma l,\qquad C=\mu(t-\max(a,L))_+,\qquad
           N_y=\log_2(2+y/H(y)).
$$
For every sequence $N_y=o(t)$ and fixed $\epsilon>0$ the total variation distance D in that note satisfies
$$
  \boxed{\quad
     \Pr_y(C<b-\epsilon t)-o(1)\ \le\ D\
                           \le\Pr_y(C\le b+\epsilon t)+o(1). \quad}     \tag{1}
$$
Both bounds still hold if $Q_{t-m}$ is dropped. For example if the law of $\min(L/t,1)$ tends to a limit, $a/t\to\alpha$ and $b/t\to\beta$, one obtains the exact limit of D at every continuity point $\beta$ of the limiting law of $C/t$.

There is a matching prefix entropy statement at **all** positive unit y, with entropy measured in bits,
$$
   \boxed{\displaystyle
   \mathsf H_y(I_t)=\mu\,\mathbb E_y(t-L)_++O(N_y+\log(2+t)).
   }                                                                \tag{2}
$$
For a fixed y [WINDOWS (2)](WINDOWS.md) improves the error to $O_y(1)$. For moving y it is useful to control probabilities even if the expected number of laps before leaving a cycle diverges.

## 2. Only a short description of the initial word is needed

Let V be W truncated after t letters, retaining its length $\min(L,t)$. Uniformly in y and $B\ge2$, a set of at most $1+(2t+2)\lfloor B\rfloor$ possibilities covers all but
$$
                  O\left((t+1)\frac{y}{H(y)} B^{-\delta}\right)      \tag{3}
$$
of the probability of V, for some absolute $\delta>0$.

Indeed a weak minimum of length k starting in the forward direction at u has $T^k u=y$ and $Q_i(u)\ge 22i/35$ for $i\le k$. Its probability is
$$
            3^{Q_k(u)}2^{-k}\Lambda(u)/H(y)\ll y/(u H(y)).
$$
For one u there is at most one first hit of y. If y is periodic, all words for hits at least t steps **after its first hit** give the same truncated prefix, determined solely by the cycle and y, since their last t forward steps are on the cycle. This costs just one extra possibility over **all** u. For remaining hits there are at most $t+1$ possibilities per u.

For $2^j\le u<2^{j+1}$, a word with $k\ge\lfloor j/2\rfloor$ requires a high count on that many initial forward letters. The fraction of such u is exponentially small in j by the parity bijection. For shorter k there are at most $\sum_{k<j/2} 2^k$ possible u at the given y, also an exponentially small fraction. Multiply by the weight bound, sum over u above B by octaves and include all remaining u individually. This proves (3).

Taking $B=2^{C_0(N_y+\log_2(2+t)+r)}$ for integers $r\ge0$ and large absolute $C_0$ makes the missing mass $O(2^{-r})$. These covers are nested. The entropy of the first cover index is bounded by the geometric tail. Within that index the log cardinality is $O(N_y+\log(2+t)+r)$. Thus
$$
                      \mathsf H_y(V)\ll N_y+\log(2+t).
$$
Given V of length k below t the remainder is exactly a strict prefix with entropy $\mu(t-k)+O(1)$ uniformly, by WINDOWS. If the length is t nothing remains. Using the two bounds on entropy from conditioning proves (2).

## 3. Total variation

If $C>b+\epsilon t$, condition on V. The known portion of $I_a$ through the cut is fixed and the strict test has at least $\epsilon t$ margin on a remaining horizon of order t. Moreover $L<t-m$, so the retained grade is the strict count plus a fixed offset. Apply JOINT_WINDOW (1) and mix. On the rest simply pay its probability, proving the upper bound in (1).

For the lower bound we may drop the grade. At the sampled prefix $I_t$, the conditional information of its unknown part after $I_a$ is bounded above by
$$
             -\log_2\Pr(V\mid I_a)-\log_2\Pr(I_t\mid I_a,V).
$$
The first term is $o_{\Pr}(t)$ by (3) and the entropy bound. Given V, the second term equals $C+o_{\Pr}(t)$ by subtracting the two uniform strict information estimates of WINDOWS §3 and using the count coupling. If V has length t that term is zero. The information of the observed pair $(U,Z)$ given $I_a$ cannot be larger than that for the full continuation. Thus on $C<b-\epsilon t$, apart from an $o(1)$ loss, it is below $b-\epsilon t/2$. The product law gives these cells $o(1)$ mass by the H truncation of JOINT_WINDOW §6. This proves (1).

## 4. A moving address on a simple infinite orbit

Suppose $y_j=T^j x$ is an escaping positive orbit, with x a unit by dropping a finite prefix. Then
$$
                H(y_j)/y_j\gg_x 1,\qquad L-j=O_{\Pr,x}(1)
                         \quad\text{under }P_{y_j}^Z .              \tag{4}
$$
The constants need no lower bound on escape speed. Indeed iterating one contribution to the harmonic equation gives
$$
     H(y_j)/y_j\ge(H(x)/x)
          \prod_{i<j:\ y_i\ {\rm odd}}\frac{3y_i}{3y_i+1}\gg_x1
$$
by reciprocal packing. At a nonperiodic y each u has only one arrival. The proof of (3) then gives a bound $O_x(B^{-\delta})$ for $u>B$, **without** the t factor and even for the full W. For bounded u, either the trajectory never meets that of x or all later hitting times differ from j by a fixed offset. This proves (4).

In particular at $j/t\to\lambda$, $a/t\to\alpha$ the transition in (1) is exactly at
$$
             b/t=\mu(1-\max(\lambda,\alpha))_+
$$
up to a fixed margin, and $\mathsf H_{y_j}(I_t)/t$ tends to $\mu(1-\lambda)_+$. Even exponentially growing y are covered. The moving loss is a direct reading of the number of elapsed steps, including on a hypothetical orbit of zero exponential speed.

