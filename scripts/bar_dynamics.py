"""Bar dynamics -- Logistic Map"""

# %%
import numpy as np
import matplotlib.pyplot as plt
from dsp import PNG

# %%
days = 60
t = np.arange(days)
ba0 = 0.2


# %%
def bar_dynamics(initial: float, r: float, days=days, bifurcation=False, order=1.0):
    """
    Simulates the bar dynamics over a given number of days using the logistic map.

    Parameters
    ----------
    initial : float
        Initial occupancy of the bar (between 0 and 1).
    r : float
        Growth rate parameter.
    bifurcation : bool, optional
        Whether to apply the bifurcation modification after day 10 (default is False).
    days : int, optional
        Number of days to simulate (default is the global `days` variable).
    order : float, optional
        The order parameter representing the maximum occupancy of the bar (default is 1.0).

    Returns
    -------
    np.ndarray
        Array of bar occupancy over time.
    """
    ba = np.zeros(days)
    ba[0] = initial
    for t in range(1, days):
        ba[t] = r * ba[t - 1] * (order - ba[t - 1])
        if bifurcation and t > 10:
            ba[t] = r * ba[t - 1] * (1.5 - ba[t - 1])
    return ba


# %%
ba_stable = bar_dynamics(ba0, 2.5)
ba_chaotic = bar_dynamics(ba0, 3.72)
ba_cycles = bar_dynamics(ba0, 3.2)

# %%
## r = 2.5
plt.figure(figsize=(10, 6))
plt.plot(t, ba_stable, color="blue", marker="o", linestyle="--")
plt.xlabel("Days")
plt.ylabel("Bar Occupancy")
##plt.ylim(0, 1)
plt.title("Bar Dynamics (stable)")
plt.tight_layout()
plt.savefig(PNG / "bar_dynamics_stable.png")
plt.show()

# %%
## r = 3.72
plt.figure(figsize=(10, 6))
plt.plot(t, ba_chaotic, color="red", marker="x", linestyle="--")
plt.xlabel("Days")
plt.ylabel("Bar Occupancy")
plt.ylim(0, 1)
plt.title("Bar Dynamics (chaotic)")
plt.tight_layout()
plt.savefig(PNG / "bar_dynamics_chaotic.png")
plt.show()

# %%
## r = 3.2
plt.figure(figsize=(10, 6))
plt.plot(t, ba_cycles, color="green", marker="s", linestyle="--")
plt.xlabel("Days")
plt.ylabel("Bar Occupancy")
plt.ylim(0, 1)
plt.title("Bar Dynamics (cyclic)")
plt.tight_layout()
plt.savefig(PNG / "bar_dynamics_cyclic.png")
plt.show()

# %%
## r = 2.5
ba_order_1_5 = bar_dynamics(ba0, 2.5, bifurcation=True)
plt.figure(figsize=(10, 6))
plt.plot(t, ba_order_1_5, color="blue", marker="s", linestyle="--")
plt.xlabel("Days")
plt.ylabel("Bar Occupancy")
plt.title("Bar Dynamics Bifurcation")
plt.tight_layout()
plt.savefig(PNG / "bar_dynamics_bifurcation.png")
plt.show()

# %%
