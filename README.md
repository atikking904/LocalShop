# LocalShop Flutter Starter v2

LocalShop-এর প্রাথমিক Flutter Android UI starter project.

## এই ZIP-এ যা আছে
- Flutter source code (`lib/main.dart`)
- Dependency file (`pubspec.yaml`)
- Lint configuration
- Basic widget test
- GitHub Actions workflow দিয়ে Android APK build

## গুরুত্বপূর্ণ
এটি এখনো পূর্ণ marketplace app নয়। Firebase/OTP, shopkeeper registration, live shop/product database, cart/order, subscription/promo code, Data Saver recovery, admin panel এবং delivery management এখনো যুক্ত করা হয়নি। এই starter-এ কোনো বাস্তব দোকান বা গ্রাহকের তথ্য নেই।

## GitHub-এ আপলোড
ZIP extract করে এর ভেতরের সব ফাইল ও ফোল্ডার repository root-এ upload করুন। `.github` একটি hidden folder হতে পারে, upload করার সময় সেটি বাদ দেবেন না। একই নামের ফাইল থাকলে overwrite/replace করুন।

## APK build
Repository-এর Actions tab-এ `Build Android APK` workflow চালান। সফল হলে workflow run-এর Artifacts অংশ থেকে `localshop-release-apk` download করুন।

প্রথম build-এ GitHub Actions permissions বা repository settings-এর কারণে বাধা এলে Actions settings পরীক্ষা করতে হবে।
