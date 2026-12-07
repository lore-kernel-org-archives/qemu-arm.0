Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3A3606A322
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EM4VklUn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3FWHggx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRV-0001wz-DF; Mon, 07 Dec 2026 05:59:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRE-0001q3-UN
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRD-0006BV-9Q
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:20 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AriNj3839706
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QL/XaCywRO49E6Tm66T6G3YxPTw/9TKe5qMQF0f25vk=; b=EM4VklUnnaN8ikFA
 ZUCwHRCiE7CG7dDKRuGrL+8k3IoxegzuDOxX1L4vYHBj6qOg6j1n1fT22TwjV4Vk
 DG9PgR/2tQ0947+0AYsldco52nv9doBWmLjxpZlch9KFOkSPl9mqx8N6Z3xxEYqX
 jdUQK4eAC1jpsF3TsqjgzIh4P9i8LlK6gXNimmrsT1jYsdVj+NSFBGS4Y0R3OL7Q
 4AUVTK5vzuCkCe59Y6oPLycM3SQJzFxRjg6WRqtZk/OdEnisqkKGc6VOQHIV7bn9
 9X9t2s32paoBcB/xURRlE7g0zY4GbdGcCuSl4aVKO+ppVKuhLPF0pm/jWzMSakf8
 v8fcdA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew80n0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:59:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9496ff065bcso352898085a.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641157; x=1797245957; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QL/XaCywRO49E6Tm66T6G3YxPTw/9TKe5qMQF0f25vk=;
 b=N3FWHggx9xUUp2ULvbzNUaBkVcRhWe0gouLUOGBB/ZrYg8w5tVTZwAfXCX0m9FhBIF
 Sn2EzsilB2inomyJZcpBTl+kedHrWbyqZBluy9KEn+ZcNoaq8ab8/NJmR9TiRzeXMkH2
 rICuCqstaasDSDPKlss7NSbfhevpgSuwieH+xRSbOHmCJaxwNqeyGB+iAR3GiTw46EVg
 wWNDO9qOxaD/ATFr7CFlMwanSRjSEb9byC9I99XF/CYdTGWzCnYfOFDn8x41xSmQhLVR
 tMn+kfwq8YFyudBKdQcg3Mkz0YODXNkwnoJlmX9bXUJhjN480/0DOP4J2ErgmsAM1BFk
 RvfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641157; x=1797245957;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QL/XaCywRO49E6Tm66T6G3YxPTw/9TKe5qMQF0f25vk=;
 b=TKxz/v5gsIxTfAAjPVlvxvMTXX61Qm0cELU97gdKfB2EvVfK6a3YVsWSN74LDKjaIN
 mgNVFpxzLaqiGW+t5o+o6lt2lI7Kk+TReqALOYxk1V31jn3OgvKXF4WOmqgsrMkBqK63
 R1pCF4LavRxBXcTv3ULbSWUpb8YRHK4vBV+TbE5LYedCXLLIlRaevaBq6vORfxPBJJLc
 GMRnkVMZEM7MCi6Vj4cQY9vMx+766NVbU9WtqiJyG12dvVWFdfXZKwO4yzNuDFoYuVRD
 F0qeZjstC6OBbB4EmecgWvPF2UiTpzHXfO0zWCovMirkdE21005opcRhhZTKmKpP6VFy
 MsPw==
X-Gm-Message-State: APuU4Z+5236Yn2LJHao1Ojdlt+Bu79fC9RrczPvlvfCJ0iP+W0jCS1w/
 Q0pT6JPuEmRJ1VLjPUAuL348YsKUXbC82GZMxqJlhA5ym8yZwaNr3gCL+D8t6766fUifgen7V4l
 ay2vp1vt8pHgSXgqa0r93qpSOjeDRks7DiBLKtqTc4gdf2EX5qmV5jf8=
X-Gm-Gg: AZFdTZdBAByAi7aJwEj346IbfvTiLtC1Kc7ZDYTqgPo659MjNAWBis2fem45XpFyKW4
 EloGB/kbkRg4psfLU95Xi1VfCg61r5veZHvXzsJmsZwJdaVudn+5/YqfY+SX+HmkfvGda9kKEoY
 /kx5CpXp2sph98y2geGVnkgDtRImZq6Pvx0YfNcFPf/vXGmaOPKKqVOM5AruB/aDzs4zvyWofSP
 QduS1RLhMVLaQkmRUleH/z4g75LsEAXU+kIZwPhAGWNRtaQhtd1u9surlhnym+petKcrrdvS0/4
 AMaFFeBf6qTCjT2IvsXyB8iIuGKNHjwNRXHuUJoMJgT9+pVtADVy0HDAkiDVwiwmlqF/Cw4CWLP
 49P6XlPn2VbNlzd7pM3OT26nym1p8/yfJ4b3N9lm+wxsE6MGJpGcuM2Zi5mMm0WxIW/rv1sJ5IE
 UA7xrh1e5JJg037Q==
