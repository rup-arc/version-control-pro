# Simple Python app for demo
import sys

def greet(name: str = "World") -> str:
    return f"Hello, {name}!"

if __name__ == "__main__":
    # if run as script: print greeting
    name = sys.argv[1] if len(sys.argv) > 1 else "World"
    print(greet(name))
