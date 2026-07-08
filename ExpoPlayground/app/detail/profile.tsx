import { Text, View } from "react-native";

// app/profile.tsx는 "/profile" 경로를 의미한다.
export default function ProfileScreen() {
  return (
    <View style={{ flex: 1, padding: 24 }}>
      <Text style={{ fontSize: 28, fontWeight: "800" }}>Profile UI</Text>
    </View>
  );
}