X-Received: by 2002:a05:620a:4407:b0:949:7792:1106 with SMTP id
 af79cd13be357-94a8268d7e0mr1404923785a.1.1796641156687; 
 Mon, 07 Dec 2026 02:59:16 -0800 (PST)
X-Received: by 2002:a05:620a:4407:b0:949:7792:1106 with SMTP id
 af79cd13be357-94a8268d7e0mr1404922385a.1.1796641156192; 
 Mon, 07 Dec 2026 02:59:16 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm232579445e9.15.2026.12.07.02.59.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:15 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PATCH 5/6] hw/pci-host/astro: Use CLAMP() for map route
Date: Mon,  7 Dec 2026 11:58:35 +0100
Message-ID: <20261207105836.99185-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX2bqsocbbusNa
 9ZtFPA5oU2ZFEtWnzTWZymDGPQcn02uodMfU65pU7oOY7zzYAuAQnrnLTexrRrgQ2Z1gi6Rck6r
 T1UlmO4kA+Se2HRu5ERY24F4cfNOBzDqj+a3NI8Fl9u1JCgtOd/1C5FaSHts8mSNTeRWLbwQcmW
 qhN3ScEURfaV0D3HjKocFKUEeqObTpbSVk7601pg4Z1EYULVw+VvfMd8g76GGyv6E5rnpv10285
 QX3gUOrG/jDQPLelhWiw+jFloAXGvLZWIj5DyFzrDa9CAb4XNRf1Uu+C52Vue31R6B0ymvcRc1F
 24b5srSj4D1aY4lkiWmRzzse72EAGZcp8KWOxNTwKvXjxCUbHS5z4CrZHXiew+VlQqQQ6j7Tt39
 ZQ34Mq68l+qbk9z3AzpCu2Wgd5vWpd3ak9Fr1giQFgennr74w7OVkn09eofa5dA11o+kALb1Smp
 PsijgQZ6wJ3H1Kl4mGg==
X-Proofpoint-ORIG-GUID: 1mdPholdZyAFpIgjcBEoQ1mpYLIN91dc
X-Proofpoint-GUID: 1mdPholdZyAFpIgjcBEoQ1mpYLIN91dc
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b169185 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=3ybhIIogXaRh9sd1vHAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX32wbnfnHLUrn
 zEQ9ozjZyoEol7+eS5NEErEK7tu3FYKcEXZJWn7KULLpPPABgzm//66ZRJZBqKCoDQ0Q8TA3pmB
 WoAmTdk5981couH4jdsJPvwMME9Ii1w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following macro calls are exactly equivalent to GLib CLAMP()
macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because the constant bounds are ordered.
Prefer CLAMP for clarity. Convert using the following coccinelle
spatch script:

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
 hw/pci-host/astro.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/astro.c b/hw/pci-host/astro.c
index c688418dedab..8bd0b0dd184d 100644
--- a/hw/pci-host/astro.c
+++ b/hw/pci-host/astro.c
@@ -564,7 +564,7 @@ static void adjust_LMMIO_mapping(AstroState *s)
 
     /* read LMMIO distributed route and calculate size */
     map_route = s->ioc_ranges[(0x370 - 0x300) / 8] >> 58;
-    map_route = MIN(MAX(map_route, 20), 23);
+    map_route = CLAMP(map_route, 20, 23);
 
     /* calculate size of each mapping, sum of all is 8-64 MB */
     map_size  = 1ULL << map_route;
@@ -697,7 +697,7 @@ static void adjust_GMMIO_mapping(AstroState *s)
     s->ioc_ranges[(0x378 - 0x300) / 8] = map_addr | map_enabled;
 
     map_route = s->ioc_ranges[(0x388 - 0x300) / 8] >> 58; /* GMMIO_DIST_ROUTE */
-    map_route = MIN(MAX(map_route, 29), 33); /* between 4-16 GB total */
+    map_route = CLAMP(map_route, 29, 33); /* between 4-16 GB total */
     map_size  = 1ULL << map_route;      /* size of each mapping */
     align_mask = ~(map_size - 1);
 
-- 
2.55.0


