Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5BE606A332
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RfG4j7Kp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mP-00056a-RC; Thu, 03 Dec 2026 06:15:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ju-0004Qd-W2
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jo-0001tF-JA
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:38 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so8185826f8f.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296349; x=1796901149; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rN3vk6JykwVcllPqb2dj5Z2YQoRjBlnzilEKM0dxglk=;
 b=RfG4j7Kpqpf2qWhgscomO92dMljjtirWPJzoxas1bUEB1Xg/51dARgLCLTdC/89vpj
 dP3TbyS/VQIHJA0ff+LNykZgCawnR87wtSAMzuxqCc48K9bLDiAnqIyANq4EdHR8P1hq
 Of27njd1rpkynX7vGp5NaxmwNWzFhjb5w5sg4E+FpbwTaSCCPMXcZVm3RPiuCRzTMFvB
 Nx44hSNpdre/Fy7ygo8lFv404My/kQwSy1rCu1Okz1xpTS1/I3AVXIj59OaQW1P3YFt4
 ASGsJnT7/sOitY8RWPDpedBeR9nur6QKykTg7uoiH2QgT8Xbyw6s3EEhtUBmEgK/spFb
 Ha4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296349; x=1796901149;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rN3vk6JykwVcllPqb2dj5Z2YQoRjBlnzilEKM0dxglk=;
 b=zaLC+WznBzw0UVlImMe39zFmTq4HS2RK0/ElrDWgj0zN3aXdHyFsMYuFZHbxuTQYLd
 xrkEOyk3XwPOtAhm9JuME6ByuxRVJjY6c9oJGKkkUsxXNU+dv/+NxTPM4t47jYf4PzcA
 EPYo2UWUZPFedNqjf+iwcCxazqTtQ5ZeOsbW2hQso0Ew3bevLoVKQjEdKyU0q2QAayhq
 Qg7iGi7z6lWNHIbDXVJ+EN2cxeso7FkkK1f4lZpCaLWJt5UDDbF9xTNdX0jUqnBbQXX9
 uXfx1l6hmjC13++3Za6bJTOAIifv4G2y+uXyqvbrhUQ+gIBIu01+ij1mDBqBdVoQlVOr
 1+rQ==
X-Gm-Message-State: APuU4Z/ezkERgdZUj6YeSEXxOC7ZgG3M62Ca3ciUiYsxBUi0IqZwOOmP
 Io2EsMJM6qEBc/pBaXLr4qNBnV0+FcMzOMehvBjfwE0hVNTMvW0NsmvJyRGgMo6m+0C5gwmn2Gr
 6gLQe
X-Gm-Gg: AZFdTZe4Kb5cmc+8hVCwRm3bmVD8FgXcolFBI2vvyLx77MTrsEJQkuvT3pgwIDjy9DW
 2xQ7HvgRLspe+whaS5HOgRKuPDaEZn8gz0xzl+hKA4nc3kxkGKT8HMYt7KzoVpNngdrYuXDLdFO
 2d5mofDdG15uYvHHZupmulncikSRtF9zLCZ1HysEiI5kZMFFvgv6WjXVbR40SJt39xmgIC9rNIH
 XelhZN76+PLOZGjvhjSh8Zg0JTI+izjt79MXaDUX9h2Xn/7XTi4hN+hxJgSgh+oEgiCirigeSe3
 BL7pN2AfJ7BWb3NOhwZFb7B+nK0JsZCUz2CvaThenJ4VS89UFaEXib3o+aMUYBeGz54svKSNfPl
 fsO2KvZQ10aAWRAVhwJVwJ2hK/qsIIAiBNaxCtIQMN3uPoa0zbvTKcZ+i2SpS1AsjOZ6T26lz5A
 8Q8HT64zzxsD+GK/6eFkiaiENZK0Cz+Pa6ndXkDTWFyXiP1FklYViIzItGCh9C/z+kfZS67ua+s
 xjMEASiNAr/PLkDF8neoSyE1QMRwJY+m7rCWb8SIgTEdBBZu2X5iZj2ExAyRtTDk7Vt+AE5m2tP
 r9VlURJWAwc8l6qMvMKzqdYt9x8+qiWjSdyRS3nvd/uVBodKeQv89DJ98bWfjiV3mVO2ed+xWV0
 BBD3mggam8WXrwJ9kXM+tGmikjV2KZlKoj9NjJIEyb++ynn655j5grUw=
X-Received: by 2002:a5d:5f86:0:b0:4ac:f79a:28ab with SMTP id
 ffacd0b85a97d-4acf79a2aa2mr81721255f8f.8.1796296349558; 
 Thu, 03 Dec 2026 03:12:29 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:28 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 68/77] hw/intc/arm_gicv5: Implement irs_recalc_vhppi()
Date: Thu,  3 Dec 2026 11:11:09 +0000
Message-ID: <20261203111118.1380524-69-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recalculate the highest priority pending virtual interrupt for a
specified (VM, VPE) when we're called for interrupt state changes.
Because vSPIs and vLPIs are both stored in ISTs, we can reuse our
existing lpi_cache_get_hppi() function by making it take an extra
type argument for which kind of interrupt it is working on.

