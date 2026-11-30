Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A41606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 16:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cQ71BU7c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY4gC-0001rj-7Z; Mon, 30 Nov 2026 11:56:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4g8-0001lb-FQ
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:56:37 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4g3-0007jZ-SP
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:56:36 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so100452475e9.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 08:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796057789; x=1796662589; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nqmjnxeXD4/jvXwZ2JO0Blbd5rcd/AOFajk6Y90lOLY=;
 b=cQ71BU7ccM3qvCKCbvHNadfO1dWwtD3S1j7xIfU6f9+6D67AY7IBHOWT2bsEfdUtAx
 8lZ+BWckPY2o2pel/aVY6MRWi8T6y7LNC22I/p1zyZifhMbrVjXuLmtOgEhuwpjVyyfI
 hqcgsIpquShHGBaZi1CPdsHARMhFrv2chAbkQzN2Hba7b2ZaY9vn1b7Yhk3aw5XkJGF8
 TSNk4z4mKhg72rLmHbOtT6EBSFHGi4nTa9IM7PyysrRVZ7AdhusoUNqEF2SR6yh5ENfh
 +U/oZLto67KeIJTTbXx8yLrCTrZFVHF8c8l220J4yFyPIQ0OjYp07n3/tZCCssrRwGEO
 CugQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057789; x=1796662589;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nqmjnxeXD4/jvXwZ2JO0Blbd5rcd/AOFajk6Y90lOLY=;
 b=DX5wjpZR6X5ZuBGrm5Fhe30YUMteb0lOnZQJLq9CxLtRXqvDVcD+PeD+pGnQCmHX2p
 9szmAvs5WRd+misIgA27JREACU+UNdW4Z9nTBchZ83mZg8LKzEQ+VLcDbuIeOHo04clX
 YHZM//+gwUOl/Lx/rdKSVUOWvsV8t5Vwq/kvQcrStJsBxRIGKDL/RR1HysWwV9pv6zOD
 sPv8VeR9SzjKH64chvcmjco5Q/PFoy9XxdKpNQSFO92/XwXXEKkFG0F2ZHdb8eensAYa
 MPyu7/JLtWjmFHMlXwJ0GUKM7BYeuxG21qR06Pvy7bORPYIEyIJ5uE/7bGZVlLm6xP3K
 sULQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFx+z0DyzgpCaIqk6drSeI0n/wKL4vhl8RX7DxG24wleuS6jPjx5jRseXnHYwhPfEuBC7Gj3WGJ/A==@nongnu.org
X-Gm-Message-State: APuU4Z+stHpFLH54PRavK/NdougXBbY75uyYH6nFlY0F+usHuGq4WVtB
 R4ckrdhpN5VKHWr69HrG1LZxbTGtXC19M49z5l2cu/7tCtBe6GOsOTH163KeyjwOn6I=
