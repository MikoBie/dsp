# %%
import numpy as np
import matplotlib.pyplot as plt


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
W_stable, H_stable = simulate_gottman_model(
    a=0.3,
    b=0.4,
    r1=0.7,
    r2=0.6,
    thresh_neg_w=-0.5,
    thresh_pos_w=0.5,
    val_neg_w=-1.0,
    val_pos_w=1.0,
    thresh_neg_h=-0.5,
    thresh_pos_h=0.5,
    val_neg_h=-1.0,
    val_pos_h=1.0,
    w0=1.0,
    h0=1.0,
    steps=t_steps,
)

# %%
# 2. Divorcing Couple Parameters (Negative uninfluenced baselines, deep negative thresholds)
W_divorce, H_divorce = simulate_gottman_model(
    a=0.3,
    b=0.4,
    r1=-1.7,
    r2=-1.6,
    thresh_neg_w=-0.5,
    thresh_pos_w=0.5,
    val_neg_w=-1.0,
    val_pos_w=1.0,
    thresh_neg_h=-0.5,
    thresh_pos_h=0.5,
    val_neg_h=-1.0,
    val_pos_h=1.0,
    w0=1.0,
    h0=1.0,
    steps=100,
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
fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(18, 5), sharey=True)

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

# Cyclic Couple
ax3.plot(time, W_cyclic, "b-o", label="Partner A Affect", markersize=4)
ax3.plot(time, H_cyclic, "g-s", label="Partner B Affect", markersize=4)
ax3.axhline(0, color="gray", linestyle="--", alpha=0.5)
ax3.set_title("Cyclic Couple Trajectory\n(Alternating Threshold Responses)")
ax3.set_xlabel("Time")
ax3.grid(True, linestyle=":", alpha=0.6)
ax3.legend()

plt.tight_layout()
plt.show()
# %%
