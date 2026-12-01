Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD8A606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F1caLTOp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWJR-0002d4-Dm; Tue, 01 Dec 2026 17:27:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJD-0002ZW-OF
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:26:47 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJ9-0001pq-D7
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:26:45 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso8423451f8f.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164002; x=1796768802; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8MtfEi+USGtfVF6dnYQbMEPN+MsO9m7mOihRBNy6PD4=;
 b=F1caLTOp7SAN4D/ziB3C3dE+5xW9RRiopdD6ZXeAvuJVPZQSqo/CeeLUrTo6MnEmHk
 V3+y5tCuBnW6DaEL92HS1G6eQ/kj9+9ml4nASiotWpygJUUk8Dulx4/fGTXeXGEfgnvr
 RvxnGjwue+HwVs1cXz4iIun9gxV2q4Ghx7ss5j9Vgfv2xcnLmoF4ZMw7g4Lbxj1fSXRn
 urCbVLjpTDwyHgj0Gj6FAvTCUVmoqQ0ixDtLltxabaDRMgz1geeTPmIw2D8E/QwHcKOh
 pJyfnOeUXw5iuulzQNVQrkU2GqX4SmbcQ7paSsyuo7AINyKZB73kkKJGNFz/jZu5AOsl
 ZVcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164002; x=1796768802;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8MtfEi+USGtfVF6dnYQbMEPN+MsO9m7mOihRBNy6PD4=;
 b=yZHoB6gZ8T/3KnWqYrK6fA+2XCmDBIIQzOm0/h+XkaJJM43s0L934Oh9cyCJb97Foe
 kV25iVsA5WYcsvLv8YZ+QQhWwn+RZhHKbJMYG2ZksS0zgjbspjiLsL0dXWJmLd8851In
 0vB7fWCjWVoPBZqaVA0Mop1Ba+7Nvy+kr0uZwI4SAtfL2jMoAwxhjuUCgF9w3HG1++cQ
 Mew4+j7U8yjmeCcZMgZxzWVGxVlOGGYYmolKSepLI2GfH8XhHDVBzWsPp9yXsmZxD6DF
 fx/YxsxNbxdUf1tVO0rIRc15OJTu88rzgXbSFywa4OHmAKwOeypJh/1sEbf7YowfyM7W
 e9Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErEu9+Vv28f56Y0innWIddYiw6yi+8EoqGPF/OmdwQaRVgJaFeTssaff3pv/nn4p6F2e2ge1SeD3ng==@nongnu.org
X-Gm-Message-State: APuU4Z889YZxOFT+cvm2SxywzqrFkTyQulrQE4MKnAEr/XfC4BWek5RB
 ktWbb2feefWbeBWDMQLvXFSJNu68smX+M9+QXVLBoqugCwHM9jkbZU8cerysyZJuP1s=
X-Gm-Gg: AZFdTZf88tS1+b/FA8APlYQpgLeqxLYdR4PNtJ2ZuHUDdZS0fDBd1IgXaX5Q6yk8tnH
 yD37m96QBsMQtVP2DMBd7vNCMqvHyUoLKmTejWZpuv0TVAaffZXucyTQK/lvd0DFIJlGfNQCfyJ
 967dH95HZiDAJxjIisygULWitoRbppQRi6Dh5zviYCXs78ZDVKOiPfNrNDBlmNsi4F/VnsX3tV6
 gLbTLMxywcmxbFjM/iCj0CS2GXDzT9Um88zLM8rjCBaWpz4dH8e8Hbyy/YSTVrXe27JgYRhuIGp
 pKhbahP/gtORf0JAfgwgGMJznydrMtw99XENPH4h0YZQ9TVxuLAlOmxakHWfoUJ9NnvtPM6GhL0
 hdUwQyct+a1SNquShuJZjRCh/HH6DgNJTly7QEbdnOWf3yFLJosoBVetQbswSHBeZ16FUv2m6Bi
 mxlxjVe+jGhrJ/hKMLXIfv0bqgHSrIJjwlU+zwlVKGmVj4frXi8AKET3QeDAoAige/tSlEEaZgu
 H+6HAnhzgWLnG+3keP1GHlmFLZv5cpPbevmUejDN971Xreoaoh+VDk9a7C0iKMSAH698sEN7pfx
 EEgAcc8F5ML70zZ/dI6cXpELWUPBVofCJZNdv3G5/0V+IyTQbYgcdZpDP0JtzWOfeEJ/JbH4caG
 emd37kg2bBlJDpygMvGR4oBY0poJlMutOJiA02JWuFhDv
