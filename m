Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819B2606A6A2
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zSBSslCL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaavH-0000nG-7O; Mon, 07 Dec 2026 10:46:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaav0-0000hX-Lc
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:22 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauy-0000fH-4T
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:22 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso296730266b.2
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658379; x=1797263179; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KSfaTndc4s52Gpc5qA+S7q+7tZIPFtzP0GwTMs11/Ws=;
 b=zSBSslCLPlLTHcdRl5My0YR3SuckemJBdz5tM6O8wWvT7mjGjSvqnBujpLH33uLOKQ
 hjOOdFuG8AOCj39fXDyr5r1Yk+wNQGMVkTmcfecaJOKmR0T82JxebVSBtujt6X8ESjBo
 IWy+IMhwkQvQo1UJOfFHboy0+KuJg3CdLE6Y2P2+MWACzoyzu61WPwNV7e5uqeXDSkHn
 MZ4VJddGG6fWalbIt0DpiFIiQQWDTvzoluCtpBPA5+WA9GpgKHGTjtRZim2kdL8YVodl
 dDVG3QPZyzbL1gYxZlSFpbkI2PspelAU4KVVex139v1Mwdm2NiF5DCfIVx84Bphs6nxY
 93dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658379; x=1797263179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KSfaTndc4s52Gpc5qA+S7q+7tZIPFtzP0GwTMs11/Ws=;
 b=jkOx2KEg9bIwPadXzqBfW4z8mRgCC0jt3rjlxEBB1L2cM0A6J4FWjnTorgAV2MRTtR
 3iyVy7zEQzFtX2y+NgjqKbGlJzds1CsvlBcQnwaSTeI2bDcTZHm5VqMRccu+f5Z9dDCy
 tMTgMI1TaBC2vEbDkrNvCP2GgvVdg5C8F/66gX5OC76vwRrWE70LCsLouppym07NSzyN
 0abGhC6cpwFB+feE30lSqMS+8aVLBhTB8VPw2nstt7xSgDI5HYt9TgzmJFrOw8FOZ/M6
 Ep+q+EJEFFdrQqPLAhgmdZuKu5lTQ5WiJMtLmKv/vlATsHm7GDxET3mRjUDOwXg2qJ16
 YDNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEJd1sDwz7NzTLG1YQ48AfMuYk3+fJ0B2gXyTUN2sM+qNMqcz6oIWsodKoX94qY9fS1XaSjKg7tHw==@nongnu.org
X-Gm-Message-State: AB4q+uHO/U+oPjYX99VO5fbUbPjn7Y2iUqmlCqGq1Ciz/aaOLgl40fqg
 Ay7euzz53g6+dgQRI8UkzWkHTi7xCAAy2zER5P09qgoFcTcyGoSSdTVxvd8GbLBWKUa4mVLI5bx
 3Eir4HKE=
X-Gm-Gg: AZFdTZd/2fIKyCT9niiZDhgL0t2Ienb4FR89hjg7C3JO7xnOpQ/1JiLzKWbFNFaU/7L
 YmvIzT2UOZNP61u1njgWDGRbf5elyvNEZlJK8hsui4Hu9l9tYCAK3Okr4T82Kpg6SQxq0Nlaa4o
 6SmpiuHYLBaK+ORSnacUJ08aSpusyQ9KkdbuFgNGHinWyE1wI17+86S9FtB6NIxt38qsk3u/2oZ
 dxM96g7U+O+hr8/VKO+BbN4RD8u/2reVAuNvnyRHuzHKzytCzTK7PGV4a3ijlCs05eZoPwqfIic
 xjIFtNCHQf8fWTvCAhYFD+A7GyEpGIvZoBjTTKHJf1YiybHh0W/xwj6bk3aVVsKMNxUQ7eXtfNE
 BeYzNPy8YjGFxchV9e/sydcBxwY6G6oGaFIKsFJwnpqydEHOL550SJ7P0jOtRXt+11zKNcdoATu
 cYSQNrBUeLEMZsF1764YRKpAXsfdNVvQCUyTw8Q9dq9JgDxXIIZe54KPxsta41B1bnP9kb12CTV
 w9xzr9PUt47NayeeFQU9YeXc1g1s98d/hmRWck2wbDHUfrHOObY1bncEhk8Q3HVYnHyvX3wGdP2
 wJMqWK2K8Oj2IQq1odEmxxAEPRk+8/8rAkDYKmW+l2+WAChFcdCA0bdXmeNaEu9XxWt/BAuX7TL
 +bs/JThopc+GwH4wyCcfvRAiVENTAWIgKuA/4iUsM+wpr
X-Received: by 2002:a17:906:c148:b0:c3f:dce3:20c5 with SMTP id
 a640c23a62f3a-c52624d355dmr650233166b.44.1796658378584; 
 Mon, 07 Dec 2026 07:46:18 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:18 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 10/10] target/arm: cpu64: add FAT architecture
Date: Mon,  7 Dec 2026 16:46:07 +0100
Message-ID: <20261207154607.18329-11-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x629.google.com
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


