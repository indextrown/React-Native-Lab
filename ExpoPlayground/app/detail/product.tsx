import { Text, View } from "react-native";

// app/product.tsx는 "/product" 경로를 의미한다.
export default function ProductScreen() {
  return (
    <View style={{ flex: 1, padding: 24 }}>
      <Text style={{ fontSize: 28, fontWeight: "800" }}>Product UI</Text>
    </View>
  );
}