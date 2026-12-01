Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8D0606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NnUQjO85
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWK8-0003F0-VK; Tue, 01 Dec 2026 17:27:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJY-0002hN-Pe
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:10 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJT-0001ux-GB
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:08 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso2142511f8f.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164022; x=1796768822; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KSfaTndc4s52Gpc5qA+S7q+7tZIPFtzP0GwTMs11/Ws=;
 b=NnUQjO85k6cIiIj2oxDfV9Vbc9EKCTgcu9GlESQ9SN9fbewLJ3FGNmsOh0AEuUFVLJ
 WclQjCjwcG3xikLfTT4nz+9xt3xVk7MKAMGfDHruAnb1RwA6vIZCSUN5CIIE/409YuUl
 Ww4AYAsRAmdhzdcaxS+VIAm3AtEZlyAy8TAddN60E9bITCh8xQOiXVZS8y0RbTQdu87J
 OZhWxllZt55b+eZvu6gAKjsWw7PKAz585LqLHZpWrK3FxGEv+OoNedyHi3BMQ2tr/jvq
 uMeoaz1yaHw8ZbHBdl8SAv7GCo58A48lwjd3u556aR/b+69pZCa280cImvV/ytwOVHaw
 CGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164022; x=1796768822;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KSfaTndc4s52Gpc5qA+S7q+7tZIPFtzP0GwTMs11/Ws=;
 b=Jp6GCW3ee2fy4hfIcVKUZ/FMfvrzkOLN8rPUNZUwTgpXEwkVMLMFBEIplKKr+kEaMv
 uWk0SBeh2q2PgPY+0ir+uMeddBiT0LjeA0ApM4sv0lQDgRLBQ2v1EqgfNhTh8G9EK9CQ
 rvr3PMzP/sVk/pgM5X2tzX+m6ZFgi/wjw4r6BHn3Ae9vSo5v9RB2Y/OBhWkXF1aQgYXC
 1F6tvedfFlfu2UKinv4MxUUvNt1anC7ggTEzy9Mqr7NSGWnhsBI7vUYZL37jyqvgLYaN
 u1E4JRGvIO0bt/ZkydJXWB3pxVcUMdxKJtWBzIBVjhZvd9D+ac49c3e4+3BQGfluWXTL
 QTpA==
X-Forwarded-Encrypted: i=1;
 AL+hErG+tP6VRcaJ8uoouAZuzTGdt0QB1YJrJAyT8YbE5Bt1UOtcZAo3PB+KvVJEUu674/6TSCT2xfBS6Q==@nongnu.org
X-Gm-Message-State: APuU4Z+kes0TODi1m0jihd3P1kdeKtiqSZtbrX9c/YA0QZ6QFi5jXvrr
 ongMlq4a6pbFc/wL7odvehM3PvpeEj7cOkuhkXfEoYfp9Z6tTT2tUswcoe7XujIqiJI=
X-Gm-Gg: AZFdTZeUTTuLGHApUPU7pCJ3kuTm7bjZ937fgreJJCNwZ3dEBrQKBCgT94sUZcc39DC
 X8iAsUPrxiyytXoYbEo07m6+GvfVA6PsonkhTgiMmIzW7PZcvXq2xtClmmRmbuIEa58NRNjbstt
 zF4Ndp+YdlG6LZbU4SQn6vQbLtMP8RctSycm5D8i5fMC1qMF0eeXGi/u58XNs4TBb48tbdYU/DU
 nAjWi8We1v09kft4H7p1gMd8ChOD61L3cEs7DiMadtj+wDNRClr6KpK1By0IRMUYHvh+ONzh1KZ
 EI8ZoNjGDbtVcxM6TKdgQjVC3G6tuQpmb8XbYAo1aB736cAU3il5tpgKuPPuF/JFbNHQGsRh+XD
 LjnzDaVoHs1GNtcLuSHGx1eR/4xKSODIbufle20sup+koqwHIqzgsZqPkks5aAInjZ9K8ys5mBo
 pZjlD9XYHOREZWUzhyeG1UjeCW84DnKUTWu6qQX/fP9BTWj6P0lpuc0y/DpfxfqvZmeEbcGwHbq
 FZtFdU8QYCX2ITFTohhTELej6y+gPOviouqhu9VkaJb67h8qIS264uEDvhgC5tg2rQ2h4c8M4F7
 4JGzM/o+NNS+tq0zCrPSRxAhozQHrk0RDlqyHECdcdLM7cGxEXa3p7H0kdwlL66Q3syhqYznZGl
 jq9Y5vkXVNyTCvSK7IqQwg6eobjCK6hgCQybboZj8SmShVw==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bb88938dc9mr803659365e9.31.1796164021915; 
 Tue, 01 Dec 2026 14:27:01 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.27.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:27:01 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 11/11] target/arm: cpu64: add FAT architecture
