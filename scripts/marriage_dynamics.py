# %%
import numpy as np
import matplotlib.pyplot as plt
from scipy.integrate import odeint


# %%
def ogive_influence(x, thresh_neg, thresh_pos, val_neg, val_pos):
    """
    Ogival / Step influence function as defined in Gottman et al. (1999).
    Triggers influence only when partner's affect crosses positivity/negativity thresholds.
    """
    if x < thresh_neg:
        return val_neg
    elif x > thresh_pos:
        return val_pos
    return 0.0


def simulate_gottman_model(
    a,
    b,
    r1,
    r2,
    thresh_neg_w,
    thresh_pos_w,
    val_neg_w,
    val_pos_w,
    thresh_neg_h,
    thresh_pos_h,
    val_neg_h,
    val_pos_h,
    w0=0.0,
    h0=0.0,
    steps=50,
):
    W = np.zeros(steps)
    H = np.zeros(steps)
    W[0], H[0] = w0, h0

    for t in range(steps - 1):
        # Calculate cross-partner influence
        i_hw = ogive_influence(H[t], thresh_neg_w, thresh_pos_w, val_neg_w, val_pos_w)
        i_wh = ogive_influence(W[t], thresh_neg_h, thresh_pos_h, val_neg_h, val_pos_h)

        # Update difference equations
        W[t + 1] = a + r1 * W[t] + i_hw
        H[t + 1] = b + r2 * H[t] + i_wh

    return W, H


t_steps = 50
time = np.arange(t_steps)

# %%
# 1. Stable Couple Parameters (Higher uninfluenced baselines, sensitive negative thresholds)
# 1. Stable Couple Parameters (Higher uninfluenced baselines, sensitive negative thresholds)
W_stable, H_stable = simulate_gottman_model(
    a=0.3,
    b=0.4,
    r1=0.4,
    r2=0.4,
    thresh_neg_w=-5.3,
    thresh_pos_w=8.2,
    val_neg_w=-2.0,
    val_pos_w=2.0,
    thresh_neg_h=-5.3,
    thresh_pos_h=8.4,
    val_neg_h=-2.0,
    val_pos_h=2.0,
    w0=-2.0,
    h0=-2.0,
    steps=t_steps,
)

# 2. Divorcing Couple Parameters (Negative uninfluenced baselines, deep negative thresholds)
W_divorce, H_divorce = simulate_gottman_model(
    a=-1.3,
    b=-1.4,
    r1=0.4,
    r2=0.3,
    thresh_neg_w=-7.7,
    thresh_pos_w=7.2,
    val_neg_w=-4.0,
    val_pos_w=1.5,
    thresh_neg_h=-7.7,
    thresh_pos_h=6.6,
    val_neg_h=-2.0,
    val_pos_h=2.0,
    w0=-2.0,
    h0=-2.0,
    steps=t_steps,
)

# %%
# 3. Cyclic Couple Parameters (alternating threshold-triggered influence)
W_cyclic, H_cyclic = simulate_gottman_model(
    a=0,
    b=0,
    r1=0.7,
    r2=-0.6,
    thresh_neg_w=-1.0,
    thresh_pos_w=1.0,
    val_neg_w=2.0,
    val_pos_w=2.0,
    thresh_neg_h=-1.0,
    thresh_pos_h=1.0,
    val_neg_h=-2.0,
    val_pos_h=-2.0,
    w0=1.0,
    h0=1.0,
    steps=t_steps,
)

# %%
# Plotting Results
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6), sharey=True)

# Stable Couple
ax1.plot(time, W_stable, "b-o", label="Partner A Affect", markersize=4)
ax1.plot(time, H_stable, "g-s", label="Partner B Affect", markersize=4)
ax1.axhline(0, color="gray", linestyle="--", alpha=0.5)
ax1.set_title("Stable Marriage Trajectory\n(Early Repair & Positive Baseline)")
ax1.set_xlabel("Time")
ax1.set_ylabel("Affect Score (Positive - Negative)")
ax1.grid(True, linestyle=":", alpha=0.6)
ax1.legend()

