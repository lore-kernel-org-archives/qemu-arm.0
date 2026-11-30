Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C230B606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 16:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IabI50qO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5KEDL/3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY4Wy-0004I6-7D; Mon, 30 Nov 2026 11:47:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY4Wk-0004F2-7l
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:46:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY4Wh-0000at-Cr
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:46:53 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjuO11406636
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 16:46:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sihnBXWvwR2I5tTDCQx2rAKp5uyuLllye2e2kAAPUlM=; b=IabI50qOjTfLdu5z
 A/yP7bwsFuaQzRUyEHJflzBi+x0h6ZVzjLyFTLrMswEmyfBf180TuANlqcQ64ovg
 pCsdGmM2wu2L8vT2KRlBKzDPiIKOHHb2SxmYp2++d+GSE993KLixWy3cwinbDvzc
 2aXbhVG+lb7fVcOK3IOOQxSXcsPXBRJ5HHQPakxhkqPJZ5F6kWvyaRkFp+Hawx3u
 YYBrIMyv02FvPSHm1LeHopeI9AVPdtRd8NnZ26P3g090fbYaQIj3MW/+3x+lt9R1
 gCa1cfcKJggf+sIo0ZM5kh7blefjEP6p1TndvKQ2ObOOC7dzvZNYCRT8ZM9RBpF7
 Hq8DlQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj9nr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 16:46:49 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso10598197eec.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 08:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796057209; x=1796662009; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sihnBXWvwR2I5tTDCQx2rAKp5uyuLllye2e2kAAPUlM=;
 b=a5KEDL/3b/l/xkGl+1bXgV5FdftH+cKw95GHMblxsUNdFZwzpAZXYn92q0zlphqXRl
 B9StF3FRUrKqOgLWYII056qrRHP0Mxh61kqI7JSwYxht32HZZqXrhnVW8kITZVRvJ9jk
 d2/r1QIUl7RGNs07l4QUjdLkAprTbgLeSqksz336MfluYWcoJOaX1ZKEmBRmWpvV2w9q
 1fvSIAHJR0Vtpu6j2lwDkrBceZWPz9OhCejsvuhWilJHEGyO9iB05dCMeA759srva2oz
 400pbvn+3HmcQGfq1pBLTwg4oy0Sl8wtyh1HCW/7DNlW7RxpqIaE9KTK+Dp4ilXIUoSZ
 kMIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057209; x=1796662009;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sihnBXWvwR2I5tTDCQx2rAKp5uyuLllye2e2kAAPUlM=;
 b=XAEITaBQSfkTOuIvyqJ4J1cd5j+alDmp9b9vUTsVJLYBo5EeN3qSnjw7F7CbzzM+1a
 8d5pcAwHfUaOvGJh5vkDgUaJe2fd980fBKAKvAPUdqPaTVFqU5Uk0UfPzW1kf+gV/0yE
 TkZ9HS3IV1bng/EUY/iz6q0SywVweR0dfwwTq9A6dKbeiwhue2pZ5fQjaddPw/oNQZOX
 ZXWFJYxU63yN+w0WIpiCcXWjgYl9UKQkiKmNGpxZ6JK07uKZiqklL+AezrXQsf6ed1B/
 aBPdjSA6cF37ncG+T4bJhUACZogjBaz2Thl59Hp6aeQSSfuI3uAk2BeGmsO4grvYGt0B
 8JYQ==
X-Gm-Message-State: APuU4Z/gNg4rR3JYJtnLUykNLzP9OGIoDMuhHncuRha5ehePJOF6kMPK
 fjBjObbbjFrchRBF3ELIFpAe0IWOrZ0cC02lZvpD8q08t22igXo8GrhjhjkCE/NyjpCdrCV89DV
 KoO5+3TouCjF6hj8eiF18Kud7gFFixVFyklRE1/cKIhJy8cNL9xlHVN4=
