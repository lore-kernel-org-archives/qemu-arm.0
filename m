Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F264606A327
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 21:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyIeyxqH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RCbduLR4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xc81o-0000Z4-Sp; Fri, 11 Dec 2026 16:19:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc81f-0000UU-1n
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 16:19:36 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc81c-0007f3-Tm
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 16:19:34 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7Zju1211769
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 21:19:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6WvOLbA/cTD2/8SEiQnp/aMXpv68qHrp4GswW1m928Q=; b=iyIeyxqHak287i4H
 nmfPNiWZEJM/A5A6P2BO0qVmc6h3svhGN5cJruH2sXGSvlIhOKZfvrYDfcLJYtUr
 q5+bsVM71kAk7Yxo9E+xvkCDczC0//XA7cvDBubinoj9QZor7dCYrDFLSgDmuzsC
 A2OZGS+tqt4HLBdN8gAnlVRTJP1Pn3XI0lqa/wjGsASvZ3O57fP3fg04SHWjmr33
 nQHTDoNCPBfw28A2TTlfKisTxpqi3T4KuXQULSx40wkS8zAxM/MosWBJh7zAD00n
 o5E5tHM/1tQQsTT2rYkx/Cp2t1kNlbGDjFq+1u6pE5YLiN/KVeOI1fbZbp2BREFo
 x8XS3w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv3by4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 21:19:31 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7db196d1845so1232925137.3
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 13:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797023970; x=1797628770; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6WvOLbA/cTD2/8SEiQnp/aMXpv68qHrp4GswW1m928Q=;
 b=RCbduLR4jBzJaQiUBQ0fPPbtFmIBX5SsXyNhfoj0SxlLGzvemf9rYioSpURObXe5Nd
 zlrqH57g9uR/AZTGzzh+Ngto6z1bLXFtXNAJKH9Q3kTcv6JHq0XOmGr/ImbKgrDbZ3EP
 2mXTZgwQD+A9dodfALzbdhovsXmGrybJ8NElwyC4Fkq3GqiqdyMGdz4DYilkqtfh8iPw
 uZP9Qn/0R2OyNlOLmgFHPhQoRYffepmEOT8q9J9jEIMspDd6mald4glMfj47y7eyEoYI
 ZTdHW6JcTYexwlVtSdHq+J8bnUbq+Gtxol4WxncO36o9xvzmc1wGhglsT2IR2aNL5/JR
 h/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797023970; x=1797628770;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6WvOLbA/cTD2/8SEiQnp/aMXpv68qHrp4GswW1m928Q=;
 b=2hOQuCM/CqftAHICI+QYLeQJWjToahLZC6WWoVpis+Mkzq8rEvIQMhgBkh76je1XTf
 BNefOJAvoiwixhfGhLPFwn1XlgnXOZJvIs6xRlhVATCycHNkBkfXV0aYWZPIrIa1fNrG
 koCtRvuyKf/JSq4tGLhXSeidGAHLOmlM+lv1ewXo/J2tR6GHSitPUjHVNBTjC4ipVfnX
 xAfYIJa5x3KYz9iVWJxcRqxePh1b4T5Cw8oSmI7uM84AQ17exI5YGmAHck1x5XbfFUqm
 M8yXesRHL6rCTfboVSoebGaMf3bZVREJBBKatC63EM4gavpUuxohtapCgLc9risciuES
 OtzA==
X-Forwarded-Encrypted: i=1;
 AL+hErE9S2Q7UB5PmkysvL5wUZYJGHNhgQWxw+NaAdbepS09S+cXCXBWCxsbzcv37fbyyUp3SP5NM5YXBA==@nongnu.org
X-Gm-Message-State: AB4q+uEWxyyoRYcGqU21o5WamHTSo/2S21UrgAw4MoIXLog7he47p51v
 x9CXY+YAyvukcBA5dEF7P20aG7AQgZrp7Q7+L8b4lAq1fr54vj3Op8n5ijFOyLxvzIJCyDiiIF4
 pRCv03Mj9hXXB5meqAJwvD1RUIDekXSwSPGYMPdarcjRcCShooeATeTs=
X-Gm-Gg: AZFdTZdCfwDdak2I1Kbcu03zAFpo+963ObpMGVlZ5rqaVhtBMB+fqLc3Mps/O1UzTFa
 J61FZpTf7GwVO6Tt9tZbUP+9i8olnjj2c1HHVDFHAK19RtMZQRHLXwkZGBuUM5x3xNa29BLKQhV
 dHGvZ0M+4kt04x9Ayh6RYmtAic+WLmmUBb6vSh2o/QTMmiaIQqcGOhS32ezSpwq7shm1r+Oi76Y
 9B+YFRfzhEEGDDyfwwiNm66oH/AvOh2h2q55leNQbLl3uFqedn8Z9NR0cecfFMXsQWY6DoerOtm
 GAgCKV55UyVmBDVqp66lHEd9pPdhUwfrsKgMMNPzkGj8nc2ZOP6c1avesr0GiifSXH7/s8g0KoM
 7sVYXqMorvoxiHbL3THJkjoDMdghQ8qqMUlSobGDPxBJN1BXqX8XkQYJzWAEu28Do5fm/bGT2Nb
 1ia7gFti3RRxRFiq0LbkGEOjXk
