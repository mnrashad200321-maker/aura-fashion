package com.example.viewmodel

import androidx.lifecycle.ViewModel
import com.example.model.CartItem
import com.example.model.MockData
import com.example.model.Order
import com.example.model.Product
import com.example.model.User
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

enum class AppScreen {
    SPLASH,
    LOGIN,
    REGISTER,
    HOME,
    SHOP,
    DETAILS,
    WISHLIST,
    CART,
    CHECKOUT,
    PROFILE
}

class ShopViewModel : ViewModel() {

    // --- Navigation ---
    private val _currentScreen = MutableStateFlow(AppScreen.SPLASH)
    val currentScreen: StateFlow<AppScreen> = _currentScreen.asStateFlow()

    private val _backStack = MutableStateFlow<List<AppScreen>>(listOf(AppScreen.SPLASH))
    val backStack: StateFlow<List<AppScreen>> = _backStack.asStateFlow()

    private val _selectedProduct = MutableStateFlow<Product?>(null)
    val selectedProduct: StateFlow<Product?> = _selectedProduct.asStateFlow()

    fun navigateTo(screen: AppScreen, clearStack: Boolean = false) {
        if (clearStack) {
            _backStack.value = listOf(screen)
        } else {
            // Prevent pushing duplicate consecutive screens
            if (_backStack.value.lastOrNull() != screen) {
                _backStack.value = _backStack.value + screen
            }
        }
        _currentScreen.value = screen
    }

    fun navigateBack(): Boolean {
        val stack = _backStack.value
        if (stack.size > 1) {
            val newStack = stack.dropLast(1)
            _backStack.value = newStack
            _currentScreen.value = newStack.last()
            return true
        }
        return false
    }

    // --- Authentication State ---
    private val _user = MutableStateFlow<User?>(null)
    val user: StateFlow<User?> = _user.asStateFlow()

    // --- Search & Filters ---
    private val _searchQuery = MutableStateFlow("")
    val searchQuery: StateFlow<String> = _searchQuery.asStateFlow()

    private val _selectedCategory = MutableStateFlow("All")
    val selectedCategory: StateFlow<String> = _selectedCategory.asStateFlow()

    // --- Products state (filtered) ---
    val allProducts = MockData.products

    // --- Cart & Wishlist & Orders State ---
    private val _wishlist = MutableStateFlow<Set<String>>(emptySet())
    val wishlist: StateFlow<Set<String>> = _wishlist.asStateFlow()

    private val _cart = MutableStateFlow<List<CartItem>>(emptyList())
    val cart: StateFlow<List<CartItem>> = _cart.asStateFlow()

    private val _orders = MutableStateFlow<List<Order>>(emptyList())
    val orders: StateFlow<List<Order>> = _orders.asStateFlow()

    // Initialize mock orders on view model start to make profile look highly complete and authentic
    init {
        // Pre-simulate some orders
        val p1 = MockData.products[0]
        val p2 = MockData.products[1]
        val historicalItem1 = CartItem(p1, 1, p1.colors.first(), p1.sizes.first())
        val historicalItem2 = CartItem(p2, 1, p2.colors.first(), p2.sizes[1])
        
        _orders.value = listOf(
            Order(
                id = "ORD-7281",
                items = listOf(historicalItem1),
                total = p1.price + 15.0, // shipping
                date = "May 20, 2026",
                status = "Delivered",
                deliveryAddress = "Penthouse 4B, 15 Lexington Ave, New York, NY",
                paymentMethod = "Apple Pay (•••• 9912)"
            ),
            Order(
                id = "ORD-4921",
                items = listOf(historicalItem2),
                total = p2.price + 15.0,
                date = "May 08, 2026",
                status = "Delivered",
                deliveryAddress = "Penthouse 4B, 15 Lexington Ave, New York, NY",
                paymentMethod = "Visa Card (•••• 4355)"
            )
        )
    }

    // --- Auth Functions ---
    fun login(email: String, name: String) {
        val userName = if (name.isBlank()) email.substringBefore("@") else name
        _user.value = User(name = userName, email = email)
        navigateTo(AppScreen.HOME, clearStack = true)
    }

    fun register(name: String, email: String) {
        _user.value = User(name = name, email = email)
        navigateTo(AppScreen.HOME, clearStack = true)
    }

    fun logout() {
        _user.value = null
        _cart.value = emptyList()
        _wishlist.value = emptySet()
        navigateTo(AppScreen.LOGIN, clearStack = true)
    }

    // --- Search & Filter Functions ---
    fun updateSearchQuery(query: String) {
        _searchQuery.value = query
    }

    fun selectCategory(category: String) {
        _selectedCategory.value = category
    }

    // --- Wishlist Functions ---
    fun toggleWishlist(product: Product) {
        val currentSet = _wishlist.value
        if (currentSet.contains(product.id)) {
            _wishlist.value = currentSet - product.id
        } else {
            _wishlist.value = currentSet + product.id
        }
    }

    fun isWishlisted(productId: String): Boolean {
        return _wishlist.value.contains(productId)
    }

    // --- Cart Functions ---
    fun addToCart(product: Product, color: String, size: String, quantity: Int = 1) {
        val currentList = _cart.value.toMutableList()
        val existingIndex = currentList.indexOfFirst {
            it.product.id == product.id && it.selectedColor == color && it.selectedSize == size
        }

        if (existingIndex != -1) {
            val existingItem = currentList[existingIndex]
            currentList[existingIndex] = existingItem.copy(quantity = existingItem.quantity + quantity)
        } else {
            currentList.add(CartItem(product, quantity, color, size))
        }
        _cart.value = currentList
    }

    fun updateCartQuantity(item: CartItem, delta: Int) {
        val currentList = _cart.value.toMutableList()
        val index = currentList.indexOf(item)
        if (index != -1) {
            val newQty = item.quantity + delta
            if (newQty <= 0) {
                currentList.removeAt(index)
            } else {
                currentList[index] = item.copy(quantity = newQty)
            }
            _cart.value = currentList
        }
    }

    fun removeFromCart(item: CartItem) {
        _cart.value = _cart.value - item
    }

    // --- Checkout & Checkout calculations ---
    fun getCartSubtotal(): Double {
        return _cart.value.sumOf { it.product.price * it.quantity }
    }

    fun getCartTax(): Double {
        return getCartSubtotal() * 0.08 // 8% sales tax
    }

    fun getShippingCost(): Double {
        return if (getCartSubtotal() > 200.0 || getCartSubtotal() == 0.0) 0.0 else 15.0
    }

    val cartTotal: Double
        get() = getCartSubtotal() + getCartTax() + getShippingCost()

    fun selectProductAndNavigate(product: Product) {
        _selectedProduct.value = product
        navigateTo(AppScreen.DETAILS)
    }

    // --- Order placement ---
    fun placeOrder(deliveryAddress: String, paymentMethod: String) {
        if (_cart.value.isEmpty()) return

        val orderId = "ORD-${(1000..9999).random()}"
        val dateFormat = SimpleDateFormat("MMM dd, yyyy", Locale.getDefault())
        val dateString = dateFormat.format(Date())

        val newOrder = Order(
            id = orderId,
            items = _cart.value,
            total = cartTotal,
            date = dateString,
            status = "Processing",
            deliveryAddress = deliveryAddress,
            paymentMethod = paymentMethod
        )

        _orders.value = listOf(newOrder) + _orders.value
        _cart.value = emptyList() // clear cart
    }
}