X-Gm-Gg: AZFdTZdNapO2J16TSie5QtKT4R8FwzHvdR7YF2uKD7UNRRV9XS653pqV9vPwSXPLtbJ
 X2NtzLmYXNVwKhV9wrMcKXgOFPDuOeDr6zVsSk4qUBS5O0SiofC3jINDQPaDgBN4MmOMkm8/lds
 6SmwKEhHtzQzlnxIsHl6vuKXGXwZUt81qDHpGaymTarRiGvQA7qrT7f7Re9smKLUGDaBjITerun
 v2DI8c4+RYZ35miSmRBeQ++V2+5gm7kqRzCkREIPL+blWXeegW8pO/9x6duCjuYzjwboTEARGSj
 skK6hSjZlfczlg389Qhvck4Tk7hvh3rP6ndM6jkcC2jO06E5G/bQJ2Z1AyxuPeNUzK3ql9wvGWc
 vX+3Me7vMkVV3nOibRvNm/vBWxYobgvLSrf31COF5alm5d896NglrktEVMpxt4taK62Uz5waDh6
 sO2e7UDz4jGWyvUXuJTr1Cvo1O9wwjGqniRYyFRqEj0+4=
X-Received: by 2002:a05:693c:42cb:b0:386:b621:d8ec with SMTP id
 5a478bee46e88-386b621dc16mr23334173eec.19.1796057208370; 
 Mon, 30 Nov 2026 08:46:48 -0800 (PST)
X-Received: by 2002:a05:693c:42cb:b0:386:b621:d8ec with SMTP id
 5a478bee46e88-386b621dc16mr23334154eec.19.1796057207784; 
 Mon, 30 Nov 2026 08:46:47 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386c7c62a91sm61811969eec.17.2026.11.30.08.46.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:46:47 -0800 (PST)
Message-ID: <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 08:46:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, =?UTF-8?Q?Daniel_P_=2E_Berrang=C3=A9?=
 <berrange@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 Niek Linnenbank <nieklinnenbank@gmail.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NiBTYWx0ZWRfX9o5i5nDeDUGi
 OMMd8cR40yGN68hER1OKNwOmPkuEdI0Z1vrcKXoBENmPHdhZsggTgRGAhBKBacSxT5tpueJxogd
 rSWnrJaeymF2u0TZOHfwygelREGll98rGuaMn3uT7iK3APtbZes3bz3gPbdUldvro5qis19MlSO
 RkWIt0ZOj47MX8Q9F8hUL8vcBicroGX+cdNkb5hKOi8n/cwtvvHaQImgUhnbYL7iKXWBS1Jfgvt
 opW03KSIK9sO3/diXgi7Z6YMqdiYStzHxLcuFYBAdtscyqwb0iNxXfw2iGAcPLoctIkjpAlc4Sh
 HuiHm578K4sBoU1LHGyKjCD7yNOQ+FWkSXnxMB7H3dGObkcKpGWN0ZVfu2LVrWJd1Jho1H3N3YX
 vDungNEMSTl0wME4SCAJIcgTRCauFhubC2nTW+YoeUWbLo+khqMOBtpoSvvynalIj3NGc8JGD1I
 wYwYUbxypMqn/l5v8Mw==
