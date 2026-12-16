Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC33606A31D
	for <qemu-arm@archiver.kernel.org>; Wed, 16 Dec 2026 14:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AD3cL6o5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S0TzKNu1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdq0Z-0002aj-Fg; Wed, 16 Dec 2026 09:29:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0K-0002YF-8k
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 09:29:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0G-0001it-OE
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 09:29:14 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbYaJ3507117
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 14:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 erw0So5itzi+ab6Fng2CqlcHN4BDub9ajTGzSk1epsc=; b=AD3cL6o5C9B7Gvfc
 kin5akiSPvo9Cd13EEc15e1j7GUyYIm2/Qd6Wt+EmivCpUmXVr3QoHv+ISpTLe9G
 IvXJPb/vHyZf8nwP/Mls1VfHbgOIUBF10K4OcbO9JyFBw9mFBxX6ICD184sh695Y
 97+hx9uWdixP84DTUI/JpjPvV83IMgg/hL7t/OQq5joNBGSoJ1Q1uCGM/L813oMb
 VKEzsLNPp8wLoX8MKCMmGe/XWa5/LBKhOMA7N1xUBf0Tp5lgxrEMSFGDnKXdi1SD
 epyAo4k2Zw1C516HrYlIpZNp+yuAQEmvhF6lrYUy+9qM3/8aEJ65XRkfBtfkHy46
 XuiZKA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7ud6c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 14:29:11 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f0185f6df8so1595266e0c.3
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 06:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431351; x=1798036151; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=erw0So5itzi+ab6Fng2CqlcHN4BDub9ajTGzSk1epsc=;
 b=S0TzKNu1rLNXFpupTVBPREw4xEWc5oD9JW41NeP1hTi/Gv0/TaHtD/T8po6TAZdprL
 lQdTDjVLmxbKSY7hCdk6wD1J8AsIdehVW2COST9K3F5RIHAfPiogtEYvHLL9h429KXzu
 oNkLwyFXFkBnMUjbpo3UUMw0AnidyroHBtsJ++p/dKLqumxdXyonVbH1VmzpbGsH5ap6
 RUUf6LzZvVUPErvts3+QrYefkMkAeD2FBTniJknUCe+aCzzC2GmuQR+fZ6UhpTg6rrpM
 Lu1u089SZuzBiXiPrEA5XwjtJ4o0Y8OGM+DGb1/QEhYHBazlwRuCWgxAKpp+szg1VWCe
 JiTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431351; x=1798036151;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=erw0So5itzi+ab6Fng2CqlcHN4BDub9ajTGzSk1epsc=;
 b=rmERNphQX+7pMtyhV80alsLaBPGQMWieG0X29OjqmQ5c40DbqJDpDnVKmjebyh+AKP
 CyCkv5pkpb0R2Ng9OxJfNjaHuHkoLoiYB+qDD+497bgF5+gi6//i+MZsUoG70J5oZfCj
 IYfK3tJMbtlcnnqAh42qbKvgSIDT0BjwLDynUUrmO8byo1mS0w5Ucmvg3PkpgSY7BIM/
 UcPTvCjSHpty6AEPcvjtQhoAXuYW3H7RXnMK8XIObo7q1MpYsYVbxqD6XCi/gbHwGqtg
 dVGfVsqD/nwHvmTWYLbi7rXt9Mj4qB7Lj3oo9TYpDG4j0eWeSaqrDdb+WST+QRZj6FK1
 I7NA==
X-Forwarded-Encrypted: i=1;
 AL+hErEqi7f/0xrTxer8UTPtLYbfncxbc7JNzGSBYe1psrFCsKncspyz7Wj/S6uGeM6v3cklSYcCrBjI8g==@nongnu.org
X-Gm-Message-State: AB4q+uHZe0r64+4RNXaPn3MX26qigR1CADHXh1YtLlgO5lUcMnUCjtuM
 fVL0xj9i3Mvi3cJvaqW19D9sObvDGPXxfWxME1U6SpjvEWwtv1s4LoStVW0vWfX+k6SVUSFhAf5
 C4t8Kw01+mXvrTK/BoOKbG6sgXpx1vraIvA9gVnsiPvKqgxLBPGxL6R7N4c1EclcC6g==
