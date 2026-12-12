Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6489B606A31D
	for <qemu-arm@archiver.kernel.org>; Sat, 12 Dec 2026 17:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CDDn1VtY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQfVn1tQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xcQwV-0000Rq-QQ; Sat, 12 Dec 2026 12:31:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwN-0000PJ-Hj
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:31 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwL-0006ep-NZ
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:23 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58de83806707
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DEbuiEu4JlbYDFROLrQOgjjLQVKQ8LbohfiBGQddZZA=; b=CDDn1VtYORINSqJh
 b4kI5HP34L6715lJHFqOVenHLcYZhJQQKqN5q01+fiDcGfN2m9iZcfynUdvrNPrW
 9Yn9voYRHMpwMS17a+BoZny6e2HocxTTC0FaIEZvrheOfllNo2EcdoWXgA6bA81i
 7kdhNWRWH+LigXPtlDSLonLK71IYjp8ngRXBfInpsiIjHQ16QZwRCE9dUa4zbd1X
 V6HV2dNBbwp14CtR7Rp5L6Z0ZHkKEvuSpqwJNVmd7OyAXNNRwD/dysJzK8Dyn9zD
 aFYqYDEuq+vw1TeTWH5MulWbh2CWApCgtIK1kyo5Q4JeJDlUd5EOjPf+Rw/cBUK+
 W0x7Ag==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk614qh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:20 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f17d4b7486so274627e0c.0
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096680; x=1797701480; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DEbuiEu4JlbYDFROLrQOgjjLQVKQ8LbohfiBGQddZZA=;
 b=gQfVn1tQNqOyRYJEWBjW+E3qFksRIC7xTU0L2MOIFAHPiQD58HRFGmSHglb106nfeD
 N1YC7vM5f5ZaTXw5YuIsW7RHZOWmTELaNvmV5QYmsagnFxZ90PTUWRpyDKhD23DkZcF7
 I+//I0dHIamhWxzuiNLSDB9VbgdWLR2UsaobhWXoH3dEJMDd4LrKi75xreldxj49xLZa
 9ORsfwmcu8a4kStVbky9ReXuVrKHrmMMuaMngZshGwZANvPdOJy5kocpQ1iwxnSNvyxr
 9Q6VD6T770xKkflwrwo6kGiC6o/TUJWH1SIYMPLVFMOF5xrkIJjC9C5C8zH5KCBy7RLg
 pyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096680; x=1797701480;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DEbuiEu4JlbYDFROLrQOgjjLQVKQ8LbohfiBGQddZZA=;
 b=wEgWHQjwyCWnTDq0lSHQMvhLv1xzuq7jYHV3LyFG12S8hnliVpuOAYcc2L8Q9zPkPW
 hO3a9+PGSqaaeaZW93fxnppwUp/DiNt3aAQPDu1dBSZJ8hvGYFfAdJQ8lbyhKqRAN5Fn
 xCTZRRnbMgj3jlDNQDb8xaAnF44u8FrVRtKiZY7fC0th1Ri9rOhmhnBxhFqCkoy+v7QS
 ytQ3+JvoQY1f/OJufnxE5nkLAcPzw8Ru2kx4RtdSnRrdOA93lThW5hnSB0swCcklaC4E
 sTh/oWsuC4PzzQIT2FiW1Ifhy4ijSUMKaG2SaL1u3Msxrn7vzJkAO4r5NlsUyvl64z7t
 wS6A==
X-Forwarded-Encrypted: i=1;
 AL+hErE/K+FE9z7tR20FOzkTonEdwETPndUVmvbHRmUIhgVpV6AJdtDH4APa+K8Gpl/tLQCbcMfcZk5JOw==@nongnu.org
X-Gm-Message-State: AB4q+uFUsSFTu76/qvi1akzpap22E9BTxTMkeSi+R7dBAwxWKYaGWngl
 zoZkwjGxtIG2HtXSHak+Od4sUa+8ViTSNoiY+lPU8GbgzHQT6ug/bDWRb0YEC8pZAkCXOTKk2OU
 vrvvaLj1jBEj7mk4uZtA13p/yCSs+8sw7wBRPz1o6w1QDeub//aKXmE4=
X-Gm-Gg: AZFdTZcTd8G35l0oN34s6uZd7FoHzwVNwCeMZmFO+Ke7Q2V1/YTSNAhSnORmfdDCOD1
 xCDX2wB18WpNsht1V2jDteCN8IN0+DebrltxF5SGaH+n7nts6QX1rGhsM3kUBud/hu34M6ckXc7
 n/UoC0EQj2NyJHGa0vT8r1pMvX8pkQG/GdlKEnzD3wbeRppM1CfpL6ilTwiUiODYG7xE1xW2wQW
 UVXlRPOYYeFEW9fpDMJemZMnj5FXMED9CnAfQXM62YRvOoPCVPKiUx2jPXRN4TdZiGwMXwFzWwt
 T//5E31Sgoc73N0zFmUn37A6xxABsJhOPHJTpQibrdx63l9XqnU4V0a/Afoxr21W5PShDcejK25
 5mbVH5Gl+Nt6fAXKJpVlCAezJorZ0y4pOyspjpDdxD/kcXo1D2sX9ratvWr8/B2J5jJsL1tLV4G
 EPBj4aJK/hnI7NBKtdmuOSYdWn
X-Received: by 2002:a05:6102:4485:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7db8e15a132mr1312194137.25.1797096679599; 
 Sat, 12 Dec 2026 09:31:19 -0800 (PST)