The logic for generating a doorbell interrupt if necessary for
a non-resident VPE will be added in a later commit.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c  | 43 ++++++++++++++++++++++++++++++++++++++++---
 hw/intc/trace-events |  2 ++
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index f75c9ce0f8f..7efc9969f7b 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -29,6 +29,7 @@ typedef struct VMTE VMTE;
 typedef struct VPE {
     VMTE *vmte;
     hwaddr vped_addr;
+    GICv5PendingIrq vhppi; /* vHPPI candidate, if any */
     uint32_t cpuidx; /* CPU we're currently resident on */
     uint32_t db_intid; /* doorbell interrupt ID */
     uint8_t dbpm; /* doorbell priority mask */
@@ -193,6 +194,7 @@ static MemTxAttrs irs_txattrs(GICv5Common *cs, GICv5Domain domain)
 typedef struct GetHPPIUserData {
     GICv5PendingIrq *best;
     uint32_t iaffid;
+    GICv5IntType type;
 } GetHPPIUserData;
 
 static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
@@ -209,7 +211,7 @@ static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
     prio = FIELD_EX32(l2_iste, L2_ISTE, PRIORITY);
     iaffid = FIELD_EX32(l2_iste, L2_ISTE, IAFFID);
     if (iaffid == ud->iaffid && prio < ud->best->prio) {
-        id = FIELD_DP32(id, INTID, TYPE, GICV5_LPI);
+        id = FIELD_DP32(id, INTID, TYPE, ud->type);
         ud->best->intid = id;
         ud->best->prio = prio;
     }
@@ -258,6 +260,7 @@ static void irs_recalc_hppi(GICv5 *s, GICv5Domain domain, uint32_t iaffid)
 
         ud.best = &best;
         ud.iaffid = iaffid;
+        ud.type = GICV5_LPI;
         g_hash_table_foreach(s->phys_lpi_config[domain].lpi_cache,
                              lpi_cache_get_hppi, &ud);
     }
@@ -566,9 +569,42 @@ static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
     /*
      * Recalculate the highest priority pending virtual interrupt for
      * the specified VM and vCPU.
-     *
-     * TODO: we will implement this in a future commit.
      */
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5PendingIrq best = GICV5_PENDING_IRQ_NONE;
+    GetHPPIUserData ud;
+    VPE *vpe = vpe_for_vpeid(vmte, iaffid);
+
+    if (!vpe) {
+        trace_gicv5_irs_recalc_vhppi_fail(domain_name[vmte->domain],
+                                          vmte->vmid, iaffid,
+                                          "IAFFID doesn't match valid VPEID");
+        return;
+    }
+
+    ud.best = &best;
+    ud.iaffid = iaffid;
+    if (vmte->lpi_ist.valid) {
+        ud.type = GICV5_LPI;
+        g_hash_table_foreach(vmte->lpi_ist.lpi_cache, lpi_cache_get_hppi, &ud);
+    }
+    if (vmte->spi_ist.valid) {
+        ud.type = GICV5_SPI;
+        g_hash_table_foreach(vmte->spi_ist.lpi_cache, lpi_cache_get_hppi, &ud);
+    }
+
+    trace_gicv5_irs_recalc_vhppi(domain_name[vmte->domain], vmte->vmid,
+                                 iaffid, best.intid, best.prio);
+
+    vpe->vhppi = best;
+
+    if (FIELD_EX32(cs->irs_cr0[vmte->domain], IRS_CR0, IRSEN) &&
+        vpe->vhppi.prio != PRIO_IDLE && vpe->resident) {
+        /* R_VBPZM: tell the PE about this vHPPI */
+        gicv5_forward_interrupt(cs->cpus[vpe->cpuidx], vmte->domain, true);
+    }
+
+    /* TODO: we may need to generate a doorbell interrupt. */
 }
 
 static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
@@ -1467,6 +1503,7 @@ static void init_vpe_from_vpete(VPE *vpe, VMTE *vmte, uint64_t vpete)
         vpe->vped_addr &= ~MAKE_64BIT_MASK(0, QEMU_GICV5_VPED_SZ);
         /* Doorbell settings always start invalid */
         vpe->db_valid = false;
+        vpe->vhppi = GICV5_PENDING_IRQ_NONE;
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index b7435a47b94..c3142fbc08e 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -246,6 +246,8 @@ gicv5_deactivate(const char *domain, const char *type, bool virtual, uint32_t id
 gicv5_spi_state(uint32_t spi_id, bool level, bool pending, bool active) "GICv5 IRS SPI ID %u now level %d pending %d active %d"
 gicv5_irs_recalc_hppi_fail(const char *domain, uint32_t iaffid, const char *reason) "GICv5 IRS %s IAFFID %u: no HPPI: %s"
 gicv5_irs_recalc_hppi(const char *domain, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s IAFFID %u: new HPPI ID 0x%x prio %u"
+gicv5_irs_recalc_vhppi_fail(const char *domain, uint32_t vmid, uint32_t iaffid, const char *reason) "GICv5 IRS %s VMID %u IAFFID %u: no HPPI: %s"
+gicv5_irs_recalc_vhppi(const char *domain, uint32_t vmid, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s VMID %u IAFFID %u: new HPPI ID 0x%x prio %u"
 gicv5_vmt_valid(const char *domain, uint64_t base, uint8_t vm_id_bits, bool structure) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64 " vm_id_bits %u 2-level %d"
 gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now valid"
-- 
2.43.0


