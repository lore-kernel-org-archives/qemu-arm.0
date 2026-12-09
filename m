Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7997606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ct1i0Oey
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6l-000630-5Y; Wed, 09 Dec 2026 15:17:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO69-0005RJ-Vh
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:17:11 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO66-0001nM-DW
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:17:08 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04b676219so9500245ad.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847425; x=1797452225; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
 b=Ct1i0OeyQg8UMgBLkad10jgZSQAwGnC9+Ttci/gHcVGTGd+CUnKVNo16dDxY7INubm
 LYNkpY4503IZyXowlv6aFDtgO55z9tZ5lAokp19GhjK5oG3lZIDZnkmlWATNBttLmfKC
 P9tbUAqup5U0mR4XVj6X8pJYq9fpy2CNzzWSesKEJks+Vpf+lYP4ncYlh2PfnKDEIYWX
 JeB7OszByOjFSpN2wNXVE5ml4wdqyy0FxFB0/IXQ0r/6QhU26kXFmWz13a1EjtmuRrBw
 vZIQKjPHYAab6E82UoObtPv0IgzPJnLBhNmDr9WJ4zidZ9JSAhNKDPDxfm1f7ezU9GUl
 zn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847425; x=1797452225;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+u6Yq2Kmh1DA6S9pJr7fqXJM24Inl6fgSOuDXL+1Qo=;
 b=qn84N7XMYCnHYM012Hf6BKKJr1rXRWS8aWeMaK7/osHx8YmnYTNUzn3vsoVa7HBsW8
 1iCedLW8SHBFIMneZIXBd7cofS9nUEkUxBm+34hGL7Kkyx11xPBB+wOLhtZPJzibpSuq
 zmFBkmA78RUsK0E0U4df6GPKUoC+Jetx5apSP45LfxjjdcCkVwK+KR3rSJluZd7Duc7g
 JTysUNbogVh8Rtw5mGwkNtm3/NpQiKJLTSo11hF71zO7sHFoM07th1ZRAwFBGXbWkSTg
 CLcDnhZJlvTnbWuVUvobe6fVg2hHMgtZBW768U83ekvblzAiPyWl5ayKkRIazihngax0
 UhcA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsBBPcHobTMWZKok4eFIVH6nWluCTwFr5nZn0XjNNQUwO4SK1Lj2D1h8psMNjw6ruHzFuMbzyDtw==@nongnu.org
X-Gm-Message-State: AB4q+uGUoKn9pAhBa7a4Xp93lLSQezV6SEPRrnVD/Hw2EDA03SV0oJYm
 NgJXOeAVIk9dVg84d27FRPhN8Jy+crxNRGz6rI62F7Ep2c9vVLnFDCfZJoeM7JTAbsk=
X-Gm-Gg: AZFdTZdC6QkR6ni2LrBWOtVX2Cqxy/pSVPTnvDMTvVp86+pnKcd+JEGbarj/Gl2+XG5
 6wPUQk4YCzDDxYMUWkFf1kRkBg4BgfFeUWxCKJ1zlpDDXNGeF9pFAD5ADYLRde3eSisCgFX17nU
 fJ3RSyatsDdoVGn9XWICeuS93AuJHO1eN70I9AgDjkBZDFpxa1fiEolrRpHy0wOpOEBqvRnv+Gh
 CXpZwt8/EvpqbXgFp8++E0mfIM01yrAITojJtNFBeZwzuhM/mZV8eBgqOKcuU1LEyZLmecDBOG3
 1xdnqBnXfslhZaxCH4i0K0r+d+37hqWnmndV55VxKb76iSsE2luhTQp0jGKuIJ9plrBl8Cj0Rs0
 6hrt7zD6BLazY8eSGe9MDxRPUxB0daTSBBBxoeOHVgVDsIZvHM0FWTNHEQC+PB+B6WUZCgEZlK4
 sQfW4Qmfcm058/RjSaaDBZitoQQOKUcAzIr6D2bvCXVJAoPW9PqLClPdJWI0PKRTz1qaGpPRDAs
 KYVifR902hsx1Ac3iMIxWZXf6DmIj0F6UiJENqFRDJsUhr6hDXFb8tRfCyVElLIwa7dBnvNXGg7
 pSewEJQ4ScwEuIlrLmQdYai7JU7tIb/CZNnjtTJHCWznhCxqyqumddo=
X-Received: by 2002:a17:903:2f10:b0:2f0:3d6d:a089 with SMTP id
 d9443c01a7336-2f42c3410c9mr39467035ad.1.1796847424927; 
 Wed, 09 Dec 2026 12:17:04 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:17:04 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 24/24] hw/arm/boot: Skip bootloader for confidential guests
Date: Wed,  9 Dec 2026 14:16:27 -0600
Message-ID: <20261209201627.358877-25-mathieu.poirier@linaro.org>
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


