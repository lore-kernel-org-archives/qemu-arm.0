Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F24606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Naai51eX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/sZHtq6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRW-0001xr-40; Mon, 07 Dec 2026 05:59:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRL-0001rO-0l
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWRJ-0006l0-Em
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:26 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ0Ol2875731
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2dx3gpr00hcMq6ohJ8h2Ww4CXKnn6VhXtKDu0ydxHGw=; b=Naai51eXzSinop2P
 +JGRsQm+K+DNP4aKzfZQNN06vHkM9Zgo0q6ayojI5rYf1Ef4Uo6ljU9tPfK8Bi7G
 0+SgANpjqHioAN2BSVrB20GjeiD/0wPJGHu4CBVQYqunorUehh1cJmKhEm//sE6W
 QDZSeu78oxX6DfvDDLqu1vawzdIryBuN7cK9Ce3+EygJMvyHLngtjxnMc5uFXmJF
 EYmnOGfssD1kpSA4h5lWXmB4MA6Zuztus8VWyaA9pCzw5VFFLsqnPvpH46e88+Tc
 7ckWZ3Qn89jRN1DHPI4QdOFDugMVPLsbtt/u/DowiqXySf6FKtYmtNMHm5iHbdLP
 n2qR0Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8913-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:59:24 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7db196d1845so722376137.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641163; x=1797245963; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2dx3gpr00hcMq6ohJ8h2Ww4CXKnn6VhXtKDu0ydxHGw=;
 b=a/sZHtq6xQZn2gSRCFKrfZoJXNdpK+raE3jpSFn8Zw9zEEpjUL6TPtd3T2rvz0MZHd
 peOiYS0NZhpYgr+eiRqGDTf8GXQwGREhMXCW9YhZgsvR6n9s9iJX5tRenL9KpKtziVg8
 V3d0UQW+asE+Y//+lNTCuTKvsXmUqDnzVSUtUxi0qwhoNF5wL5K2Oc6JaI3dhW6TM6Rw
 /1hGCT5cHheULdpehDgIlwHd57o9XW5LiT/3XftNkLphBUkEw6mJIIGNDYZM4UjAur8o
 +rHgpWErGc+fb54663s/iowezwA8G/jssZz8ap+fGYgZ0Ndaep3BrBKqK8qeV0QH+koi
 GVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641163; x=1797245963;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2dx3gpr00hcMq6ohJ8h2Ww4CXKnn6VhXtKDu0ydxHGw=;
 b=TdP7xkwRWhzhLEyDDiEPVCJKThW5FSL6p4NwizDSMPheLwJrAqB2Fh/X0Qs7crssvt
 DPApVoEznGN/2kOpNBgtipps3rbSrHkZwph+arSe+pmlAhRtxgPD4B5gP3IO34kFPsYC
 n1XqwUjdpAyKeJ1ExT7/pe3+0foGwPcMZGo5aR8RbZPIZwMJsRiBhXT9RpZBaw6OJOy+
 RMJMTDwAhyQY21yJmLL8Fe+dO7vOg06hIELIqE0LoqrNJy5cjHyhG8zeGn5gW+9f+PF3
 ZmkBF2E57Bgoa1pkfIBei+UrvAOih+d2mVExZwRWwI9RIjoLS+dc9kBoyTVltHy9Ok6F
 g0Ng==
X-Gm-Message-State: AB4q+uENRZtmxT9D57iBNOhqyOcV2/2GMioq1FoUc82tuyaLsVpF06TN
 P4ujQKE7dL4zj1CACBckvC0zlEnLf56CtvFOCHUuENZS9vCxLqH0W1RXRaSB1Y99TxXT9tYiTrg
 28ETJ0n16iI9BBwh+D4REJFrjGMiXLpdWma1vvJbz5HOpeK3f0nFEKQM=
X-Gm-Gg: AZFdTZdZLmtmkOe2BewPoms7++jve24khwSxCRvxA8v2nuTlkD3QNGn+mSWjmTNeUkm
 aogDM63tuRKdofpJCRpUu2L7I/TgBGu7fZV+gxhS2ZTUegRscXPF65bCqgQ/nmcGCzgAUhA7tpq
 XQ7SkyjT2Xga/KT0fKYTMM33qoKDBJxW5AoaNDutvbP+r9Po1+NE2V/yFZlem3/5Ul36f9XpWlH
 QXrcSKjvs93WOHaS9asgsr7rS7j3jUNjLJ8p5kZMxYJaYyrmaGCgwu4O5jmfXiXZ4zi5Ymv2Nq6
 1EiEhVunZnnrp82VA1wpfAZsIyyaF3WWBnCx6tonAcdgZLvsCyquyDkQjpTHTDgICAw1o4e7eoU
 nNfKubXePZcRr/Fa71CMdlfrChXsElK0I0ra9qdSqlEApUXJwXikkqlaMxoW+au5S/sf38uhpeU
 omiQBdVY+pbo4hTQ==
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id
 ada2fe7eead31-7db21f17201mr1500216137.36.1796641163556; 
 Mon, 07 Dec 2026 02:59:23 -0800 (PST)
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id
 ada2fe7eead31-7db21f17201mr1500207137.36.1796641163108; 
 Mon, 07 Dec 2026 02:59:23 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302edc3sm22636929f8f.32.2026.12.07.02.59.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:22 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH 6/6] target/arm: Use CLAMP() in saturation and scalbn helpers
