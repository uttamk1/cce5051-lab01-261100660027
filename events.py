"""Print this week's campus events."""

EVENTS = [
    ("Mon", "Cloud club meetup"),
    ("Thu", "Placement talk, 10 am, Room 101"),
    ("Fri", "Hackathon kick-off"),
    ("Sat", "Open source sprint"),
]


def show(events):
    for day, title in events:
        print(f"{day}: {title}")


def count(events):
    """Return the number of events."""
    return len(events)


if __name__ == "__main__":
    print("Campus events this week")
    show(EVENTS)
    print(f"{count(EVENTS)} events")
