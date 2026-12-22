package io.github.djh23.aumeo

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp

private val LIGHT = lightColorScheme(
    primary = Color(0xFF5B3FD6), onPrimary = Color.White,
    secondaryContainer = Color(0xFFE2DAFF), onSecondaryContainer = Color(0xFF24124F),
    background = Color(0xFFFBF9FF), surface = Color(0xFFFBF9FF),
    surfaceContainer = Color(0xFFF1EDFC), surfaceContainerHighest = Color(0xFFECE7FA),
)
private val DARK = darkColorScheme(
    primary = Color(0xFFC7B9FF), onPrimary = Color(0xFF2C1A7A),
    secondaryContainer = Color(0xFF3D3170), onSecondaryContainer = Color(0xFFE6DFFF),
    background = Color(0xFF131020), surface = Color(0xFF131020),
    surfaceContainer = Color(0xFF1E1A30), surfaceContainerHighest = Color(0xFF2A2540),
)

@Composable
fun AumeoTheme(content: @Composable () -> Unit) =
    MaterialTheme(if (isSystemInDarkTheme()) DARK else LIGHT, content = content)

/** The app's icon and name. */
@Composable
fun BrandHeader() {
    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        Box(
            Modifier.size(44.dp).clip(RoundedCornerShape(12.dp))
                .background(Brush.linearGradient(listOf(Color(0xFF6C4DF6), Color(0xFF2A1A6E)))),
        ) {
            // Icons have a wide empty edge.
            Image(painterResource(R.drawable.ic_launcher_foreground), null, Modifier.fillMaxSize().scale(1.5f))
        }
        Text("Aumeo EQ", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
    }
}
