Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E845606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VPU+y6aG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mU-0005Xu-UY; Thu, 03 Dec 2026 06:15:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004Hv-Ke
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jc-0001VD-7U
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-5c158c4c15fso981495e87.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296338; x=1796901138; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=05sdDe2QOr9XVAUUSi2yRTXV3uAIy0rK9GlQXgq0Q7A=;
 b=VPU+y6aGQvy1O0YqLC9IHdupLptgHNyhx/vqwsEeT2w8UnsQhnusYqhnOV7oZJXrK6
 aTWlJNM4+WOnyHaYofNu85ibpwPPsa5S5B7py6jGcn5L5oHgjBMjPPcnMHv/MfsYkgPw
 QbnlrOaFgREQWYt5Z+GOeg0tbRIM6bYEEu+bvLACCoJB3AjXv2Xg1bKmbrAbs5FR0EBq
 HnB2q+1irckVm+Uk1BZc9dY1R9k05uNKv/JkDeLpZ+xUQUFPuYlx4IcPklyKZT6qvtqN
 KJqEdBGSSBo2ufFFrpkEopVrzvDlUNyLgSC8f2cVP0xsnqVzDcGkNojyR1UdPyJak0oW
 Zobg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296338; x=1796901138;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=05sdDe2QOr9XVAUUSi2yRTXV3uAIy0rK9GlQXgq0Q7A=;
 b=IHIsy8VQIU++hLhxF2G1J0hqv+Sk9+hmhnXf9m/nwUM4eBcw4dBS4OiF0S+7lhbPRT
 mhhf79S46BDPRGHCON+8xN4NK2pq3bCjbDoE/MGPLCpJlhd12b9ZmEJXsfVG5yqaizgW
 Ew9BHWf2ExKA0It7DBeZejZilBLF5KWrdbRboq0nOiDChamU+CSDRNHV0g94PRnEabXn
 OddLGOx3S+36Rz/oTvq+P+tAg7SoBhWEsBX7V/3lxLs6MYYO92SkYQW216NMDbqCz8Mz
 Fdgu+wgf9qfpabLNnnl5T6X8SuG+PQ6bdWuFEUin5alEybfVVbYjYwEcAcbv5zWnwjg9
 pf1g==
X-Gm-Message-State: APuU4Z8qOn6PpQhBo7d29iik9UoQ+nDNnzEzQTRikCbAup6sFQ5MtXhr
 Ifr4oqAIH+TE8WSQ3LjfkUAB77zks8igEpbFsTj6cGaY/9c0dOBXNKKxgRBe5QX42mpaJ19Hc84
 YvxmL
X-Gm-Gg: AZFdTZeJi8Ktjkv/PVRL/sR2grRxymA3rjxhSVTMlaHn/N7NwWbUs64py+GLY7xIvZD
 m2pO7ycF4J3+CY9q9qZSv7S2OdGl/qIK/v0MGX21YoHPWGgvLIfZOkcGgtyuONL/ar6feWNeYSP
 TIS7KthTFG+qf3aeqRyl10Bzlm9gv79DiKvmAZmGhwUmcyk4tgkPpOo5aHnsQqkW13PgjQtOh7Q
 8R8kpZP4aCoDsmJeP+OqRA1iUU/SilXlNImN++FPEzatga8RVE8sQ+D0kBUg5SyFhsmB68v3yS2
 5uTw6Kw5saMwfYHZqTOyVNuWqR5Kks0u2f88D78nyIwPNSQwb8C8LRIPKOijNLnl3rlA60N1qf9
 8+W7T4SIISn5+HXJ7UojbDcoIJYTAFgxDpwONMFuKYxh80FiNF/87lJ21mqCPo21+7b537HctMm
 VMJenodPKn69PfHzJoZy7OfPLviQac96JhIu/5y/oBYIgWp60JhFxL+kXhs2YwLUTSqVH73AWSs
 kp0gpt3pJS5UGVL+TWbelUuthV4F9cHSHXrz476YFZ2Ea1PGa3unGSB8wl17gNYhn4gg4t+ZffB
 hBPlkhgj6w0+BE/7UfZie40GHysgo773lgFaudqAgEjjZzYEilhaP5M6Pcysug8xAsnW+y9h+Gr
 7E/zW3fM/UaxBYx6h64RHqSkaj838fj8W6Q==
X-Received: by 2002:a05:6512:128b:b0:5bf:f6c1:430c with SMTP id
 2adb3069b0e04-5c3799a3030mr435623e87.8.1796296337659; 
 Thu, 03 Dec 2026 03:12:17 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:17 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 56/77] hw/intc/arm_gicv5: Implement IRS_VPE_SELR and
 IRS_VPE_STATUSR
Date: Thu,  3 Dec 2026 11:10:57 +0000
Message-ID: <20261203111118.1380524-57-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=peter.maydell@linaro.org; helo=mail-lf1-x12f.google.com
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IRS provides a set of registers to allow software to read and
write the configuration of a VPE.  IRS_VPE_SELR selects the VPE to
operate on, IRS_VPE_STATUSR indicates whether that selection was
successful, and other registers like IRS_VPE_DBR will then provide
access to the config for the selected VPE.

Implement IRS_VPE_SELR and IRS_VPE_STATUSR, for the "select a VPE"
part of this mechanism.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |   2 +
 hw/intc/arm_gicv5.c                | 111 +++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |   6 ++
 hw/intc/trace-events               |   1 +
 4 files changed, 120 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index c8574f66a63..5823a7f78a0 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -96,6 +96,8 @@ struct GICv5Common {
     uint64_t irs_vmap_vistr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_l2_vistr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_vper[NUM_GICV5_DOMAINS];
+    uint64_t irs_vpe_selr[NUM_GICV5_DOMAINS];
+    uint32_t irs_vpe_statusr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 19d8ce815d9..9efa082cbca 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -117,6 +117,24 @@ static void VMTE_free(void *data)
     g_free(vmte);
 }
 
