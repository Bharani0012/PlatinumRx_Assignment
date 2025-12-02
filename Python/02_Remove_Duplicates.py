def remove_duplicates(input_string: str) -> str:
    if not isinstance(input_string, str):
        raise TypeError("input_string must be a string")

    if input_string == "":
        return ""  # edge case: empty string

    result = ""
    for char in input_string:
        # Add only if not already in result
        if char not in result:
            result += char

    return result


def _demo():
    examples = ["banana", "hello", "mississippi", "112233", "", "AABBccDD"]
    print("Demo examples:")
    for s in examples:
        print(f"{s!r} -> {remove_duplicates(s)!r}")


if __name__ == "__main__":
    _demo()

    try:
        raw = input("\nEnter a string (or press Enter to exit): ")
        if raw:
            print("Unique string:", remove_duplicates(raw))
        else:
            print("No input provided.")
    except Exception as e:
        print("Error:", e)
