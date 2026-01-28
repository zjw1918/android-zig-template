package com.coolfn.zessage

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.coolfn.zessage.ui.theme.ZessageTheme
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            ZessageTheme {
                Scaffold(modifier = Modifier.fillMaxSize()) { innerPadding ->
                    MainScreen(
                        modifier = Modifier.padding(innerPadding)
                    )
                }
            }
        }
    }

    external fun stringFromZig(): String
    external fun calculateFibonacci(n: Int): Long
    external fun countPrimes(n: Int): Int

    companion object {
        init {
            System.loadLibrary("zessage_zig")
        }
    }
}

@Composable
fun MainScreen(modifier: Modifier = Modifier) {
    var fibonacciResult by remember { mutableStateOf("") }
    var primesResult by remember { mutableStateOf("") }
    var isCalculating by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    val context = androidx.compose.ui.platform.LocalContext.current
    val mainActivity = context as MainActivity
    
    // Call stringFromZig only once when the composable is first created
    val zigGreeting = remember { mainActivity.stringFromZig() }

    Column(
        modifier = modifier
            .fillMaxSize()
            .padding(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(16.dp, Alignment.CenterVertically)
    ) {
        Text(
            text = "Zig Computing Demo",
            style = MaterialTheme.typography.headlineMedium
        )

        // Display the greeting from Zig
        Text(
            text = zigGreeting,
            style = MaterialTheme.typography.bodyLarge,
            color = MaterialTheme.colorScheme.primary
        )

        Spacer(modifier = Modifier.height(16.dp))

        // Fibonacci Button
        Button(
            onClick = {
                scope.launch {
                    isCalculating = true
                    fibonacciResult = "Calculating..."
                    try {
                        val result = withContext(Dispatchers.Default) {
                            mainActivity.calculateFibonacci(35)
                        }
                        fibonacciResult = "Fibonacci(35) = $result"
                    } catch (e: Exception) {
                        fibonacciResult = "Error: ${e.message}"
                    } finally {
                        isCalculating = false
                    }
                }
            },
            enabled = !isCalculating,
            modifier = Modifier.fillMaxWidth()
        ) {
            Text("Calculate Fibonacci(35)")
        }

        if (fibonacciResult.isNotEmpty()) {
            Card(
                modifier = Modifier.fillMaxWidth(),
                colors = CardDefaults.cardColors(
                    containerColor = MaterialTheme.colorScheme.secondaryContainer
                )
            ) {
                Text(
                    text = fibonacciResult,
                    modifier = Modifier.padding(16.dp),
                    style = MaterialTheme.typography.bodyLarge
                )
            }
        }

        Spacer(modifier = Modifier.height(8.dp))

        // Count Primes Button
        Button(
            onClick = {
                scope.launch {
                    isCalculating = true
                    primesResult = "Calculating..."
                    try {
                        val result = withContext(Dispatchers.Default) {
                            mainActivity.countPrimes(1000000)
                        }
                        primesResult = "Primes up to 1,000,000 = $result"
                    } catch (e: Exception) {
                        primesResult = "Error: ${e.message}"
                    } finally {
                        isCalculating = false
                    }
                }
            },
            enabled = !isCalculating,
            modifier = Modifier.fillMaxWidth()
        ) {
            Text("Count Primes up to 1,000,000")
        }

        if (primesResult.isNotEmpty()) {
            Card(
                modifier = Modifier.fillMaxWidth(),
                colors = CardDefaults.cardColors(
                    containerColor = MaterialTheme.colorScheme.secondaryContainer
                )
            ) {
                Text(
                    text = primesResult,
                    modifier = Modifier.padding(16.dp),
                    style = MaterialTheme.typography.bodyLarge
                )
            }
        }

        if (isCalculating) {
            CircularProgressIndicator(
                modifier = Modifier.padding(16.dp)
            )
        }
    }
}

@Preview(showBackground = true)
@Composable
fun MainScreenPreview() {
    ZessageTheme {
        MainScreen()
    }
}