X-Gm-Gg: AZFdTZe8bI98pKoiy4SXVYXuFTI709C7xOD+ZAa3WZFQ3OA3oAkf24xJHup3TEIBv1R
 nYh4yK6wCIKl+IWvquRxtKMHBa1i4KX6DX+MMkUN3sukEOe2ONY4MhyzN3rVccdP09wK+SbcyOQ
 GI9Z7YDR+vShp4+twvVfHGM+zIJi6fU03e1fdDTfGnoXAMHY/XhbBWdDHfUb1xpDJxRXUppsliz
 sASOsk0bg56O9YH5g/vLW1HGk6QKw4rYfadKipaUv9siL10ParaTgR3EQW3j1Nkke7Ws3PsYN29
 SqnHHY/4KDlRL8M5Z3qeuGBqxQybA2i2rCjC5CEs+aKypNYsxsNGG8NhgmNLlKmJEBDxROEqCaz
 3lktoRWRVyFg2PWulL6XXttirQOAxOEdw4VxGmtlYAiIRe0kxo1k4520UrcfESFAtvZX3ewJAbT
 TmgJwBfSnGTwL12uCk+zQUqtNx
X-Received: by 2002:a05:6122:e26a:b0:5f0:4bd9:7f33 with SMTP id
 71dfb90a1353d-5f1ab3c732emr1849997e0c.1.1797431350858; 
 Wed, 16 Dec 2026 06:29:10 -0800 (PST)
X-Received: by 2002:a05:6122:e26a:b0:5f0:4bd9:7f33 with SMTP id
 71dfb90a1353d-5f1ab3c732emr1849977e0c.1.1797431350447; 
 Wed, 16 Dec 2026 06:29:10 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e616sm7148574f8f.14.2026.12.16.06.29.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 06:29:09 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/3] hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
Date: Wed, 16 Dec 2026 15:28:59 +0100
Message-ID: <20261216142901.61930-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216142901.61930-1-philmd@oss.qualcomm.com>
References: <20261216142901.61930-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX3XG/fBY9jMV0
 uwAXePoAswhJstld/Bp/0+KFwpOdo7jfxuoHJpTAMvbK3yWR5POzkgMIrsZQZxWWJlyZD1Qj3rz
 HuOI6aoeK0//24/IvUmVA6OIkC/K406zwI91ZGCErHXW3ZFyL6c3TcI5Wcm0WuynrlnBBNJWOu5
 QzgZXy1cBS/G/2iqTgAu+DgxMVyVaDlmoMziBuc5hV8IhSjEhHJ4SzbJzWMWjr4yTmVqVn6AIAf
 egyT5nZYyR2zHAO562V5rRZw7YSve3tPS33hpAcFM5kzoNt/TTAg5t75BAlAVqZnX4+wJG2wTTE
 2qhzbD1rQiZnhbYqru3YnxfLeJ1NmjIgykSGS3HfHhNZ7mwGzTt/KZmdx010eMvGpcWwaz+WyBM
 PDDg4zmfztP2wiRewqplWS9Ctqwlm36i1tnkip6vMmG4/84Cn5dxL41fY5JrcVzW7mNmIYmdJBz
 EB06yrRQNlOkN4j41dw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22a037 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ODGZi3YQS5IaHrhbxZ8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2+QZjZwcr5la
 KbbLNIL8zl9FR8hTpv/U4K45v8s0+ACQAZ6+BhWZr6cIgIyJZ321F2l+2ep2aYK+xlNjykQzVkz
 K9Ej09QCVzvV7uAEMzFql1gDjellpY4=
X-Proofpoint-ORIG-GUID: mm7qsk6CyYEJOb94nb2bkvpL9-3kBKu8
X-Proofpoint-GUID: mm7qsk6CyYEJOb94nb2bkvpL9-3kBKu8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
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

Last omap_mmc_init() caller was removed in commit c2fce87fc52
("hw/arm/omap1: Inline creation of MMC"), remove the prototype.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/arm/omap.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 2675d064f25a..86438166cea7 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -306,9 +306,6 @@ struct omap_lcd_panel_s *omap_lcdc_init(MemoryRegion *sysmem,
 #define TYPE_OMAP_MMC "omap-mmc"
 OBJECT_DECLARE_SIMPLE_TYPE(OMAPMMCState, OMAP_MMC)
 
-DeviceState *omap_mmc_init(hwaddr base,
-                           MemoryRegion *sysmem,
-                           qemu_irq irq, qemu_irq dma[], omap_clk clk);
 /* TODO: clock framework (see above) */
 void omap_mmc_set_clk(DeviceState *dev, omap_clk clk);
 
-- 
2.55.0


