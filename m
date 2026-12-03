Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2926606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HZIB3Oi5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jB-0003oH-MP; Thu, 03 Dec 2026 06:11:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iz-0003fA-L2
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:43 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ix-00086h-Ja
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:41 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso513149f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296298; x=1796901098; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J+vH59nPUC8eNypsyFiXzedu92tSq29sTheWfqkzqSw=;
 b=HZIB3Oi5WeddSnqfj7LYKq7PYqSnS2Za1HyOnHe4dnc3rrdgfogi8JUsjgyR2lanxL
 PulhcxnycJACYjOZusFC/sJJ9tyei8Y+yYw8v17grQsGZp6ZrN3L3XSHkGLVeb77oM4B
 BWjZUWvp0Bpbyb7OcEmCDiM4KXriFHOCdF93+9qd4SRFHM8jnlsZnYVh8yf/C56rbdRE
 uhidPfeceycTmpb+sEGO/ClBrmyXByVh8FGo/Yn7ZUI5bEFCcdlKshQO3KVUJ7xDMBr1
 d/+suqRfb9voFL6qELwfcGr0AEKHMBci3f1pcN7jmU92YFEAMTPID7gfJLCzEjDz691z
 q3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296298; x=1796901098;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J+vH59nPUC8eNypsyFiXzedu92tSq29sTheWfqkzqSw=;
 b=mkKBrQeCdArqW8e3D/FX+6uo/76pgtFk3PshvXoP7DaW+i+LZcvL5k7Q63bW4paRPz
 psrNJ0yhh90gFbPpyTGBEVRqInZIPCZzdAcVua1Mr2gEWORqx68QDCuwE/3S/BlQCgCg
 08vRQbM2R4HEyuQRgtJ/QRdHJetI8zyBj4/j52r8raAXE20dcrwEcMxART/5QbVEkSeo
 01ahjHiYMza8xZUs5GTkVNgtoPS5k5BVK8Mo/KHO4RLvCJuyG3lEuJ1DfJbFuuG48Q5Y
 W13NGLGS4EG7vRYcxVNT7TaKYhCe/l5XZtM3wy+jUv2eUp4MCzHApMvmsRbXmPoXeRxu
 lHXA==
X-Gm-Message-State: APuU4Z/mvqTIgAeafZtHpCUZO0G6fNqM7/YEGwByjJWedtwVlP6wx00B
 /TG5aGAJuTqW9vsn5X8cFmyLRz7M14zeWTahGraynDVPAu4/5jqlXlBP5RzecfFcPGovwV++3uT
 6QJIi
X-Gm-Gg: AZFdTZdbE+lXBQpmyjziIYea1h6CeWk0PRJsGlZS9BRJOWf8hrx9bMwrZoB5hwmgnlZ
 Xl+MqHS+R8//0+u4BwHq3jbap8FeElT5hgS1HVkB6/Qo0Lta9McwZRVu5wlui/EtZR8cvaFnMwr
 /4SK+tDGHHBzBClc9kb2Bw/aFCZibmzp6BmmbMWE3jfaOD5ExgKMalrV2Irk2GGwMA3ENKG5JWY
 v9Rru8VnujWlbjwJW9CnOez5iTsHIytD5TXGqGamu3fidL4geqWLXbtI4eoPX+uUOfzX6TNe9C1
 SjlEqYNZHntw/KbV0F1OpFsTYjx8VkNue8Zqls/8tcjrP9NNnGkvGbehptUmdHfDrZTbIhVmJPL
 DdNEp5dSXibiAXtvJ3OereBP/tFfbeWfClGFUZDo1RRDtMwEl4QqbZlQskewsFZixleNYvCimzK
 0mI9KLTrsy0Z5OxoGw/mRHm2h7glYSQ/QTi11l89Ey07jceSUbQRMUd2Q/l3zIpsfIiVhqZf2Zh
 VfDIQ6lgA5OvKNKjEJDGxzTfgiRdMsJHrP/gl0SlObybqJ5cM1eaObYq5x9zbLYTE3khmEWTGGs
 tMRD2k5aQ6Kf5lNw0ZbMO2aR0qW6ZvNmAcfC68lAfVfoPtOohpJL8D0Knx9IB5WvD37vf9/+DKy
 0qY9uKDWKyeZpViXwSd2LAvA4Lxe1mVtS3HM=
