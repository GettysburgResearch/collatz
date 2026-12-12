# Delayed disclosure of nonempty blocks

**Proposed written lemma.** This is the real-variable part of the [Fourier reduction](TRANSFER.md). All entropies here are in bits.

Consider the proposed obstruction of TRANSFER, on a shift-invariant sigma-finite measure space with
\[
 x_i\in[-1/2,1/2),\qquad x_{i+1}=R x_i+e_i/Q,\qquad R=P/Q>8,
                 \quad e_i\in\mathbb Z.
\]
Normalize \(\nu(e_0\ne0)=1\). The nonzero carries occur infinitely often in both directions and with frequency zero, and \(x_i\ne0\) almost everywhere. Write
\[
     L_i=\log_R(1/|x_i|),\qquad
     \int_{\{e_0\ne0\}}\log(2+L_0)\,d\nu<\infty.                    \tag{1}
\]
This last property for the stated obstruction follows from the near-zero branch estimate in TRANSFER §3. We do not need integrability of the logarithm of the time between consecutive nonzero carries.

Put \(W_d=(e_0,\ldots,e_{d-1})\),
\[
    S(W_d)=-P^{-1}\sum_{i<d}R^{-i}e_i,\quad
    x_0=S(W_d)+R^{-d}x_d,\quad F_d=\lfloor R^d S(W_d)\rfloor .
\]
Use the same notation for translated blocks. Let \(A_d=\{W_d\ne0\}\), \(a_d=\nu(A_d)\), and
\[
              D(d)=a_d H_{\nu(\cdot\mid A_d)}(W_d\mid F_d).
\]
**We claim that \(D(d)/d\) has a finite limit \(\alpha\), positive under (4) of TRANSFER.** We will also bound the number of conditional windows with near-maximal entropy.

First \(a_d=o(d)\). Partition by the first nonzero carry. The summand at i is \(\nu(e_0\ne0,\ e_{-1}=\cdots=e_{-i}=0)\to0\) by recurrence. For positivity, knowing \(x_0\) leaves at most three possibilities for \(F_d\). Use the entropy chain rule given \(x_0\), then enlarge each conditioning to the full state history up through the relevant site. In the ith term retain just histories with a nonzero carry **strictly before i** in this block, for which conditioning on \(A_d\) has no effect. Therefore
\[
 D(d)+O(a_d)\ \ge\
   \sum_{i<d}\int_{\{\exists j\in[-i,0):\,e_j\ne0\}}
                 H_\nu(e_0\mid (x_s)_{s\le0})\,d\nu .              \tag{2}
\]
The integral uses the entropy of the conditional law at the actual history. The averages have positive lower limit by monotone convergence and the hypothesis.

## 1. A finite observation and its extra information

Use words of length N under the restriction of \(\nu\) to \(A_N\), or a finite restriction containing \(A_N\) and allowing extra mass on the all-zero word. Denote the chosen mass by v and assume \(v=o(N)\). Entropies below are computed with the normalized restriction and then multiplied by v when indicated. An auxiliary observation B is allowed with \(v I(B;W_N)=o(N)\). We may include the indicator of \(A_N\) in B, which costs at most v more. Take
\[
       X=S(W_N)+R^{-N}U,\qquad J=\lfloor N\log_2 R\rfloor ,
\]
where U is independent and uniform on \([0,1)\). For a fixed shift u use the nested grid \(X_j=\lfloor2^j(X-u)\rfloor,\ 0\le j\le J\). Then
\[
                   v H(W_N\mid X_J,B)=D(N)+o(N).                 \tag{3}
\]
Indeed each of \(X_J,F_N\) leaves at most a constant number of possibilities for the other. The observation \(X_J\) is obtained from \(W_N\) with independent noise, so \(I(W_N;B\mid X_J,{\bf1}_{A_N})\le I(W_N;B\mid{\bf1}_{A_N})\). On the zero word no entropy remains. All bounds will be uniform in u.

Split \(W_N\) into d-blocks, leaving a possible shorter last block. We will disclose the nonempty blocks in chronological order, with their locations, thus also specifying skipped zeros. Let s be the partial sum S of the disclosed prefix, in **original** coordinates, starting at zero. At grid depth j let \(\widehat X_j\) be the observed cell midpoint. Use the threshold \(T_d=16R^{d+1}\).

