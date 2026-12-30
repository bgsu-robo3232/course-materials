"""Week 1 Python warm-up: analyze a robot's log file.

The robot recorded its battery voltage, two joint angles, and motor temperature
every 0.5 s in robot_log.csv. Fill in each TODO, then run:

    python3 analyze_log.py

The Week 1 checker imports these functions and tests them, so keep the
function names and return types exactly as given.
"""
import csv
import math

L1 = 0.20   # m, link 1 length of a planar 2-link arm
L2 = 0.15   # m, link 2 length


def load_log(path):
    """Return a list of dicts, one per row, with every value converted to float.

    Example row: {'time_s': 0.0, 'battery_v': 12.643, 'joint1_deg': -0.27, ...}
    Hint: csv.DictReader gives you dicts of strings.
    """
    rows = []
    # TODO 1: open the file, read it with csv.DictReader, convert each value to float
    return rows


def average_battery(rows):
    """Return the mean battery_v over all rows (float)."""
    # TODO 2
    return 0.0


def min_battery(rows):
    """Return the lowest battery_v (float)."""
    # TODO 3
    return 0.0


def max_abs_joint1(rows):
    """Return the largest absolute value of joint1_deg (float, degrees)."""
    # TODO 4
    return 0.0


def count_hot(rows, limit_c=60.0):
    """Return how many rows have temp_c strictly above limit_c (int)."""
    # TODO 5
    return 0


def end_effector(joint1_deg, joint2_deg):
    """Forward kinematics of a planar 2-link arm. Return (x, y) in meters.

    x = L1 cos(q1) + L2 cos(q1 + q2)
    y = L1 sin(q1) + L2 sin(q1 + q2)
    Angles arrive in degrees; math.cos and math.sin need radians.
    """
    # TODO 6
    return 0.0, 0.0


def main():
    rows = load_log('robot_log.csv')
    print(f'Rows loaded:        {len(rows)}')
    print(f'Average battery:    {average_battery(rows):.3f} V')
    print(f'Lowest battery:     {min_battery(rows):.3f} V')
    print(f'Max |joint1|:       {max_abs_joint1(rows):.2f} deg')
    print(f'Rows above 60 C:    {count_hot(rows)}')
    if rows:
        last = rows[-1]
        x, y = end_effector(last['joint1_deg'], last['joint2_deg'])
        print(f'Final end effector: x={x:.3f} m, y={y:.3f} m')


if __name__ == '__main__':
    main()
