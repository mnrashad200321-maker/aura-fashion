package com.example

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.ExperimentalAnimationApi
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.scaleIn
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.ShoppingCart
import androidx.compose.material.icons.outlined.FavoriteBorder
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material.icons.outlined.Person
import androidx.compose.material.icons.outlined.Search
import androidx.compose.material.icons.outlined.ShoppingCart
import androidx.compose.material3.Badge
import androidx.compose.material3.BadgedBox
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.NavigationBarItemDefaults
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.ui.screens.CartScreen
import com.example.ui.screens.CheckoutScreen
import com.example.ui.screens.DetailsScreen
import com.example.ui.screens.HomeScreen
import com.example.ui.screens.LoginScreen
import com.example.ui.screens.ProfileScreen
import com.example.ui.screens.RegisterScreen
import com.example.ui.screens.ShopScreen
import com.example.ui.screens.SplashScreen
import com.example.ui.screens.WishlistScreen
import com.example.ui.theme.MyApplicationTheme
import com.example.viewmodel.AppScreen
import com.example.viewmodel.ShopViewModel

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge() // Mandatory Edge-to-Edge full bleed layout
        setContent {
            MyApplicationTheme {
                val viewModel = remember { ShopViewModel() }
                MainAppHost(viewModel)
            }
        }
    }
}

