Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD03606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y532iAJy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhiWOu/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKL6-0001L6-0F; Thu, 17 Dec 2026 17:52:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeJ3v-000862-5B
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:31:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeJ3s-0000qp-UY
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:30:54 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJiI753517177
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 21:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=KEGksCtVk42fHdK+kpCAJp
 f3BW0X4N82zH1K/yAFXU4=; b=Y532iAJytpZ87oTAMpge0LQQOdc78xKDGCw2vl
 fAxpMnwPv7ZPjrkhYQxqQhCJ5K4IU4JkypQIA5+MiRq1Uk7fx5qJmFU9bAWNK+bW
 mdBmjSEA4TxCKGrtt60UGSEFpEXvME5wEysiDhD6AodeZiNBZT0OlnINaV30WDjo
 9ljkh82vB5hGajIRKWZb9e6Xm9zOBrveAbM+YbT6fGbOfwTBKoWKIZhzs335GkX9
 uRlIqoPv3ujcIgf7ye3CCb1AgUm8cjVDgPn2/2SEILXwq8mEsRevhVKBfEtLnGIx
 wr2xFSyA57cB6hsiC5rJ7CcMkElR+49BuvlEnAN6gdeM31Dw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hrgbs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 21:30:46 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7db39149cc5so161664137.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797543045; x=1798147845; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KEGksCtVk42fHdK+kpCAJpf3BW0X4N82zH1K/yAFXU4=;
 b=IhiWOu/lpEO+20FfOqY52WUHgSTHING8iLYCve9UM+1XP67jB9mEcvO7bqTC1pqacz
 iZGV9ewl8GtmmeE6WCII94sl3SR69DT1U0y+InbqHZJZzqVe1mGm47bko7OtnqusbEFo
 WZ+fWfijt/TRb3n8bS4zLn1J8xMqo/UWCpbn/GWZPJpoat4MsKCUEmfMNYSH3Mjv8a02
 0B4D5kyjxgulKs8wRC0j9Gdrk/s32g+drphgvng3uTtjp94bC4SPPoNA/toACfnacibF
 OqO8uHjKfBRM5W1TOcBuaIbsuvMckd5/X6e12ZjgebnH+NO21EBXyPUEegaoidEVuBa8
 FmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543045; x=1798147845;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KEGksCtVk42fHdK+kpCAJpf3BW0X4N82zH1K/yAFXU4=;
 b=ovYrVE85kKC8xBzBPIc9EpVXGjuLMS6INvhs0TOXc5wfUxiIAraqsqmLvyKC7HB43b
 AZMbEXhKXgcZsfJ45TQ0o9/Y5RZtRMlUQe3uiCQVAuDtwuGBE+PZDuvGdFDlIARrwPVf
 1hHmpIf6PxmtPyso+B+qXsBbIAvWR9N0hypRPczdgxp2UuUd68OugPub08PEKvm3PWZU
 47uYfE57mP5xU/LKhjpUuxiH9OQkZyWm3+Qgq7Zc6uVr9MWjcN4yg/eCJG/DY21ta97M
 LVf1TaJMu02pUgzgM7rNqzHkbm8CQNJBzB2DQjkaM/JWWoJlctcNooIAuJVRp4OZCy9m
 3dCA==
X-Forwarded-Encrypted: i=1;
 AL+hErGwYf4S/2Gy9NkFneHnPkLsecUeKG5IzKvyTV3WUYIuOskhqNFAetNmY7cDrJXQA9n8QSWkNI15CQ==@nongnu.org
X-Gm-Message-State: AB4q+uGGdHlXu4PrZ+TgtoisEyxRuhTjl+7cO5Rjgy3zUjuvBoXkIL2E
 Q6WZ7uN/om0+Nuh+wsO7N28wFy7kmOcvifO3ahTxx2zC7T+CGjObLxI3sid3rC+wlzm6xytRr9o
 V5l0J7UydHWjd/65xzSLu+z7l5XPE6t9s+pAq7dggvFRsW5DpX/WQQ1A=
X-Gm-Gg: AZFdTZcaHcMkZjieAW+tr1kyfxHFTFeO5TnmSPM9x+wCzPexGSJsYlrodSLTW1bUm9m
 0W4UmU4uhC6yXN1kaQA/9atzC9QjRlnUudJY7W0DBL9hijiI+ZW3EM/oW4xBGH5DB1P0ychm3k4
 6Q0K9u/YDkp/bj2QeqkghzhYR+DQIQX04HX2tFzeUvgyfe2MzktaoaUygaQO7ovM/9DMwug44d+
 PY02ZuUbmN2a1PCJColKMMQFB8RaFb7SnHOzR4Yb+Lrr5RbJbEqu4cQWepjWuCjDQokHrQdVCg1
 SDcWJFd+6uwOfBueqLqqlBl5gXb59GpVopU5stT1GNDGKDZ/Lb/JXQmMPS/NsjW7XDhBuJGm0Mz
 cO8FtpVvoRGUKJKTtSrJrzEhQFORZc8wt3QoRttxY25CsbNCUFaWH3hdMXOsFpg9bwUKZIcxlBm
 +Pi0JEBZGZk5K/ub4sRbHWV55L
