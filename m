Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AFC606A688
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 08:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrVy/xmA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRRMmPl2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeTVU-0005Ph-Re; Fri, 18 Dec 2026 03:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTVT-0005P9-EO
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 03:40:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTVR-0002wx-Fl
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 03:40:03 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q0bn1844612
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 08:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=UQLpDemjyUsQZ5yTBEQfev
 khzGcjxHdM3gM/QeRXUaI=; b=lrVy/xmANbzjuj5zHMOv9qF8CNN6rEps53a9zj
 vABYKIuN2Ci2cQ2ZEqX6tKd3SvsDN3qQHoEXFL5GEBZ+naMe6LpcxVDPEMdyb0jS
 3aZ4cuIxW5cR8J02O0hop9cz13maOwMBnHVxxR4ieaY0s5G11wzLaNFhaVntU0ql
 wwdWjkJg5TAfmdbiM311D7NRdaJ8cS1Hdgjs0LQH5Y/jkS5H9mCr0oIT8ffvobL1
 HftJiHp6MQpT2yOP+CeRafS32lZCqZSZtQWgCNvDenOP+IQ9d2vEFSZ2hXrBMtZo
 E0tYzdLOsE8D+dZm8JSbPYsJUFrZ8wP21qDNsdyqUUsUnd+A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0jfp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 08:39:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f26dd2165so545152785a.3
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797583199; x=1798187999; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UQLpDemjyUsQZ5yTBEQfevkhzGcjxHdM3gM/QeRXUaI=;
 b=VRRMmPl2yVwDhWNgIBx4EPR3z7OjdLYMuftjBuUzjQzT7VeCLvHMM89NHyE6FkZrXF
 ate8QP0TYbAGSQrtDAQPXcbPcJ0u+ms2QO423zbPDjomQfOTX5mb2E6wNnW3R2IeaKsn
 7riUb3wWB2g9DvxEc/zZD4kNZJyIngTluPrhgsRCSJNFn/tlnAcrOseINO2AefgVb0P9
 94HfMBvl+OiyBI1kbjk9gSRt5Dbc68ZrPRXP9cOZB9Of+WMHg/W33tU0WibbZ1XaGhRi
 xbEEidjO2MScZM9CPVxUBuYwaedovDjTTtlcFZjRIB9FEXVNtDnIkL9z8f4X4DMLqN/z
 Zjaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797583199; x=1798187999;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UQLpDemjyUsQZ5yTBEQfevkhzGcjxHdM3gM/QeRXUaI=;
 b=ufnxLEx9aeSnicyYgg9ZGUAdfOXlHRRqvYsDQZH4No2qkjWFknABlr2OgqDAe+o3Sa
 jh50ppmeoFbhXkUMxLLIld0usGemWODnNYKNU7CsIUuW6Bm7757gMPF6Pda8WZJi1sNd
 4dwVWXK2MV/VIjOYODfuzAciqgYOpVmXPII8UJU77vQccMdAZBfMe5EcwHV1hOkgoeH7
 n9jHvzmVdkWHqhrgLDDJDtub+4IIa4GyD/wQ3jhg/xBnkQn/Tz4EB5R3CiJCl5a0/xfQ
 DS+m+kol5TaOOqVPN3VywzWAVPbsxpr/l2Yx0SaLChQ6QAxPlNJYfSeNsDdwmRcrW4L7
 OT4Q==
X-Gm-Message-State: AB4q+uHMGSKW3+ac1jEOwbwdSwTL+GlnoRplCzzWLgl+McduIkWj9NYx
 dAh+D0Nacl1MI/t4x4QLijEYFLwXg1QfQHboDWym8ftYXq/SiSrk4m8ql6eWWl5/PpE+KcRpGpq
 fNE9nQ3FIQ89bZef1F2Wp3A27G2hve+y5IOw7wcV38cUy29FThECQvCg=
X-Gm-Gg: AZFdTZfdrs2iKH5fSOf4AJaETpBNLNYntWZI4640qsUMWsPex2QxAI/qRsGRGXzOm4o
 XCSiXRMVXljRzX7oCyvGR6WAKR5saZzaYsgwhfHbIHSkNwQyM/7UbAyAlZ3znMlMjcyaS/tq9N1
 Atvdn3yHPfmxjF4TMhZIV4FAX8ompgZCqN7s1hUvoYlIreYDVYl4UMs3jA6DtYR/yiSwHthaWPX
 tolWKGAAvxF8FXqxqokbtPMtWcIW/+zMn66Ymiwl415kkM8KQnGvN/yPHicxKqx6+7kWi1MWOr1
 LXay+jYdnnP240s0HqV3bAzBi9ZhZlru22GIKCyM5hTXYKa2XwmeNodSRsvad4uN+WxcYTs2cc9
 ayRslF+gO+9y80vF7zBVK+vIRolsap41UghYwRzcnFT7zqYLWxWvUUN4rXCK4IObikrapRNFH1U
 MElTuLX5pCjFpzZKL1irLBGT8y
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id
 af79cd13be357-94f0f7fbadcmr935451085a.3.1797583198795; 
 Fri, 18 Dec 2026 00:39:58 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id
 af79cd13be357-94f0f7fbadcmr935449285a.3.1797583198417; 
 Fri, 18 Dec 2026 00:39:58 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm17084374f8f.26.2026.12.18.00.39.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 00:39:57 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/arm/xlnx-versal: Connect versal2 CRL to the SDMA and CANFD
 devices
