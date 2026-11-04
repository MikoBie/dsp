# %%
import numpy as np


# %%
def assign_seats(
    n_rows: int,
    n_cols: int,
    boarding_order: str,
    rng: np.random.Generator,
) -> np.ndarray:
    if boarding_order.lower() in {"southwest", "sinp"}:
        columns = []
        left, right = 0, n_cols - 1
        while left <= right:
            columns.append(left)
            if left != right:
                columns.append(right)
            left += 1
            right -= 1
        return np.array(
            [(row, column) for column in columns for row in range(n_rows - 1, -1, -1)],
            dtype=int,
        )

    if boarding_order.lower() == "random":
        seats = [(row, col) for row in range(n_rows) for col in range(n_cols)]
        return np.asarray(rng.permutation(seats), dtype=int)

    raise ValueError("boarding_order must be 'Southwest', 'SINP', or 'Random'")


def _seat_delay(
    row: int,
    column: int,
    seats: np.ndarray,
    passenger_time: float,
) -> float:
    occupied = seats[row] != -1
    empty_multiplier = 3
    aisle_multiplier = 6
    middle_multiplier = 7
    aisle_and_middle_multiplier = 9

    if column == 0:
        if occupied[1] and occupied[2]:
            multiplier = aisle_and_middle_multiplier
        elif occupied[1]:
            multiplier = middle_multiplier
        elif occupied[2]:
            multiplier = aisle_multiplier
        else:
            multiplier = empty_multiplier
    elif column == 5:
        if occupied[4] and occupied[3]:
            multiplier = aisle_and_middle_multiplier
        elif occupied[4]:
            multiplier = middle_multiplier
        elif occupied[3]:
            multiplier = aisle_multiplier
        else:
            multiplier = empty_multiplier
    elif column == 1:
        multiplier = aisle_multiplier if occupied[2] else empty_multiplier
    elif column == 4:
        multiplier = aisle_multiplier if occupied[3] else empty_multiplier
    else:
        multiplier = empty_multiplier

    return multiplier * passenger_time


def simulate_boarding(
    n_rows: int = 23,
    n_cols: int = 6,
    boarding_order: str = "Southwest",
    mean_time: float = 1.0,
    stddev_time: float = 0.2,
    time_step: float = 0.1,
    seed: int | None = None,
) -> tuple[float, np.ndarray]:
    if n_rows < 1:
        raise ValueError("n_rows must be positive")
    if n_cols != 6:
        raise ValueError("the boarding model requires six seats per row")
    if mean_time <= 0 or stddev_time < 0 or time_step <= 0:
        raise ValueError("time parameters must be positive (stddev_time may be zero)")

    rng = np.random.default_rng(seed)
    n_passengers = n_rows * n_cols
    assigned_seats = assign_seats(n_rows, n_cols, boarding_order, rng)
    passenger_times = np.maximum(
        rng.normal(mean_time, stddev_time, n_passengers), time_step
    )
    arrival_times = np.cumsum(passenger_times)

    seats = np.full((n_rows, n_cols), -1, dtype=int)
    aisle = np.full(n_rows, -1, dtype=int)
    next_action_time = np.full(n_passengers, np.nan)
    action_is_seating = np.zeros(n_passengers, dtype=bool)
    next_to_board = 0
    seated_count = 0
    time = 0.0

    while seated_count < n_passengers:
        if (
            next_to_board < n_passengers
            and time >= arrival_times[next_to_board]
            and aisle[0] == -1
        ):
            aisle[0] = next_to_board
            next_to_board += 1

        # Process from the back toward the entrance so a passenger moves at
        # most one aisle row during each time step.
        for aisle_row in range(n_rows - 1, -1, -1):
            passenger = aisle[aisle_row]
            if passenger == -1:
                continue

            seat_row, seat_column = assigned_seats[passenger]
            if np.isnan(next_action_time[passenger]):
                if seat_row == aisle_row:
                    next_action_time[passenger] = time + _seat_delay(
                        seat_row,
                        seat_column,
                        seats,
                        passenger_times[passenger],
                    )
                    action_is_seating[passenger] = True
                else:
                    next_action_time[passenger] = time + passenger_times[passenger]
                    action_is_seating[passenger] = False

            if time < next_action_time[passenger]:
                continue

            if action_is_seating[passenger]:
                if seats[seat_row, seat_column] != -1:
                    raise RuntimeError(
                        f"Seat ({seat_row}, {seat_column}) is already occupied"
                    )
                seats[seat_row, seat_column] = passenger
                aisle[aisle_row] = -1
                seated_count += 1
            elif aisle_row + 1 < n_rows and aisle[aisle_row + 1] == -1:
                aisle[aisle_row + 1] = passenger
                aisle[aisle_row] = -1
                next_action_time[passenger] = np.nan

        if seated_count < n_passengers:
            time = round(time + time_step, 10)

    return time, seats


# %%
if __name__ == "__main__":
    boarding_time, final_seating = simulate_boarding()
    passenger_count = np.count_nonzero(final_seating >= 0)
    print(f"Boarded {passenger_count} passengers in {boarding_time:.1f} time units.")

# %%
