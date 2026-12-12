Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237E5606A31D
	for <qemu-arm@archiver.kernel.org>; Sat, 12 Dec 2026 17:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkPQFDER;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DtLwJ42o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xcQwa-0000TW-0Z; Sat, 12 Dec 2026 12:31:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwU-0000Pt-P9
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:31 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwS-0007pN-O0
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:30 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Zvx190667
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UGs+7LJNx6bPmYUINu5+fBQ6RldXSmSoJ/GiXJhDsJ8=; b=FkPQFDERdi1H9S4o
 i8MickhOKVsrgGAhlULZUdWAIBLFPRUt/7V+Q+USyMkd3Mf1P6CLZFQnRPgqlaEV
 W5iKjtntpJAYg7F+dM0LDp9FeN4Ui0wbCYPFgKRBiGUW3SLp336pIYfcbSaemCNs
 AhtTHbmHz2ys0dS6xe5/de5IXiPrPIX81XvEmosOjs6/23GwgyJAHj2o4eqv6Ikp
 y3quTJ02569YiNJMbVoTLIYvxPY2PvzwNc+57BhViuGJWJpb/m3ZQgEj3/h9qcCY
 82xD9Y5woRHiQiwDnCnkzIt4z4/3oefLQqo0shyRf3QqrFhFpeP58ZhBAKiiKGtC
 /R0MXw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrh5mq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-54af6c38092so26116021cf.0
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 09:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096687; x=1797701487; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UGs+7LJNx6bPmYUINu5+fBQ6RldXSmSoJ/GiXJhDsJ8=;
 b=DtLwJ42op4+9B4rl+3xvPgAlq2j7HuXN1XSnyFytKTCdhmOfLk+o+zkjG/l3HehmqK
 5/Di1mXOglrcksF3OUNnANOxn1Kdfs0cdurQC3IosyxCYMFzimmj3wr/NN7pO85q9tWP
 9tImsAAhLWrmW+zA3tdf5lzNuNI2C3D+X7SDw/RVUwmh7OSOAtAPghSca3m1d+dmgqd7
 VvNkWCmCrciAZBuKoB4n91QfRA8Z6w3LdJzZc3Sx9hBTgMXlVwVUJJTA3rneehYQhOig
 AvzdQcdfbOcfpf2X90x5QzsEb7J0TAW+L3OqOpuIxKQI3dHm8pgMjxnTKnoSQmHi+CnL
 +G2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096687; x=1797701487;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UGs+7LJNx6bPmYUINu5+fBQ6RldXSmSoJ/GiXJhDsJ8=;
 b=HcLBVfguNaHtK0deIqaY5rNUIslP0BXel65TFNh6mObKCWyrDWcIaew5ZUOrl1Gr2o
 PbXEE5Li6USn6a/QVq9S5/mDlkEmx2KHnp5pnKGFO1yc/viZM9IpWUPaDbZF++odxaKg
 fvJjduj/5oPKDbbdX84RrGUku4Q6jZcXaZWp7n5bIQH007mGAXzOmPx1YKuTuKSpZQyP
 3bNRXsKV3Flq1PfoKX7vM/2GN8hbB0w28vUP+TtGziGeP49E6nGjAfPkMfCBzEmUaXfb
 aSGEaBkkWF7opsfo6TsZCaherAp7RrS53bfF301s1bP2kjreQqEluMRWyD00BIQWXGgd
 gqXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGRPW8Su7qtcviXfer9hceREEwJWHQQ54CDH13ARGV9WIMhS+UF+dNS0/7hTHp7OEyNOHEW4MeJmQ==@nongnu.org
X-Gm-Message-State: APuU4Z/0m4lrs1FZqI936972ynS3THucjAFi+gtKl72aBqByCawVTqKL
 /pDXScRSM3FuueWZgXH4YI7h05Xy7SMwp/z9XX3Ic3rx92KQ5Fytdxf7iQwlySsO8or7Fm6q/97
 NCR7cbm0I2EEJHkP5sSugcRrJripNaoBhta7v/Fzj8lq+HLqyVRDj3vR5VWTTy2I=
X-Gm-Gg: AZFdTZcUyQ0jcxOZCc/pNI0QuCrONiN3qLr3dS/ggIbAt79/pmNuY6cc0rJPbDqENnv
 uR8pmIJPc09Ak0PTUenG85yeQF6O+VD5rcd1T8IBRf9nKOq9M+UBpsRyoLRbAbnyTicCJi7XZC2
 LRiHo+LHyMyRseb6UNKh2d9/eCUTlEX+uzeabI5YXR77SqqKOFHnoI/KLSdqN4qdHA9MrYAd8JT
 UsD16+UK5DuGirvNpDljR/PPKP5oRKmC7TdCR3ZTeKj9xNBnH7lzQOKHtg7l3VJSP5rF6ONT1XO
 jxZW18naQujCzaFPJh2dL9ug6Qsm4IAko1tx4fWDXQDRn05FQojlGezFpo8Ba2SXzAn26VmHSan
 K/6Bj9W9bX2lt85vpPzLSFS2Fc/zHQlZ1gJn9hq2iTsoKfgA7IkRxmR5uKOUAOWXTOO4CfuKMTa
 SknWMV1nlixHAzIK4RmInd5Afy
