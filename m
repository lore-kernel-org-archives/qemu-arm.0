Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E73606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlGupweJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ7e4-0002yy-N3; Thu, 03 Dec 2026 09:18:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4iY-0003UG-21
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:18 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4iU-0006Pk-Ll
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:12 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-386d1859e1cso752313eec.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296269; x=1796901069; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XAN8yQbquiV8nTz/7VRXx1rplfMquE0sQq2NhV2OlQQ=;
 b=XlGupweJcJTNG+gfGH9oBdchij9LdIbR3TlgxafYV3AARnGn0pEGC9ydBtOY8i8JOn
 0EFLwEsTQiiATxbDUGTYZHNvUZgr2dAY9FqhqMx/efjbEerIAMKjX9UwvwopLBgoHJKZ
 /i4y3ipX0dIvoRCyM8/Ap5n1WdiskzUs6RuXrf+kB6lKWVtcuEcfI6TNz4BEQtOv5poB
 1T+xs2MxOsZUWRO0i3O3JoXch2I0nqetM1F9l5FGbOhrcBcil4cKAeQi2aqbJ1uwmMOu
 +HCZFCYXicLQIa17mkNsp+/7DbrK2NyYATBOKD9SzvSpXUI+ekoUwDkAeugfOjB1pD7b
 vlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296269; x=1796901069;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XAN8yQbquiV8nTz/7VRXx1rplfMquE0sQq2NhV2OlQQ=;
 b=X4k1z3IZnz6MADggcoziw+8+WNl8TwXcBNC7Vlk9uLCaul/1vv1hy1mLGAWcp3X0IC
 8rWLr8rmIFjISx8Eckdj8I4A1dyDe7j0okG2y4KamA0bc1QKyU0DCgiLuiiG9D27KonS
 vtNKezcKGYPJdrnhjD+CBsK2N6vNHtzL3E9yiShjp5NPSDGKRLeUmk8Bq79+Ouu9JR7n
 QwPODl9KOg4CYsDPcIycg9WyfvEL6QTGS9b0aihWy9057zl7G3kfAHtdQllZqhUTYofa
 QXYJ9DflND/lchDS2Lr9hI5IHLvQVqiFDTCSXgZAmsbsAPAS5HgfbkqziTNKeIvXqf1p
 qFYQ==
X-Gm-Message-State: APuU4Z86YRNvMO5WJbrGTBJDkC2Vam0SzzjQ8T5w6aANYlupC5At0zqR
 Pqfosh5HPhr0YbBPOPM0DZAm9rsau0dods4IGvysL523fDPOPWu466x/
X-Gm-Gg: AZFdTZdUQ8PLB4s+yyjWcy/0zvm2xz9rVR18eb6cmnBt47YUw7hVuFplCChkZRVenj8
 PBzJqDSiMuKMllAnUzA9RB2uDvpCuPyASW8viH1uwXLIP1WgHIz2o9i+lxZYAy0gaFtTRFkymNm
 bB4tq/4iq4CsvwnSUxL4t17fiq0xoha1wzYw389gLE7R4kTZIyBlpNhWWDUmzXZyaJNiz9/OYJQ
 AZGyXaGXBaKA4z3sYIU0iKUEPqgSzHnQb4qtZV5RIETh0JVBYMi1Jr8UqYmMfZUS1cSppk1JTaW
 hdC1OrDUOwYlZeU1vWYfEyqlcG5kJmhF7j/4eBKFdxB2ePYdqj1M/T9wpCpmkg6oxgFKRQPZjK/
 C4cejaT7D1p+RgNGBMJxHOQF/KdKo1O0DRXO8cCBjV5b3SNXEshPlPoOmwBctg99QiPHE95CNag
 HlAw03R7KWzcppXiXkNMjKHqzPUEbeCAzU9pRJWsBHc0xAb9pHob0UNDaVGlAkVJ2PPrW6Q1lgY
 ZsaEMUMjcH4WQl3fb9uHgHTuL2EFwkBjqmE8RRlBRl1q6nw8cuikLVDuq8ZftqFc/5Rk8JKXnEs
 hMWTcffDGZ6CcuVYTPg47PHpdF7VsvK21edGSfQg9dQ9ZEtUuHM7WbslMQ==
X-Received: by 2002:a05:693c:62c4:b0:385:5ea7:73f with SMTP id
 5a478bee46e88-38742be1856mr1534678eec.7.1796296269004; 
 Thu, 03 Dec 2026 03:11:09 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385646633d0sm219321424eec.3.2026.12.03.03.11.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:08 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR and
 GICR_INMIR0
Date: Thu,  3 Dec 2026 19:11:04 +0800
Message-ID: <20261203111104.3402089-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:18:33 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When GICD_CTLR.DS == 0, Non-secure writes to GICD_INMIR<n> and GICR_INMIR0
cleared Secure Group 0 / Secure Group 1 NMI bits instead of treating them as
WI. Mask Non-secure writes by Group 1 Non-secure bits per Arm IHI 0069H.b
§12.9.18 and §12.11.17.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5094
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gicv3_dist.c   | 7 +++++--
 hw/intc/arm_gicv3_redist.c | 6 +++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/hw/intc/arm_gicv3_dist.c b/hw/intc/arm_gicv3_dist.c
index a7d10ed..daf3836 100644
--- a/hw/intc/arm_gicv3_dist.c
+++ b/hw/intc/arm_gicv3_dist.c
@@ -103,12 +103,15 @@ static void gicd_write_bitmap_reg(GICv3State *s, MemTxAttrs attrs,
      * of its group.
      */
     int irq = offset * 8;
+    uint32_t mask;
+    uint32_t *ptr;
 
     if (irq < GIC_INTERNAL || irq >= s->num_irq) {
         return;
     }
-    val &= mask_group_and_nsacr(s, attrs, maskfn, irq);
-    *gic_bmp_ptr32(bmp, irq) = val;
+    mask = mask_group_and_nsacr(s, attrs, maskfn, irq);
+    ptr = gic_bmp_ptr32(bmp, irq);
+    *ptr = (*ptr & ~mask) | (val & mask);
     gicv3_update(s, irq, 32);
 }
 
diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238f..a35d436 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -38,9 +38,9 @@ static int gicr_ns_access(GICv3CPUState *cs, int irq)
 static void gicr_write_bitmap_reg(GICv3CPUState *cs, MemTxAttrs attrs,
                                   uint32_t *reg, uint32_t val)
 {
-    /* Helper routine to implement writing to a "set" register */
-    val &= mask_group(cs, attrs);
-    *reg = val;
+    /* Helper routine to implement writing to a read/write bitmap register */
+    uint32_t mask = mask_group(cs, attrs);
+    *reg = (*reg & ~mask) | (val & mask);
     gicv3_redist_update(cs);
 }
 
-- 
2.43.0