# Divorcing Couple
ax2.plot(time, W_divorce, "m-o", label="Partner A Affect", markersize=4)
ax2.plot(time, H_divorce, "r-s", label="Partner B Affect", markersize=4)
ax2.axhline(0, color="gray", linestyle="--", alpha=0.5)
ax2.set_title("Divorce-Prone Trajectory\n(High Negative Threshold & Negative Baseline)")
ax2.set_xlabel("Time")
ax2.grid(True, linestyle=":", alpha=0.6)
ax2.legend()

plt.tight_layout()
plt.show()


# %%
def marriage_dynamics(r1, r2, alfa, x1, x2, steps):
    x1_values = [x1]
    x2_values = [x2]
    for _ in range(steps):
        x1_new = (
            r1 * x1_values[-1] * (1 - x1_values[-1])
            + alfa * x2_values[-1] * (1 - x2_values[-1])
        ) / (1 + alfa)
        x2_new = (
            r2 * x2_values[-1] * (1 - x2_values[-1])
            + alfa * x1_values[-1] * (1 - x1_values[-1])
        ) / (1 + alfa)
        x1_values.append(x1_new)
        x2_values.append(x2_new)
    return np.array(x1_values), np.array(x2_values)


# %%
# Example usage of the marriage_dynamics function
x1_vals, x2_vals = marriage_dynamics(
    r1=2.5, r2=3.99, alfa=0.4, x1=0.3, x2=0.5, steps=100
)
time_vals = np.arange(
    101
)  # Since steps=100, we have 101 values including the initial state

plt.plot(time_vals, x1_vals, "b-o", label="Partner A Affect", markersize=4)
plt.plot(time_vals, x2_vals, "g-s", label="Partner B Affect", markersize=4)
plt.axhline(0, color="gray", linestyle="--", alpha=0.5)
plt.title("Marriage Dynamics Example")
plt.xlabel("Time")
plt.ylabel("Affect Score (Positive - Negative)")
plt.grid(True, linestyle=":", alpha=0.6)
plt.legend()
plt.show()

# %%


# 1. Define the linear system of differential equations
def love_dynamics(state, t, a, b, c, d):
    R, J = state
    dRdt = a * R + b * J
    dJdt = c * R + d * J
    return [dRdt, dJdt]


# 2. Parameters defining their psychological profiles
# Romeo: Eager to pursue when Juliet shows love (b > 0), neutral on self (a = 0)
# Juliet: Spooked when Romeo shows love (c < 0), neutral on self (d = 0)
a, b = 0.0, 1.0  # dR/dt =  J
c, d = -1.0, 0.0  # dJdt = -R

# Initial emotional state: Romeo starts with warm feelings (1.0), Juliet is neutral (0.0)
R0, J0 = 1.0, 0.0
initial_state = [R0, J0]

# 3. Time grid for simulation (e.g., 20 time steps)
t = np.linspace(0, 20, 500)

# 4. Solve the differential equations
solution = odeint(love_dynamics, initial_state, t, args=(a, b, c, d))
R, J = solution.T

# 5. Create plots
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 5))

# Plot 1: Emotional trajectories over time
ax1.plot(t, R, "b-", lw=2, label="Romeo's Affection R(t)")
ax1.plot(t, J, "r--", lw=2, label="Juliet's Affection J(t)")
ax1.axhline(0, color="black", linewidth=0.8, linestyle=":")
ax1.set_xlabel("Time")
ax1.set_ylabel("Emotional State (+ Love, - Hostility)")
ax1.set_title("Affection Over Time (Pursuit & Withdrawal Cycle)")
ax1.grid(True, alpha=0.3)
ax1.legend()

# Plot 2: Phase Portrait (Vector Field + Trajectory)
R_grid, J_grid = np.meshgrid(np.linspace(-2, 2, 15), np.linspace(-2, 2, 15))
dR_grid = a * R_grid + b * J_grid
dJ_grid = c * R_grid + d * J_grid

# Normalize vectors for clear direction arrows
norm = np.hypot(dR_grid, dJ_grid)
norm[norm == 0] = 1
dR_grid /= norm
dJ_grid /= norm