X-Gm-Gg: AZFdTZdaW06Oc9U+GF0c0f2Jk8ORPIA8KYa3wTBKNEOf3DhMCUc5Nl9VpWjg92tiGE8
 4/ZtMkKZhvtLGiUTXCwQ0wd88XLfLu7LnbRh5MZy/C2i4WrUeBi87kghvTAm0bL1Y73AEnIWGiX
 f86ZOtyp7HA9Q0/pyOJWpLY27dHc7EkMpzQpd+TAPLT4t5qT+PManBFilmMgwO0J8w9eC/7yf6b
 PD+uNE4Q64J5tt/VadjxCS5vM6OuP1n8pCRHSU7TiWEyauDp+v3lTYohlD02XHMF3k6hDn9xOOI
 O+yado4BI7dTev7q4JwlVLXk2FUfsSjlqMGdokYtZrvbyZM8t1aoebpf/7fNL5Slfl1JJ0/Kht/
 oIqk4aQX+G053OGu4lrS83yN+NGZOL29q65H+itEBODpks035UvWlBeCIxOrXn1mf19/6VRUTk4
 Zhn7DCyDGIlWBf0x9VT+VmAm+R8gqv2hSjlONkh95cPm9VK8I/XD81D+7E1Y1Zs94Jxrluc9C9l
 byN2bi4UZYWtjK7mXIlHV+mQhMqHWE4WlI0qDIiskrgTD0A2Bfho+xwAm6NcO4ABk6iGU2NDckP
 jrr7mHfAKHrsxGlayDkG/3YyNE+y
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id
 5b1f17b1804b1-4bb88929c63mr617690165e9.18.1796057789404; 
 Mon, 30 Nov 2026 08:56:29 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a12acsm964132035e9.8.2026.11.30.08.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:56:28 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 888C95F819;
 Mon, 30 Nov 2026 16:56:27 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,  qemu-devel@nongnu.org,
 qemu-arm@nongnu.org,  Daniel P . =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>,  Peter
 Maydell <peter.maydell@linaro.org>,  Strahinja Jankovic
 <strahinja.p.jankovic@gmail.com>,  Niek Linnenbank
 <nieklinnenbank@gmail.com>,  Paolo Bonzini <pbonzini@redhat.com>,  Thomas
 Huth <thuth@redhat.com>
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
In-Reply-To: <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com> (Pierrick
 Bouvier's message of "Mon, 30 Nov 2026 08:46:46 -0800")
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 16:56:27 +0000
Message-ID: <87tsky45s4.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-arm@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-arm.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-arm>
List-Post: <mailto:qemu-arm@nongnu.org>
List-Help: <mailto:qemu-arm-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-arm>,
 <mailto:qemu-arm-request@nongnu.org?subject=subscribe>
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:

> On 11/30/2026 8:27 AM, Brian Cain wrote:
>> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-berran=
ge@redhat.com/
>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>> ---
>>  tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>>  tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>>  tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>>  tests/functional/arm/test_replay.py     | 10 +++++++---
>>  4 files changed, 43 insertions(+), 23 deletions(-)
>>=20
>> diff --git a/tests/functional/arm/test_bpim2u.py b/tests/functional/arm/=
test_bpim2u.py
>> index e6fd80ae9d0..81591346bb0 100755
>> --- a/tests/functional/arm/test_bpim2u.py
>> +++ b/tests/functional/arm/test_bpim2u.py
>> @@ -5,6 +5,8 @@
>>  #
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>> +from unittest import skip
>> +
>>  from qemu_test import LinuxKernelTest, exec_command_and_wait_for_pattern
>>  from qemu_test import Asset, interrupt_interactive_console_until_pattern
>>  from qemu_test import skipBigDataTest
>> @@ -13,7 +15,8 @@
>>=20=20
>>  class BananaPiMachine(LinuxKernelTest):
>>=20=20
>> -    ASSET_DEB =3D Asset(
>> +    # Keep this out of asset precaching while the dependent tests are s=
kipped.
>> +    ARMBIAN_DEB =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -35,13 +38,14 @@ class BananaPiMachine(LinuxKernelTest):
>>           'openwrt-22.03.3-sunxi-cortexa7-sinovoip_bananapi-m2-ultra-ext=
4-sdcard.img.gz'),
>>          '5b41b4e11423e562c6011640f9a7cd3bdd0a3d42b83430f7caa70a432e6cd8=
2c')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_bpim2u(self):
>>          self.set_machine('bpim2u')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>=20=20
>>          self.vm.set_console()
>>          kernel_command_line =3D (self.KERNEL_COMMON_COMMAND_LINE +
>> @@ -54,13 +58,14 @@ def test_arm_bpim2u(self):
>>          console_pattern =3D 'Kernel command line: %s' % kernel_command_=
line
>>          self.wait_for_console_pattern(console_pattern)
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_bpim2u_initrd(self):
>>          self.set_machine('bpim2u')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
>>=20=20
>>          self.vm.set_console()
>> @@ -84,16 +89,17 @@ def test_arm_bpim2u_initrd(self):
>>          # Wait for VM to shut down gracefully
>>          self.vm.wait()
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_bpim2u_gmac(self):
>>          self.set_machine('bpim2u')
>>          self.require_netdev('user')
>>=20=20
>> -        deb_path =3D self.ASSET_DEB.fetch()
>> +        deb_path =3D self.ARMBIAN_DEB.fetch()
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          rootfs_path =3D self.uncompress(self.ASSET_ROOTFS)
>>          image_pow2ceil_expand(rootfs_path)
>>=20=20
>> diff --git a/tests/functional/arm/test_cubieboard.py b/tests/functional/=
arm/test_cubieboard.py
>> index eeafc26f90d..de0e5dbd0d3 100755
>> --- a/tests/functional/arm/test_cubieboard.py
>> +++ b/tests/functional/arm/test_cubieboard.py
>> @@ -4,6 +4,8 @@
>>  #
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>> +from unittest import skip
>> +
>>  from qemu_test import LinuxKernelTest, Asset, exec_command_and_wait_for=
_pattern
>>  from qemu_test import interrupt_interactive_console_until_pattern
>>  from qemu_test import skipBigDataTest
>> @@ -12,7 +14,8 @@
>>=20=20
>>  class CubieboardMachine(LinuxKernelTest):
>>=20=20
>> -    ASSET_DEB =3D Asset(
>> +    # Keep this out of asset precaching while the dependent tests are s=
kipped.
>> +    ARMBIAN_DEB =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -35,13 +38,14 @@ class CubieboardMachine(LinuxKernelTest):
>>           'openwrt-22.03.2-sunxi-cortexa8-cubietech_a10-cubieboard-ext4-=
sdcard.img.gz'),
>>          '94b5ecbfbc0b3b56276e5146b899eafa2ac5dc2d08733d6705af9f144f39f5=
54')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_cubieboard_initrd(self):
>>          self.set_machine('cubieboard')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun4i-a10-cubieboard.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
>>=20=20
>>          self.vm.set_console()
>> @@ -66,13 +70,14 @@ def test_arm_cubieboard_initrd(self):
>>          # Wait for VM to shut down gracefully
>>          self.vm.wait()
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_cubieboard_sata(self):
>>          self.set_machine('cubieboard')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun4i-a10-cubieboard.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>=20=20
>>          rootfs_path =3D self.uncompress(self.ASSET_SATA_ROOTFS)
>>=20=20
>> diff --git a/tests/functional/arm/test_orangepi.py b/tests/functional/ar=
m/test_orangepi.py
>> index c9cfdbd67aa..b3926bd072c 100755
>> --- a/tests/functional/arm/test_orangepi.py
>> +++ b/tests/functional/arm/test_orangepi.py
>> @@ -6,6 +6,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>>  import shutil
>> +from unittest import skip
>>=20=20
>>  from qemu_test import LinuxKernelTest, exec_command_and_wait_for_pattern
>>  from qemu_test import Asset, interrupt_interactive_console_until_pattern
>> @@ -15,7 +16,8 @@
>>=20=20
>>  class OrangePiMachine(LinuxKernelTest):
>>=20=20
>> -    ASSET_DEB =3D Asset(
>> +    # Keep this out of asset precaching while the dependent tests are s=
kipped.
>> +    ARMBIAN_DEB =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -47,13 +49,14 @@ class OrangePiMachine(LinuxKernelTest):
>>           'evbarm-earmv7hf/binary/gzimg/armv7.img.gz'),
>>          '20d3e07dc057e15c12452620e90ecab2047f0f7940d9cba8182ebc79592717=
7f')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_orangepi(self):
>>          self.set_machine('orangepi-pc')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun8i-h3-orangepi-pc.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>=20=20
>>          self.vm.set_console()
>>          kernel_command_line =3D (self.KERNEL_COMMON_COMMAND_LINE +
>> @@ -66,13 +69,14 @@ def test_arm_orangepi(self):
>>          console_pattern =3D 'Kernel command line: %s' % kernel_command_=
line
>>          self.wait_for_console_pattern(console_pattern)
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_orangepi_initrd(self):
>>          self.set_machine('orangepi-pc')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun8i-h3-orangepi-pc.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
>>=20=20
>>          self.vm.set_console()
>> @@ -96,14 +100,15 @@ def test_arm_orangepi_initrd(self):
>>          # Wait for VM to shut down gracefully
>>          self.vm.wait()
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_orangepi_sd(self):
>>          self.set_machine('orangepi-pc')
>>          self.require_netdev('user')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun8i-h3-orangepi-pc.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          rootfs_path =3D self.uncompress(self.ASSET_ROOTFS)
>>          image_pow2ceil_expand(rootfs_path)
>>=20=20
>> diff --git a/tests/functional/arm/test_replay.py b/tests/functional/arm/=
test_replay.py
>> index ee61f475930..9de6750be3c 100755
>> --- a/tests/functional/arm/test_replay.py
>> +++ b/tests/functional/arm/test_replay.py
>> @@ -4,6 +4,8 @@
>>  #
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>> +from unittest import skip
>> +
>>  from qemu_test import Asset
>>  from replay_kernel import ReplayKernelBase
>>=20=20
>> @@ -23,7 +25,8 @@ def test_virt(self):
>>          console_pattern =3D 'VFS: Cannot open root device'
>>          self.run_rr(kernel_path, kernel_command_line, console_pattern, =
shift=3D1)
>>=20=20
>> -    ASSET_CUBIE_KERNEL =3D Asset(
>> +    # Keep this out of asset precaching while the dependent test is ski=
pped.
>> +    ARMBIAN_CUBIE_KERNEL =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -34,11 +37,12 @@ def test_virt(self):
>>           '2eb0a73b5d5a28df3170c546ddaaa9757e1e0848/rootfs/arm/rootfs-ar=
mv5.cpio.gz'),
>>          '334b8d256db67a3f2b3ad070aa08b5ade39624e0e7e35b02f4359a577bc8f3=
9b')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_cubieboard(self):
>>          self.set_machine('cubieboard')
>> -        kernel_path =3D self.archive_extract(self.ASSET_CUBIE_KERNEL,
>> +        kernel_path =3D self.archive_extract(self.ARMBIAN_CUBIE_KERNEL,
>>              member=3D'boot/vmlinuz-6.6.44-current-sunxi')
>> -        dtb_path =3D self.archive_extract(self.ASSET_CUBIE_KERNEL,
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_CUBIE_KERNEL,
>>              member=3D'usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a1=
0-cubieboard.dtb')
>>          initrd_path =3D self.uncompress(self.ASSET_CUBIE_INITRD)
>>=20=20
>
> I cached the asset at:
> https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
> d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
>
> I'll let the tests folks see if they want to use it, or update to
> another location.

We should either update the tests to use an available package or drop
the tests completely. It looks like Armbian is still going so it would
at least be worth trying their trixie images.=20

>
> Regards,
> Pierrick

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