X-Received: by 2002:a05:6102:f9a:b0:7db:2e75:9dd6 with SMTP id
 ada2fe7eead31-7db732e67bbmr3629868137.17.1797023970050; 
 Fri, 11 Dec 2026 13:19:30 -0800 (PST)
X-Received: by 2002:a05:6102:f9a:b0:7db:2e75:9dd6 with SMTP id
 ada2fe7eead31-7db732e67bbmr3629836137.17.1797023969547; 
 Fri, 11 Dec 2026 13:19:29 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342348818sm7944022f8f.33.2026.12.11.13.19.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 13:19:28 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/2] tests/qtest/boot-serial-test: Add the emcraft-sf2 machine
Date: Fri, 11 Dec 2026 22:19:18 +0100
Message-ID: <20261211211920.53434-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211211920.53434-1-philmd@oss.qualcomm.com>
References: <20261211211920.53434-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: W20ZI89WdecQoy4c_0Jb974mXw9-2IiX
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c68e3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ECysInaTsFEu-wnJyMkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX/7adm3gNOwZT
 3tn5DoL+gGaO8dVqzT5bxshJIDfbfbZL6cnLBpYNiYQmVWjRO1u8JPyN/R8opjpG7ToPu6zQDQc
 zv9MB5k5U9JsZER/0wx3Mf36fXCo/AxOR4hvHh9+pFlwnEF5q4sm5dgbDhTZxPK945uud0vJ8iT
 oWvEgfP/j9EoTkMgFpLgp5Q4cgUVk95VBYNqn2S+lY5Bwo6zXyhnw2MBh4/wHCg9GdurT4MDkP0
 EkEKfCKTiBP4sEGE3jpwDGTGo/BuMQQe48lSQdp2+NIz/tJAw+n720EokBWx8B5gJL/P+gxmi1c
 6oAbGicsimfrhyNHaMZtpY5Aj0Is7QkAFMyaT6uhKE67g4A3CCLV3tWsVwsdQVQwfC0wG7zZOD4
 kaAj3WXJghe2UOhnzWoOMsVeVONmNcUKxtFBoALbJy9qPPCVc2AAwBHYutyNdOnfXEKFtIRaPgp
 vUuZCHhs3B9f19vMWCw==
X-Proofpoint-ORIG-GUID: W20ZI89WdecQoy4c_0Jb974mXw9-2IiX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX6LJe+JmhGyof
 g6q5RuFXryU4b5gj8AFIYSxaGBHhGIOIH1W5SlMl/P2xnKFLO4QJx/11rLL5B7MyWc8RJmqLlR4
 MYXO4Y3uCcIfb4vamQq/4L08V3hf9l0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Boot a minimal Cortex-M image that writes 'T' to UART0.

AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/qtest/boot-serial-test.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tests/qtest/boot-serial-test.c b/tests/qtest/boot-serial-test.c
index f87de9650cc8..a81c131e7c53 100644
--- a/tests/qtest/boot-serial-test.c
+++ b/tests/qtest/boot-serial-test.c
@@ -107,6 +107,17 @@ static const uint8_t kernel_nrf51[] = {
     0x1c, 0x25, 0x00, 0x40                  /* 0x4000251c = UART TXD */
 };
 
+static const uint8_t kernel_sf2[] = {
+    0x00, 0x00, 0x01, 0x20,                 /* Stack top address */
+    0x09, 0x00, 0x00, 0x00,                 /* Reset handler address */
+    0x02, 0x48,                             /* ldr  r0, [pc, #8] Get UART0 */
+    0x54, 0x21,                             /* movs r1, #'T' */
+    0x01, 0x70,                             /* strb r1, [r0] */
+    0xfe, 0xe7,                             /* b . */
+    0x00, 0xbf, 0x00, 0xbf,                 /* nop; nop (literal alignment) */
+    0x00, 0x00, 0x00, 0x40                  /* UART0 */
+};
+
 static const uint8_t kernel_stm32vldiscovery[] = {
     0x00, 0x00, 0x00, 0x00,                 /* Stack top address */
     0x1d, 0x00, 0x00, 0x00,                 /* Reset handler address */
@@ -199,6 +210,7 @@ static const testdef_t tests[] = {
     { "aarch64", "virt", "-cpu max", "TT", sizeof(kernel_aarch64),
       kernel_aarch64 },
     { "arm", "microbit", "", "T", sizeof(kernel_nrf51), kernel_nrf51 },
+    { "arm", "emcraft-sf2", "", "T", sizeof(kernel_sf2), kernel_sf2 },
     { "arm", "stm32vldiscovery", "", "T",
       sizeof(kernel_stm32vldiscovery), kernel_stm32vldiscovery },
     { "hexagon", "virt", "", "TT", sizeof(bios_hexagon), NULL,
-- 
2.55.0


