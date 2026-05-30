package com.example.model

data class Product(
    val id: String,
    val name: String,
    val category: String,
    val description: String,
    val price: Double,
    val rating: Double,
    val reviewCount: Int,
    val imageUrl: String,
    val colors: List<String>,
    val sizes: List<String>,
    val isFeatured: Boolean = false,
    val selectDescription: String = ""
)

data class CartItem(
    val product: Product,
    val quantity: Int,
    val selectedColor: String,
    val selectedSize: String
)

data class Order(
    val id: String,
    val items: List<CartItem>,
    val total: Double,
    val date: String,
    val status: String,
    val deliveryAddress: String,
    val paymentMethod: String
)

data class User(
    val name: String,
    val email: String,
    val avatarUrl: String = "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300"
)

object MockData {
    val categories = listOf("All", "Apparel", "Footwear", "Accessories", "Living")

    val products = listOf(
        Product(
            id = "p1",
            name = "Classic Linen Trench",
            category = "Apparel",
            description = "Tailored from Italian organic linen, this double-breasted trench coat offers a fluid, sophisticated drape. Features adjustable waist belt and classic horn buttons.",
            price = 249.00,
            rating = 4.8,
            reviewCount = 124,
            imageUrl = "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop",
            colors = listOf("Dune Sand", "Obsidian", "Sage Gray"),
            sizes = listOf("XS", "S", "M", "L", "XL"),
            isFeatured = true,
            selectDescription = "Made with 100% certified organic linen."
        ),
        Product(
            id = "p2",
            name = "Minimalist Leather Sneaker",
            category = "Footwear",
            description = "Handcrafted in Italy using supple full-grain calfskin leather. Designed with clean minimalist lines and a signature reinforced margom rubber sole for maximal comfort.",
            price = 189.00,
            rating = 4.9,
            reviewCount = 98,
            imageUrl = "https://images.unsplash.com/photo-1549298916-b41d501d3772?w=600&auto=format&fit=crop",
            colors = listOf("Chalk White", "Onyx Black", "Saddle Tan"),
            sizes = listOf("39", "40", "41", "42", "43", "44"),
            isFeatured = true,
            selectDescription = "Handcrafted Italian full-grain leather."
        ),
        Product(
            id = "p3",
            name = "Nappa Leather Tote Bag",
            category = "Accessories",
            description = "A versatile everyday tote crafted from buttery-soft Nappa leather. Featuring structured top handles, an optional shoulder strap, and an elegant suede-lined interior.",
            price = 320.00,
            rating = 4.7,
            reviewCount = 64,
            imageUrl = "https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop",
            colors = listOf("Saddle Tan", "Obsidian Black", "Warm Taupe"),
            sizes = listOf("Standard"),
            isFeatured = true,
            selectDescription = "Accommodates up to 14\" laptops."
        ),
        Product(
            id = "p4",
            name = "Japanese Ceramic Incense Set",
            category = "Living",
            description = "Meticulously hand-thrown in Kyoto, this elegant black clay incense burner has been raw finished. Accompanied by 15 sticks of premium sandalwood incense.",
            price = 65.00,
            rating = 4.6,
            reviewCount = 42,
            imageUrl = "https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=600&auto=format&fit=crop",
            colors = listOf("Smoked Quartz", "Ash Gray"),
            sizes = listOf("Standard"),
            isFeatured = false,
            selectDescription = "Includes 15 pure sandalwood sticks."
        ),
        Product(
            id = "p5",
            name = "Oversized Silk Crepe Shirt",
            category = "Apparel",
            description = "A luxurious, relaxed-fit drape blouse woven in fine sandwashed Mulberry silk. Pairs beautifully with tailored trousers or relaxed denim.",
            price = 145.00,
            rating = 4.7,
            reviewCount = 76,
            imageUrl = "https://images.unsplash.com/photo-1603252109303-2751441dd157?w=600&auto=format&fit=crop",
            colors = listOf("Pearl White", "Sage Green", "Charcoal Row"),
            sizes = listOf("S", "M", "L"),
            isFeatured = false,
            selectDescription = "100% Mulberry silk crepe de chine."
        ),
        Product(
            id = "p6",
            name = "Matte Black Chronograph",
            category = "Accessories",
            description = "Engineered minimalist design. Features a high-precision Japanese quartz movement, a scratch-resistant sapphire crystal screen, and a premium black milanese mesh strap.",
            price = 195.00,
            rating = 4.8,
            reviewCount = 55,
            imageUrl = "https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=600&auto=format&fit=crop",
            colors = listOf("Matte Black", "Silver Mesh"),
            sizes = listOf("38mm", "42mm"),
            isFeatured = true,
            selectDescription = "Water resistant up to 5 ATM."
        ),
        Product(
            id = "p7",
            name = "Wild Fig Soy Wax Candle",
            category = "Living",
            description = "Poured in textured stoneware vessels. Notes of sun-ripened wild fig, earthy cedarwood, and sweet amber musk create a grounding sensual home environment.",
            price = 48.00,
            rating = 4.9,
            reviewCount = 110,
            imageUrl = "https://images.unsplash.com/photo-1603006905003-be475563bc59?w=600&auto=format&fit=crop",
            colors = listOf("Oatmeal Stoneware"),
            sizes = listOf("250g"),
            isFeatured = false,
            selectDescription = "Approximate burn time of 60 hours."
        ),
        Product(
            id = "p8",
            name = "Suede Penny Loafers",
            category = "Footwear",
            description = "Classic pen-slot casual handcrafted loafers utilizing rich English suede leather. Full leather lining and a shock-absorbing flex welt rubber-crepe sole.",
            price = 210.00,
            rating = 4.5,
            reviewCount = 37,
            imageUrl = "https://images.unsplash.com/photo-1533867617858-e7b97e060509?w=600&auto=format&fit=crop",
            colors = listOf("Snuff Suede", "Chocolate Brown", "Navy Suede"),
            sizes = listOf("40", "41", "42", "43", "44"),
            isFeatured = false,
            selectDescription = "Made in England, premium calf suede."
        )
    )
}
