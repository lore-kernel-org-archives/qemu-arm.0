Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0107D606A33A
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 09:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nOqouVF2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cs6Y23jH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeTwY-000530-8z; Fri, 18 Dec 2026 04:08:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTwJ-00051u-Mo
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 04:07:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTw9-0000KA-TE
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 04:07:47 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7QEDw3126378
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 09:07:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=w5Ri3e2akwCv9iZy2egk6f
 VgVJBZD4WvyKuYAbSy6eQ=; b=nOqouVF2je3WvDQJVAOMDdVqnqmhIGtXoeyZ2E
 7HI6WxVfZ8TxRVBaeU54h5YUaqruMeQO08l2D0BUYF0R28et7isNdKHVwPyWpDkY
 ffVtkFPBVXuxEeXiDkwx5lEMTMVjYAnd8lCEyc/mMAY3oQnYPT1n1Am30T3DtqC8
 QrqSRxV8tqwsKHtw6nQAKkqbuoNfFRm4h/hkVYyXFsBv/VDWN9DcPC4kkNJ3By6U
 ZtgaBNFg7uv+FfeOxH0xb8uVOfUInCvTUlpB8YPBKIt5igkLgZb31nKduLlH8/SR
 InMsvuhTYKojKZcIPe0MkXof73h0ePpztgAKi6Yv1CXFhHug==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8mug-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 09:07:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f33438950so398938685a.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 01:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797584855; x=1798189655; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=w5Ri3e2akwCv9iZy2egk6fVgVJBZD4WvyKuYAbSy6eQ=;
 b=cs6Y23jHkj7ieliAy5AoT2LIjP3x7f5CA2FeuppI64IYmKq0YbV9mL4HKtUwR6fdOO
 DDrEzeSXSEl/6iNle3L6pq3pjzxH4RC7svEO/KPpTvJDRVTvbEd2tebkZ+BxG20jLxDZ
 thea/LJtRfigLMNUudvJNA2RxhJpAGFTeAabYziWmO5NLrpnvgxAzKUQPvAE1eAkcAgV
 9eJeXlr8o4GsPQ0BssJ1W4DTFNCoWS/ygjF0USy4sRqnujlNPVKCr+tXUeXx5NLlQ7f+
 buastMNzJ04b9b2hboTMm6ONd5ZmrKxQo/KVrUucSnNtQ1RV+esRbSJzI8PkGG801tDw
 RBNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584855; x=1798189655;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w5Ri3e2akwCv9iZy2egk6fVgVJBZD4WvyKuYAbSy6eQ=;
 b=oyUQV5AGjDanPUEiIuHgJ2LX0KrVGT8+WZ1hwkRK25cizmo1B2NLrIWStkjTOPbmWA
 jjbePrpczw3XRHVXrNdvszZwzEEMtrgeJ7ENuY7CikEORC/Ri6oGkEWizh6UYSEcVpJq
 h6z1bNVfyTsK2qJUgc98R1re+/6/aB0RLIPiAZnTZkQjH1nHHfqFIrU3lVl4vY0MIQXW
 cAymqjgE2kk+Pe06tzAGxh0rQF31vRZsTPyeGujsxYsdLMoN1rXqeVX55ZrH6nHf/KyD
 wjqJzCT82woXPwd7GCmWEqeg5HEBYmSiNuMCsDqJmM1JUXWW0b7Bs46YJchvbGwypQPJ
 ZjfA==
X-Gm-Message-State: AB4q+uEK1o12n6G+4pm309+/a9/qzBv01Vi53r5a+fBojtbDl8MsbAjn
 8eGwxRwboa68clGNi645bOeDA/upuZzJ8Gara5bJtOlTPFRqPwh7l0MPGMFhUefJ4hGCciATx6B
 h/n5IAygZOd+Z+zsTbRwyT0M64nTjNflyBSffKG09ECIrjg6439ICsq0ad5+YaQHR7Q==