X-Received: by 2002:a05:6000:40ce:b0:488:8347:a110 with SMTP id
 ffacd0b85a97d-4abafd02fa0mr80625389f8f.7.1796164001565; 
 Tue, 01 Dec 2026 14:26:41 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:41 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 01/11] target/arm: ptw: implement enhanced guarded page bit
Date: Tue,  1 Dec 2026 23:25:33 +0100
Message-ID: <20261201222543.49402-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42d.google.com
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

FEAT_BTIE exposes an enhanced guarded page bit
through FEAT_S1PIE.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 include/hw/core/cpu.h     |  4 ++++
 target/arm/cpu-features.h |  5 +++++
 target/arm/ptw.c          | 35 ++++++++++++++++++++++++++---------
 3 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 5d1b624e6c..f95552e67b 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -271,11 +271,15 @@ struct CPUTLBEntryFull {
          * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
          * For shareability and guarded, as in the SH and GP fields respectively
          * of the VMSAv8-64 PTEs.
+         *
+         * Enhanced Guarded Page is defined only for FEAT_S1PIE indirect
+         * permissions.
          */
         struct {
             uint8_t pte_attrs;
             uint8_t shareability;
             bool guarded;
+            bool enhanced_guarded;
         } arm;
     } extra;
 };
diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
index b0edec2837..c6b8afbdf5 100644
--- a/target/arm/cpu-features.h
+++ b/target/arm/cpu-features.h
@@ -1201,6 +1201,11 @@ static inline bool isar_feature_aa64_bti(const ARMISARegisters *id)
     return FIELD_EX64_IDREG(id, ID_AA64PFR1, BT) != 0;
 }
 
