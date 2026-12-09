Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C00606A329
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s1DO1DCN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO5t-0005JZ-Md; Wed, 09 Dec 2026 15:16:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5g-0005FM-AX
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:40 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5e-0001fF-7M
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:39 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so7849265ad.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847395; x=1797452195; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=s1DO1DCNh7Lr608HTYBNItugsTH+YbGxLn9EX2iwhAivFtbzuk6NXQJCHyq2j+4Q6u
 hypVzSW90ligO2eMxAL+qOvbq1utK6eZmAn0DwIkz1FSfVisRPNNbiEE3pv5EANDwWh0
 Ot8ACpsK1/yahKicQevgMrSz2dL2mOGHvQ6RSi5f5CaY2QCw7UDBnpK45kFDvUDyMPmy
 DS1xeWoLpTm/vFAktxCk7ggLoQ54x8Fn9qTqw/qIw/x1xJfdia7pMXxUzM0k0b5Jeh7p
 8PjvOIj1GO9bzpdglvqMuxJYZ6SPygVlc/6HJSbYACuwuhhcu83phalgQ8YAQ+vSHljj
 lGng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847395; x=1797452195;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=CBrWZ7IU8jEWCZN1IPIepyBzYeWJ6VD3u+zlMoLCEFuV22SQVJBKs0RKgjyDhIPCYu
 tbFP5UVpDRuE4Y4Ro7Ts1FOi0gIDIfUNz5XWzVZ9TPU2oBdQQf64rw2p71VLuq8/kWBa
 VVHDkgUnYLj5BB6hIM6FxSpTYd1HBXgyb9uY5oJXca3OkWTns2KMDY8NwUTU6ZFQ8x1z
 3FfcrrElu7ZlBB5+nY33+t69hsxsQHYKeBsuc9IMj5AnfDyJLqbMwXyePjQ/rtMb10Vq
 p46lIMHX/K1DmWwT6FVwj8xofruMphJKeR0oQAp/CL+nJrcfmAYvIX/6BUj1RKws4Bf5
 6PSw==
X-Forwarded-Encrypted: i=1;
 AL+hErFGMHxNqVZeCK3McC1piCzKDHzKLBo9ls8GSvP38cuLE9t26GN50FZ9lDJO6DNxPspvnPnU1+Hmag==@nongnu.org
X-Gm-Message-State: AB4q+uEcdQRBL/+gf9zCunoOJCchLFsti/gk93feJ0dcVB4hSMSMbJZ9
 qXrb4vYf/0HhWEaWW4jiw2GKdOwVLnnVmyxQRNEsN3buCmk5eP+10Qj7rLO0oyAccNc=
X-Gm-Gg: AZFdTZcS+XBvAYbSiGiAGmRmTrOCV1fJEndwanayMJpI91mEbtq3m/QO7Vd+av8yxxG
 306syEo4U3VY2V5kvAJIlDieqxOLFP4rwmYvjMJ4f4rnaL6/3XtrBj43aU3qg9h9flJAT2T0LKT
 eOyC+TdO1hR0la8Cglw6DPw/zfb7w5ZwE2dwIUvY6fFE8a3cesmVFHuG+3ASU4J1zls+VScJE1O
 bcY8qOMEKh+PZxl4CFhTRCFlDmum+yQGrenxz6s0y3a8W4VqCBWBW1oPsZ6ozhoQwvgp0ToQ8yA
 zMI6bDd689f5RPVokYVAc4/P+vZB0pzzRK5JoNbZ0BsCsBrs2U8n5yJGlqyBcKDl/MAhDOUrfl7
 +8xPwOnVWYgM1NjUoSRx7auZzGzNXC0KTTZtpjji7lqAjIe5Ej/YbsYF6T6n1k6mUwM2plIdW1E
 FzQ4ELnO5vNuj+G91gyeTMliiy8jdHDEJjT1Uf655gN7g0dxob1a6a0PXkrma4VlrsD63RbBWq3
 Hf4GNmdaoYY4PJnB1yl06uXlp9ZdEZF1Q3Xn2DldkHr2C5YFhwtc4sJEfqEVLprzfOl5GH88bLz
 vPcff77Idv8/nRzfut1MUcnVHu+bXbrNsc7J4JMf5xgXwRl5CgoBUIOg
X-Received: by 2002:a17:902:dacc:b0:2e9:5175:2eb with SMTP id
 d9443c01a7336-2f42c33e816mr40494795ad.1.1796847395578; 
 Wed, 09 Dec 2026 12:16:35 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:35 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 04/24] target/arm/kvm: Split kvm_arch_get/put_registers
Date: Wed,  9 Dec 2026 14:16:07 -0600
Message-ID: <20261209201627.358877-5-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x633.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

For a Realm, KVM is much more restrictive on the registers a VMM can
initialize.  To prepare for Realm VM initialization, split the get/put
register functions for a non-secure VM in their own function.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 04dd85ee2776..5f40b665cb7d 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,7 +2257,7 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     uint32_t fpr;
@@ -2360,6 +2360,19 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
         return ret;
     }
 
+    return 0;
+}
+
+int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_put_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     write_cpustate_to_list(cpu, true);
 
     if (!write_list_to_kvmstate(cpu, level)) {
@@ -2442,7 +2455,7 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_get_registers(CPUState *cs, Error **errp)
+static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     unsigned int el;
@@ -2545,6 +2558,19 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     }
     vfp_set_fpcr(env, fpr);
 
+    return 0;
+}
+
+int kvm_arch_get_registers(CPUState *cs, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_get_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     ret = kvm_get_vcpu_events(cpu);
     if (ret) {
         return ret;
-- 
2.53.0


