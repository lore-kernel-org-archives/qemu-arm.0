Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E2D606A330
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 17:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0s0mHdb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZXAD-0006QM-K5; Fri, 04 Dec 2026 12:33:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA6-0006P6-TW
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 12:33:36 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA5-0003S3-5W
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 12:33:34 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-18818daa3e7so1409500c88.0
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405612; x=1797010412; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FBIHPQN++H/Vx96w5+wpYCJxQr6uxcfWYIoIhUVjbas=;
 b=Z0s0mHdbt/GAIlUfEJSonPNdrCZ0pqBIGUwk2LzOIHnHlyyACKbwZ68b/K/qfyaFwS
 Ohn3ep4TNMpHzB3UtQ6t+GCplsKmZ7yHY32Pmw1e5aPSeUhgi3rYwuhN1ptvCYwCtbpl
 thS2HHNYixVi0BIU30F0eUJI2xXhSxroM2NEqUuT+DzZFea1SZLnS6xOP0tWQrC7Xsz4
 V0TXMEdz6zJkMSoR23QfrYlwUlH3LwhpbQShZt3r1hdKs74KpCvKCrkUoaaTUR4XP+Bd
 YxtE82z7kb6O5Bls9lyKQuoJLNZ/T58cYqeHHCpxPSCihTxs8RhC/yGO6GrQ0+Kiaxuz
 XsHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405612; x=1797010412;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FBIHPQN++H/Vx96w5+wpYCJxQr6uxcfWYIoIhUVjbas=;
 b=fUMnfclWbbqNPAT6lfhzgqTjaFmtAh09Mj79HHCdxdybgL+ZjMD9qQYAY8alpYP0Eq
 3F5EyD/+8oVVDLXM5UhAU6Fiw+gG0UC7aNE6oEpwfAxiljrEyAZo8ljxQhvLIpew6yjP
 lyAmeGS0hsN2RbYcR1jp6Kfj9JxosdWlXggSqFZuc6J2GXUj7DZB94TfO43kxatqCOH4
 fuvj5F3ijBFug5g/Fss/KKSnuJN321fNgdIOCEwbl7I0THv+of2hCNHaYFAOuzlrLOTo
 qgtb1bYoKjQTmgszSLCc0SFzz8SId52ND5lTuyyPqPjwuvGcA6H0oa4YnsPrMKMsAtG4
 LLJQ==
X-Gm-Message-State: APuU4Z9Nih1aWH1eEdx+y2beQ4vgQG2CSPZ4ueN+LJqXOBLGMiBs3EDu
 yuOAOIjDhX7Zvs8JkACs0PC0WSIqKr2b2lZ0LCoFhh3HN9Ba6oSL2ZhV
X-Gm-Gg: AZFdTZcD8zOW2A66zz1OD0RV5z+Z0Tvp02E0dgUgSZrGaa6/otpVxapot3+vtvyVOst
 cTyZ1iJl0jyOocRsICRkbrNx/NX5mWT29t1ZKWaEKWRplfK3aKEayQ3c5TZHYgTqh04b8IPSiwu
 A9A44qGlXDJzZOL5vnPgzPxCkp+Lp+OGtCRpk32lXtBM8y7LU49UQxpLhHwsQS5+V9QZzco4oTO
 aAQaVFdtjPhMXvRsqIP841T/lRHqXBdfI8dpIa967xJlO9kKvJ/GU7ayNfPlQIGdtWKffimQ/Lc
 0HOAJTH+vNPzUbZda8mZelH3J+Z/Sb1SksgK4dR4M1QIXu3tSKEDeO1NzSk757Ix5qxClScR7FK
 mYHC92v3uZTb07W/VfVTXWjrZ3db9+5TMOZjksgMezgvx3P96jDSQULa+8Hh32uacpXt/rBWsHE
 3MmA+YgHw1cqgY1ZK7cj2GZUMtmz2Rs5TXqSrdotlEI7Y3IliTSxfrHxk+lcd2j9xfcG3I/2oLc
 PtgLXreu6Gznk/uD8gybU+inzlFUJlY2nlW2r/9kl9BMIzfOoioqFShVI62GIrUMj/9Ibwn4Z1U
 QB3a6fzKeCp+F/9Dr7fXKfaBBhbCa1Bfhl64PR+MGnIqU2uddDofDx/MpvyDpg==
X-Received: by 2002:a05:7022:3b82:b0:1b5:aa3f:5eda with SMTP id
 a92af1059eb24-1b5d70f2a52mr2501477c88.13.1796405611557; 
 Fri, 04 Dec 2026 09:33:31 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm8776562c88.1.2026.12.04.09.33.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:31 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2 1/2] target/arm: Move TLBI RIPAS2{,
 L}E1OS to tlbirange_reginfo[]
Date: Sat,  5 Dec 2026 01:33:24 +0800
Message-ID: <20261204173325.2007500-2-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204173325.2007500-1-boxzxd@gmail.com>
References: <20261204173325.2007500-1-boxzxd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1236.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS (and their nXS variants) are
range-based TLB invalidation instructions defined by FEAT_TLBIRANGE,
not FEAT_TLBIOS alone. Placing them in tlbios_reginfo[] exposed them
on CPUs implementing FEAT_TLBIOS without FEAT_TLBIRANGE.

Move both definitions from tlbios_reginfo[] into tlbirange_reginfo[].

Fixes: 7113d618505b ("target/arm: Add support for FEAT_TLBIOS")
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/tlb-insns.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57788..1ebc73d931 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -1106,10 +1106,16 @@ static const ARMCPRegInfo tlbirange_reginfo[] = {
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 2,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
+      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_RIPAS2LE1", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 6,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
+      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
    { .name = "TLBI_RVAE2OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 5, .opc2 = 1,
       .access = PL2_W,
@@ -1220,15 +1226,9 @@ static const ARMCPRegInfo tlbios_reginfo[] = {
     { .name = "TLBI_IPAS2E1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 0,
       .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_IPAS2LE1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 4,
       .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_ALLE3OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 6, .crn = 8, .crm = 1, .opc2 = 0,
       .access = PL3_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
-- 
2.43.0


