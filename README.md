# EaseApp releases

Public signed APKs for: `universal`, `amit`, `admin`, `lollipop`, `easepay`.

Repo: https://github.com/EaseSlot-apk/EaseApp

## Stable download URLs

- https://github.com/EaseSlot-apk/EaseApp/releases/latest/download/universal.apk
- https://github.com/EaseSlot-apk/EaseApp/releases/latest/download/amit.apk
- https://github.com/EaseSlot-apk/EaseApp/releases/latest/download/admin.apk
- https://github.com/EaseSlot-apk/EaseApp/releases/latest/download/lollipop.apk
- https://github.com/EaseSlot-apk/EaseApp/releases/latest/download/easepay.apk

Manifest: https://raw.githubusercontent.com/EaseSlot-apk/EaseApp/main/version.json

`admin` and `lollipop` share package `sms.mailbady.com` but use different asset names.

## Publish a new build

```powershell
cd "E:\MT V2V SMS\_app_releases"
.\publish-release.ps1 -Tag v0.0.7 -VersionCode 7 -VersionName '0.0.7' -Apks @{
  universal = 'E:\MT V2V SMS\Universal DIST\Orbit-OTP-v0.0.7 Signed Release.apk'
  amit      = 'E:\MT V2V SMS\AMIT DIST\MT-SMS-v0.0.7 Signed Release.apk'
  admin     = 'E:\MT V2V SMS\ADMIN DIST\Ease-SMS-v0.0.7 Signed Release.apk'
  lollipop  = 'E:\MT V2V SMS\LOLIPOP DIST\Ease-SMS-lollipop-v0.0.7 Signed Release.apk'
  easepay   = 'E:\MT V2V SMS\EasePay\EasePay-v0.0.7 Signed Release.apk'
}
```