@OptIn(ExperimentalAnimationApi::class, ExperimentalMaterial3Api::class)
@Composable
fun MainAppHost(viewModel: ShopViewModel) {
    val currentScreen by viewModel.currentScreen.collectAsState()
    val cartList by viewModel.cart.collectAsState()

    val totalItemsInCart = remember(cartList) { cartList.sumOf { it.quantity } }

    // Navigation Back-press capture logic
    BackHandler(
        enabled = currentScreen != AppScreen.SPLASH && 
                  currentScreen != AppScreen.LOGIN && 
                  currentScreen != AppScreen.HOME
    ) {
        viewModel.navigateBack()
    }

    // Determine bottom nav bar visibility
    val isBottomNavVisible = currentScreen == AppScreen.HOME ||
            currentScreen == AppScreen.SHOP ||
            currentScreen == AppScreen.WISHLIST ||
            currentScreen == AppScreen.CART ||
            currentScreen == AppScreen.PROFILE

    Scaffold(
        modifier = Modifier.fillMaxSize(),
        bottomBar = {
            if (isBottomNavVisible) {
                NavigationBar(
                    modifier = Modifier
                        .height(80.dp)
                        .navigationBarsPadding(),
                    containerColor = MaterialTheme.colorScheme.surface,
                    tonalElevation = 8.dp
                ) {
                    // TAB 1: HOME
                    NavigationBarItem(
                        selected = currentScreen == AppScreen.HOME,
                        onClick = { viewModel.navigateTo(AppScreen.HOME, clearStack = true) },
                        colors = NavigationBarItemDefaults.colors(
                            selectedIconColor = MaterialTheme.colorScheme.primary,
                            selectedTextColor = MaterialTheme.colorScheme.primary,
                            indicatorColor = MaterialTheme.colorScheme.surfaceVariant
                        ),
                        icon = {
                            Icon(
                                imageVector = if (currentScreen == AppScreen.HOME) Icons.Default.Home else Icons.Outlined.Home,
                                contentDescription = "Home index icon"
                            )
                        },
                        label = { Text("Home", fontSize = 11.sp, fontWeight = FontWeight.SemiBold) },
                        modifier = Modifier.testTag("nav_tab_home")
                    )

                    // TAB 2: EXPLORE (SHOP)
                    NavigationBarItem(
                        selected = currentScreen == AppScreen.SHOP,
                        onClick = { viewModel.navigateTo(AppScreen.SHOP) },
                        colors = NavigationBarItemDefaults.colors(
                            selectedIconColor = MaterialTheme.colorScheme.primary,
                            selectedTextColor = MaterialTheme.colorScheme.primary,
                            indicatorColor = MaterialTheme.colorScheme.surfaceVariant
                        ),
                        icon = {
                            Icon(
                                imageVector = if (currentScreen == AppScreen.SHOP) Icons.Default.Search else Icons.Outlined.Search,
                                contentDescription = "Shop exploration icon"
                            )
                        },
                        label = { Text("Shop", fontSize = 11.sp, fontWeight = FontWeight.SemiBold) },
                        modifier = Modifier.testTag("nav_tab_shop")
                    )

                    // TAB 3: Curated (WISHLIST)
                    NavigationBarItem(
                        selected = currentScreen == AppScreen.WISHLIST,
                        onClick = { viewModel.navigateTo(AppScreen.WISHLIST) },
                        colors = NavigationBarItemDefaults.colors(
                            selectedIconColor = MaterialTheme.colorScheme.primary,
                            selectedTextColor = MaterialTheme.colorScheme.primary,
                            indicatorColor = MaterialTheme.colorScheme.surfaceVariant
                        ),
                        icon = {
                            Icon(
                                imageVector = if (currentScreen == AppScreen.WISHLIST) Icons.Default.Favorite else Icons.Outlined.FavoriteBorder,
                                contentDescription = "Wishlist saved items icon"
                            )
                        },
                        label = { Text("Wishlist", fontSize = 11.sp, fontWeight = FontWeight.SemiBold) },
                        modifier = Modifier.testTag("nav_tab_wishlist")
                    )

                    // TAB 4: BAG (CART) (With dynamic total items badge!)
                    NavigationBarItem(
                        selected = currentScreen == AppScreen.CART,
                        onClick = { viewModel.navigateTo(AppScreen.CART) },
                        colors = NavigationBarItemDefaults.colors(
                            selectedIconColor = MaterialTheme.colorScheme.primary,
                            selectedTextColor = MaterialTheme.colorScheme.primary,
                            indicatorColor = MaterialTheme.colorScheme.surfaceVariant
                        ),
                        icon = {
                            BadgedBox(
                                badge = {
                                    if (totalItemsInCart > 0) {
                                        Badge(
                                            containerColor = MaterialTheme.colorScheme.tertiary,
                                            contentColor = MaterialTheme.colorScheme.onTertiary,
                                            modifier = Modifier.testTag("cart_badge_label")
                                        ) {
                                            Text(text = totalItemsInCart.toString())
                                        }
                                    }
                                }
                            ) {
                                Icon(
                                    imageVector = if (currentScreen == AppScreen.CART) Icons.Default.ShoppingCart else Icons.Outlined.ShoppingCart,
                                    contentDescription = "Shopping cart bag icon"
                                )
                            }
                        },
                        label = { Text("Cart", fontSize = 11.sp, fontWeight = FontWeight.SemiBold) },
                        modifier = Modifier.testTag("nav_tab_cart")
                    )

                    // TAB 5: PROFILE
                    NavigationBarItem(
                        selected = currentScreen == AppScreen.PROFILE,
                        onClick = { viewModel.navigateTo(AppScreen.PROFILE) },
                        colors = NavigationBarItemDefaults.colors(
                            selectedIconColor = MaterialTheme.colorScheme.primary,
                            selectedTextColor = MaterialTheme.colorScheme.primary,
                            indicatorColor = MaterialTheme.colorScheme.surfaceVariant
                        ),
                        icon = {
                            Icon(
                                imageVector = if (currentScreen == AppScreen.PROFILE) Icons.Default.Person else Icons.Outlined.Person,
                                contentDescription = "Profile information icon"
                            )
                        },
                        label = { Text("Profile", fontSize = 11.sp, fontWeight = FontWeight.SemiBold) },
                        modifier = Modifier.testTag("nav_tab_profile")
                    )
                }
            }
        }
    ) { paddingValues ->
        // Premium Animated Transition screen switcher
        Box(
            modifier = Modifier
                .fillMaxSize()
                .background(MaterialTheme.colorScheme.background)
                .padding(bottom = if (isBottomNavVisible) paddingValues.calculateBottomPadding() else 0.dp)
        ) {
            AnimatedContent(
                targetState = currentScreen,
                transitionSpec = {
                    (fadeIn(animationSpec = tween(220)) + scaleIn(
                        initialScale = 0.98f,
                        animationSpec = tween(220)
                    )).togetherWith(fadeOut(animationSpec = tween(150)))
                },
                label = "ScreenCrossfade"
            ) { targetScreen ->
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .then(
                            // Splash, Login, Register are full bleed
                            if (targetScreen == AppScreen.SPLASH) Modifier
                            else if (targetScreen == AppScreen.LOGIN || targetScreen == AppScreen.REGISTER) Modifier
                            // Standard screens apply top statusBarsPadding
                            else Modifier.statusBarsPadding()
                        )
                ) {
                    when (targetScreen) {
                        AppScreen.SPLASH -> SplashScreen(viewModel)
                        AppScreen.LOGIN -> LoginScreen(viewModel)
                        AppScreen.REGISTER -> RegisterScreen(viewModel)
                        AppScreen.HOME -> HomeScreen(viewModel)
                        AppScreen.SHOP -> ShopScreen(viewModel)
                        AppScreen.DETAILS -> DetailsScreen(viewModel)
                        AppScreen.WISHLIST -> WishlistScreen(viewModel)
                        AppScreen.CART -> CartScreen(viewModel)
                        AppScreen.CHECKOUT -> CheckoutScreen(viewModel)
                        AppScreen.PROFILE -> ProfileScreen(viewModel)
                    }
                }
            }
        }
    }
}
