# ModernWiz 2 for OpenWrt LuCI

[![Build OpenWrt packages](https://github.com/dreamboxone/luci-theme-modern-wiz2/actions/workflows/packages.yml/badge.svg)](https://github.com/dreamboxone/luci-theme-modern-wiz2/actions/workflows/packages.yml)

[فارسی](#فارسی) · [English](#english) · [Releases / بسته‌های نصب](https://github.com/dreamboxone/luci-theme-modern-wiz2/releases)

## فارسی

<div dir="rtl">

**ModernWiz** قالبی برای پنل LuCI در OpenWrt است که بر پایهٔ Bootstrap ساخته شده و داشبورد زندهٔ شبکه، صفحهٔ ورود بازطراحی‌شده، حالت روشن و تیره و منوی مناسب موبایل دارد.

### نصب از بخش انتشار گیت‌هاب

نسخهٔ OpenWrt روتر را در **Status → Overview** ببین و فایل مناسب را از [بخش انتشار](https://github.com/dreamboxone/luci-theme-modern-wiz2/releases/latest) بگیر.

- **OpenWrt 25.12** از بستهٔ APK استفاده می‌کند.
- **OpenWrt 24.10** از بستهٔ IPK استفاده می‌کند.

در نمونه‌های زیر، نشانی روتر `192.168.2.1` است. در خط اول، `DOWNLOADED_FILE` را با نام فایل دانلودشده عوض کن. دستورهای انتقال و اتصال را در ترمینال کامپیوتر و دستور نصب را پس از اتصال SSH، روی روتر اجرا کن.

</div>

**OpenWrt 25.12**

```sh
scp -O ./DOWNLOADED_FILE.apk root@192.168.2.1:/tmp/modernwiz.apk
ssh root@192.168.2.1
```

```sh
apk add --allow-untrusted /tmp/modernwiz.apk
```

**OpenWrt 24.10**

```sh
scp -O ./DOWNLOADED_FILE.ipk root@192.168.2.1:/tmp/modernwiz.ipk
ssh root@192.168.2.1
```

```sh
opkg install /tmp/modernwiz.ipk
```

<div dir="rtl">

بعد از نصب، اگر قالب دیگری فعال بود، در **System → System → Language and Style**، قالب **ModernWiz** را انتخاب کن. صفحه را بازخوانی کن و یک بار از LuCI خارج شو و دوباره وارد شو تا داشبورد بتواند اطلاعات شبکه را بخواند.

### انتخاب زبان و پیش‌نیازها

زبان LuCI را در **Language and Style** روی **فارسی** یا **English** بگذار. داشبورد و صفحهٔ ورود از زبان LuCI پیروی می‌کنند و در حالت فارسی راست‌به‌چپ هستند. برای فارسی شدن منوها و صفحه‌های استاندارد LuCI، بستهٔ `luci-i18n-base-fa` را هم نصب کن.

قالب به `luci-theme-bootstrap` نیاز دارد که مدیر بسته می‌تواند آن را از مخازن OpenWrt نصب کند. بستهٔ `luci-mod-status` برای تاریخچهٔ ترافیک و `luci-app-mwan3` برای نمایش سیاست‌های چندمسیره اختیاری‌اند. فونت انگلیسی Figtree و فونت فارسی استعداد (Estedad Variable) با فرمت WOFF2 در بسته قرار دارند و آفلاین کار می‌کنند. در نصب اولیه، اگر زبان مشخصی انتخاب نشده یا روی خودکار باشد، زبان پیش‌فرض انگلیسی است؛ انتخاب صریح کاربر حفظ می‌شود. در موبایل، اندازهٔ نوشته‌ها، فرم ورود، کارت‌ها و منوی پایین بهینه شده‌اند. فونت استعداد تحت مجوز SIL OFL 1.1 از [مخزن رسمی](https://github.com/aminabedi68/Estedad) استفاده شده است.

### نصب ترجمهٔ استاندارد LuCI (اختیاری)

برای فارسی شدن بخش‌های استاندارد LuCI، دستور مناسب نسخهٔ روتر را روی SSH اجرا کن.

</div>

```sh
# OpenWrt 25.12
apk update && apk add luci-i18n-base-fa

# OpenWrt 24.10
opkg update && opkg install luci-i18n-base-fa
```

<div dir="rtl">

### حذف قالب

قبل از حذف، قالب **Bootstrap** را در **Language and Style** انتخاب کن. اگر LuCI باز نشد، از طریق SSH قالب Bootstrap را برگردان.

</div>

```sh
uci set luci.main.mediaurlbase=/luci-static/bootstrap
uci commit luci
```

<p dir="rtl">سپس دستور مناسب نسخهٔ OpenWrt را روی روتر اجرا کن.</p>

```sh
# OpenWrt 25.12
apk del luci-theme-modern-wiz

# OpenWrt 24.10
opkg remove luci-theme-modern-wiz
```

## English

ModernWiz is a LuCI theme for OpenWrt. It uses the Bootstrap theme as its base and adds a live network dashboard, a redesigned sign-in page, light and dark modes, and mobile navigation.

### Install from GitHub Releases

From [Releases](https://github.com/dreamboxone/luci-theme-modern-wiz2/releases/latest), download the package that matches the OpenWrt version shown in LuCI under **Status → Overview**.

| OpenWrt | Package |
| --- | --- |
| 25.12 | APK |
| 24.10 | IPK |

Upload the downloaded file to the router's **/tmp** directory using SCP. The examples below use **192.168.2.1**. Replace the filename with the asset you downloaded and change the address if your router uses a different one.

**OpenWrt 25.12**

On your computer:

```sh
scp -O ./DOWNLOADED_FILE.apk root@192.168.2.1:/tmp/modernwiz.apk
ssh root@192.168.2.1
```

On the router:

```sh
apk add --allow-untrusted /tmp/modernwiz.apk
```

**OpenWrt 24.10**

On your computer:

```sh
scp -O ./DOWNLOADED_FILE.ipk root@192.168.2.1:/tmp/modernwiz.ipk
ssh root@192.168.2.1
```

On the router:

```sh
opkg install /tmp/modernwiz.ipk
```

After installation, select **ModernWiz** under **System → System → Language and Style** if another theme is active. Reload LuCI, then sign out and back in so the dashboard can read its data.

### Language and requirements

Figtree (Latin) and Estedad (Persian, variable WOFF2) are bundled locally, without a CDN. On first activation, English is selected if LuCI has no explicit language or uses Auto; explicit language preferences are retained. Mobile sign-in, cards, navigation and form typography are responsive. Estedad is distributed under SIL OFL 1.1 from its [official repository](https://github.com/aminabedi68/Estedad).

Select **Persian** or **English** in **Language and Style**. The ModernWiz dashboard and sign-in page follow the LuCI language. Persian uses a right-to-left layout. Install the OpenWrt package `luci-i18n-base-fa` for translations of the standard LuCI menus and pages.

The theme requires `luci-theme-bootstrap`. The package manager can resolve it from the router's OpenWrt repositories. The optional `luci-mod-status` supplies traffic history and `luci-app-mwan3` supplies policy indicators. The dashboard can use interface counters when traffic history is unavailable. Fonts are included and work offline.

### Optional LuCI translation package

For standard LuCI pages, install the Persian translation using the appropriate package manager:

```sh
# OpenWrt 25.12
apk update && apk add luci-i18n-base-fa

# OpenWrt 24.10
opkg update && opkg install luci-i18n-base-fa
```

### Uninstall

Select **Bootstrap** in **Language and Style** before removing ModernWiz. If LuCI is unavailable, connect over SSH and restore Bootstrap:

```sh
uci set luci.main.mediaurlbase=/luci-static/bootstrap
uci commit luci
```

Then run the appropriate command on the router:

```sh
# OpenWrt 25.12
apk del luci-theme-modern-wiz

# OpenWrt 24.10
opkg remove luci-theme-modern-wiz
```

## Screenshots · تصاویر

| Multi-WAN router, dark mode | Wi-Fi access point |
| :---: | :---: |
| <img src="docs/screenshots/overview-multiwan-dark.png" alt="Overview dashboard on a multi-WAN router, dark mode"> | <img src="docs/screenshots/overview-ap-light.png" alt="Overview dashboard on an access point"> |

| Login page | Phone |
| :---: | :---: |
| <img src="docs/screenshots/login.png" width="600" alt="Login page"> | <img src="docs/screenshots/mobile.png" width="220" alt="Overview dashboard at phone width with the bottom tab bar"> |

<sub>Host names, addresses and policy names are replaced with placeholders.</sub>


## Build from source · ساخت از سورس

The GitHub Actions workflow builds the release packages with the OpenWrt SDK. To build it in a LuCI feed, copy this directory to `feeds/luci/themes/luci-theme-modern-wiz` and select **LuCI → Themes** in `make menuconfig`.

<p dir="rtl">بسته‌های انتشار با SDK رسمی OpenWrt در GitHub Actions ساخته می‌شوند. برای ساخت در محیط توسعهٔ OpenWrt، سورس قالب را در مسیر <code>feeds/luci/themes/luci-theme-modern-wiz</code> قرار بده و آن را از بخش <b>LuCI → Themes</b> در <code>make menuconfig</code> انتخاب کن.</p>

## Credits · پدیدآورندگان

- Original ModernWiz theme by [Shubhobrat Aroy](https://github.com/shubhobrataroy).

- Templates and menu script are derived from
  [luci-theme-bootstrap](https://github.com/openwrt/luci), Apache-2.0.
- The bundled font is [Figtree](https://github.com/erikdkennedy/figtree), under
  the SIL Open Font License 1.1
  ([OFL.txt](root/www/luci-static/modern-wiz/fonts/OFL.txt)).

- [Estedad](https://github.com/aminabedi68/Estedad) by the Estedad Project Authors, under SIL OFL 1.1 ([font license](root/www/luci-static/modern-wiz/fonts/OFL-Estedad.txt)).

## License · مجوز

Theme: Apache License 2.0 ([LICENSE](LICENSE)). Bundled fonts: SIL OFL 1.1, with separate license files.

<p dir="rtl">کد قالب تحت مجوز Apache 2.0 و فونت‌های همراه آن تحت مجوز SIL OFL 1.1 منتشر می‌شوند. مجوز هر فونت در پوشهٔ fonts قرار دارد.</p>
