Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8B2606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 18:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jem+FumK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZBGQ-0005cL-Tr; Thu, 03 Dec 2026 13:10:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZBGN-0005bM-Pp
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 13:10:37 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZBGK-0003en-Tw
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 13:10:35 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso125069a12.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 10:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796321431; x=1796926231; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gvhNGFxO56Yxss+ih7TTeL0CzIEmM2F50kYBIJKmMUE=;
 b=Jem+FumK4c7DUP5/1WCAyBwJS5+wDLzZT9bw9bdgCsgmuurbfbkvq/97R59aaf9kUm
 rGWxVccZaF8ftZk2bk5LvDul/ZLus3LYIpch65ADwV5NeF/j+0fL3tIBvZwLwEPhnYYt
 t8YieeSNgMPodCTe5UmoO0dV1xH9NQhnymGgcJzF2P1kMAdmZVGjk26Wzzq1TIf0FkfH
 Sz+9WE7wMdTo22O0EtSoJkCTBAimOdzt/2doGVyGtlWo6HYXYpfLQLtf0AAvhY9oWMEK
 EX+EKAXUkIGrXO8jX9V7Wz4sX5dyqZu8Ginhs9Z6cN5zkHvwXa34vmSyF01d2tekBvmJ
 ch7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321431; x=1796926231;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gvhNGFxO56Yxss+ih7TTeL0CzIEmM2F50kYBIJKmMUE=;
 b=YdJ4r1MKaUexLIT8z820ynrneaitBMAF0cJpfp7/iG46ONNoJ1wMJa/YjEwbb+Jdr5
 E9+E+SJeMvD3MEbgA1vpXZmRe6BIrK0z5Kjmi9x0GRc2StUkoQVRotikPQ0L4eC0dnE2
 IMQCeC63bOaFI5zre6yCjirWbTsHHUjLy78Hc8hjm9QqHjnNAIFR49eRDdUyNV9SYv9s
 ZhNq3tutM0L55npuEUz/w6MeSenn8aN1pJnMCPAHiy2kpStL8G6MdciK4rYiaKw+4FAE
 3M+srhk7ErQHkGAGY9dciG8E8NHZZDN6+WUeRCxnHfstMA9Ha4u/ZeCXTW4afE6ICWdG
 gIwQ==
X-Gm-Message-State: APuU4Z+JpbHmKZ/qMLdvG1mqS5yceiiWr+ILvaeXd+iFd+Az8/KxDwOm
 lmhDIL6wpiGL5pZSUcfo8FH7K9R9Lu1pYddrA2QTn+9VnTYoymhjGOuhWnOmALuBPX8=
X-Gm-Gg: AZFdTZcgeFtT3H5RMpBzUNT2XEmaXW2KO+ty6RNSzydeHMSbyC9SRe1dnX2wWixEO7n
 I7kgHSWi+yk91cuK2eZmB4inxWkEnHuaLlTnat/g6q2SktiQl1JwetDZ9W6+XKbl21jZsEs7vMZ
 5C+N6+YqPe889AMLBpiZXHsjxX5pj7RcwRfP6FiygWWlHr2EmT4lnUsZFxmmw9yAxUbn10bsZoK
 iTlh+r5Xoy8qkv8e/o6zFrDphzvjS464eeMv4MCLzAJBBSKmU1vPe5LkgCuzcm/t7rwh7l9560Z
 N75XFOWtNgClNuTuTV+kpY/FCILmnXFOlqBuNsF1OOHpSH0ungkewnUriXkvzH/aQtssyWkHuUX
 Iah0SnqEIh+kpXzxxEENpDoEgQGKgoSICHSqCSM3s3VWyl250j48+3l/evye/cFrNYPEKDVAc6m
 HPQ5ON8ucCRSScnFQXTb13PgiHYDv//2eYgQxFrrNchWL+yi22Y/43VPw6CJyTjBJJT6RWOMT7S
 dew0kmjc/YQTYCinnVJ5za5fnv+JL0GGJ0yvi1CEGMnHcnZ9P0HUXLj0A48uaiUzEc0VDL6VV9R
 hu9LZqHrV3UZWfrh0s47EvLkwE0+WtV1U9btz952GrPNhYrc4715v8N2GItL
X-Received: by 2002:a17:90a:d446:b0:3b5:cef6:12b5 with SMTP id
 98e67ed59e1d1-3b5cef63313mr2504685a91.66.1796321430909; 
 Thu, 03 Dec 2026 10:10:30 -0800 (PST)
Received: from stoup (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78641bdsm5516907a91.9.2026.12.03.10.10.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:10:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Clear elements of vertical element load first
Date: Thu,  3 Dec 2026 10:10:29 -0800
Message-ID: <20261203181029.239590-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52e.google.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mirror what we do for horizontal loads and clear the lot first,
filling the active elements afterward.  Fixes the clearing of
the tail inactive elements.

Cc: qemu-stable@nongnu.org
Fixes: 7390e0e9ab8 ("target/arm: Implement SME LD1, ST1")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5053
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/sme_helper.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/sme_helper.c b/target/arm/tcg/sme_helper.c
index 5fb629362b..9bbd18fa1f 100644
--- a/target/arm/tcg/sme_helper.c
+++ b/target/arm/tcg/sme_helper.c
@@ -577,8 +577,8 @@ void sme_ld1(CPUARMState *env, void *za, uint64_t *vg,
 
     if (!vertical) {
         memset(za, 0, reg_max);
-    } else if (reg_off) {
-        clr_fn(za, 0, reg_off);
+    } else {
+        clr_fn(za, 0, reg_max);
     }
 
     set_helper_retaddr(ra);
@@ -588,8 +588,6 @@ void sme_ld1(CPUARMState *env, void *za, uint64_t *vg,
         do {
             if ((pg >> (reg_off & 63)) & 1) {
                 host_fn(za, reg_off, host + reg_off);
-            } else if (vertical) {
-                clr_fn(za, reg_off, esize);
             }
             reg_off += esize;
         } while (reg_off <= reg_last && (reg_off & 63));
@@ -618,8 +616,6 @@ void sme_ld1(CPUARMState *env, void *za, uint64_t *vg,
             do {
                 if ((pg >> (reg_off & 63)) & 1) {
                     host_fn(za, reg_off, host + reg_off);
-                } else if (vertical) {
-                    clr_fn(za, reg_off, esize);
                 }
                 reg_off += esize;
             } while (reg_off & 63);
-- 
2.53.0


