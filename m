Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EA2606A31A
	for <qemu-arm@archiver.kernel.org>; Sun, 20 Dec 2026 03:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTvOGxdO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xf7UD-0003Fy-Kn; Sat, 19 Dec 2026 22:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7U9-0003ES-TV
 for qemu-arm@nongnu.org; Sat, 19 Dec 2026 22:21:22 -0500
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7U8-0002Lu-2z
 for qemu-arm@nongnu.org; Sat, 19 Dec 2026 22:21:21 -0500
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so2442143c88.0
 for <qemu-arm@nongnu.org>; Sat, 19 Dec 2026 19:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797736879; x=1798341679; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EtwVq8THXUm9ADtsVDLs+/e/1eqanfLGzReI2ps4AyY=;
 b=wTvOGxdOQCXg4HOzAW0WiRxZLd467V2H6arnU2mfieYYai9jb1QfC8yNmtc1qXxF//
 nwAYAcABGocmtisUJg9DSCoGEvHtZfJ5xvXwPL47Sp194WKls7lEXMMXbMXCC8ol1YLr
 ygCmzoSHYEwkv/WUA7NCdFeXxk3WeseoQ8QzDlFrtqmhSDkj8dsTxjqNuzwAdJQh9e9W
 1kKMptyqLKMA9oY48dHpEsupczg4LUInrIbz/3mnbCaPiLA7hMyUB4rqP1MUUk/uU+r7
 ASoMvlDRHcIZ5qQ0uIiA1reCRe9ZA1uUBZveCgObUjV7N4LeSqW8BZ7iwte0RyL/6v6L
 UfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797736879; x=1798341679;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EtwVq8THXUm9ADtsVDLs+/e/1eqanfLGzReI2ps4AyY=;
 b=EIAvyURyQMUTIqKfmpsgkUtvsU3EpvQnRcGghZS86OekqpPJaZUNTxf7T8L42XbMf0
 H3EwYKBBTxXqc0/fNzyqUV7Psckzf14fg2pmYeR+c1aPuFWzGylqt6CgP9MdOA5BQEUF
 s503TEwLL3kDIPeumP63tUKfoE6Nd8RqdXBsGn9dXPDH0QWtKr7tL8hG1klYQafepHl/
 wZb9thOXa2ZlEPfd/KaR0HgKvk2oouVY6TUH3rZhuB1JyznEWwHnivZOuJnRZFVKK38S
 X/mRfiKeRrH5o1f17ayOwRKinH8yUGffpb9S+eLB3/Ll3gm14TezeWCuIIYsATFt5qYu
 8YJg==
X-Gm-Message-State: AB4q+uHj+ZX5+rNIVH7rWtN3oR/QLvhErMvN2tp+KMZcUNbkcDqzmcO3
 zEp2K9dkJKymUKYhXmyQWn3DvRl1zfuB5kRanGxM7/CedcbPLGTzHfie
X-Gm-Gg: AZFdTZdKkdNGTNAUuI6Lk/l7HG3Q4w8BEhlJE5bCmCPfaNY1VwZVzLLGkeeGESxUy5x
 Mrae43+3aOEWm83MsDTgxGgv/Kf1WesIpdqRU3+RwJb84xmvpbVlZqHMt6p9EIK6fsXCNqlEVY2
 N6hmAoy4hID6rvhjHovW/bmvjAbmu5MAP2DEKFEo+5D4q9cCQwDt7nd13xGe7wTqha/NzxnJ8Lj
 8bZRcIt9odRKpHyi0qd6j2YDBhPbmyz7hjafbboHUQu9u6BJhEWhU915Bs6X3Z6cOzpF1Tt7WIy
 Rv3DnRqeGGuA1ZJv/VRL8D0D7yElcOaFiX9jNTfSzoJAfwqR1tIXUfdeUeljR8/Z4sZKgnF/9h+
 GExhaYAXyIgiRfpP3vYorMVsND+8yzyl7aKY8mTilB1Ci2LgO30nLVKOEQMzwushFhrpudN2IVI
 8CHQb7/dTuXhOApas8Pv6WDBjLzrhF/sG4DFff+05gbEW9Ethu4Hy/vOSVmRaq9dXyupyTT8jI2
 anWlZGm2dkdrma5Gb3l7TuF5InMtwY2fU/mg7D/LX8F+EDBinBUaIG4hO6IuYpInilotcyMvvGM
 3A8Zvq8lY3GufyblCVnQim3ReLCENaBSg28VSzAC4QPgG8VyZlLPkDwvwwagSdWEBu6DN3Gk6+E
 C5VY/HzY=
X-Received: by 2002:a05:7022:b052:20b0:1b6:2c3a:ad13 with SMTP id
 a92af1059eb24-1c1c2a74b79mr3217796c88.12.1797736878505; 
 Sat, 19 Dec 2026 19:21:18 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c49572fea9sm498822c88.4.2026.12.19.19.21.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 19:21:18 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: [PATCH] target/arm: Read MDCR_EL2.{HPMN,
 HPME} directly in pmu_counter_enabled()
Date: Sun, 20 Dec 2026 11:21:14 +0800
Message-ID: <20261220032114.3591870-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1233;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmu_counter_enabled() reads MDCR_EL2.HPMN and MDCR_EL2.HPME via
arm_mdcr_el2_eff(env), which returns 0 whenever EL2 is disabled in the
current Security state (for example Secure EL3 with SCR_EL3.NS == 0 and
SCR_EL3.EEL2 == 0). Because arm_feature(env, ARM_FEATURE_EL2) is still
true, hpmn becomes 0 and all programmable event counters fall into the
else branch checking 0 & MDCR_HPME, freezing all 31 programmable PMU
counters.

Per Arm DDI 0487, MDCR_EL2.HPMN and MDCR_EL2.HPME still apply when EL2
is implemented even if EL2 is disabled in the current Security state
(matching pmevcntr_is_64_bit() in the same file). Read MDCR_HPMN and
MDCR_HPME directly from env->cp15.mdcr_el2 when ARM_FEATURE_EL2 is
present.

Fixes: 59dd089cf9e4 ("target/arm: factor MDCR_EL2 common handling")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5229
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/cpregs-pmu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/target/arm/cpregs-pmu.c b/target/arm/cpregs-pmu.c
index 46df659..5f25c99 100644
--- a/target/arm/cpregs-pmu.c
+++ b/target/arm/cpregs-pmu.c
@@ -353,13 +353,20 @@ static bool pmu_counter_enabled(CPUARMState *env, uint8_t counter)
     }
 
     mdcr_el2 = arm_mdcr_el2_eff(env);
-    hpmn = mdcr_el2 & MDCR_HPMN;
+
+    /*
+     * MDCR_EL2.HPMN and MDCR_EL2.HPME still apply even when EL2 is disabled
+     * in the current security state (Arm DDI 0487, cf. pmevcntr_is_64_bit()),
+     * so read them directly from env->cp15.mdcr_el2 when EL2 is implemented.
+     */
+    hpmn = arm_feature(env, ARM_FEATURE_EL2) ?
+        (env->cp15.mdcr_el2 & MDCR_HPMN) : 0;
 
     if (!arm_feature(env, ARM_FEATURE_EL2) ||
             (counter < hpmn || counter == 31)) {
         e = env->cp15.c9_pmcr & PMCRE;
     } else {
-        e = mdcr_el2 & MDCR_HPME;
+        e = env->cp15.mdcr_el2 & MDCR_HPME;
     }
     enabled = e && (env->cp15.c9_pmcnten & (1 << counter));
 
-- 
2.43.0