* Whenever \(|\widehat X_j-s|>T_d2^{-j}\), announce the location and contents of the next nonempty block and update s. Test again at the same depth until the inequality fails.
* At the final depth J, after these tests, announce all remaining nonempty blocks and end the list.

The first rule can never ask for a nonexistent block since the only final noise is \(R^{-N}U\). Before the terminal extra list, the decision to make an announcement is known from the grid and the previous announcements. This avoids an entropy charge at every date of a long silent interval.

If i is the first nonzero carry of the next block then
\[
              X-s=R^{-i}x_i+R^{-N}(U-x_N).                       \tag{4}
\]
Thus at an ordinary announcement \(i+d\le j/\log_2 R\) by the threshold, and precision suffices for the entire block. Write l for its start and p for its length. After learning its location, the observer knows \(R^{l+p}(\widehat X_j-s)\), differing by a bounded constant from \(R^p S(W_{[l,l+p)})\) by the state bound at the end of the block. This holds also in the terminal extra list since \(l+p\le N\).

To specify i at an ordinary announcement, encode its difference from \(\lfloor-\log_R|\widehat X_j-s|\rfloor\). The absolute difference is at most \(L_i+O(1)\) by (4) and the threshold. At a terminal extra announcement either the same threshold holds or \(N-i\le d+O(1)+L_i\). In this latter case encode the **block index** relative to the last block, so the difference is at most \(O(1)+L_i\) independently of d. We do not need i in the latter case. A signed integer of absolute value at most T has a prefix code of length \(O(1+\log(2+T))\), using a unary binary length field followed by the digits and sign. End-of-list bits cost at most one per extra announcement and one at termination.

Let \(C_j\) denote the full list at depth j. We have
\[
   v\sum_{j=0}^J H(C_j\mid X_j,B,C_{<j})
     \le \lfloor N/d\rfloor D(d)+o_d(N)+N\epsilon_d,\qquad
                              \epsilon_d\longrightarrow0 .         \tag{5}
\]
Here \(o_d(N)/N\to0\) with d fixed. For positions use the expected code length. The weighted expected number of announcements is at most \((N/d+1)a_d\). Each uses one distinct nonzero carry. The charges on \(L_i\le K\) are therefore at most \(O(\log(2+K))(N/d+1)a_d+O(v)\). Above K the cost is at most
\[
            O(N)\int_{\{e_0\ne0,\ L_0>K\}}\log(2+L_0)\,d\nu .
\]
Use stationarity and (1), letting d grow at fixed K and then letting K grow. The weighted entropy cost of the contents is bounded by the sum of \(D(d)\) for full blocks plus a constant times the weighted count of announcements. Indeed given the past, grid and block location, its \(F_p\) costs only bounded entropy by (4). Conditional on that integer the remaining entropy is bounded in the aggregate by the entropy given only that integer and that the block is active. Mix the histories at announcement for each fixed block and use concavity. Every active block is announced once and its restriction is exactly the translated active measure. The partial last block costs \(O_d(1)\) in weighted entropy. This proves (5).


## 2. What later digits can reveal

Put \(I_j=I(C_{<j};X_j\mid X_{j-1},B)\) for \(1\le j\le J\). Observing one digit and then making the announcements gives the **exact** identity
\[
       \sum_{j=1}^J I_j
       =\sum_{j=0}^J H(C_j\mid X_j,B,C_{<j})-H(W_N\mid X_J,B).      \tag{6}
\]
Indeed the announcements through J determine the word and are functions of the word and \(X_J\). Apply the chain rule to the entropy of the announcements so far, conditioned on the current grid and B. Combining (3)–(6), first with B just the activity flag, gives
\[
              \limsup_N D(N)/N\le D(d)/d+\epsilon_d .
\]
This upper limit is finite by fixing d. Sending d through a sequence attaining the lower limit gives the claimed limit \(\alpha\), with positivity from (2). For all allowed observations B we now obtain
\[
       \lim_{d\to\infty}\limsup_{N\to\infty}
                             (v/N)\sum_{j=1}^J I_j=0 .             \tag{7}
\]