X-Proofpoint-ORIG-GUID: xgshhTW5xgDQ3kCWixNRf7afRbO_kGxZ
X-Proofpoint-GUID: xgshhTW5xgDQ3kCWixNRf7afRbO_kGxZ
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da879 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=qsnOFFJyAAAA:8 a=ehYRL7wMAAAA:20
 a=EUspDBNiAAAA:8 a=gRnNEaDYjwtEQPTVNyQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=XyjvrzS8eiKZ9-X2-Dxq:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NiBTYWx0ZWRfX9lPZHsScHsPr
 hf+UY9wDUvWfj5zB/SWBx0ZLx0i3/pqPX1aKtmWPGW6BCDLys4c165FAAjgrWSPftj8ZfEFrV3n
 NEWGBzAto69uvWpE37s1LJFKsjYRXok=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300066
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 8:27 AM, Brian Cain wrote:
> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-berrange@redhat.com/
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>  tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>  tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>  tests/functional/arm/test_replay.py     | 10 +++++++---
>  4 files changed, 43 insertions(+), 23 deletions(-)
> 
> diff --git a/tests/functional/arm/test_bpim2u.py b/tests/functional/arm/test_bpim2u.py
> index e6fd80ae9d0..81591346bb0 100755
> --- a/tests/functional/arm/test_bpim2u.py
> +++ b/tests/functional/arm/test_bpim2u.py
> @@ -5,6 +5,8 @@
>  #
>  # SPDX-License-Identifier: GPL-2.0-or-later
>  
> +from unittest import skip
> +
>  from qemu_test import LinuxKernelTest, exec_command_and_wait_for_pattern
>  from qemu_test import Asset, interrupt_interactive_console_until_pattern
>  from qemu_test import skipBigDataTest
> @@ -13,7 +15,8 @@
>  
>  class BananaPiMachine(LinuxKernelTest):
>  
> -    ASSET_DEB = Asset(
> +    # Keep this out of asset precaching while the dependent tests are skipped.
> +    ARMBIAN_DEB = Asset(
>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> @@ -35,13 +38,14 @@ class BananaPiMachine(LinuxKernelTest):
>           'openwrt-22.03.3-sunxi-cortexa7-sinovoip_bananapi-m2-ultra-ext4-sdcard.img.gz'),
>          '5b41b4e11423e562c6011640f9a7cd3bdd0a3d42b83430f7caa70a432e6cd82c')
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_bpim2u(self):
>          self.set_machine('bpim2u')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>                      'sun8i-r40-bananapi-m2-ultra.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>  
>          self.vm.set_console()
>          kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +
> @@ -54,13 +58,14 @@ def test_arm_bpim2u(self):
>          console_pattern = 'Kernel command line: %s' % kernel_command_line
>          self.wait_for_console_pattern(console_pattern)
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_bpim2u_initrd(self):
>          self.set_machine('bpim2u')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>                      'sun8i-r40-bananapi-m2-ultra.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>          initrd_path = self.uncompress(self.ASSET_INITRD)
>  
>          self.vm.set_console()
> @@ -84,16 +89,17 @@ def test_arm_bpim2u_initrd(self):
>          # Wait for VM to shut down gracefully
>          self.vm.wait()
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_bpim2u_gmac(self):
>          self.set_machine('bpim2u')
>          self.require_netdev('user')
>  
> -        deb_path = self.ASSET_DEB.fetch()
> +        deb_path = self.ARMBIAN_DEB.fetch()
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>                      'sun8i-r40-bananapi-m2-ultra.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>          rootfs_path = self.uncompress(self.ASSET_ROOTFS)
>          image_pow2ceil_expand(rootfs_path)
>  
> diff --git a/tests/functional/arm/test_cubieboard.py b/tests/functional/arm/test_cubieboard.py
> index eeafc26f90d..de0e5dbd0d3 100755
> --- a/tests/functional/arm/test_cubieboard.py
> +++ b/tests/functional/arm/test_cubieboard.py
> @@ -4,6 +4,8 @@
>  #
>  # SPDX-License-Identifier: GPL-2.0-or-later
>  
> +from unittest import skip
> +
>  from qemu_test import LinuxKernelTest, Asset, exec_command_and_wait_for_pattern
>  from qemu_test import interrupt_interactive_console_until_pattern
>  from qemu_test import skipBigDataTest
> @@ -12,7 +14,8 @@
>  
>  class CubieboardMachine(LinuxKernelTest):
>  
> -    ASSET_DEB = Asset(
> +    # Keep this out of asset precaching while the dependent tests are skipped.
> +    ARMBIAN_DEB = Asset(
>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> @@ -35,13 +38,14 @@ class CubieboardMachine(LinuxKernelTest):
>           'openwrt-22.03.2-sunxi-cortexa8-cubietech_a10-cubieboard-ext4-sdcard.img.gz'),
>          '94b5ecbfbc0b3b56276e5146b899eafa2ac5dc2d08733d6705af9f144f39f554')
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_cubieboard_initrd(self):
>          self.set_machine('cubieboard')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                      'sun4i-a10-cubieboard.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>          initrd_path = self.uncompress(self.ASSET_INITRD)
>  
>          self.vm.set_console()
> @@ -66,13 +70,14 @@ def test_arm_cubieboard_initrd(self):
>          # Wait for VM to shut down gracefully
>          self.vm.wait()
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_cubieboard_sata(self):
>          self.set_machine('cubieboard')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                      'sun4i-a10-cubieboard.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>  
>          rootfs_path = self.uncompress(self.ASSET_SATA_ROOTFS)
>  
> diff --git a/tests/functional/arm/test_orangepi.py b/tests/functional/arm/test_orangepi.py
> index c9cfdbd67aa..b3926bd072c 100755
> --- a/tests/functional/arm/test_orangepi.py
> +++ b/tests/functional/arm/test_orangepi.py
> @@ -6,6 +6,7 @@
>  # SPDX-License-Identifier: GPL-2.0-or-later
>  
>  import shutil
> +from unittest import skip
>  
>  from qemu_test import LinuxKernelTest, exec_command_and_wait_for_pattern
>  from qemu_test import Asset, interrupt_interactive_console_until_pattern
> @@ -15,7 +16,8 @@
>  
>  class OrangePiMachine(LinuxKernelTest):
>  
> -    ASSET_DEB = Asset(
> +    # Keep this out of asset precaching while the dependent tests are skipped.
> +    ARMBIAN_DEB = Asset(
>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> @@ -47,13 +49,14 @@ class OrangePiMachine(LinuxKernelTest):
>           'evbarm-earmv7hf/binary/gzimg/armv7.img.gz'),
>          '20d3e07dc057e15c12452620e90ecab2047f0f7940d9cba8182ebc795927177f')
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_orangepi(self):
>          self.set_machine('orangepi-pc')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                      'sun8i-h3-orangepi-pc.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>  
>          self.vm.set_console()
>          kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +
> @@ -66,13 +69,14 @@ def test_arm_orangepi(self):
>          console_pattern = 'Kernel command line: %s' % kernel_command_line
>          self.wait_for_console_pattern(console_pattern)
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_orangepi_initrd(self):
>          self.set_machine('orangepi-pc')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                      'sun8i-h3-orangepi-pc.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>          initrd_path = self.uncompress(self.ASSET_INITRD)
>  
>          self.vm.set_console()
> @@ -96,14 +100,15 @@ def test_arm_orangepi_initrd(self):
>          # Wait for VM to shut down gracefully
>          self.vm.wait()
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_arm_orangepi_sd(self):
>          self.set_machine('orangepi-pc')
>          self.require_netdev('user')
>          kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +            self.ARMBIAN_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>          dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                      'sun8i-h3-orangepi-pc.dtb')
> -        dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
> +        dtb_path = self.archive_extract(self.ARMBIAN_DEB, member=dtb_path)
>          rootfs_path = self.uncompress(self.ASSET_ROOTFS)
>          image_pow2ceil_expand(rootfs_path)
>  
> diff --git a/tests/functional/arm/test_replay.py b/tests/functional/arm/test_replay.py
> index ee61f475930..9de6750be3c 100755
> --- a/tests/functional/arm/test_replay.py
> +++ b/tests/functional/arm/test_replay.py
> @@ -4,6 +4,8 @@
>  #
>  # SPDX-License-Identifier: GPL-2.0-or-later
>  
> +from unittest import skip
> +
>  from qemu_test import Asset
>  from replay_kernel import ReplayKernelBase
>  
> @@ -23,7 +25,8 @@ def test_virt(self):
>          console_pattern = 'VFS: Cannot open root device'
>          self.run_rr(kernel_path, kernel_command_line, console_pattern, shift=1)
>  
> -    ASSET_CUBIE_KERNEL = Asset(
> +    # Keep this out of asset precaching while the dependent test is skipped.
> +    ARMBIAN_CUBIE_KERNEL = Asset(
>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> @@ -34,11 +37,12 @@ def test_virt(self):
>           '2eb0a73b5d5a28df3170c546ddaaa9757e1e0848/rootfs/arm/rootfs-armv5.cpio.gz'),
>          '334b8d256db67a3f2b3ad070aa08b5ade39624e0e7e35b02f4359a577bc8f39b')
>  
> +    @skip("Armbian 6.6.44 package is no longer available")
>      def test_cubieboard(self):
>          self.set_machine('cubieboard')
> -        kernel_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
> +        kernel_path = self.archive_extract(self.ARMBIAN_CUBIE_KERNEL,
>              member='boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
> +        dtb_path = self.archive_extract(self.ARMBIAN_CUBIE_KERNEL,
>              member='usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a10-cubieboard.dtb')
>          initrd_path = self.uncompress(self.ASSET_CUBIE_INITRD)
>  

I cached the asset at:
https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb

I'll let the tests folks see if they want to use it, or update to
another location.

Regards,
Pierrick