X-Received: by 2002:a5d:5a4f:0:b0:48e:60a7:e0bd with SMTP id
 ffacd0b85a97d-4cf464d3216mr2648061f8f.17.1796296298054; 
 Thu, 03 Dec 2026 03:11:38 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:37 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 18/77] target/arm: GICv5 cpuif: Implement
 ICV_PPI_PRIORITYR<n>_EL1
Date: Thu,  3 Dec 2026 11:10:19 +0000
Message-ID: <20261203111118.1380524-19-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42b.google.com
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

Implement the redirection of ICC_PPI_PRIORITYR<n>_EL1 to
ICV_PPI_ENABLER<n>_EL1; the data for this is stored in
ICH_PPI_ENABLER<n>_EL2.

The algorithm in gic_ppi_prio_hvi_mask() for expanding 8 mask
bits out into 8 mask bytes is suggested by an AI, but it is
only 4 lines of code, and I wrote the comments.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 64 ++++++++++++++++++++++++++++++++++--
 1 file changed, 62 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 8de0aeb87be..40653410f85 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -487,11 +487,70 @@ static void gic_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 }
 
+static int icc_ppi_prio_reg_index(const ARMCPRegInfo *ri)
+{
+    /*
+     * Return the index of the ICC or ICV PPI_PRIORITYR register,
+     * which is CRm[0]:opc2[2:0].
+     */
+    return deposit32(ri->opc2, 3, 1, ri->crm);
+}
+
+static uint64_t gic_ppi_prio_hvi_mask(CPUARMState *env, int idx)
+{
+    /*
+     * Return the mask of which fields in the given priority register
+     * the guest cannot see, which is controlled by the ICH_PPI_HVI
+     * registers.  We need to expand the appropriate 8 bits from
+     * ICH_PPI_HVI out to a mask where each byte is either all-1s or
+     * all-0s.  The return value here is 1s for "do not show the
+     * guest", the same sense as the ICH_PPI_HVI registers.
+     */
+    int regno = idx >> 3;
+    int startbit = idx & 7;
+    /* Extract the relevant 8 HVI bits from the right register */
+    uint64_t mask = extract64(env->gicv5_cpuif.ich_ppi_hvi[regno], startbit, 8);
+
+    /*
+     * Now we're going to distribute those 8 bits so they end up in
+     * bits 0, 8, 16, ... 56 of the mask (i.e. in the LSB of each byte).
+     */
+    /* Split the 8 bits into two 4-bit chunks at bits 0 and 32 */
+    mask = (mask | (mask << 28)) & 0x0000000f0000000fULL;
+    /* Split again into four 2-bit chunks at bits 0, 16, 32, 48 */
+    mask = (mask | (mask << 14)) & 0x0003000300030003ULL;
+    /* Split again into eight 1-bit chunks, at the LSB of each byte */
+    mask = (mask | (mask << 7)) & 0x0101010101010101ULL;
+    /* Finally, the multiply turns each 0x1 byte into 0xFF */
+    mask *= 0xff;
+    return mask;
+}
+
+static uint64_t gic_ppi_priority_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    if (gicv5_icv_access(env)) {
+        int idx = icc_ppi_prio_reg_index(ri);
+        uint64_t r = env->gicv5_cpuif.ich_ppi_priority[idx];
+        uint64_t hvi_mask = gic_ppi_prio_hvi_mask(env, idx);
+
+        return r & ~hvi_mask;
+    } else {
+        return raw_read(env, ri);
+    }
+}
+
 static void gic_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                    uint64_t value)
 {
-    raw_write(env, ri, value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        int idx = icc_ppi_prio_reg_index(ri);
+        uint64_t hvi_mask = gic_ppi_prio_hvi_mask(env, idx);
+
+        env->gicv5_cpuif.ich_ppi_priority[idx] = value & ~hvi_mask;
+    } else {
+        raw_write(env, ri, value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ich_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -1239,6 +1298,7 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
                 .fgt = FGT_ICC_PPI_PRIORITYRN_EL1,
                 .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_priority[i]),
                 .writefn = gic_ppi_priority_write, .raw_writefn = raw_write,
+                .readfn = gic_ppi_priority_read,
             };
             define_one_arm_cp_reg(cpu, &ppi_prio);
         }
-- 
2.43.0


