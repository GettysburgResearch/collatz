# A fixed-target central local limit for the inverse clock

**PROPOSED, with external inputs.** At each fixed positive odd target the fair Syracuse valuation, conditioned on reaching its full ternary residue, converges in total variation to its unconditioned law. At every central valuation the ratio of the two point probabilities tends to one, uniformly in a fixed central window. The target stays fixed. The additional results in [Moving clock](TRACK.md) describe a conditional moving-target obstruction.

Write $S,T_n,g_n,W_n$ as in [Front](FRONT.md), and let $A_i$ be independent positive geometric letters with $\Pr(A_i=j)=2^{-j}$. Set
$$
 V_n=A_1+\cdots +A_n,\qquad \pi_n=\mathcal L(V_n),\qquad
 Y_n=\sum_{i=1}^n3^{i-1}2^{-V_i}\bmod 3^n.
$$
For each positive odd z define a finite measure on the integer clock by
$$
  Q_{n,z}(s)=3^n\Pr(Y_n=z\bmod3^n,V_n=s)
       =\sum_{S^n x=z} g_n(x)\,{\bf1}_{T_n(x)=s}.                \tag{1}
$$
The equality follows by reading the inverse letters starting at z. Its total mass is $\rho_n(z)$ in Front. Put $h(z)=\lim_n\rho_n(z)$.

For each **fixed** positive odd z and each fixed $B<\infty$,
$$
 \boxed{\quad \|Q_{n,z}-h(z)\pi_n\|_1\to0,\qquad
   \sup_{|s-2n|\le B\sqrt n}
       \left|\frac{Q_{n,z}(s)}{\pi_n(s)}-h(z)\right|\to0.\quad}  \tag{2}
$$
For $3\mid z$ this is trivial, so take $3\nmid z$. By Stirling, $\pi_n(s)=2^{-s}\binom{s-1}{n-1}\asymp_B n^{-1/2}$ on that window and $\|\pi_n\|_\infty\ll n^{-1/2}$. Thus (1) gives an asymptotic for the actual number of odd predecessors at each such clock, namely $3^{-n}\binom{s-1}{n-1}(h(z)+o_B(1))$.

## Inputs and relation to prior results

