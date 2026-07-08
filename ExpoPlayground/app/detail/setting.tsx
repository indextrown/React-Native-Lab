import { Text, View } from "react-native";

// app/setting.tsx는 "/setting" 경로를 의미한다.
export default function SettingScreen() {
  return (
    <View style={{ flex: 1, padding: 24 }}>
      <Text style={{ fontSize: 28, fontWeight: "800" }}>Setting UI</Text>
    </View>
  );
}