+static inline bool isar_feature_aa64_btie(const ARMISARegisters *id)
+{
+    return FIELD_EX64_IDREG(id, ID_AA64PFR1, BT) >= 2;
+}
+
 static inline bool isar_feature_aa64_mte_insn_reg(const ARMISARegisters *id)
 {
     return FIELD_EX64_IDREG(id, ID_AA64PFR1, MTE) != 0;
diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index e36d2ff938..551f5ce530 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -1625,7 +1625,10 @@ static int get_S1prot(CPUARMState *env, ARMMMUIdx mmu_idx, bool is_aa64,
 #define PAGE_GCS      (1 << 3)
 #define PAGE_WXN      (1 << 4)
 #define PAGE_OVERLAY  (1 << 5)
-QEMU_BUILD_BUG_ON(PAGE_RWX & (PAGE_GCS | PAGE_WXN | PAGE_OVERLAY));
+/* PAGE_BTIE is passed through to get_phys_addr_lpae */
+#define PAGE_BTIE     (1 << 6)
+
+QEMU_BUILD_BUG_ON(PAGE_RWX & (PAGE_GCS | PAGE_WXN | PAGE_OVERLAY | PAGE_BTIE));
 
 static int get_S1prot_indirect(CPUARMState *env, S1Translate *ptw,
                                ARMMMUIdx mmu_idx, int pi_index, int po_index,
@@ -1636,14 +1639,14 @@ static int get_S1prot_indirect(CPUARMState *env, S1Translate *ptw,
         /* 1 */ PAGE_OVERLAY | PAGE_READ,
         /* 2 */ PAGE_OVERLAY | PAGE_EXEC,
         /* 3 */ PAGE_OVERLAY | PAGE_READ | PAGE_EXEC,
-        /* 4 */ PAGE_OVERLAY,  /* reserved */
+        /* 4 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE | PAGE_EXEC | PAGE_BTIE,
         /* 5 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE,
         /* 6 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE | PAGE_EXEC | PAGE_WXN,
         /* 7 */ PAGE_OVERLAY | PAGE_READ | PAGE_WRITE | PAGE_EXEC,
         /* 8 */ PAGE_READ,
         /* 9 */ PAGE_READ | PAGE_GCS,
         /* A */ PAGE_READ | PAGE_EXEC,
-        /* B */ 0,             /* reserved */
+        /* B */ PAGE_READ | PAGE_EXEC | PAGE_BTIE,
         /* C */ PAGE_READ | PAGE_WRITE,
         /* D */ 0,             /* reserved */
         /* E */ PAGE_READ | PAGE_WRITE | PAGE_EXEC,
@@ -1722,7 +1725,12 @@ static int get_S1prot_indirect(CPUARMState *env, S1Translate *ptw,
         perm &= ~PAGE_EXEC;
     }
 
-    return perm & PAGE_RWX;
+    /* Treated as no access when FEAT_BTIE is not implemented */
+    if (!cpu_isar_feature(aa64_btie, env_archcpu(env)) && (perm & PAGE_BTIE)) {
+        perm = 0;
+    }
+
+    return perm & (PAGE_RWX | PAGE_BTIE);
 }
 
 static ARMVAParameters aa32_va_parameters(CPUARMState *env, uint32_t va,
@@ -2380,6 +2388,12 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
             g_assert_not_reached();
         }
 
+        /* When in aarch64 mode, and BTI is enabled, remember GP in the TLB. */
+        if (aarch64 && cpu_isar_feature(aa64_bti, cpu)) {
+            result->f.extra.arm.guarded = extract64(attrs, 50, 1); /* GP */
+            result->f.extra.arm.enhanced_guarded = false;
+        }
+
         if (param.pie) {
             int pi = extract64(attrs, 6, 1)
                    | (extract64(attrs, 51, 1) << 1)
@@ -2391,6 +2405,10 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
              */
             prot = get_S1prot_indirect(env, ptw, mmu_idx, pi, po,
                                        result->f.attrs.space, out_space);
+            if (result->f.extra.arm.guarded && (prot & PAGE_BTIE)) {
+                result->f.extra.arm.enhanced_guarded = 1;
+            }
+            prot &= PAGE_RWX;
         } else if (regime_is_gcs(mmu_idx)) {
             /*
              * While one must use indirect permissions to successfully
@@ -2435,10 +2453,6 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         result->cacheattrs.is_s2_format = false;
         result->cacheattrs.attrs = extract64(mair, attrindx * 8, 8);
 
-        /* When in aarch64 mode, and BTI is enabled, remember GP in the TLB. */
-        if (aarch64 && cpu_isar_feature(aa64_bti, cpu)) {
-            result->f.extra.arm.guarded = extract64(attrs, 50, 1); /* GP */
-        }
         device = S1_attrs_are_device(result->cacheattrs.attrs);
     }
 
@@ -3715,7 +3729,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     hwaddr ipa;
     int s1_prot, s1_lgpgsz;
     ARMSecuritySpace in_space = ptw->in_space;
-    bool ret, ipa_secure, s1_guarded;
+    bool ret, ipa_secure, s1_guarded, s1_enhanced_guarded;
     ARMCacheAttrs cacheattrs1;
     ARMSecuritySpace ipa_space;
     uint64_t hcr;
@@ -3744,6 +3758,8 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     s1_prot = result->f.prot;
     s1_lgpgsz = result->f.lg_page_size;
     s1_guarded = result->f.extra.arm.guarded;
+    s1_enhanced_guarded = result->f.extra.arm.enhanced_guarded;
+
     cacheattrs1 = result->cacheattrs;
     memset(result, 0, sizeof(*result));
 
@@ -3797,6 +3813,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
 
     /* No BTI GP information in stage 2, we just use the S1 value */
     result->f.extra.arm.guarded = s1_guarded;
+    result->f.extra.arm.enhanced_guarded = s1_enhanced_guarded;
 
     /*
      * Check if IPA translates to secure or non-secure PA space.
-- 
2.54.0 (Apple Git-157)


