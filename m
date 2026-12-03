Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0A9606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OE0i/ebh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4lz-0002od-4W; Thu, 03 Dec 2026 06:14:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jg-00049W-GW
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jW-000160-5N
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:23 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo568146f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296332; x=1796901132; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VICiNhSUdnrpNdX/8pfuUVp41GeP4L7Pe+6rY814i8A=;
 b=OE0i/ebhCIVlvI8Yo2j5N0BNCMT1+LwsV4pIH5LjmAHY1YA9fjZhDHbt/j4lafdsDp
 nhs7WVQhwjHlRbQsh4Ak5+Gv0ua5GmBb6mFlnjcK6pETwJ9Vr5Qtzl6WS56xsHYHLGQX
 w3E18oZE9SeAhP/eV94nY82s5ZIWf0mWKxjld8a5jv9C8CqZNxDqzRzuCaTYzj4QjEOP
 Gl3yXnQAKaMk8iNxlPV7HW/W83nv+q4tIX9eLO/Lhu/NeqNE+G+TQd7KmO4dRZXY6wwo
 2N8PaJqoGXD+Ng0UVTxldldxx/klGMTAGakJuj/6XAqQdwoJYvckminSzfbl1q1gWl9K
 8kQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296332; x=1796901132;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VICiNhSUdnrpNdX/8pfuUVp41GeP4L7Pe+6rY814i8A=;
 b=f/NvjB+oM2py2KoIbaAeS2H9dYnK6yXA7bmZGtO0RB0vwveTr05rYGv2y0IQa7k0WH
 4AEaLTJvV74YNv6zbpG5XerCqpsA0UebUZWpu6wyH2FAwjhwWIlCBL4EhPSmodLLWXN2
 GvOYe3Cux3l/5XzN6V09dYCLbo80oqwWmLSO/WCVJVBRiG4NYXr+ovYGm/8xpoPTsxuM
 kaSq5UK8XINMKePCHhuktAZk3+jnnHPEsRPtA2wSiYrX84SN1JDlUItOMm7idaj3IVM1
 5pR5KhHHUh1mieqtXQS+lQ+36RHmzYowXHJ6Nt1G3gBn7DqdEJo4JgGDDsipQ6C5xZac
 fGbg==
X-Gm-Message-State: APuU4Z/iQBEkXpV0xlyGj9jsG71gE/fEG5krY7TOi1FBNtBptjzPrCju
 vntGDXII8Qa4E+IRou9C2aJytGc1k5NRHdEQqEcs8H0JHFuwhE8Akwnh1VZoGHl3MNhyI4GD9Ss
 QV+94
X-Gm-Gg: AZFdTZe8Nu/yn0S5NITKNUL7R+tsvjcNfvS7QRB7VyFGMvHaGjkyVdhFRz1sPZ0Jkkm
 ZN9d6S+KkqrGtrZdaGBRatcYUKwVImzR4xtAo0c9ELw6TUOsxoAQIQ2ef4WPPqd5UgiMbv8187X
 /aUtM3elxLxUjA7XRneRzoltDQ2P9ze59l9v9DKwAynw6fM+jS1sbZeviCdOSanpnnYt5Z7eITW
 IaWBgChDm0lC7Xw1tNiJM5VGpiigCjb/jDNr8X1i0EJpty8TSLaB/S1mVu7ovId4emr9nfAnCof
 CtzBUYkx11pPeC1zH/IlfQJikEbXXsRc3J5NP+W99SqdV6wuitLJk/taTCImhnZEELiFNt4QwZw
 K9TM6V7EM7tnVZwVZ7jUjxYHTVVmZE9nmWUGr2Q0Y2SOXe581wLe2pcbeiqmuCbqoSp/xykls5k
 yT7jB8AKc5d0JzS24akEQ3Ss/qhk/WcgWf/J+W4Wb33Eks/IXNgSvWZKoa9gI+wzYmTtoavKsBn
 k7JqMDm1q5JTTG2jM4JlvJONWLhNPbVUdjJFsoqh5vPMiuqKEKia9sjgOFsad9iDiA0Q6x2VkGK
 nsdjJoXwLlcX+pOo5jRZqp3oOewWWV9XEDyIG7bQIQKeyxFI+lLavHTlZ6xUV7csBhYBHI1ALCG
 6CMi/zgAomKqF6RBDjshtoM9t/WMlJtcR6A==
X-Received: by 2002:a05:6000:4606:b0:4ce:4963:cbdd with SMTP id
 ffacd0b85a97d-4cf4413ff91mr3358874f8f.5.1796296331903; 
 Thu, 03 Dec 2026 03:12:11 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:11 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 50/77] hw/intc/arm_gicv5: Populate VM cache when VM table
 becomes valid
Date: Thu,  3 Dec 2026 11:10:51 +0000
Message-ID: <20261203111118.1380524-51-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike the IST data structure, the VM table entries are allowed to be
set up in guest memory with the VALID bit set, so that the VM becomes
valid when whe VM table is made valid (e.g.  by setting up the L1 VM
table in IRS_VMT_BASER, or by making an L2 VM table valid through
IRS_VMAP_L2_VMTR).  So we need to scan through the VM table in memory
to populate the hash table when these things happen.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_regs.h |  3 ++
 hw/intc/arm_gicv5.c              | 80 +++++++++++++++++++++++++++++++-
 2 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index a2bd6e4fe17..a08aff61a20 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -296,12 +296,15 @@ FIELD(L2_VMTE_3, SPI_ID_BITS, 59, 5)
 
 /* Size of L2 VMTE in 64-bit words */
 #define L2_VMTE_WORDS 4
