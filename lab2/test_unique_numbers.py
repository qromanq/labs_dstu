import pytest
from unique_numbers import find_unique_numbers

def test_unique_numbers_basic():
    """Тест основной функциональности"""
    result = find_unique_numbers([1, 2, 3, 2, 4, 1, 5])
    assert result == [1, 2, 3, 4, 5]

def test_unique_numbers_empty():
    """Тест пустого списка"""
    result = find_unique_numbers([])
    assert result == []

def test_unique_numbers_single():
    """Тест одного элемента"""
    result = find_unique_numbers([42])
    assert result == [42]

def test_unique_numbers_negative():
    """Тест отрицательных чисел"""
    result = find_unique_numbers([-1, -2, -1, 0, 1])
    assert result == [-2, -1, 0, 1]