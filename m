Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF4D606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uqPKS658
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKO0-0001Vt-74; Thu, 17 Dec 2026 17:55:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBb-00029M-2w
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:39:06 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBY-0005wC-9o
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:50 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so547258b3a.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543524; x=1798148324; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
 b=uqPKS6583Q/rD3SRwICuJ88/dsQb9jV1rfUeFA4xLv2vJeoGHPN/wJq/rBRC8bx2Fg
 L1HJOH+qszT+5CWSYXKI6yOqSdw2Ar9KgjFafMMiIAPC32qd24RkXOJbVzsFpHiCiZVw
 QqHuK6isN9cO74LH8D4z0YJuVN72DuM35ulzsa81xRCPNdd79SZQ5uBF6ld4F7yrzu6S
 VLQIJAUq6xR1107LgHo/YctcZnz2wMhqzyHKBTbhSaVhWEcnubdpI/3Iskom8DnW7HLh
 UX1fMuBhHtBD5wcy3N+oVoUCgkMRwrOcPYl9c4xxIMr58e8PgLcsodO7t543h3v8tBmo
 OdMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543524; x=1798148324;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
 b=noJz6ozOLCJaz05gmIrHzWU1AUz4S4MDK+Lu4WZN1xgyx9PKzVz8yHOd0p79UHMiyD
 ttjy8oWcqmPE154qFFsr3C9Gw5WUn2h082FNYt0Z/rYuIV07ypLjoHXrF4OnRivRPVLV
 KRlLV22uBJhh/gkrWohS1ESzmv2kMMzxrXMQ+oTTq+REubuNSO08r1RzpPEz15hDpofI
 R92t7it1VyyIOWmAjAiPtw5tS+9DLPzCSju/4/6gquPJuWZrYf36hLyiJ27ZtKMzQVKP
 pc2GNS8AyZAJKqtkTOAKSoKLBgmA1c5t8/mtEk5XU4UOgB2ygwu/nPprRXjOQH1Ul1Qz
 +krw==
X-Forwarded-Encrypted: i=1;
 AL+hErHYTtVZhJOVb5kCtbgXAQkdHj74dVRlEw85qAO5sMGIA4/6KpkjOjmXz3TCCUqd9qiR7sdq+oWe6Q==@nongnu.org
X-Gm-Message-State: AB4q+uGH+XZC7W9GK54XuY2CdEZa8v3ph1acpfAdf2eZeWl0N6C1ELKP
 gRBIg2dQzu4TCdnSqHDfjSLNX9isozu/ds8dP1+XyTmsi6MeU/zKuDFzsXB/g6FprlY=
X-Gm-Gg: AZFdTZfO9sYYSAyDJpVFWoKYolLg15B0RI/dZlMMHT9Bofbu/nZe/Dj+CWN0Pj9wEAy
 WHm29mUi2gxK4Eruqc5iaNybcXHj6ysLShM7aNfe3KDuVmF+1oa55lLarD8tJnjS5PVJGn7NqPZ
 CSXZxthplZyiis+als7E2rJLBQ+Gn+yJ/PDbbqtcOvcEHaINJl9VynndB7kJUfbsETirNY6x6Nq
 hvF4DGnpAtW7eToZehhKLKckqcMq9BxUHIBDkkoKb0Xkn4cDXJ4MsL8+3BDJQuqMlatJYxTWcFw
 nom6TbIu2s46N1zCsu9c/d7Rzsk5G3z6wfZ4AfKPlZTGxRT/HdZuEUXB4lH988CoTZMiiG1p2da
 PmZ/N/v/Dv1HJKJh//9OluMOvo1L10tLIvFlpt6qKpiXKYxe40Wji7lr62gyrNv46WL3ccYcYWa
 jZi6Ml0t4C/xkZRm0iw1q+QkrWY9vqeGrgT8VLoeIcHijhYeEEebOllYvSIdsb6ZZ3F8JlBAbHB
 oFDPYayUcu3nGbju3Mo/r8EdpAkF6/kWR8PpM9aoPBpzKLfpKzS2QdrbV0GubaS807Eg/9nsH1Q
 cbc9bma/JmPn53q6+4kt8yRb8udikTMX4Pk0q68ZU4DpMjY+qAWjR+g96yqvAO2Bplf9TEb7+gV
 3
