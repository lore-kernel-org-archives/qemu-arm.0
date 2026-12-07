Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C15606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 10:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hn7p3vDV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WslWw2Jj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRL-0001rT-MR; Mon, 07 Dec 2026 05:59:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQs-0001oH-N3
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:01 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQr-0004IM-4e
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:58:58 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQG343347652
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:58:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vkl5J+F4A/dD4yiz915hiPKz/8P+1KRnWYowqd+001Q=; b=Hn7p3vDVuz+7XN9C
 ClKSGM+0viFTy/qZ0c4JxAEW/+df2y3R03osYvG66LhREA5UwCIFRCoXC0/SNhZ9
 2RuEdgWlKIijVr3zfCH7Q641YHrwT6koEPBTwc0oiZQoghGl/pPCAbEatlOqxobG
 iFnGiD9i2V8L/dB4ahHt2zYtCV2yLnRm2oNBBgrRDiJhnhJ+DxPus2Apmvu8dWeW
 jecQbY0lul0QKQKUueV66UHqQ4DNEkcfC9aHyV9ctGuaAo2jnNkMP31bUQArDfKe
 luT5I9zHISFtYepliTejCyEkiJ41jmTstPOHS17ikWhis1v7dteQ1eIZQ8qmYOT9
 N3HXJA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk570u5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:58:55 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-98a829c43f3so560759241.1
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641135; x=1797245935; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vkl5J+F4A/dD4yiz915hiPKz/8P+1KRnWYowqd+001Q=;
 b=WslWw2JjjcP/6efyHI4ZZXVL2IfQjs5IKqwcAe++LyDLaib3fYI5LGsgJP74PAEO1P
 So8SZtcR9aPMX3jueEDn+N3olvzdqJK2hfkbBFH8Z6UQ+ENDzg9SzhHceKHmOi3X6RaD
 gG3xyEQEQgmDn1Qe8TeFuXPni/zxjI26AiIaaPI1PQ7WQQDXwH3rvwM9ccQswJexyj0x
 BJ3FwVf2HfIM5SaQJbR4C1Y1PYdBDtid/gl82lMs2h0rKO7ZcNtfLNHg820cga9FeoAl
 tEaAgecX37Dzh8p5ZqfOwHCXiuwQOPZnk+YtjBUZffJoIzAgZlij7QD8afuHWZrJeKbb
 YQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641135; x=1797245935;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vkl5J+F4A/dD4yiz915hiPKz/8P+1KRnWYowqd+001Q=;
 b=lZNgrWweL3ogA1ics642EGTPuSsraFswG6MwGHmhUUuOZtqxZNWH2ihekajNZeocFG
 wwushlxPXaEhRluC+B3gpx/UetwEGBrKKk5OPdg1HstwI9ueGckor1N3+1IwX6xeqhR8
 xOJ1UaTXkwoVIkN+uJpSWB58yoDPPUWXtNQ8jTffG+0uGACtiVNxP+xELKQw0xTprzuT
 6R2+w+gPqdf68TAzkSYK4i6TIStRHwSSq3jSme0ZO78hTDEv9Dsy3PLTuWb6tv5hsHaj
 pGE8959qLppmb5jlQitAJ5bgFCqwN2Zyg60dvd14K2ooJzURkjXI8WGsVZVOKWrWaxUG
 5MAQ==
X-Gm-Message-State: AB4q+uHnBJIxjWP/FRZe9ZKzV/LpaqD7ibQkG9ZngEtCvs18aymS+kSG
 d55hqRGYTRFQbY87CjO1D74JPqyMaNFcD4dQ/R3YKoICj5J5kZlf2TeChvGOOyYnQLXuXE4cxYW
 hTEukKARB1B4qv7aDgeljhyWQL1Fh5DFBOCmq/ufXP2MPHa8K5Dn3S7GNtCH4Nl0=
