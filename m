Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346CD606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gX0ARegq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jS-0003yw-CI; Thu, 03 Dec 2026 06:12:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cG-CC
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4is-00084S-CN
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:37 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so9024197f8f.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296293; x=1796901093; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8JJSfZAGFo9c/K5M3sTC3VKV3AGJQ3OJaBsww4zakD4=;
 b=gX0ARegq/trnRvoKQq2kWynP/ZGvubv8h2rL1BVs6MsgAdGlmhP4tcBR/ZcJwwq2XC
 2qOJ+t8yVgcxudPsItDGMSwT2v2mVL1/xuoyFgYh/1fXo9Mb34XlQaLiEb60J7gRzOyF
 ysjryMnU9WELgLF7ZQBUbrgjKwiqE8Ox1TuCW4taETMR0u910IT4qOP2QDNUhRFbdSBA
 WQzYpa0pPn8CzfxR0Z/3zZjK7XFveahqCVNWwydX5fYsdF6BQwg+mmCGCSDyT/UfUpds
 gE6VDR63P3zjBFgOa5u9rYrLw1Dw3EJ6u5VM0rHDSV6FLNc6XRIZBgKpc1zn286u1/7E
 JqaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296293; x=1796901093;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8JJSfZAGFo9c/K5M3sTC3VKV3AGJQ3OJaBsww4zakD4=;
 b=CDePDxBXr2ThD/n/8HfN6GSytcRWN7gvRZP9t0QPWyWXGPnbFQTS++FSG8EmyLMbNs
 maxBi8lr+vXUvUs9m7k/KN2Repb2TkwCkimX1vx4ZpwKxR2PpqPDjRZTifh71vdzZX9Q
 GeOMWN4o9xSfvW1Hd0mPAdHeE651aPoGfXlt8aRhro4g+2Gg+zoo0V2mLcbVUeoZouYy
 wFoUVs8ZbnfhOIVzMvzoaNqgEDPu2kev6Bs7pV17Q+O1G7OD6YZSXl48HbKDD1lLWh72
 de3LCepJWRG0sxc0g5+kTPWkGycEjWnapT2qSntDUTWGwlRqJhqUQSuQfr1q4TQ68CmD
 bqrA==
X-Gm-Message-State: APuU4Z+/+tmxCn0yRwb7h0PBRJdajEEq6WmphmcLs277firgfPilJ8sK
 nzm9JZ9mBT6jxnAUtvH2dWgXxk4scxSR2gzifRUiINYrEjF/y9tCXwhyYNnizx3mqj40xQxo7G3
 DYAou
X-Gm-Gg: AZFdTZfsNInE1mmwwX/odAYjRTTrEasbq5LZAL9689sn3akXaxcIyxKupQXZrgsZ/qf
 5AzN3d5RyQGT7nI4P5hGsICH/sed9dkFnFYjkoIGB9+ttLmzWz862y2y3U07yItSlC9mJJfPHNH
 G7qI8Whq6nsrdNnPOcozrmqFOYr1vDhNCdElG8qUw58xervc5kYyA27+TLqDEiZ2Rd43PdDAFyX
 SI/RHhmskgt7PwHYREz2tIyyaukiWizXdS0uXKCrMveOnjc/Juq5vlatsk26kDp5kOJDCO6m5M/
 qpV4+3Ojq6xDfcvnXnH31Z+qkb+baTs9xRGP3w6L6ZJi/O6r32WjmY4DjqL7KhkI1V0h4oESPYH
 oeEChh7SX/byg6b8i92DbXykx94cYKBrBUgvmRZ4Ul7ThmHiyylVEgEWghBGBqfJJ8585JjML72
 HIM1qLzJP6Jsxi3gbM9+SVMNEDubI9lg0pq4/0UxZLkMoYuNmA5NWGhWh1m/kWzGYexCswIndq2
 xK2UawAPHFlwSQLmN/EJtC/xtSTXO+iarKV4kxgUwSyMj2VZXg9e+SEox2Kj7qm/4t/SOnmRsSY
 m3z3Sb3j9DFC1CVkkv5TItgeDYfXEKzJcTP7Wjr9u0xPqoodqzmGpqC7/Z6lhukuXZ4VHiaZqYh
 /Vw29Hq1M8a6lGbR5ht8jYj5SgNz96pYI5A==
X-Received: by 2002:adf:e9cb:0:b0:4aa:f018:e063 with SMTP id
 ffacd0b85a97d-4abb225e922mr61663672f8f.24.1796296292988; 
 Thu, 03 Dec 2026 03:11:32 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:32 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 13/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_HVIR<n>_EL2
Date: Thu,  3 Dec 2026 11:10:14 +0000
Message-ID: <20261203111118.1380524-14-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ICH_PPI_HVIR<n>_EL2 registers allow a hypervisor to hide a PPI
from the virtual interrupt domain.  When the bit is set, direct reads
and writes to ICV register fields for that PPI are RAZ/WI.

As we haven't yet implemented the ICV accesses, all we need to
implement here is the cpreg and its backing storage.  We will then be
able to test the DVI bits in the functions that add ICV read and
write handling. We give the register a writefn because eventually
it will need to trigger a recalculation of the virtual PPI HPPI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  1 +
 target/arm/tcg/gicv5-cpuif.c | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 6db66c67362..90768300d55 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -602,6 +602,7 @@ typedef struct CPUArchState {
         uint64_t ich_apr_el2;
         uint64_t ich_vctlr_el2;
         uint64_t ich_vmcr_el2;
+        uint64_t ich_ppi_hvi[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 89b50cf1165..e012bd76897 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -493,6 +493,12 @@ static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     raw_write(env, ri, value);
 }
 
+static void gic_ich_ppi_hvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                  uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
@@ -1002,6 +1008,22 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .writefn = gic_icc_pcr_el1_write,
         .resetfn = gic_icc_pcr_el1_reset,
     },
+    {   .name = "ICH_PPI_HVIR0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 7, .opc2 = 0,
+        .access = PL2_RW, .type =  ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xc00,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_hvi[0]),
+        .writefn = gic_ich_ppi_hvi_write,
+    },
+    {   .name = "ICH_PPI_HVIR1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 7, .opc2 = 1,
+        .access = PL2_RW, .type =  ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xc00,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_hvi[1]),
+        .writefn = gic_ich_ppi_hvi_write,
+    },
     {   .name = "ICH_APR_EL2", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 8, .opc2 = 4,
         .access = PL2_RW, .type = ARM_CP_NO_RAW,
-- 
2.43.0


