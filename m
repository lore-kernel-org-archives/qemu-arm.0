Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40C9606A33F
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Uin7tNK3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jp-0004F6-UG; Thu, 03 Dec 2026 06:12:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j3-0003iH-DH
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:45 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iz-00087b-K3
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:43 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so3055592f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296300; x=1796901100; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hu0cVsiRsNPHS1+G90Pfbmsqyku3yHR75baQAhYJPdY=;
 b=Uin7tNK3KxYAsHhNMRmxz/MYurppM7UnuwzO1ouI5bkttOQm191jWN/lyLcl0pFFct
 +KsMB7kyvPK1stnVnsksCvTXvjg5PzZi1Q3tklEsKKR3D1A9ilw9Yj36BoTMLk9rlsY+
 52qtbjr3076J+Rk5aSvTpLppqFC2wXGevs6T4dXPrFcfAAWAYEwCCI/+2DZGaY5xZFsG
 3c6qEe18HmwLKVYu7hhihnijx2K4WzC7G2PGdbGiQpSahj7pdGkrUIdjCBQLAccMSa3S
 w5a5ZxcxISuU4/HEsKa4faU3wwq9LAu6JxzzHrOYiCT431XxGuFdAT3Yge/46rHnLZZn
 dyLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296300; x=1796901100;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hu0cVsiRsNPHS1+G90Pfbmsqyku3yHR75baQAhYJPdY=;
 b=LNh9AWFLQI2rq6mMyYSD4coSZrZpY7W8iv5PtJWY3ujDeHZkBLebEOTUqBpN5QKBVn
 0O23a8icQdiXdWc+IFynlDGc52nO3Iqam/GbxIeuNJA27Cv+O+KAKQ1Xge80gCgA7s7h
 1uqqQqiMaFQ21Z1InR1y2Pewp/gnJ8H6qXK9Wu7h98DATxwKDND5mF7cX/8CF+kETHTd
 dyC6afX6u6qGJHZFULb81hyuaSwzCLiqwvuB06XVeNSjfHsm28Ko+Eld90KLeuuyZzqC
 d/9yOpI8eI/6J9l3paC2dcFPtHOz4okFBvb8anWZlDgr+DGuuOmHLgXHIeLMem7BH/9f
 qXZA==
X-Gm-Message-State: APuU4Z/cFCz3kLmlRaMh36I/qPuAVvvcIBt6Vx3WpUiDXtE769tWT1kP
 DlaqnyUuYBdXoODmXqvHn1kzaODrEDUgXPB21yYjq9PCPSiV4ryOZ/JRpSx1Xu69pKQnQDjmyYV
 +bHKC
X-Gm-Gg: AZFdTZdXVS19NwTyrQAfetyDIm2Rl+r5caAvqgrUoE0efLu0rKvSodaPffDxnP6YPrO
 2btLS2BeTO8ZcdUCo3yHt/dDlMOXkGyrHYiKAJLX+5RtDAngBH3RsqxfCJA0cPFe8BTbiRzN/g9
 rqr/WyQv9ONwrABMEuPIJZqoHfuYi0AccaFocfYGF++aX7OGWbsa1EUlOuo9OsrDBV7rwci55PV
 ZsMKHc2hL5bdKQ1/zvVY/UJz7Czb29WAee5xlDK0PV3wNDnbPG8bJgki1JonwUmfpgSIxYBBrOQ
 Rqwq+EpwID2Q3KWQBMOf6vDVWjZoY6u8lKHuBafukC3u5u22GlPgK9a6mivn++XvE7oiBZcsA/G
 USB63WxHlX8eIG3n53Koe4mBQCbghNxoJT6PAjwLt03yxUYO/rDQzdJlSgYxob8ioarVO4+nTW2
 4y+9zG/LINou+xq+hdmOMD9TCuLS//vmZSu8AOuPhaD8HwxUv81+iRhBPoXrhwl7VYs0De31UpL
 Z5nxcWLUJdPVnM76Tmi8+pgU/SRKElCdeabPWx/CRkFI7UtGq9CeKvuS99xzkkt9qZ5ixtV9yib
 5+NSHTpRcnI9OUSVX9Gy7oJnMwXxQ5rj8lQoK5AZCmtGaed/uMeEHOFWWEtTOZHO5q6L5LaRthQ
 kyostz38kBzVHoepXAcy9ECr+JqlTUD6QlMlLjA0XPn5x0HzLDN/5mW4=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4b98ac3f6d5mr52823710f8f.48.1796296300122; 
 Thu, 03 Dec 2026 03:11:40 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:39 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 20/77] target/arm: GICv5 cpuif: Implement
 ICV_PPI_CACTIVER<n>_EL1, ICV_PPI_SACTIVER<n>_EL1
Date: Thu,  3 Dec 2026 11:10:21 +0000
Message-ID: <20261203111118.1380524-21-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the redirection of ICC_PPI_CACTIVER<n>_EL1 and
ICC_PPI_SACTIVER<n>_EL1 to the virtual ICV_ versions of these
registers.  The underlying state here is held in
ICH_PPI_ACTIVER<n>_EL2, but the inner-guest facing view has set/clear
semantics.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 38 ++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 075dd069553..fe77dd9f5cf 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -442,20 +442,42 @@ static uint64_t gic_ppi_hmr_read(CPUARMState *env, const ARMCPRegInfo *ri)
     return value;
 }
 
+static uint64_t gic_ppi_active_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    if (gicv5_icv_access(env)) {
+        uint64_t value = env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1];
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        return value;
+    } else {
+        return raw_read(env, ri);
+    }
+}
+
 static void gic_ppi_cactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
-    uint64_t old = raw_read(env, ri);
-    raw_write(env, ri, old & ~value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1] &= ~value;
+    } else {
+        uint64_t old = raw_read(env, ri);
+        raw_write(env, ri, old & ~value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_sactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
-    uint64_t old = raw_read(env, ri);
-    raw_write(env, ri, old | value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_active[ri->opc2 & 1] |= value;
+    } else {
+        uint64_t old = raw_read(env, ri);
+        raw_write(env, ri, old | value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -1043,6 +1065,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[0]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_cactive_write,
     },
     {   .name = "ICC_PPI_CACTIVER1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1050,6 +1073,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[1]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_cactive_write,
     },
     {   .name = "ICC_PPI_SACTIVER0_EL1", .state = ARM_CP_STATE_AA64,
@@ -1057,6 +1081,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[0]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_sactive_write,
     },
     {   .name = "ICC_PPI_SACTIVER1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1064,6 +1089,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ACTIVERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_active[1]),
+        .readfn = gic_ppi_active_read,
         .writefn = gic_ppi_sactive_write,
     },
     {   .name = "ICC_PPI_HMR0_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