Date: Fri, 18 Dec 2026 09:39:56 +0100
Message-ID: <20261218083956.76462-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: rhxoDnfpdOtw1oIcszU4zOCTqAugg46I
X-Proofpoint-ORIG-GUID: rhxoDnfpdOtw1oIcszU4zOCTqAugg46I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX15hD7ekA1iGt
 fvPnkh1OmqupJn191m4YWtdjU0mENvaN+79Zxd5dJct0E5cYQRzNuR5ki0xJqW5pHkDyqMOEy3r
 qfsjPxHMS8KE78fXdDon8zVQoow8fSYAGj6tZPXrKV6ZybzuoGRcPgHgoLpafD6UPwyqf1iHsm8
 jEbFiT0uiam8TBkPtgyN1BdHOLeFmNjLzg+KXpqCTam50l1iBaVizW24dj3zg04jDY73Tc8zuPq
 RE8agBw3Z/8xahP694aPhSEH8Sq6RyP/KFGmwKMy53Jlu+A2ycMXeYMg3P3BoJaMNHh09KTsYAQ
 Hwm2/ADjpqCBUJYpPwXqYxldCoTxesipAV/cqxe9zjudQdUh4M5f5SwqTrasMaKpSLN/wa2YZKu
 DoRKvmklkD8PtAwKBDk3T0OpHG1kN6vgk8zDT5dqGc+Wz4aa/D/Ze+b8Eta525l1CQeqBVryZ2n
 6aeEOIUpWh3jh7gwuCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXxLBIfLevfhzU
 N3ZHzPmzoRb3/yosJdjzQDZq+kBOlRvuH2Bi4w6SLjNw0ns2TGJII45SyZyH4bbqo2CC3RUog7r
 31HG/lBs5G4k7f/QtImcwwmJMMlXalI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f15f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=GAG2nbxnuASmArLokisA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The versal2 CRL has RST_SDMA and RST_CAN0..3 registers, but the
SoC never linked the SDMA and CANFD devices to it, so their
resets did nothing.

Link the sdma[*] and canfd[*] children, and rename the CRL
"can[*]" link to "canfd[*]" to match the SoC device names.

Offsets are from AM028 (CRL Module). Mapping RST_CAN2/3 to
canfd[2]/[3] and RST_SDMA to all eight sdma[*] is unconfirmed.

CAN registers are register-API devices (mr->dev is NULL), so
accesses while held in reset are not discarded.

Fixes: 9401022bcddf ("hw/arm/xlnx-versal: reconnect the CRL to the other devices")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/xlnx-versal.c      | 5 +++++
 hw/misc/xlnx-versal-crl.c | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/hw/arm/xlnx-versal.c b/hw/arm/xlnx-versal.c
index facf92b45cc6..59f1eb416590 100644
--- a/hw/arm/xlnx-versal.c
+++ b/hw/arm/xlnx-versal.c
@@ -1693,6 +1693,11 @@ static inline void versal_create_crl(Versal *s)
     crl_connect_dev_by_name(s, obj, "uart", map->num_uart);
     crl_connect_dev_by_name(s, obj, "gem", num_gem);
     crl_connect_dev_by_name(s, obj, "usb", map->num_usb);
+    if (ver == VERSAL_VER_VERSAL2) {
+        crl_connect_dev_by_name(s, obj, map->zdma[1].name,
+                                map->zdma[1].num_chan);
+        crl_connect_dev_by_name(s, obj, "canfd", map->num_canfd);
+    }
 
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_abort);
 
diff --git a/hw/misc/xlnx-versal-crl.c b/hw/misc/xlnx-versal-crl.c
index af6bf912ad48..bf7befbabe1b 100644
--- a/hw/misc/xlnx-versal-crl.c
+++ b/hw/misc/xlnx-versal-crl.c
@@ -746,7 +746,7 @@ static void versal2_crl_init(Object *obj)
     }
 
     for (i = 0; i < ARRAY_SIZE(s->cfg.can); ++i) {
-        object_property_add_link(obj, "can[*]", TYPE_DEVICE,
+        object_property_add_link(obj, "canfd[*]", TYPE_DEVICE,
                                  (Object **)&s->cfg.can[i],
                                  qdev_prop_allow_set_link_before_realize,
                                  OBJ_PROP_LINK_STRONG);
-- 
2.55.0


