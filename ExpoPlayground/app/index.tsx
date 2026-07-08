// 리스트 UI를 만들기 위한 컴포넌트들
import { FlatList, Pressable, Text, View } from "react-native";

// Expo Router에서 화면 이동을 담당하는 router 객체
import { router } from "expo-router";

// UI 예제 목록 데이터
// SwiftUI List에 넣는 배열 데이터와 비슷하다.
const examples = [
  { id: "card", title: "Card UI", description: "카드 형태 UI 연습", path: "/detail/card" },
  { id: "profile", title: "Profile UI", description: "프로필 화면 UI 연습", path: "/detail/profile" },
  { id: "setting", title: "Setting UI", description: "설정 리스트 UI 연습", path: "/detail/setting" },
  { id: "product", title: "Product UI", description: "상품 상세 UI 연습", path: "/detail/product" },
];

// app/index.tsx는 "/" 경로를 의미한다.
// 앱을 처음 실행했을 때 보여지는 첫 화면이다.
export default function HomeScreen() {
  return (
    // 화면 전체 영역
    // SwiftUI의 List(.insetGrouped)처럼 보이도록 iOS 기본 grouped 배경색을 준다.
    <View style={{ flex: 1, backgroundColor: "#F2F2F7", paddingTop: 24 }}>
      {/* SwiftUI NavigationStack 안의 큰 타이틀 느낌을 직접 만든다. */}
      <Text
        style={{
          fontSize: 34,
          fontWeight: "800",
          paddingHorizontal: 20,
          marginBottom: 16,
        }}
      >
        UI 예제
      </Text>

      {/* SwiftUI List의 Section처럼 보이는 흰색 그룹 영역 */}
      <View
        style={{
          marginHorizontal: 16,
          borderRadius: 14,
          backgroundColor: "white",
          overflow: "hidden",
        }}
      >
        <FlatList
          // 리스트에 표시할 데이터
          data={examples}

          // 지금은 아이템이 적어서 내부 스크롤은 막아둔다.
          // 화면 전체를 스크롤하고 싶으면 ScrollView 구조로 바꿀 수 있다.
          scrollEnabled={false}

          // 각 아이템을 구분하는 고유 값
          keyExtractor={(item) => item.id}

          // 각 리스트 셀을 어떻게 그릴지 정의
          renderItem={({ item, index }) => (
            <Pressable
              // 셀을 누르면 item.path에 해당하는 화면으로 이동한다.
              // 예: "/detail/card" → app/detail/card.tsx
              onPress={() => router.push(item.path)}
              style={{
                paddingVertical: 14,
                paddingHorizontal: 16,

                // 마지막 셀에는 구분선을 넣지 않는다.
                borderBottomWidth: index === examples.length - 1 ? 0 : 0.5,
                borderBottomColor: "#D1D1D6",
              }}
            >
              {/* 한 줄 안에서 왼쪽 텍스트와 오른쪽 화살표를 배치한다. */}
              <View style={{ flexDirection: "row", alignItems: "center" }}>
                {/* flex: 1은 왼쪽 텍스트 영역이 가능한 만큼 넓게 차지하도록 한다. */}
                <View style={{ flex: 1 }}>
                  <Text style={{ fontSize: 17, fontWeight: "500" }}>
                    {item.title}
                  </Text>

                  <Text style={{ marginTop: 4, fontSize: 14, color: "#8E8E93" }}>
                    {item.description}
                  </Text>
                </View>

                {/* SwiftUI NavigationLink 리스트 오른쪽의 chevron 느낌 */}
                <Text style={{ fontSize: 22, color: "#C7C7CC" }}>›</Text>
              </View>
            </Pressable>
          )}
        />
      </View>
    </View>
  );
}




// // 리스트 UI를 만들기 위한 컴포넌트들
// import { FlatList, Pressable, Text, View } from "react-native";

// // Expo Router에서 화면 이동을 담당하는 router 객체
// import { router } from "expo-router";

// // UI 예제 목록 데이터
// // SwiftUI List에 넣는 배열 데이터와 비슷하다.
// const examples = [
//   { id: "card", title: "Card UI", description: "카드 형태 UI 연습", path: "/detail/card" },
//   { id: "profile", title: "Profile UI", description: "프로필 화면 UI 연습", path: "/detail/profile" },
//   { id: "setting", title: "Setting UI", description: "설정 리스트 UI 연습", path: "/detail/setting" },
//   { id: "product", title: "Product UI", description: "상품 상세 UI 연습", path: "/detail/product" },
// ];

// // app/index.tsx는 "/" 경로를 의미한다.
// // 앱을 처음 실행했을 때 보여지는 첫 화면이다.
// export default function HomeScreen() {
//   return (
//     // 화면 전체 영역
//     <View style={{ flex: 1, padding: 20 }}>
//       <FlatList
//         // 리스트에 표시할 데이터
//         data={examples}

//         // 각 아이템을 구분하는 고유 값
//         keyExtractor={(item) => item.id}

//         // 각 리스트 셀을 어떻게 그릴지 정의
//         renderItem={({ item }) => (
//           <Pressable
//             // 셀을 누르면 item.path에 해당하는 화면으로 이동한다.
//             // 예: "/card" → app/card.tsx
//             onPress={() => router.push(item.path)}
//             style={{
//               padding: 18,
//               marginBottom: 12,
//               borderRadius: 16,
//               backgroundColor: "#f2f2f2",
//             }}
//           >
//             <Text style={{ fontSize: 20, fontWeight: "700" }}>
//               {item.title}
//             </Text>

//             <Text style={{ marginTop: 6, color: "#666" }}>
//               {item.description}
//             </Text>
//           </Pressable>
//         )}
//       />
//     </View>
//   );
// }