X-Gm-Gg: AZFdTZf0OW30PAl54A5VasKKnban79FZmANsgISqWvhr5ZCPHbtJX+4Lum30RCnqruR
 JY4o+cdAXVDIinCemU9mfpAOy6gWq9zlLo/8Vk2k+PlgYkVP5UTizeUcJhZlViV8kFw7J78kPVB
 h1IDBX46nZl0d+tl80GoG7Y/VpnvP+gUee/iZdJzYxcC/fLYvN+O6Ygr86yFRMpYSU8yuG2rrCH
 V+upe76qRdSzGmR8mX8ar/ts76+Ta0aZG+dw1hEHS0GhrX7f950L0jtq0HcuSmtC8Vi6FVb4pgw
 X1C4qlR4TJMX2deFsSBMFKjQTuLxqmNLzLB6ph3HMlYK11scTypLdk1MVMtyADHfarG46d+7WmA
 oMp/4RvyzzotSWTbgO05+qVmliBqRu65O5U54jywUAkX6uyqPrpjpOv0IPe+uFfvRCjaF+aT/W4
 QRnx/r4sM8A42LAQ==
X-Received: by 2002:a05:6102:50a3:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7db1c67be36mr2272076137.25.1796641134517; 
 Mon, 07 Dec 2026 02:58:54 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7db1c67be36mr2272068137.25.1796641133990; 
 Mon, 07 Dec 2026 02:58:53 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e0bsm24511775f8f.38.2026.12.07.02.58.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:58:53 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH 2/6] linux-user/i386: Use CLAMP() in get_elf_platform()
Date: Mon,  7 Dec 2026 11:58:32 +0100
Message-ID: <20261207105836.99185-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX7hEFyxomY+JK
 LYUIOghJIBVrf/JrwE17L4PvIZ75aU1I0U3RM/xpV4zKMYt0RaSR2whAqYZZ6ouOskwsWADgEcw
 FLvS5pMAIRqBhpbcOswkFzPnTF2UZO0=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16916f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Ogi3QUvTyTQ5qkTVcL4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: NSHPCARQookGViRgBR6FDQHN5EP3TVKy
X-Proofpoint-ORIG-GUID: NSHPCARQookGViRgBR6FDQHN5EP3TVKy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX71HFSIkjVbuU
 XB5tRZs4I4+l0w5ttADqisAYAdMTwGlhAcrnDn5y9NaJtlipsIt2ThQvYFX4T/765tn6bGjMrnK
 UJMQ2Azx2ZKRkxEezeZASkqwcEXB/Yc/7qif4lN0RdJwehKczECyLN+n7+QsA1nJGqlTI/4O2wy
 4i+ZX2AS8XdBw8/06lik+XfNhzNPP/HNmmnS36WiIpxkxyHoisfpkcOJeVBlVC/NdsopEyYtp0q
 UgZfauulTzH5l1/RfKxMha9oGtaE75ycZitok6LfdwbHBwrIzmg6K0AKYapt1JDJPkwwXZPz/mL
 zSytw9Fiej5YfRNBe/DYYyz2LLEx93TKw287dT57HfCy1sIPyXIaziZmveNYwuns/uWT1ml1Dag
 trU42bh/xhTaJKAaWvsyQK6+kWJ4nM7uzAaFCjMIaYrm7EYE5cdn1EN+NxRWZcJEVax8VbfQZSW
 +EXcZE+tgSmMr7rCF4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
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

The following macro calls are exactly equivalent to GLib CLAMP()
macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because 3 <= 6. Prefer CLAMP for clarity.
Convert using the following coccinelle spatch script:

    @@
    expression v, low, high;
    @@
    (
    - MIN(MAX(v, low), high)
    + CLAMP(v, low, high)
    |
    - MAX(MIN(v, high), low)
    + CLAMP(v, low, high)
    )

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 linux-user/i386/elfload.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/linux-user/i386/elfload.c b/linux-user/i386/elfload.c
index 3c8a65e35c53..d7d82b4c4599 100644
--- a/linux-user/i386/elfload.c
+++ b/linux-user/i386/elfload.c
@@ -21,7 +21,7 @@ const char *get_elf_platform(CPUState *cs)
     static const char elf_platform[4][5] = { "i386", "i486", "i586", "i686" };
     int family = object_property_get_int(OBJECT(cs), "family", NULL);
 
-    family = MAX(MIN(family, 6), 3);
+    family = CLAMP(family, 3, 6);
     return elf_platform[family - 3];
 }
 
-- 
2.55.0