+/* ...and in bytes */
+#define L2_VMTE_BYTES (L2_VMTE_WORDS * sizeof(uint64_t))
 
 /*
  * L2 VMTEs are always 32 bytes, and the L2 table is always 4KB,
  * so the lower 7 bits in a VM ID index the L2 table.
  */
 #define VMT_L2_IDX_BITS 7
+#define VMT_L2_TABLE_SIZE 4096
 
 /*
  * Format used for gicv5_request_config() return value, which matches
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 1120026851a..2eb85d0e504 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1251,6 +1251,72 @@ static void cache_vmte(GICv5Common *cs, GICv5Domain domain,
     trace_gicv5_cache_vmte(domain_name[domain], vmid);
 }
 
+static void fill_vmt_cache_from_l2_vmt(GICv5Common *cs, GICv5Domain domain,
+                                       GICv5VMTConfig *cfg, hwaddr l2_addr,
+                                       hwaddr l2_limit, uint32_t vmid)
+{
+    /*
+     * Scan an L2 VM table in guest memory, and populate our VMT
+     * cache for each entry that is marked as valid.
+     */
+    for (; l2_addr < l2_limit; l2_addr += 32, vmid += 1) {
+        uint64_t l2_vmte[L2_VMTE_WORDS];
+
+        if (!read_first_vmte_word(cs, cfg, l2_addr, l2_vmte)) {
+            goto txfail;
+        }
+        if (FIELD_EX64(l2_vmte[0], L2_VMTE_0, VALID) == 0) {
+            continue;
+        }
+        if (!read_other_vmte_words(cs, cfg, l2_addr, l2_vmte)) {
+            goto txfail;
+        }
+        cache_vmte(cs, domain, cfg, vmid, l2_vmte, l2_addr);
+    }
+
+txfail:
+    /* Reportable with EC=0x0 if sw error reporting implemented */
+    qemu_log_mask(LOG_GUEST_ERROR, "L2 VMTE read failed for VMID 0x%x at "
+                  "physical address 0x" HWADDR_FMT_plx "\n", vmid, l2_addr);
+}
+
+static void fill_vmt_cache_from_l1_vmt(GICv5Common *cs, GICv5Domain domain,
+                                       GICv5VMTConfig *cfg)
+{
+    /*
+     * Scan the whole VM table in guest memory, and populate our VMT
+     * cache for each entry that is marked as valid.
+     */
+    if (!cfg->structure) {
+        hwaddr l2_limit = cfg->base + (1ULL << cfg->vm_id_bits) * L2_VMTE_BYTES;
+
+        fill_vmt_cache_from_l2_vmt(cs, domain, cfg, cfg->base, l2_limit, 0);
+    } else {
+        uint32_t vmid = 0;
+        hwaddr l1_limit = l1_vmte_addr(cs, cfg, (1ULL << cfg->vm_id_bits));
+
+        for (hwaddr l1_addr = cfg->base;
+             l1_addr < l1_limit;
+             l1_addr += 8, vmid += VMT_L2_TABLE_SIZE / L2_VMTE_BYTES) {
+            MemTxResult res;
+            uint64_t l1_vmte;
+            hwaddr l2_addr;
+
+            l1_vmte = address_space_ldq_le(&cs->dma_as, l1_addr,
+                                           cfg->txattrs, &res);
+            if (res != MEMTX_OK) {
+                continue;
+            }
+            if (FIELD_EX64(l1_vmte, L1_VMTE, VALID) == 0) {
+                continue;
+            }
+            l2_addr = l1_vmte & R_L1_VMTE_L2_ADDR_MASK;
+            fill_vmt_cache_from_l2_vmt(cs, domain, cfg, l2_addr,
+                                       l2_addr + VMT_L2_TABLE_SIZE, vmid);
+        }
+    }
+}
+
 /* Data we need to pass through to irs_clean_lpi_cache_entry() */
 typedef struct CleanLPICacheUserData {
     GICv5Common *cs;
@@ -1455,6 +1521,9 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 
         cfg->valid = true;
 
+        /* The VMT may already have some VMTEs with VALID=1 */
+        fill_vmt_cache_from_l1_vmt(cs, domain, cfg);
+
         trace_gicv5_vmt_valid(domain_name[domain], cfg->base,
                               cfg->vm_id_bits, cfg->structure);
     }
@@ -1466,7 +1535,7 @@ static void irs_vmap_l2_vmtr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     GICv5VMTConfig *cfg = &s->vmt_config[domain];
     uint32_t vmid = FIELD_EX64(value, IRS_VMAP_L2_VMTR, VM_ID);
     bool m = FIELD_EX64(value, IRS_VMAP_L2_VMTR, M);
-    hwaddr l1_addr;
+    hwaddr l1_addr, l2_addr;
     uint64_t l1_vmte;
     MemTxResult res;
 
@@ -1513,6 +1582,15 @@ static void irs_vmap_l2_vmtr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         goto txfail;
     }
 
+    /*
+     * The L2 VM table we just made valid can have VMTEs which
+     * already have VALID=1 set: read them into the VM cache.
+     */
+    l2_addr = l1_vmte & R_L1_VMTE_L2_ADDR_MASK;
+    fill_vmt_cache_from_l2_vmt(cs, domain, cfg, l2_addr,
+                               l2_addr + VMT_L2_TABLE_SIZE,
+                               vmid & ~MAKE_64BIT_MASK(0, VMT_L2_IDX_BITS));
+
     trace_gicv5_vmap_l2_vmtr(domain_name[domain], vmid);
 
     return;
-- 
2.43.0


