Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91494606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1ezWYBG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWKm-0003iJ-3f; Tue, 01 Dec 2026 17:28:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJX-0002gc-1Y
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:10 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001s6-MH
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:05 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so61608105e9.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164012; x=1796768812; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PpJZXZEx+Z499pumZB+AldJYa8pyhuI8DsUTX06+nUM=;
 b=M1ezWYBG1EWXpvR3EHA9A5mJ7at/VX4nVNqoW6N1V4HRYSbqp20SdPD98e4wO89FdR
 CdAGn93auMSfZb4q6WxUAL9cKXpseLMnr5DBBtFBrhyyWkUNnvEiV9pqKM0+wLbN4IO4
 CWGIzE270rWr3Kzc60rHYy1+UpWst/qjZJMSezhbK4IC3ZLT4GctbHFWjWQBetuNcGJD
 R4sKwXIVfOoWY4OAH6JSMjfyhTX3SfWZif6S7Y6RJONNzemr9FIvasHUnAZMko3ZpNDZ
 WV7rTrWZLHpgXC557Eu0pmbJarvLtQL9Na2eFcZMJ2ca/ZfPTJQtam0gD6laPeShgJeT
 2Dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164012; x=1796768812;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PpJZXZEx+Z499pumZB+AldJYa8pyhuI8DsUTX06+nUM=;
 b=KFz4PgtllO253DEf6+tFkWRc2oB4vIOL6lkJCzEFLl/dBzksM7ZSo1ibzRAE5Owtuc
 N9yuCzniEHsFUqwXqkkZHP1Qi6GKWDHiRlDlM+2h25DjtTBW0/dz3OZko822VJYQGP0N
 u3FLfq+t0VbN7+7ZlRdn7ThaQzxBHryNnNqYgasgW9eWoNKeTm/Ngi0IjDQ0SO6znGB1
 Hby3n4l6GjzCIcjT4nPkqoSCFc2ArK9+N2KlqbVtoo6+jyh6n+ZAm8ssCBzhGxceL5k/
 pfDX92/s1swROX1cvGdK0BEhNDtRRGZjnkvIa+Jtgd52QN4S3iUhimcDBlGt7A3ai3/b
 i4LA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0XrLs8rZNPxJ5uSt0eADtG6TTgbDIpApFMFY5vQQkX+1JuO76Wf89i/ktvS3NG/Ssuo9Vopj5kg==@nongnu.org
X-Gm-Message-State: APuU4Z/bHgJBgToXuEda1Rhe1Ai5d8NUJWaZnAgvTjU04O3P3Aw0L1lh
 cjZ8lFxVOEQ2Bd7fBisVgpPAmsbBuwUIB0YvABfR7++vJza15MVNw8nak5bJqQRR4zs=
X-Gm-Gg: AZFdTZeTCJvqkhFHlmvbvX3n7BZsSNiGDaCue4I1LXfhmvbcVrwQT+BwDUvOJ0UzbkA
 WgMQRhck1UFHKW/5kQrilvd28lvUtjO8ss92R34LsAUwmbyGR2QGG02HavkYgwym81wIWIkdYTw
 FVqD/Nk+rFvRIh55jeNKbze9/Sw2EmmXRu1pyUyC0vqy81nXE3Eaoa6hoD75KjpD6tu8zr5zQ2S
 gF3V3Jkf2qamC56jP3YhA5un0I9xyYnPfqcGh8wXEzE6A0XOuGjpOhXSFvle3m4RRhO0DrA5Lkp
 R8KPLVEeweE3XLXuOHI01SqJqu1wishBwCbrZyn2qTcR/98G18AYTlb6WRyuXOZPayruea+N1mN
 Eui2zcVwEAk38wdtRcKK3QGlVtO4zZr/wqktMDJY/4Obg+L+RLcGUJWmSiQs0o5Zd7nWHgpxaWw
 1UXrjY1F/v4yuGaN+7uOtDIhicKZSGz98Ji7BeDukrH+yZB8c811tNVc7/aiDv42CDsbZ0Qoi70
 WFXVDZMnNJPUXYN6ZD/HDP+RdUlG66DGmQcjUEtR3wLP9BU+HZzHSeddX93khVotC+W8TYdnmUl
 xBSLzNnX5I73kCw1W1HOqepCq4ECb5ihdHxYP1tODaMpV6dgguHFKQQY3eI3fE4w/gxVqT1+4rT
 fhD7VWmskDnGoujXnEDgz1RC9EElY42Hx9HYBP6xnnnOBBw==
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr761015415e9.2.1796164011747; 
 Tue, 01 Dec 2026 14:26:51 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:51 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 07/11] target/arm: translate-a64: set BTYPE for b/bl
Date: Tue,  1 Dec 2026 23:25:39 +0100
Message-ID: <20261201222543.49402-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE has BTI on PC-rel branches, add support.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 598349e48e..c883fbf1b0 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1783,6 +1783,36 @@ static inline void gen_check_sp_alignment(DisasContext *s)
      */
 }
 
+static void set_btype_for_b(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (!s->btie) {
+            set_btype(s, 5);
+        } else if (diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else {
+            set_btype(s, 5);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
+static void set_btype_for_bl(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (!s->btie) {
+            set_btype(s, 6);
+        } else if (diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else {
+            set_btype(s, 6);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
 /*
  * The instruction disassembly implemented here matches
  * the instruction encoding classifications in chapter C4
@@ -1793,7 +1823,7 @@ static inline void gen_check_sp_alignment(DisasContext *s)
 
 static bool trans_B(DisasContext *s, arg_i *a)
 {
-    reset_btype(s);
+    set_btype_for_b(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
@@ -1807,7 +1837,7 @@ static bool trans_BL(DisasContext *s, arg_i *a)
     }
     tcg_gen_mov_i64(cpu_reg(s, 30), link);
 
-    reset_btype(s);
+    set_btype_for_bl(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


