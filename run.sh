#!/bin/bash

# 1. تنظيف كاش فلاتر القديم
echo "🧹 Cleaning Flutter cache..."
   flutter clean

# 2. تحديث واعتماد حزم Pub المتوفرة
echo "📦 Getting pub packages..."
   flutter pub get

# 3. الدخول لمجلد iOS لإعادة بناء الكاكوبودز من الصفر باستخدام بيئة   
echo "🍎 Rebuilding iOS Pods with    environment..."
cd ios
rm -rf Pods Podfile.lock .symlinks

# التعديل هنا: تشغيل pod install من خلال    لتوحيد الـ SDK Paths
pod install

# 4. العودة للمجلد الرئيسي وتشغيل التطبيق
echo "🚀 Running App..."
cd ..
   flutter run