Date: Tue,  1 Dec 2026 23:25:43 +0100
Message-ID: <20261201222543.49402-12-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x434.google.com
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

ARMvFAT contains features that are documented in the XML of Exploration Tools,
but are not in the Arm ARM.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/arm/virt.c          |  1 +
 target/arm/internals.h |  1 +
 target/arm/tcg/cpu64.c | 21 +++++++++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..6ac3f7ef86 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4152,6 +4152,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v1")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-n2")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("max-v9")));
+        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("x-max-fat")));
     }
     if (target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da..0c770f7ecb 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1817,6 +1817,7 @@ void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_lpa2_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_max_v8_tcg_initfn(Object *obj);
 void aarch64_max_v9_tcg_initfn(Object *obj);
+void aarch64_max_fat_tcg_initfn(Object *obj);
 void aarch64_add_pauth_properties(Object *obj);
 void aarch64_add_sve_properties(Object *obj);
 void aarch64_add_sme_properties(Object *obj);
diff --git a/target/arm/tcg/cpu64.c b/target/arm/tcg/cpu64.c
index e46cdd3167..18110c5b48 100644
--- a/target/arm/tcg/cpu64.c
+++ b/target/arm/tcg/cpu64.c
@@ -1536,6 +1536,26 @@ void aarch64_max_v9_tcg_initfn(Object *obj)
                         cpu_max_set_l0gptsz, NULL, NULL);
 }
 
+/*
+ * -cpu x-max-fat: an ARMvFAT CPU with as many features enabled as
+ * our emulation supports.
+ *
+ * The FAT version may be reused for other architectures. This is
+ * not a stable target.
+ */
+void aarch64_max_fat_tcg_initfn(Object *obj)
+{
+    ARMCPU *cpu = ARM_CPU(obj);
+    ARMISARegisters *isar = &cpu->isar;
+    uint64_t t;
+
+    aarch64_max_v9_tcg_initfn(obj);
+
+    t = GET_IDREG(isar, ID_AA64PFR1);
+    t = FIELD_DP64(t, ID_AA64PFR1, BT, 2); /* FEAT_BTIE */
+    SET_IDREG(isar, ID_AA64PFR1, t);
+}
+
 static const ARMCPUInfo aarch64_cpus[] = {
     { .name = "cortex-a35",         .initfn = aarch64_a35_initfn },
     { .name = "cortex-a55",         .initfn = aarch64_a55_initfn },
@@ -1552,6 +1572,7 @@ static const ARMCPUInfo aarch64_cpus[] = {
     { .name = "neoverse-v1",        .initfn = aarch64_neoverse_v1_initfn },
     { .name = "neoverse-n2",        .initfn = aarch64_neoverse_n2_initfn },
     { .name = "max-v9",             .initfn = aarch64_max_v9_tcg_initfn },
+    { .name = "x-max-fat",             .initfn = aarch64_max_fat_tcg_initfn },
 };
 
 static void aarch64_cpu_register_types(void)
-- 
2.54.0 (Apple Git-157)


