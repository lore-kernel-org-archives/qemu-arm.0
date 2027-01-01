Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00446606A683
	for <qemu-arm@archiver.kernel.org>; Fri,  1 Jan 2027 04:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vtazdAaH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xjTqz-0001Xj-Uo; Thu, 31 Dec 2026 23:02:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjTqx-0001X2-T2
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 23:02:55 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjTqv-0004Dy-34
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 23:02:55 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38a2a394335so11370184eec.1
 for <qemu-arm@nongnu.org>; Thu, 31 Dec 2026 20:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798776171; x=1799380971; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vm+orVPmDqJxPViX04AG1Jw3x2sCH+Mzgo8fPyl4SPI=;
 b=vtazdAaHVanpb6OjnhBrlRFWAOc2ysRNsVbyjVSYaK1zKbs54BN/J5TC6uQli8FmrQ
 w31VqbO01r0MfjSkII4SqmBR/oPX0k1Fz79AuZjRDC07fq2X6mCjZAVVnHze+cOWCw1K
 k2Y0Gkgv0LsB4+DAQ6etwDIhBXVT9F+fH9/NJA/ajFN/uvMHRnGRvO8RK3QwOgwKkluL
 tsNDP9jjX1GNNQ5HQkEP0fnzQ5knrJnjTb7x5xH5D5FMc7ctZiOKKdXe24EC4D/nmnQl
 N21ctAPGhtrNQg+X7Hj2LvlBdhzwwh4yg/5hxm5gnnt1XpxE/IYnBO+JSN9pQK+c/JBE
 9ulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798776171; x=1799380971;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vm+orVPmDqJxPViX04AG1Jw3x2sCH+Mzgo8fPyl4SPI=;
 b=rqvDEbrtD7c/ZsEOqIcxO/r9HkBUvX12wd9pLduFZI7uMsn74fSiIHc5GcZjGCs3B4
 3xQLsNfpeMShhx9te9I302wYjLOnkwzp6QCHua2bkMcpoNZQiMuzmu/eSPDM/zkPAOp8
 pgrf1Wq/5s9lrGjkDJti4jX8OqBB+xwU7+/TSkqyAThE+G5G54nzjtgtiRFvQ1SenRUB
 vZmHcv1Y0l8baTIkBlvao0L3YOsZTWnbxxGL6cmGSayvTMIswkOKXuT3tSkwOQpOdczr
 FVgSALMFPzBgrHhWE+ULS5yV/YOBnwQp77v28BaLGLAvBRFYeTJltnkUNXrBHncokHZO
 /26A==
X-Gm-Message-State: AB4q+uHu59ozCh1duw2fmv+m+HpFJ/YpE73drtffmpl0fxj+4zYzg9Lk
 9YR/riFrY0KGd0m5AImRMFskDqW9UPrsg7DUcgUKn+Q8x1eawjRzKIYG6EydRpFpR7U=
X-Gm-Gg: AZFdTZdXPSnI9vQcPcaIDdFrA7AMph/3RS0LWuDJyp/5ccIHxGPzLRwgexcZGvrLpGm
 CIchoUj6ZNcBM77B3uoEm/hPwt6decBr3BtZD3nHhjZ7GToaRk8JBFl2RT4OnU9dy9O2nOMLdnX
 GXOEXB2Wc+vie6jSMffPt4m55cuHcj4NQIaD1DHeDeTytui/Ii09zngR9PKFRMv3a5MOn0jE3JK
 nn14V2H6pgR5bUQPIwgTyyM2/K4NhlpvlDiMmeVDOTRGW/+r3gLVoRWXtpqAwfo7hRNB8zLh5+m
 fFqASPCyHyZjXi31GNHeQmZfihvy0Ul0/nke0+RnV+3vV0wOJ04mqpxyY2D1u0tjSvoqzQljoTD
 89yuU9oM9u6mBk/RIXYhgTTCUiezLxcsNr5gOqvpNhoSoftlCwsEo9m+EghlBXPWboH+Rv2NAET
 Nz9SxnoL0G0xBd6EyV7ZZmwV19fZNF4IplGKYUoENiNOejJl5qGF5OknATEbFjVeosKMGAszAWn
 Y3fZEen50uIBniwARrdy2/4LM6xb2oYSJdbuTTW5O4bdY7b/p17OL1xB/YkkMreqc1s/a8suoJt
 /EHL5ZAluvXXQldZtHqIXFc/F9KpV2ibrhGkM2VgcsPpttLWjgoQaq0=
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id
 5a478bee46e88-38d15778dfamr38469002eec.12.1798776170991; 
 Thu, 31 Dec 2026 20:02:50 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm103192016eec.15.2026.12.31.20.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 20:02:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Fix GPT_NonSecureOnly test
Date: Fri,  1 Jan 2027 15:02:45 +1100
Message-ID: <20270101040245.948246-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The complex return value is incorrect, as it fails to fill in
the ARMMMUFaultInfo when returning false.

Cc: qemu-stable@nongnu.org
Fixes: ee45f4b4e9e ("target/arm: Implement GPT_NonSecureOnly")
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/ptw.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index df6fb6ec58..868b12d5b6 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -622,11 +622,14 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
         break;
     case 0b1101: /* non-secure only */
         /* aa64_rme_gpc2 was checked in gpccr_write */
-        if (FIELD_EX64(gpccr, GPCCR, NSO)) {
-            return (pspace == ARMSS_NonSecure &&
-                    (ss == ARMSS_NonSecure || ss == ARMSS_Root));
+        if (!FIELD_EX64(gpccr, GPCCR, NSO)) {
+            goto fault_walk;
         }
-        goto fault_walk;
+        if (pspace == ARMSS_NonSecure &&
+            (ss == ARMSS_NonSecure || ss == ARMSS_Root)) {
+            return true;
+        }
+        break;
     default:
         goto fault_walk; /* reserved */
     }
-- 
2.53.0