X-Gm-Gg: AZFdTZcdV0ZSQ06nRL/aHwzvLTIFnPJ0mY7OZLpGbXjyNk7+F1nfjMMA8b1oENTTioJ
 7/H8wtsAUGcG5ocfU91B5u8S3tXDGu4mTQnFHzX97ffVlc0GlDyEehX47XIVAr9oIE8oeMJeNXg
 8+AnCwOC4KFXrJYwC1mytwoPsfrX725UmlaBEnAjZS4ec+E0eQQxxcnukmPHf5ln3odKx1Ra9nf
 Tdngpg2389Z0EqnpoNRTxqxQOyhwiulnxYFi7BOlOwhMxWXvtbu62AMFyopKQJ6/l+Ub3GFgRSX
 JboN99MUS0E1pstZBY4UjBMkuEwvwrsf1tE4vynzLfk8+KFg/o3aXxUt8cS2IAQG4ErUyKBNUNJ
 cMnxtzeIGOKItI/brNCQ7CEh1wIdxLNLC49yncO61aNP35D6jBSnVsRmUkSx2IsnqHA+A5xmi7o
 /hqpTNOy8QknPQHB234sKupNhb
X-Received: by 2002:a05:620a:458d:b0:94c:226b:ad60 with SMTP id
 af79cd13be357-94f0e97912cmr907908985a.2.1797584854834; 
 Fri, 18 Dec 2026 01:07:34 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:94c:226b:ad60 with SMTP id
 af79cd13be357-94f0e97912cmr907904885a.2.1797584854274; 
 Fri, 18 Dec 2026 01:07:34 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm25713115e9.3.2026.12.18.01.07.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 01:07:33 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Samuel Tardieu <sam@rfc1149.net>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/gpio/stm32l4x5_gpio: Keep external pin levels across reset
Date: Fri, 18 Dec 2026 10:07:32 +0100
Message-ID: <20261218090732.91321-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX3gLvf5b/jLC+
 fv4Hnw0Fb0kcANPcz7FKJ7LGTqZty7nd/TG6nWeFEpBKpHv7hHZ4jy97tbAJM0JgNImqwZngWAP
 xexXQaXHVpvGwvjOdq6wB3DawRv6qowr4Rq7E7fuWg3JvT9EK0r/NslKs2/rH6ZSjXtRGLWMWsh
 6zvv9a4EIDcLlE7baJrS1hr1Y8DUys9BOtkV/b2Ynar8Hy4TpaTsPHwzpWMXdBrYeiqFLztZ9pQ
 SLIDJZUgK6IT3ktIWGxuVAcTWm3sH5GL2ki2mG7UMl/rg3w4fBRT3nkC509uhJzqqg0WsVtVqSD
 yVFQz06lIsqKPPc3H511YJ8AY+AQTdWabPzAiRs912dw7IiyH1jUQDfNktMIG+IbMQ7n15PFS9W
 pQGZ9B2e+7rcZD8ZUa8/QhZwVBs6Gqjq9Ov/SN6xv/7swz48IvKuDK7jX5S1+6ohoU0yVrR9vo3
 J6uIBQrvMBOE8MYRxmg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f7d7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=bl5qtmukoZmhcwP_mcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: OaEKTIs6i0UYJET-i-ErslGGk_tHeTsw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXyw2YeYlKnYm3
 gUAQje/L3mB+qeX2xHefKzBl/APSSdnp5WDNs7lzno1AX+q+fJVvdWTrW9Uj78pNmlZJ/YizYNx
 KqQqw2U0+ryUbLtf/02OVcSpnl+7pd4=
X-Proofpoint-GUID: OaEKTIs6i0UYJET-i-ErslGGk_tHeTsw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pins are driven from outside: a reset of the GPIO
block does not disconnect them.

Fixes: 1cdcfb6e936c ("hw/gpio: Implement STM32L4x5 GPIO")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/gpio/stm32l4x5_gpio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/gpio/stm32l4x5_gpio.c b/hw/gpio/stm32l4x5_gpio.c
index e3e5bc46e77d..e0254ec79064 100644
--- a/hw/gpio/stm32l4x5_gpio.c
+++ b/hw/gpio/stm32l4x5_gpio.c
@@ -87,8 +87,6 @@ static void stm32l4x5_gpio_reset_hold(Object *obj, ResetType type)
     s->afrh = 0x00000000;
     s->ascr = 0x00000000;
 
-    s->disconnected_pins = 0xFFFF;
-    s->pins_connected_high = 0x0000;
     update_gpio_idr(s);
 }
 
@@ -424,6 +422,8 @@ static void stm32l4x5_gpio_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "GPIO: clk input must be connected");
         return;
     }
+    s->pins_connected_high = 0x0000;
+    s->disconnected_pins = 0xFFFF;
 }
 
 static const VMStateDescription vmstate_stm32l4x5_gpio = {
-- 
2.55.0