## 3. Nearly uniform windows cost physical density or revealed information

For fixed \(\tau>0\), let \(G_{j,m}\) be the event that the conditional distribution of \(X_{j+m}\) given \(B,X_j\), at the observed history, has entropy at least \(m-\tau\) bits. We prove, uniformly over u,
\[
 \boxed{\quad
   \lim_{m\to\infty}\limsup_{N\to\infty}
             \frac vN\sum_{0\le j\le J-m}\Pr(G_{j,m})=0 .
       \quad}                                                     \tag{8}
\]

For \(j<J\) the known prefix s after announcements satisfies \(|X-s|\le(T_d+1)2^{-j}\). If no further announcement occurs through \(j+k<J\), then \(X_{j+k}\) has at most \(2T_d+5\) possibilities given s. Choose a fixed k with \(1+\log_2(2T_d+5)<k/8\). At any \(l+k<J\), given \(B,X_l\), the entropy of the next k bits is bounded by
\[
      I(C_{\le l};X_{l+k}\mid B,X_l)
               +k/8+k\Pr\{\text{announcement in }(l,l+k]
                                            \mid B,X_l\}.          \tag{9}
\]
Here the information in (9) is at the given history. Give the previous announcements, then the binary event indicated and the trivial k-bit bound on that event. The unconditional mean of the first term is at most \(\sum_{i=l+1}^{l+k}I_i\) by the chain rule and nesting.

Consider the **first** announcement in \((l,l+k]\). At l the residual was at most \((T_d+1)2^{-l}\). At the later trigger it has magnitude at least \((T_d-1)2^{-l-k}\), with the same s. Thus from (4) its first nonzero i satisfies
\[
                   |i-l/\log_2 R|\le C_{d,k,R}+L_i.               \tag{10}
\]
This need not hold for other announcements in the same batch. Each announcement can be the first for at most k starting dates l. Thus for \(L_i>K\) these events over all l have total weighted count at most \(kN\nu(e_0\ne0,L_0>K)\). Otherwise a nonzero carry occurs within fixed distance \(D=D(d,k,R,K)\) of \(l/\log_2 R\).

For \(j+m<J\) sum (9) over consecutive k-bit subwindows starting at j inside the m-bit window, using a trivial k on any remainder. Restrict to \(G_{j,m}\), measurable at each later history. By the conditional entropy chain rule, for large m this gives
\[
  \frac{3m}4\Pr(G_{j,m})\ \le\
     \sum_{i=j+1}^{j+m} I_i+
       k\,\mathbb E[{\bf1}_{G_{j,m}}N_j],                         \tag{11}
\]
where \(N_j\) counts the k-bit subwindows containing at least one announcement. We used \(m-\tau-k-m/8\ge3m/4\). The last possible start \(j+m=J\) costs at most v in the weighted count.

After summing (11) and dividing by m, the total weighted contribution of the first term is at most \(v\sum I_i\). The part of the last term coming from \(L_i>K\) is at most \(kN\nu(e_0\ne0,L_0>K)\), since each starting l occurs in at most \(m/k\) lists. The other part, if it counts fewer than \(m/(4k)\) subwindows for a realization and j, can be absorbed on the left. Otherwise the interval of physical dates
\[
    [j/\log_2 R-D,\ (j+m)/\log_2 R+D]\cap[0,N)
\]
contains at least \(m/(4k)\) distinct nonzero carries. For fixed d,k,K the total weighted count of such j is \(o_m(1)N\). Indeed charge \(4k/m\) to each indicated carry. Each can be used at \(O_{D,R}(m)\) dates. Stationarity bounds the total charge per site by a constant times
\[
   \nu\{e_0\ne0,\ \#\{i:|i|\le C_{D,R}m,\ e_i\ne0\}
                                             \ge m/(4k)\},
\]
which tends to zero by zero frequency and dominated convergence. This proves (8) by (7), choosing d, then k, then K, then m, with N sufficiently large. The count is of **individual conditional histories** with near-maximal window entropy. Rare physical departures whose timing becomes visible only later were the reason for the delayed announcements.