X-Received: by 2002:a05:622a:343:b0:533:438a:2aa9 with SMTP id
 d75a77b69052e-55eab5db7a1mr25527841cf.61.1797096686926; 
 Sat, 12 Dec 2026 09:31:26 -0800 (PST)
X-Received: by 2002:a05:622a:343:b0:533:438a:2aa9 with SMTP id
 d75a77b69052e-55eab5db7a1mr25527351cf.61.1797096686447; 
 Sat, 12 Dec 2026 09:31:26 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a774a88sm150183035e9.5.2026.12.12.09.31.25
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 09:31:25 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-arm@nongnu.org,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 3/3] hw/arm/msf2: Give the UARTs and the SPI flash a QOM
 parent
Date: Sat, 12 Dec 2026 18:31:00 +0100
Message-ID: <20261212173101.92523-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212173101.92523-1-philmd@oss.qualcomm.com>
References: <20261212173101.92523-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX8DFpRYf+V5g0
 xqrqX1ZIVelY3jS46juc4mTQE16beP/UXl6XahuuXPBQsPcbDdGL/tv84NT+VGUpV6mIAJD/G9O
 oruOW9JCD1mxbdutS16A/TbnTnD4YJRJhoO06uPon7BgriTbh0uncArC6IsAOt3yiiuOlJ88UNe
 O8B5LJKOxWBVC/J0yJCLOWrrzydQGY6vSsEv+kj6GrxRIrRWibBIBOg/3EtM1Zw+/FGyDpcBGC4
 mAoevRZwqV/FTfRHbI3E2Ca7aI1j6kBGxcPhbhpYY+n8hCTt795/Q4UJWL7w30p9WR9dfLYaI5S
 87pYczY8m1QfJ48UWYQvugjUEHnpDWfSKmKBnqxbvbs6DmdxyOIO9c0ah59Tcid+9errOtbsN3Z
 1tcq/SaViALAKXK0XVE5zVFjaX/7zbpPIkk3+nhP7UM5TcoGl5mlAwMk9ZSvpetVpyhkRtyTCUR
 89R4hRdygS/boWQcqug==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d84ef cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=BgTHhWdXoxLgqyGgbGMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: AwnirRfPeb3nr8lY6zKHUfEVh44M02ok
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX+VjW09A4oqUJ
 7OIM7FgmKPq7CtlfKlW5mUdswt9FqPht1kJKy/epPS8O6Wy3Yr4HlIupxFyst5MMRgbz2fe5qyT
 4ieAepQmew4N20PjZiNsqxp7imr8JKA=
X-Proofpoint-ORIG-GUID: AwnirRfPeb3nr8lY6zKHUfEVh44M02ok
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120069
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create the UARTs with serial_mm_create() as children of the SoC,
and parent the SPI flash to the machine, instead of leaving them
under /machine/unattached.

No functional change, besides the QOM paths.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/msf2-soc.c | 8 +++++---
 hw/arm/msf2-som.c | 1 +
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/hw/arm/msf2-soc.c b/hw/arm/msf2-soc.c
index 0fac5eb8108d..a4a2a1b211c7 100644
--- a/hw/arm/msf2-soc.c
+++ b/hw/arm/msf2-soc.c
@@ -160,9 +160,11 @@ static void m2sxxx_soc_realize(DeviceState *dev_soc, Error **errp)
 
     for (i = 0; i < MSF2_NUM_UARTS; i++) {
         if (serial_hd(i)) {
-            serial_mm_init(get_system_memory(), uart_addr[i], 2,
-                           qdev_get_gpio_in(armv7m, uart_irq[i]),
-                           115200, serial_hd(i), DEVICE_NATIVE_ENDIAN);
+            g_autofree char *name = g_strdup_printf("uart%d", i);
+
+            serial_mm_create(OBJECT(s), name, uart_addr[i], 2,
+                             qdev_get_gpio_in(armv7m, uart_irq[i]),
+                             115200, serial_hd(i), DEVICE_NATIVE_ENDIAN);
         }
     }
 
diff --git a/hw/arm/msf2-som.c b/hw/arm/msf2-som.c
index 1372d7f628ae..067dc33975e7 100644
--- a/hw/arm/msf2-som.c
+++ b/hw/arm/msf2-som.c
@@ -83,6 +83,7 @@ static void emcraft_sf2_s2s010_init(MachineState *machine)
     /* Attach SPI flash to SPI0 controller */
     spi_bus = qdev_get_child_bus(dev, "spi0");
     spi_flash = qdev_new("s25sl12801"); /* Spansion S25FL128SDPBHICO */
+    object_property_add_child(OBJECT(machine), "flash", OBJECT(spi_flash));
     qdev_prop_set_uint8(spi_flash, "spansion-cr2nv", 0x8);
     if (dinfo) {
         qdev_prop_set_drive_err(spi_flash, "drive",
-- 
2.55.0


