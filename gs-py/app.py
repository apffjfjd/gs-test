def solve():
    try:
        user_input = input()
        reversed_str = user_input[::-1]
        print(reversed_str)
    except Exception as e:
        print(f"오류가 발생했습니다: {e}")

if __name__ == "__main__":
    solve()
