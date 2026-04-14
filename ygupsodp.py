def factorial(n):
    """计算非负整数 n 的阶乘"""
    if n < 0:
        raise ValueError("n 必须是非负整数")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result


# 示例用法
if __name__ == "__main__":
    print(factorial(5))  # 输出: 120
