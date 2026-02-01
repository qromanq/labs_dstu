def find_unique_numbers(numbers):
    """Находит уникальные числа и сортирует их"""
    unique = []
    for num in numbers:
        if num not in unique:
            unique.append(num)
    return sorted(unique)

def parse_input():
    """Парсит ввод пользователя"""
    try:
        input_str = input("Введите числа через пробел: ")
        numbers = [int(x) for x in input_str.split()]
        return numbers
    except ValueError:
        print("Ошибка: введите только числа!")
        return None

def main():
    print("Программа поиска уникальных чисел")
    
    numbers = parse_input()
    if numbers is not None:
        unique = find_unique_numbers(numbers)
        print(f"Уникальные числа: {unique}")

if __name__ == "__main__":
    main()