ax2.quiver(R_grid, J_grid, dR_grid, dJ_grid, color="gray", alpha=0.5)
ax2.plot(R, J, "purple", lw=2, label="Trajectory")
ax2.plot(R0, J0, "go", markersize=8, label="Start Point (1.0, 0.0)")
ax2.axhline(0, color="black", linewidth=0.8, linestyle=":")
ax2.axvline(0, color="black", linewidth=0.8, linestyle=":")
ax2.set_xlabel("Romeo's Affection (R)")
ax2.set_ylabel("Juliet's Affection (J)")
ax2.set_title("Phase Space Trajectory")
ax2.grid(True, alpha=0.3)
ax2.legend()

plt.tight_layout()
plt.show()

# %%


def plot_phase_plane(
    ax,
    a,
    b,
    r1,
    r2,
    tn_w,
    tp_w,
    vn_w,
    vp_w,
    tn_h,
    tp_h,
    vn_h,
    vp_h,
    title,
    w_start=-4.0,
    h_start=-4.0,
):
    # Grid for Nullclines
    vals = np.linspace(-10, 10, 500)

    # Wife's Nullcline: W as a function of H
    w_null = [(a + ogive_influence(h, tn_w, tp_w, vn_w, vp_w)) / (1 - r1) for h in vals]
    # Husband's Nullcline: H as a function of W
    h_null = [(b + ogive_influence(w, tn_h, tp_h, vn_h, vp_h)) / (1 - r2) for w in vals]

    # Plot Nullclines (Note axes: W is X-axis, H is Y-axis)
    ax.plot(w_null, vals, "b-", lw=2.2, label="Wife's Nullcline ($W_{t+1} = W_t$)")
    ax.plot(vals, h_null, "r-", lw=2.2, label="Husband's Nullcline ($H_{t+1} = H_t$)")

    # Simulate an actual conversation trajectory from negative initial conditions
    steps = 40
    W = np.zeros(steps)
    H = np.zeros(steps)
    W[0], H[0] = w_start, h_start

    for t in range(steps - 1):
        i_hw = ogive_influence(H[t], tn_w, tp_w, vn_w, vp_w)
        i_wh = ogive_influence(W[t], tn_h, tp_h, vn_h, vp_h)
        W[t + 1] = a + r1 * W[t] + i_hw
        H[t + 1] = b + r2 * H[t] + i_wh

    # Plot Trajectory in Phase Plane
    ax.plot(W, H, "g--o", lw=1.8, markersize=4, label="Interaction Trajectory")
    ax.plot(W[0], H[0], "go", markersize=8, label="Start State ($W_0, H_0$)")
    ax.plot(W[-1], H[-1], "k*", markersize=12, label="Attractor (Steady State)")

    # Axis formatting
    ax.axhline(0, color="gray", linestyle=":", alpha=0.5)
    ax.axvline(0, color="gray", linestyle=":", alpha=0.5)
    ax.set_xlim(-10, 10)
    ax.set_ylim(-10, 10)
    ax.set_xlabel("Wife's Affect ($W$)", fontsize=11)
    ax.set_ylabel("Husband's Affect ($H$)", fontsize=11)
    ax.set_title(title, fontsize=12)
    ax.grid(True, linestyle="--", alpha=0.4)
    ax.legend(loc="upper left", fontsize=9)


# Create figure
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))

# 1. Stable Marriage Phase Space
plot_phase_plane(
    ax1,
    a=0.3,
    b=0.4,
    r1=0.4,
    r2=0.4,
    tn_w=-5.3,
    tp_w=8.2,
    vn_w=-2.0,
    vp_w=2.0,
    tn_h=-5.3,
    tp_h=8.4,
    vn_h=-2.0,
    vp_h=2.0,
    title="Stable Marriage Phase Plane\n(Trajectory pulls toward Positive Attractor)",
    w_start=-4.0,
    h_start=-4.0,
)

# 2. Divorcing Marriage Phase Space
plot_phase_plane(
    ax2,
    a=-1.3,
    b=-1.3,
    r1=0.4,
    r2=0.3,
    tn_w=-7.7,
    tp_w=7.2,
    vn_w=-4.0,
    vp_w=1.5,
    tn_h=-7.7,
    tp_h=6.6,
    vn_h=-4.0,
    vp_h=1.5,
    title="Divorcing Marriage Phase Plane\n(Trajectory pulled into Negative Basin of Attraction)",
    w_start=-4.0,
    h_start=-4.0,
)

plt.tight_layout()
plt.show()

# %%
