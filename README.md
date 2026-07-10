# React-Native-Lab

## Expo-Project
```bash
# 기본 생성 (CLI에서 옵션 선택)
npx create-expo-app@latest

# TypeScript 템플릿으로 바로 생성
npx create-expo-app@latest ExpoPlayground --template blank-typescript

# 프로젝트 실행 (iOS)
cd ExpoPlayground
npm run ios
```

## Check
```bash
# Expo SDK 버전 확인
npx expo --version

# Node 버전 확인
node -v

# Expo 프로젝트 검사
# 현재 Expo SDK와 설치된 패키지 버전이 맞는지 확인
npx expo-doctor

# Expo SDK 기준으로 맞지 않는 패키지 버전을 자동 수정
npx expo install --fix

# Metro 캐시를 삭제하고 Expo 개발 서버 재시작
npx expo start -c
```

## Android
```bash
# Android 에뮬레이터 연결 보정(선택)
adb reverse tcp:8082 tcp:8082

# Android 에뮬레이터에서 Tunnel 주소(exp.direct)를 Expo Go로 열기
# (외부 네트워크를 통해 Metro 서버에 연결)
adb shell am start -a android.intent.action.VIEW -d "exp://xnnmday-anonymous-8081.exp.direct"

# Android 에뮬레이터에서 로컬 IP 주소의 Expo 서버를 Expo Go로 열기
# (같은 네트워크에 있을 때 사용하는 LAN 연결)
adb shell am start -a android.intent.action.VIEW -d "exp://192.168.0.16:8082"
```

## Trouble Shooting
```bash
# [!] Invalid `Podfile` file: incompatible character encodings: UTF-8 and ASCII-8BIT.

# 심볼릭 링크 추가
mkdir -p ~/dev-rn
ln -s "/Users/kimdonghyeon/2025/개발/React-Native-Lab/BrownfieldPlayground" \
~/dev-rn/BrownfieldPlayground
cd ~/dev-rn/BrownfieldPlayground

# 심볼릭 링크 삭제
rm ~/dev-rn/BrownfieldPlayground
```

## Brownfield
```bash
# Gemfile을 보고 CocoaPods 실행에 필요한 Ruby 도구 설치.
cd BrownfieldPlayground
bundle install

# Podfile을 보고 iOS 프로젝트에 React Native 라이브러리 연결
cd ios/BrownField
bundle exec pod install
```

## Android Brownfield
```bash
cd AndroidBrownFieldPlayground

# Android 앱 빌드
./gradlew :app:assembleDebug

# PopPang RN Android 릴리즈 다운로드 및 적용
./scripts/download-rn-release.sh v0.1.0
```

## Reference
- [typescript doc](https://typescript-kr.github.io)
- [개발 환경 설정](https://reactnative.dev/docs/set-up-your-environment)
- [기존 앱에 통합](https://reactnative.dev/docs/integration-with-existing-apps?language=apple)
- [프레임워크 없이 시작](https://reactnative.dev/docs/getting-started-without-a-framework)
- https://reactnative.dev
- https://docs.expo.dev/
- [Blog](https://velog.io/@nudge411/Claude-AI-React-Native-CLI%EC%97%90%EC%84%9C-Expo%EB%A1%9C-%EB%84%98%EC%96%B4%EA%B0%80%EC%95%BC-%ED%95%98%EB%8A%94-%EC%9D%B4%EC%9C%A0-5%EB%85%84%EC%B0%A8-%EA%B0%9C%EB%B0%9C%EC%9E%90%EC%9D%98-%EC%99%84%EC%A0%84-%EB%A7%88%EC%9D%B4%EA%B7%B8%EB%A0%88%EC%9D%B4%EC%85%98-%EA%B0%80%EC%9D%B4%EB%93%9C)
- [Blog](https://velog.io/@hongduhyeon/React-Native-FlatList)
- [Blog](https://velog.io/@jonghokim27/%EA%B8%B0%EC%A1%B4-%EC%95%B1%EA%B3%BC-React-Native-%EC%97%B0%EB%8F%99%ED%95%98%EA%B8%B0-Android-Integrating-React-Native-with-Existing-Apps)
- [Karrot](https://debugmarketing.tistory.com/7)