X-Received: by 2002:a05:6102:2c82:b0:7dd:7711:6fe5 with SMTP id
 ada2fe7eead31-7dd7cf8e3dbmr72875137.15.1797543044922; 
 Thu, 17 Dec 2026 13:30:44 -0800 (PST)
X-Received: by 2002:a05:6102:2c82:b0:7dd:7711:6fe5 with SMTP id
 ada2fe7eead31-7dd7cf8e3dbmr72863137.15.1797543044472; 
 Thu, 17 Dec 2026 13:30:44 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eca70db00bsm4671789f8f.1.2026.12.17.13.30.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 13:30:43 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Jackson Donaldson <jcksn@duck.com>, qemu-arm@nongnu.org,
 Jackson Donaldson <jackson88044@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/misc/max78000_gcr: Reset AES from GCR_RST1 bit 10,
 not GCR_RST0
Date: Thu, 17 Dec 2026 22:30:42 +0100
Message-ID: <20261217213042.71180-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b245486 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=syx7nHGNRCgMVOiDctgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: UpcJTTFSG69-K5waLC9d0-7X63PVlxOL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NSBTYWx0ZWRfX7ISzZ8MA0axU
 Ddl9+xouSIwDxvSVQuZL8Pt3oNbSXv/s3+rjWO6PfRbMvFzdtbytl05SGQfmhjVNnQH3s939O8q
 4x2HyK/9TTrf0hY7z4zYEjmaJE9o8VisC8ZMyifAMdvTV+w6Ok4FOLao5Px9QpegueKCo3GVapL
 9h3yT3byY30NVlb0xKwQY2E3aBl1O7/DlRzCDl2i09rE9i0AUzlZ08J+jxspO3xGONm5mjLHv5u
 Ffv/4YUe8IhULi9R70C3vDxx5tWkmtTV/sI7p+XGVZ++jdwVQPe4MaHzprRxPWw5+DmowP8pwYP
 vbv38f7CfVAfl5Ql1JYbO/EaFP6TpnGVjvGDwo/ALQkorZJcQZRYB0LEqnkSsme2i7faEejhV9z
 ErPs4JUM1/3svVX6juC2L7I//xUQZ3ESTOn9ZaG0AagxBoepqh35D6v7w1qFxBJq9dy7sOOy47i
 /aWX/ujoK8ojFtiVXww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NSBTYWx0ZWRfX2oUBiMTmKIjz
 tENKcUofDdop1xfeKgIklzqXcuxJnrIhnlysb704rd9S4+2SZndbzuYcwTa5U6Bejb3tLUylapk
 QSh0sVxv4xJixFhEok9ID0s/HRp8oT8=
X-Proofpoint-GUID: UpcJTTFSG69-K5waLC9d0-7X63PVlxOL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170085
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AES block reset is GCR_RST1 bit 10 in the MAX78000 user guide
(section 4.5.1 and the GCR_RST1 register table), not a GCR_RST0 bit.
Bit 10 of GCR_RST0 is not defined, so writing it must not reset the
AES. Move the aes-reset pulse from the RST0 write path to the RST1
one. AES_RESET already has the RST1 bit value.

Fixes: 33dfff7e3405 ("MAX78000: AES implementation")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/max78000_gcr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/misc/max78000_gcr.c b/hw/misc/max78000_gcr.c
index e8dc59373294..6ea70f4d7fa7 100644
--- a/hw/misc/max78000_gcr.c
+++ b/hw/misc/max78000_gcr.c
@@ -162,9 +162,6 @@ static void max78000_gcr_write(void *opaque, hwaddr addr,
         if (val & TRNG_RESET) {
             device_cold_reset(s->trng);
         }
-        if (val & AES_RESET) {
-            device_cold_reset(s->aes);
-        }
         /* TODO: As other devices are implemented, add them here */
         break;
 
@@ -212,6 +209,9 @@ static void max78000_gcr_write(void *opaque, hwaddr addr,
         break;
 
     case RST1:
+        if (val & AES_RESET) {
+            device_cold_reset(s->aes);
+        }
         /* TODO: As other devices are implemented, add them here */
         s->rst1 = val;
         break;
-- 
2.55.0


