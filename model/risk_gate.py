def check_price_collar(order_price, min_price, max_price):

    if order_price < min_price:
        return False

    if order_price > max_price:
        return False

    return True


# Initial test cases
if __name__ == "__main__":

    min_price = 95
    max_price = 105

    test_prices = [90, 95, 100, 105, 108]

    for price in test_prices:

        result = check_price_collar(
            price,
            min_price,
            max_price
        )

        print(f"Price: {price} | Accept: {result}")