X-Received: by 2002:a05:6102:4485:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7db8e15a132mr1312180137.25.1797096679103; 
 Sat, 12 Dec 2026 09:31:19 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f6ee10csm12792202f8f.3.2026.12.12.09.31.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 09:31:18 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-arm@nongnu.org,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 2/3] hw/arm/msf2: Convert to create_unimplemented_devices()
Date: Sat, 12 Dec 2026 18:30:59 +0100
Message-ID: <20261212173101.92523-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212173101.92523-1-philmd@oss.qualcomm.com>
References: <20261212173101.92523-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfXywd8Gr5E7jcF
 ILgA80e+xNv49pN54BWMuGu7WMPZRoV/tVNVZnDQD6mUVMkNmAgvl+TeUMnG0MrA+xnmA2Lj8hJ
 WlyTSoUgjBttaJDddXVDBUrWDvut/QOVn8qou3s+9j2/iMFgfPGfotlCAVHwDU7MPawFcC3uKYk
 PuZZZWT9BmZcipIkWagjoY2M1aN7c0o5z5O3lLjtr4Mjj/KtOsbOedgAWS4hCqMovsKmebArW6m
 naciDvE/B7M7Ob7Zje5fTVrQmRoxzzv98r741l9P3bCC5G4BHYwvn5S1xevTDS+HKsAz5Ukssvb
 BSJvVebJrgJbjvoReD+TYXR9J50oAP0avxVTj7WKiajIidOrlUrVZmKBy1Xa7ZIoYyKeo6yfeMx
 XWns/qRTfX5+ZRNls1noRSxKTMYpDizQ+PyBI1LobgN6CRD+l+rtrKKDouxTxVDqkZtBJol8HZp
 kBI6t4bfJqMaX/q5c+Q==
X-Proofpoint-GUID: jM8V8eLeXXVjd2-TbAPTNltvEBwPMfc9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX87z3RegRiaVB
 ySd01QicRbUr73bl2vB97lCoC3oxdTnK7fTRxHWTWm+F6oIMItmm8A7bbtXL72SIcp01Gf8/iXx
 34JqXozlWDOHfj5/qsWd2T3yR01Zymc=
X-Proofpoint-ORIG-GUID: jM8V8eLeXXVjd2-TbAPTNltvEBwPMfc9
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d84e8 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=8CCukn7S6I-XgdbLml8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120069
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the various create_unimplemented_device() calls
by a single create_unimplemented_devices() one, also naming
each device as a QOM child of the SoC instead of leaving it
under /machine/unattached.

No functional change, besides the QOM paths.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/msf2-soc.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/hw/arm/msf2-soc.c b/hw/arm/msf2-soc.c
index 27d77af9dcd5..0fac5eb8108d 100644
--- a/hw/arm/msf2-soc.c
+++ b/hw/arm/msf2-soc.c
@@ -58,6 +58,20 @@ static const int spi_irq[MSF2_NUM_SPIS] = { 2, 3 };
 static const int uart_irq[MSF2_NUM_UARTS] = { 10, 11 };
 static const int timer_irq[MSF2_NUM_TIMERS] = { 14, 15 };
 
+static const UnimplementedDeviceConfig msf2_unimp_devs[] = {
+    { "i2c_0", "i2c_0", 0x40002000, 0x1000, -1000 },
+    { "dma", "dma", 0x40003000, 0x1000, -1000 },
+    { "watchdog", "watchdog", 0x40005000, 0x1000, -1000 },
+    { "i2c_1", "i2c_1", 0x40012000, 0x1000, -1000 },
+    { "gpio", "gpio", 0x40013000, 0x1000, -1000 },
+    { "hs-dma", "hs-dma", 0x40014000, 0x1000, -1000 },
+    { "can", "can", 0x40015000, 0x1000, -1000 },
+    { "rtc", "rtc", 0x40017000, 0x1000, -1000 },
+    { "apb_config", "apb_config", 0x40020000, 0x10000, -1000 },
+    { "usb", "usb", 0x40043000, 0x1000, -1000 },
+    { }
+};
+
 static void m2sxxx_soc_initfn(Object *obj)
 {
     MSF2State *s = MSF2_SOC(obj);
@@ -210,16 +224,7 @@ static void m2sxxx_soc_realize(DeviceState *dev_soc, Error **errp)
                        qdev_get_gpio_in(armv7m, MSF2_EMAC_IRQ));
 
     /* Below devices are not modelled yet. */
-    create_unimplemented_device("i2c_0", 0x40002000, 0x1000);
-    create_unimplemented_device("dma", 0x40003000, 0x1000);
-    create_unimplemented_device("watchdog", 0x40005000, 0x1000);
-    create_unimplemented_device("i2c_1", 0x40012000, 0x1000);
-    create_unimplemented_device("gpio", 0x40013000, 0x1000);
-    create_unimplemented_device("hs-dma", 0x40014000, 0x1000);
-    create_unimplemented_device("can", 0x40015000, 0x1000);
-    create_unimplemented_device("rtc", 0x40017000, 0x1000);
-    create_unimplemented_device("apb_config", 0x40020000, 0x10000);
-    create_unimplemented_device("usb", 0x40043000, 0x1000);
+    create_unimplemented_devices(OBJECT(s), system_memory, msf2_unimp_devs);
 }
 
 static const Property m2sxxx_soc_properties[] = {
-- 
2.55.0


