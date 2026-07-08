// Expo Router에서 Stack 네비게이션을 가져온다.
// SwiftUI의 NavigationStack과 비슷한 역할.
import { Stack } from "expo-router";

// app 폴더 전체에 적용되는 루트 레이아웃.
// 앱이 시작되면 Expo Router가 이 파일을 먼저 읽고,
// 이 안에 현재 경로에 맞는 화면(index.tsx, card.tsx, profile.tsx 등)을 넣어준다.
export default function RootLayout() {
  return (
    <Stack>
      {/* app/index.tsx는 "/" 경로를 의미한다. */}
      <Stack.Screen name="index" options={{ title: "UI 예제 목록" }} />

      {/* app/card.tsx는 "/card" 경로를 의미한다. */}
      <Stack.Screen name="detail/card" options={{ title: "Card UI" }} />

      {/* app/profile.tsx는 "/profile" 경로를 의미한다. */}
      <Stack.Screen name="detail/profile" options={{ title: "Profile UI" }} />

      {/* app/setting.tsx는 "/setting" 경로를 의미한다. */}
      <Stack.Screen name="detail/setting" options={{ title: "Setting UI" }} />

      {/* app/product.tsx는 "/product" 경로를 의미한다. */}
      <Stack.Screen name="detail/product" options={{ title: "Product UI" }} />
    </Stack>
  );
}