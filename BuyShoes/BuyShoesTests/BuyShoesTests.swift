import Testing
@testable import BuyShoes

@MainActor
struct BuyShoesTests {

    @Test
    func testProductsCount() {
        #expect(Product.sampleProducts.count == 4)
    }

    @Test
    func testFirstProductName() {
        #expect(Product.sampleProducts[0].name == "Nike Air Max 90")
    }

    @Test
    func testSecondProductName() {
        #expect(Product.sampleProducts[1].name == "Nike Dunk Low")
    }

    @Test
    func testFirstProductPrice() {
        #expect(Product.sampleProducts[0].price == 129.99)
    }

    @Test
    func testBrandExists() {
        #expect(!Product.sampleProducts[0].brand.isEmpty)
    }

    @Test
    func testImageNameExists() {
        #expect(!Product.sampleProducts[0].imageName.isEmpty)
    }

    @Test
    func testRegisterUser() {
        let auth = AuthManager()

        let result = auth.register(
            email: "test@test.com",
            password: "123456"
        )

        #expect(result == true)
    }

    @Test
    func testLoginUser() {
        let auth = AuthManager()

        _ = auth.register(
            email: "test@test.com",
            password: "123456"
        )

        let result = auth.login(
            email: "test@test.com",
            password: "123456"
        )

        #expect(result == true)
    }

    @Test
    func testAddToCart() {
        let cart = CartManager()

        cart.addToCart(
            product: Product.sampleProducts[0]
        )

        #expect(cart.itemCount == 1)
    }

    @Test
    func testClearCart() {
        let cart = CartManager()

        cart.addToCart(
            product: Product.sampleProducts[0]
        )

        cart.clearCart()

        #expect(cart.itemCount == 0)
    }
}
