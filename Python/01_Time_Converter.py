def minutes_to_readable(total_minutes: int) -> str:
    """Convert minutes (int) to human readable 'X hr(s) Y minute(s)'."""
    if not isinstance(total_minutes, int):
        raise TypeError("total_minutes must be an integer")
    if total_minutes < 0:
        raise ValueError("total_minutes must be non-negative")

    hours = total_minutes // 60
    minutes = total_minutes % 60

    parts = []
    if hours:
        parts.append(f"{hours} hr" + ("s" if hours != 1 else ""))
    if minutes:
        parts.append(f"{minutes} minute" + ("s" if minutes != 1 else ""))

    return " ".join(parts) if parts else "0 minutes"

def _demo():
    examples = [130, 110, 60, 45, 0, 1, 121]
    for m in examples:
        print(f"{m} -> {minutes_to_readable(m)}")

if __name__ == "__main__":
    _demo()
    try:
        raw = input("\nEnter minutes (or press Enter to exit): ").strip()
        if raw:
            val = int(raw)
            print(minutes_to_readable(val))
    except ValueError:
        print("Please enter a valid non-negative integer for minutes.")