We use the inputs of [Front §1](FRONT.md), in particular the fixed-target ordinary limit of [Weaver 176, Theorem 2](https://rstation.ai/problems/collatz/papers/176), the harmonic law and atom floor of [Weaver 12, §§8–10](https://rstation.ai/problems/collatz/papers/12), and the landing-set estimate of [Weaver 102, Theorem 1](https://rstation.ai/problems/collatz/papers/102). We also use averaged joint fine-scale mixing, in the exact form (J) of [Wren 10 v3, §2](https://rstation.ai/problems/collatz/papers/10/v3), which cites rStation papers 5 and 6. These sources and their dependencies are taken as inputs, without independent certification here.

Wren 10, Theorem 2 gives a lower bound with absolute positive coefficient at **all** unit targets. Our constant in (2) is identified at a fixed target only. The proof uses a tree cut different from that uniform construction. It requires no conditional mixing estimate at a fixed clock. We first remove small intermediate integers at many scales while charging the probability of their union just once. For the local estimate only the outermost scale needs separate arithmetic control.

## 1. Growth on the canonical inverse tree

Let $P_z$ denote the canonical path law with $X_0=z$ and
$$
    P(X_{k+1}=x\mid X_k=v)=g_1(x)h(x)/h(v),\qquad Sx=v.
$$
These are probabilities by [Front (3)](FRONT.md), concentrated on units at three. A depth-k cylinder has mass $g_k(x)h(x)/h(z)$ at $X_k=x$. There is an absolute $c>0$ such that
$$
                P_z\{\log X_k\ge ck\text{ eventually}\}=1.       \tag{3}
$$
Here and below logarithms without a base are natural. Related first-hit ray laws with mean gap two and geometric word frequencies are in [Weaver 175 v1, §§1–3](https://rstation.ai/problems/collatz/papers/175). We give the growth argument directly to specify the probability measure and the simultaneous control needed in §3.

For a nonperiodic z this law on finite unions of cylinders has a simple ordinary-source reading. Let $\tau_z(y)$ denote first arrival at z, and $\beta_z=\langle {\bf1}_{\tau_z<\infty}W_{\tau_z}\rangle$ with the relative odd logarithmic mean of Front. A specified cylinder $X_k=x$ represents the event that a source reaching z visited x exactly k steps earlier. Its $W_{\tau_z}$-weighted mean divided by $\beta_z$ equals the cylinder probability, since $W_{\tau_z}=W_{\tau_x}W_k(x)$ there, $g_k(x)x=z W_k(x)$, and [Front (2)](FRONT.md) applies at x and z. All ancestors are nonperiodic. For any finite union take its disjoint minimal prefixes. Consequently a bound for the logarithmic mass of an event containing these source trajectories pays for the union, after division by $\beta_z$.

Here is the required landing bound in detail. For large j, let $B_j$ consist of those positive odd y of binary rank $j=\lfloor\log_2 y\rfloor$ which do not fall below $2^{\lfloor(1-\gamma)j\rfloor}$ in their next $\lfloor j/4\rfloor$ odd steps, where $\gamma=\log_2(4/3)/8$. Then $|B_j|/2^j\ll e^{-c_1j}$ for some $c_1>0$. Indeed the first j shortcut bits are fair apart from the first bit on that odd shell, by the dyadic bijection. With exponentially small exception all prefix one-counts are within $\epsilon j$ of half their lengths for fixed small $\epsilon>0$. Thus $T_i=2i+O(\epsilon j+1)$ for $i\le\lfloor j/4\rfloor$, all these states exceed $2^{j/2}$ by the multiplier alone, and $\log_2 S^i y=\log_2 y-i\log_2(4/3)+O(\epsilon j+1)$ by the product formula. Take $\epsilon$ small enough.

By Weaver 102 the first-landing label below $2^{j+1}$ belongs to $B_j$ with relative odd logarithmic probability $O(e^{-c_2j})$. This follows from the set estimate with $R=2^{j+1}-1$, using partial summation from the limiting odd natural law. For a fixed lower cutoff $J$ with $z<2^J$, suppose a trajectory reaching z visits $x<2^l$ exactly k steps before z, with $l\ge J$. If none of those first-landing labels at ranks $J\le j<l$ is bad, the first entrance below $2^l$ is followed within $C l$ steps by the first entrance below $2^J$. To see this, at each landing of rank j use the next threshold $2^{\max(J,\lfloor(1-\gamma)j\rfloor)}$. The current landing is the **first** entrance below its own upper shell edge, and ranks decrease geometrically until the final crossing. Consequently
$$
              k\le C l+M(z,J),\qquad
 M(z,J)=\max_{v<2^J,\ \tau_z(v)<\infty}\tau_z(v)<\infty.
$$
For $l=\lceil k/(2C)\rceil$ this is impossible at all sufficiently large k depending on $z,J$. Apply the cylinder reading to finite subunions of the small-state violations at such k. The relevant bad-label probabilities sum to $O(e^{-c_2J})$ independently of the finite subunion. By continuity from below, the inverse path probability of at least one such violation is $O_z(e^{-c_2J})$. Letting J increase proves (3), decreasing the absolute c if needed.

For a periodic root the probability of remaining on its cycle for an additional full lap is its multiplier $\lambda_z<1$. Almost surely the inverse path exits after finite time to a nonperiodic root. Apply the preceding argument from that point, again decreasing c by an absolute factor.

## 2. One replacement on large intermediate integers

Choose a fixed sufficiently small $\epsilon>0$ with $2\epsilon\log3<c$, $\epsilon<1/100$. For a current depth r set
$$
     j=\lfloor\epsilon r\rfloor,\quad k=r-j,\quad
     l=\lfloor j/2\rfloor,\quad d=j-l,\quad r'=k+l=r-d .
$$
Only large r are used. For a finite-depth measure $Q_{r,z}$, a restriction on the first k inverse steps means retaining the corresponding terms of (1). Let F be **any** such restriction implying $X_k\ge3^j$. Then for every fixed A,
$$
       \left\|Q_{r,z}|_F-(Q_{r',z}|_F)*\pi_d\right\|_1
                                     \ll_{A,z,\epsilon} r^{-A}.      \tag{4}
$$
Indeed by (J) described above,
$$
  3^{-j}\sum_{x\bmod3^j} e_j(x)\ll_L l^{-L},\qquad
  e_j(x)=\|Q_{j,x}-Q_{l,x}*\pi_d\|_1.                              \tag{5}
$$
Here the Q's at residue classes denote the probabilistic definition in (1). The coarse projection keeps $Y_l$ while the clock adds d independent letters. Splitting the words after k inverse letters bounds (4) by a sum of $g_k(x)e_j(x)$ over allowed x with $S^k x=z$. For $3^j\le x\le e^{C_1 r}$ use $g_k(x)\le z/x$ and periodicity. Each dyadic shell contributes $O_L(z l^{-L})$ by (5), with $O_{C_1}(r)$ shells. For larger x, $T_k(x)>C_1 r/\log2-\log_2 z$ by $g_k(x)x\le z$. The sum of the corresponding $g_k(x)$ is at most $3^k$ times the tail probability of $V_k$ there, by injectivity of a prescribed inverse word at z. As $e_j\le2\cdot3^j$, the exponential moment $\mathbb E2^{V_k/2}=(\sqrt2-1)^{-k}$ makes this exponentially small by taking $C_1$ large. This proves (4).

## 3. Total variation without summing the small-state probabilities

For $r_0=n$ iterate $r_{i+1}=r_i'$ until $r_b\le n^{1/3}$. The final depth is comparable to $n^{1/3}$. Use the corresponding $j_i,k_i,d_i$. For large n the $k_i$ decrease strictly. Define the good event $G_i=\{X_{k_i}\ge3^{j_i}\}$, and $F_i=\bigcap_{i\le a<b}G_a$, with $F_b$ unrestricted. Then $F_i$ is measurable by $k_i$. By (3),
$$
                           P_z(F_0^c)\to0 .                       \tag{6}
$$
For any restriction B measurable by the first $v<r$ inverse steps,
$$
        \|Q_{r,z}|_B\|_1\le K h(z)P_z(B)                           \tag{7}
$$
by splitting at v and bounding the remaining density by $K h(X_v)$ from Front (3). This requires the positive remaining length.

First restrict $Q_{n,z}$ to $F_0$, at a cost bounded by (7). Apply (4) at $r_i$ with $F_i$. After this replacement relax the mask to $F_{i+1}$ in $Q_{r_{i+1},z}$. The extra cost is at most $K h(z)P_z(F_{i+1}\setminus F_i)$ by (7), since $r_{i+1}=k_i+l_i>k_i$. These events are **disjoint** as i varies. Previous convolutions have norm one. The total cost of restrictions and relaxations is thus at most $2K h(z)P_z(F_0^c)$, and the errors in (4) sum to $o(1)$ by geometric decay of the depths. We get
$$
        \|Q_{n,z}-Q_{r_b,z}*\pi_{n-r_b}\|_1=o(1).                 \tag{8}
$$

Write $m=r_b$. The mass of $Q_{m,z}$ tends to $h(z)$, and its mass on $s>C_2 m$ is exponentially small by $Q_{m,z}\le3^m\pi_m$ and the same exponential moment for large $C_2$. The same tail bound holds for $\pi_m$. Since $\pi_{n-m}$ is unimodal with maximum $O(n^{-1/2})$, translating it by $O(m)$ changes it in $\ell^1$ by $O(m/\sqrt n)=o(1)$. Hence (8) gives the first assertion in (2).

## 4. The outermost cut at a central valuation

Use §2 at $r=n$. Uniformly for $|s-2n|\le B\sqrt n$ we claim
$$
       Q_{n,z}|_{X_k<3^j}(s)=o(n^{-1/2}).                        \tag{9}
$$
Set $R=2^s3^{-n}=\exp(Dn+O_B(\sqrt n))$. Each physical launch y in this clock cell has weight $1/R$ and $y\le zR$. Those with $y<R/n^2$ cost $O(n^{-2})$ by their number. For the others, $X_k=S^j y<3^j$ would imply $2^{T_j(y)}>y$ from the affine multiplier bound. For large n this implies $T_j(y)>t:=\lfloor Dn/(2\log2)\rfloor$. The first t shortcut bits of y then contain at most j ones, since $T_j$ is the date of the $(j+1)$-st odd departure. Here $j<t/4$ for large n. By dyadic bijection the count through $zR$ is $O((zR+2^t)e^{-c_3t})$ for some $c_3>0$. Division by R proves (9). This estimate does not need any hypothesis on cycle laps.

By (4), the complementary contribution equals $((Q_{n-d,z}|_{X_k\ge3^j})*\pi_d)(s)$ up to $O_z(n^{-2})$. Removing the restriction costs $o(n^{-1/2})$ by (3), (7) and $\|\pi_d\|_\infty\ll_\epsilon n^{-1/2}$. By the first assertion of (2) we can then replace $Q_{n-d,z}$ with $h(z)\pi_{n-d}$ at a further cost $o(n^{-1/2})$. The convolution equals $h(z)\pi_n$. Together with (9) this proves the local assertion in (2).

The error here need not be uniform when z follows an exceptional positive orbit. In particular the step (6) allows a root-dependent delay before inverse paths grow. A proposed extension to arbitrary moving z must account for that delay.
