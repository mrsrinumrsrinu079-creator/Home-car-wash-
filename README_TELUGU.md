# HOME CAR WASH — Flutter starter

ఈ ZIP ఒక ప్రారంభ Flutter source-code project మాత్రమే. ఇది Play Store / App Store లో publish చేసిన app కాదు.

## ఇందులో ఉన్నవి
- Blue + White customer booking screen
- Car / Bike ఎంపిక
- Exterior, Interior, Full Car, Bike, Foam Wash సేవల ఎంపిక
- Mobile number, address fields
- UPI / Cash preference
- Booking preview dialog

## ఇంకా చేయాల్సినవి (production ముందు తప్పనిసరి)
1. Customer / Provider login & OTP verification
2. Provider registration + Admin approval dashboard
3. Live database + secure backend APIs
4. Booking notifications and provider acceptance
5. Payment gateway merchant onboarding and provider payouts
6. Refunds, cancellations, invoices, taxes and customer support
7. Privacy policy, terms, permissions and security testing
8. Android/iOS testing and store publishing

## Run చేయడం
Flutter SDK ఉన్న కంప్యూటర్‌లో:
```bash
flutter pub get
flutter run
```

Android/iOS build చేయడానికి Flutter SDK, Android Studio / Xcode మరియు developer signing setup అవసరం.

## Payment model
లక్ష్య విధానం: కస్టమర్ యాప్ ద్వారా HOME CAR WASH వ్యాపారానికి చెల్లిస్తాడు; platform commission 10%, provider share 90%.
ఇది live payment flow కాదు. Payment gateway provider marketplace/split settlement లేదా compliant payout setup ను ఆమోదించిన తర్వాత మాత్రమే అమలు చేయాలి. Gateway fees, refunds, taxes, settlement timing వేరుగా ఉండవచ్చు.
