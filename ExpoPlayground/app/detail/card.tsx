// 화면에 보여줄 기본 UI 컴포넌트
import { Text, View } from "react-native";

// app/card.tsx는 "/card" 경로를 의미한다.
export default function CardScreen() {
  return (
    <View style={{ flex: 1, padding: 24 }}>
      <Text style={{ fontSize: 28, fontWeight: "800" }}>Card UI</Text>
    </View>
  );
}