X-Received: by 2002:a17:90b:4a81:b0:3b3:b0f4:1bf5 with SMTP id
 98e67ed59e1d1-3b98f68ece5mr21169a91.25.1797543523621; 
 Thu, 17 Dec 2026 13:38:43 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:43 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 24/24] hw/arm/boot: Skip bootloader for confidential guests
Date: Thu, 17 Dec 2026 15:37:57 -0600
Message-ID: <20261217213757.2945959-25-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42a.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

An independent verifier needs to reconstruct the content of guest memory
in order to attest that it is running trusted code. To avoid having to
reconstruct the bootloader generated by QEMU, skip this step and jump
directly to the kernel, with the DTB address in x0 as specified by the
Linux boot protocol [1].

[1] https://docs.kernel.org/arch/arm64/booting.html

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 9b3d3558bcbc..da4f399a3026 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -731,7 +731,13 @@ static void do_cpu_reset(void *opaque)
             if (cpu == info->primary_cpu) {
                 AddressSpace *as = arm_boot_address_space(cpu, info);
 
-                cpu_set_pc(cs, info->loader_start);
+                if (info->confidential)  {
+                    assert(is_a64(env));
+                    env->xregs[0] = info->dtb_start;
+                    cpu_set_pc(cs, info->entry);
+                } else {
+                    cpu_set_pc(cs, info->loader_start);
+                }
 
                 if (!have_dtb(info)) {
                     set_kernel_args(info, as);
@@ -821,7 +827,8 @@ static ssize_t arm_load_elf(struct arm_boot_info *info, uint64_t *pentry,
 }
 
 static uint64_t load_aarch64_image(const char *filename, hwaddr mem_base,
-                                   hwaddr *entry, AddressSpace *as)
+                                   hwaddr *entry, AddressSpace *as,
+                                   bool confidential)
 {
     const size_t max_bytes = LOAD_IMAGE_MAX_DECOMPRESSED_BYTES;
     hwaddr kernel_load_offset = KERNEL64_LOAD_ADDR;
@@ -873,7 +880,8 @@ static uint64_t load_aarch64_image(const char *filename, hwaddr mem_base,
              * bootloader, we can just load it starting at 2MB+offset rather
              * than 0MB + offset.
              */
-            if (kernel_load_offset < BOOTLOADER_MAX_SIZE) {
+            if (kernel_load_offset < BOOTLOADER_MAX_SIZE &&
+                !confidential) {
                 kernel_load_offset += 2 * MiB;
             }
         }
@@ -957,7 +965,8 @@ static void arm_setup_direct_kernel_boot(ARMCPU *cpu,
     }
     if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64) && kernel_size < 0) {
         kernel_size = load_aarch64_image(info->kernel_filename,
-                                         info->loader_start, &entry, as);
+                                         info->loader_start, &entry, as,
+                                         info->confidential);
         is_linux = 1;
         if (kernel_size >= 0) {
             image_low_addr = entry;
@@ -1098,8 +1107,11 @@ static void arm_setup_direct_kernel_boot(ARMCPU *cpu,
         fixupcontext[FIXUP_ENTRYPOINT_LO] = entry;
         fixupcontext[FIXUP_ENTRYPOINT_HI] = entry >> 32;
 
-        arm_write_bootloader("bootloader", as, info->loader_start,
-                             primary_loader, fixupcontext);
+        /* Immediately jump to the kernel when guest is a Realm */
+        if (!info->confidential) {
+            arm_write_bootloader("bootloader", as, info->loader_start,
+                                 primary_loader, fixupcontext);
+        }
 
         if (info->write_board_setup) {
             info->write_board_setup(cpu, info);
-- 
2.53.0