+static VPE *vpe_for_vpeid(VMTE *vmte, uint32_t vpeid)
+{
+    /*
+     * Return the VPE struct for the specified VPEID for this VM, or
+     * NULL if there is no such valid VPE.
+     */
+    VPE *vpe;
+
+    if (!vmte || vpeid >= (1 << vmte->vpe_id_bits)) {
+        return NULL;
+    }
+    vpe = &vmte->vpet[vpeid];
+    if (!vpe->valid) {
+        return NULL;
+    }
+    return vpe;
+}
+
 static bool gicv5_domain_has_virt(GICv5Common *cs, GICv5Domain domain)
 {
     /*
@@ -1948,6 +1966,56 @@ txfail:
                   vmid, vpeid, vpete_addr);
 }
 
+static VPE *vpe_from_selr(GICv5 *s, GICv5Domain domain)
+{
+    /*
+     * Return the VPE for the VM/VPE indicated by the current value of
+     * IRS_VPE_SELR, or NULL if none.
+     */
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid, vpeid;
+    VMTE *vmte;
+
+    if (FIELD_EX64(cs->irs_vpe_selr[domain], IRS_VPE_SELR, S) == 0) {
+        return NULL;
+    }
+
+    vmid = FIELD_EX64(cs->irs_vpe_selr[domain], IRS_VPE_SELR, VM_ID);
+    vpeid = FIELD_EX64(cs->irs_vpe_selr[domain], IRS_VPE_SELR, VPE_ID);
+
+    if (!cfg->valid || vmid >= (1 << cfg->vm_id_bits)) {
+        return NULL;
+    }
+
+    vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    return vpe_for_vpeid(vmte, vpeid);
+}
+
+static void irs_vpe_selr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    uint32_t status = R_IRS_VPE_STATUSR_IDLE_MASK;
+    VPE *vpe;
+
+    /* RES0 if we don't have virt */
+    if (!gicv5_domain_has_virt(cs, domain)) {
+        return;
+    }
+
+    cs->irs_vpe_selr[domain] = value;
+
+    vpe = vpe_from_selr(s, domain);
+    if (vpe) {
+        /* We successfully selected a valid VPE */
+        status |= R_IRS_VPE_STATUSR_V_MASK;
+    }
+
+    trace_gicv5_irs_vpe_selr_write(domain_name[domain], value, status);
+
+    cs->irs_vpe_statusr[domain] = status;
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -2167,6 +2235,30 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_SELR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_vpe_selr[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VPE_SELR + 4:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_vpe_selr[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VPE_STATUSR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = cs->irs_vpe_statusr[domain];
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -2334,6 +2426,14 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_vmap_vper_write(s, domain,
                             deposit64(cs->irs_vmap_vper[domain], 32, 32, data));
         return true;
+    case A_IRS_VPE_SELR:
+        irs_vpe_selr_write(s, domain,
+                           deposit64(cs->irs_vpe_selr[domain], 0, 32, data));
+        return true;
+    case A_IRS_VPE_SELR + 4:
+        irs_vpe_selr_write(s, domain,
+                           deposit64(cs->irs_vpe_selr[domain], 32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -2466,6 +2566,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_SELR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = cs->irs_vpe_selr[domain];
+        } else {
+            /* RAZ/WI if no virt */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -2496,6 +2604,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VMAP_VPER:
         irs_vmap_vper_write(s, domain, data);
         return true;
+    case A_IRS_VPE_SELR:
+        irs_vpe_selr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 6e0e2295fde..553598e3178 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -9,6 +9,7 @@
 #include "qemu/osdep.h"
 #include "hw/intc/arm_gicv5_common.h"
 #include "hw/intc/arm_gicv5_stream.h"
+#include "hw/intc/arm_gicv5_regs.h"
 #include "hw/core/qdev-properties.h"
 #include "qapi/error.h"
 #include "trace.h"
@@ -113,6 +114,11 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmap_vistr, 0, sizeof(cs->irs_vmap_vistr));
         memset(cs->irs_vmap_l2_vistr, 0, sizeof(cs->irs_vmap_l2_vistr));
         memset(cs->irs_vmap_vper, 0, sizeof(cs->irs_vmap_vper));
+        memset(cs->irs_vpe_selr, 0, sizeof(cs->irs_vpe_selr));
+
+        for (int i = 0; i < NUM_GICV5_DOMAINS; i++) {
+            cs->irs_vpe_statusr[i] = R_IRS_VPE_STATUSR_IDLE_MASK;
+        }
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index cc242125d6a..36c952d3c2f 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -253,6 +253,7 @@ gicv5_cache_vmte(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u valid
 gicv5_irs_vmap_vistr_write(const char *domain, uint32_t vmid, const char *type, const char *what) "GICv5 IRS %s VM ID %u %s IST now %s"
 gicv5_initialize_vpet(const char *domain, uint32_t vmid, uint32_t vpeid, bool valid) "GICv5 IRS %s VM ID %u VPE %u starts as valid %d"
 gicv5_irs_vmap_vper_write(const char *domain, uint32_t vmid, uint32_t vpeid) "GICv5 IRS %s VM ID %u VPE %u now made valid"
+gicv5_irs_vpe_selr_write(const char *domain, uint64_t selr, uint32_t status) "GICv5 IRS %s IRS_VPE_SELR written 0x%" PRIx64 " IRS_VPE_STATUSR now 0x%x"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