Date: Mon,  7 Dec 2026 11:58:36 +0100
Message-ID: <20261207105836.99185-7-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXzeHFkWydPqBP
 c32xHksHzMt6E+F3xKwDLxOTIj38bYgTvDH8HMdEqmkPngFpcIAS8dTHfRP+MUGrqTNEH2FAYVW
 1o3PVqc2lBeiCLwL3G9Gu3t+gcpgK+k=
X-Proofpoint-ORIG-GUID: 7NG3urWDTaIWw4___VgyKHMqZ6CjSQjg
X-Proofpoint-GUID: 7NG3urWDTaIWw4___VgyKHMqZ6CjSQjg
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16918c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=eID-cXh5yRvUL0MM_gAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXztYxCnd6G0Mh
 FFA/lCEu7v78NsxNvdeom5tYNKN9p2fr/+M/NPDsTvMHXd6SJypjG7SBeIbcp447UoRbCYdJd2P
 HhgN26meK3ohVMkI/GLOqm8XW5WfmuJMZYvQ8n2hCtnbEGJ/Wpx3PjbBjnShTFLEkkRuS1zNXDm
 XyKRB/C2/DI5yZCV6DiM4rmc9kl7KAZc+IMJFkcABH3PupmjDpNO2XnX8EQCXZNt86/B7+I24ou
 mn6eR3wwDq9jsCKeSU2n6DHXOFU0Tk48KHkhUr6vgQgzEptzgCILysIKb+yHzoGTmHL80Jz6/GO
 1A7btBwh5feR5suTsMLO94WIj5dd+mqU20UONpstvBBIdQdDIxHO5oTViVfvxWgWaFC56HPoizC
 yvFC5cbODyrQisjXmGHQyH/aFNgXOGY1IbuQ1cfPnGP7qOBTsCC88xjZBj6BuaMFSAJrrCxdjVJ
 j98GxIZw7PMUYuye2Dw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following macro calls are exactly equivalent to GLib
CLAMP() macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because the do_ssat_*() operands are
signed in all callers. Prefer CLAMP for clarity. Convert using
the following coccinelle spatch script:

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
 target/arm/tcg/vec_internal.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/target/arm/tcg/vec_internal.h b/target/arm/tcg/vec_internal.h
index 6d9d7c35efa0..ba51f83ed560 100644
--- a/target/arm/tcg/vec_internal.h
+++ b/target/arm/tcg/vec_internal.h
@@ -256,12 +256,12 @@ int16_t do_sqrdmlah_h(int16_t, int16_t, int16_t, bool, bool, uint32_t *);
 int32_t do_sqrdmlah_s(int32_t, int32_t, int32_t, bool, bool, uint32_t *);
 int64_t do_sqrdmlah_d(int64_t, int64_t, int64_t, bool, bool);
 
-#define do_ssat_b(val)  MIN(MAX(val, INT8_MIN), INT8_MAX)
-#define do_ssat_h(val)  MIN(MAX(val, INT16_MIN), INT16_MAX)
-#define do_ssat_s(val)  MIN(MAX(val, INT32_MIN), INT32_MAX)
-#define do_usat_b(val)  MIN(MAX(val, 0), UINT8_MAX)
-#define do_usat_h(val)  MIN(MAX(val, 0), UINT16_MAX)
-#define do_usat_s(val)  MIN(MAX(val, 0), UINT32_MAX)
+#define do_ssat_b(val)  CLAMP(val, INT8_MIN, INT8_MAX)
+#define do_ssat_h(val)  CLAMP(val, INT16_MIN, INT16_MAX)
+#define do_ssat_s(val)  CLAMP(val, INT32_MIN, INT32_MAX)
+#define do_usat_b(val)  CLAMP(val, 0, UINT8_MAX)
+#define do_usat_h(val)  CLAMP(val, 0, UINT16_MAX)
+#define do_usat_s(val)  CLAMP(val, 0, UINT32_MAX)
 
 static inline uint64_t do_urshr(uint64_t x, unsigned sh)
 {
@@ -380,7 +380,7 @@ float64 float64_famin(float64, float64, float_status *);
 
 static inline float64 scalbn_d(float64 a, int64_t b, float_status *s)
 {
-    int b_int = MIN(MAX(b, INT_MIN), INT_MAX);
+    int b_int = CLAMP(b, INT_MIN, INT_MAX);
     return float64_scalbn(a, b_int, s);
 }
 
-- 
2.55.0


