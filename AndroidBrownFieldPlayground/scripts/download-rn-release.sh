#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-v0.1.0}"
SDK_VERSION="${VERSION#v}"

REPO="team-PopPang/PopPang-RN"

MAVEN_ASSET_NAME="poppang-rn-android-maven-$VERSION.zip"
BUNDLE_ASSET_NAME="poppang-rn-android-bundle-$VERSION.zip"

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

MAVEN_OUTPUT_DIR="$ROOT_DIR/Vendor/PopPangRN"
BUNDLE_OUTPUT_DIR="$ROOT_DIR/app/src/main/assets"
TMP_DIR="$ROOT_DIR/.rn-release-temp"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

echo "RN Android 릴리즈 다운로드 시작: $VERSION"

rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR"

echo "Android Maven 저장소 다운로드"
gh release download "$VERSION" \
  --repo "$REPO" \
  --pattern "$MAVEN_ASSET_NAME" \
  --dir "$TMP_DIR" \
  --clobber

echo "Android bundle 다운로드"
gh release download "$VERSION" \
  --repo "$REPO" \
  --pattern "$BUNDLE_ASSET_NAME" \
  --dir "$TMP_DIR" \
  --clobber

echo "압축 해제"
mkdir -p "$TMP_DIR/maven" "$TMP_DIR/bundle"
unzip -q "$TMP_DIR/$MAVEN_ASSET_NAME" -d "$TMP_DIR/maven"
unzip -q "$TMP_DIR/$BUNDLE_ASSET_NAME" -d "$TMP_DIR/bundle"

if [[ ! -d "$TMP_DIR/maven/repository" ]]; then
  echo "Maven repository를 찾을 수 없습니다." >&2
  exit 1
fi

if [[ ! -f "$TMP_DIR/bundle/android/index.android.bundle" ]]; then
  echo "index.android.bundle을 찾을 수 없습니다." >&2
  exit 1
fi

echo "Maven 저장소 적용"
rm -rf "$MAVEN_OUTPUT_DIR"
mkdir -p "$MAVEN_OUTPUT_DIR"
cp -R "$TMP_DIR/maven/repository" "$MAVEN_OUTPUT_DIR/repository"

echo "Android bundle 적용"
mkdir -p "$BUNDLE_OUTPUT_DIR"
cp \
  "$TMP_DIR/bundle/android/index.android.bundle" \
  "$BUNDLE_OUTPUT_DIR/index.android.bundle"

echo "다운로드 및 적용 완료"
echo "Maven 저장소: $MAVEN_OUTPUT_DIR/repository"
echo "Android bundle: $BUNDLE_OUTPUT_DIR/index.android.bundle"
echo "Gradle SDK 버전: $SDK_VERSION"