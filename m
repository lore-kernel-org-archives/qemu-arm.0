Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E99606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l6ZuXhlA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4m3-0003Cd-5X; Thu, 03 Dec 2026 06:14:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ji-00049t-ES
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:31 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jY-0001Js-En
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:26 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so13506311f8f.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296335; x=1796901135; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpssE5F3sWgHXB79Sx7glpTAw29FvnjD+3s7r1OWdW4=;
 b=l6ZuXhlA0H0eMco+cU4qZc7GNs3zhhaLCmQfDLQS/H1LNRMvqvhB5B8V/Qo5dGQ4N5
 Op9fR1d3DKIxYiSz5XJ5uxVceAXq83AfdKgq+pH2mxiImq36f7P90vn6SgTz32eXslWk
 x1Vq99gBczcFSkmE/0JGSgjynTerB1sQyZJ92D2zmx6JX9hkPDEvVIEz5kMPKZD+XZfS
 AlNmtMI8/SGI5W3gso96PzIUv5fuDZZbp5NCD0vhZut6Z2aN98EmLkvqMOgEAhT0AdcI
 V+KEplOwh/a0+cu0Q7K+XElBehm0gjPTCTMJEmikVq01uqFnMhHa6IZuVK5EAuVxyFYm
 ODbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296335; x=1796901135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpssE5F3sWgHXB79Sx7glpTAw29FvnjD+3s7r1OWdW4=;
 b=AcZAYpYt/9emlKcvaKSr1aW6TPD26XKBWv9isn8oc40lORqx8ipYY0QY0BGdUzNdnI
 3KXmxINanXKNj7VHlZw+G15R5+IctVBn42BxNPURr4ali5uC4inKj5hPAsyJBy/lG3wm
 2Njpe3IMWETWia0aHZqgLC+pYKGwOLDWpih2eqddiFEE6GW2jjfxqCK9eM5BSvMGtMpV
 5l/+mQxMcJnokol7LTvu7mGiHxw0vh+/9WQfChZ2Wt/TbqcCQXBidpj6LgdMj1hQOE5j
 hW8j5gyR15TI24W1C+JGqIpW7GYEmR/mrnbbqFTGfcZasA5sy4JIAswLxz0X1mqgDIOs
 nryQ==
X-Gm-Message-State: APuU4Z8A85T1jplUjGmQJy8//ERV/v7XSe153R+aOAvaPQ7806A/UsWw
 R5bF1mWxZBJdlB6khbvyQaSd93cQjg/6ym+YfEIGDKjjbeDTVGwrPB61rI03Zq8/XyVXcapOi1R
 QVyrA
X-Gm-Gg: AZFdTZdOdJELBQW+LM1vR3DvgfSKC38wJK6SvnVLeyO96rQa96Ng+dbPthf3C3qDo+S
 fWOYWq8YIB4tdHAx7+HjHFZ+QMIIX4RWoZgpvgRRzvyPTd4WvjtTmWNRsa09Yn7sjUGi6kbn2bw
 sQIsOfAE7efy4FE/vAW4Xtn3JOInrOtQaES2DUqa13OmW37H0mkNUSqzOBgip9lYRDoPb2YYyJA
 lyZDwUqFDjHO/1kOstaQys8zEVKkWNkOYhFaNECzhuym7ToOZISGh9TdshD8hFEbA1P8HL2Fchz
 oR1OC4wVu54DKkLda5PnWYZDMb4N6wD6ZEnJFI3kfVhZU9mjtSgm0Q2UQ5fbgG8QtAqHnR9y3/4
 CQ0DSYrM18oVAYN5cQYnNxh4JAl6n5ewMax4dI5JGrDK0UPm5QKRf+tehL3yUMIrts/N5TNiYYw
 k8IToY3Xd8TryexIe3WolEprLR1GyvnxJpyq37x9CpQm2hxSsEb+bT6XmZmnDeRt+Jsku6Uu4hV
 z0/vW1laCsySgdNo+9JYzsEdh+zReTCL8iz3Yck+NSvWfKt6QIBqddDA0gD9x4DLWHMUqsMlxh8
 uh01NNbd1N4mKZRQQOfDBYonFLT+BZew9nuLSXMk+K03dId7G64SVr+jlluxfmBh4M17br4SjbD
 0WFd4z2JfRoNMRhNR0DZNwnT8Otau/+o2uAf1XJn0ee5AqXWB3i82Nzs=
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id
 ffacd0b85a97d-4abb46bc414mr80767866f8f.46.1796296334962; 
 Thu, 03 Dec 2026 03:12:14 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:14 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 53/77] hw/intc/arm_gicv5: Implement IRS_VMAP_L2_VISTR
Date: Thu,  3 Dec 2026 11:10:54 +0000
Message-ID: <20261203111118.1380524-54-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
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

The IRS_VMAP_L2_VISTR allows the guest to make an L2 entry in the
VM's VLPI or VSPI IST valid; it is the equivalent of what
IRS_MAP_L2_ISTR does for the physical LPI IST.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |  1 +
 hw/intc/arm_gicv5.c                | 77 ++++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |  1 +
 3 files changed, 79 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index 19e13693de9..8103f14ba44 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -94,6 +94,7 @@ struct GICv5Common {
     uint64_t irs_vmap_l2_vmtr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_vmr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_vistr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vmap_l2_vistr[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 2b0ab78acff..c25d4a8b542 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1791,6 +1791,46 @@ txfail:
                   vmid, vmte->vmte_addr);
 }
 
+static void irs_vmap_l2_vistr_write(GICv5 *s, GICv5Domain domain,
+                                    uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    uint32_t vmid = FIELD_EX64(value, IRS_VMAP_L2_VISTR, VM_ID);
+    bool m = FIELD_EX64(value,  IRS_VMAP_L2_VISTR, M);
+    uint32_t intid = FIELD_EX64(value,  IRS_VMAP_L2_VISTR, ID);
+    GICv5IntType type = FIELD_EX64(value, IRS_VMAP_VISTR, TYPE);
+    VMTE *vmte;
+    GICv5ISTConfig *vist;
+
+    if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid) {
+        /* Whole register RAZ/WI if no virt or no VM table */
+        return;
+    }
+
+    /* M bit is WO/UNKNOWN; write the other fields */
+    cs->irs_vmap_l2_vistr[domain] = value & ~R_IRS_VMAP_L2_VISTR_M_MASK;
+
+    /*
+     * M = 0 and bad VMID must be ignored; invalid TYPE is
+     * UNPREDICTABLE, and we choose to ignore
+     */
+    if (!m || vmid >= (1 << cfg->vm_id_bits) ||
+        (type != GICV5_LPI && type != GICV5_SPI)) {
+        return;
+    }
+
+    vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    if (!vmte) {
+        /* VM is not valid */
+        return;
+    }
+
+    vist = type == GICV5_LPI ? &vmte->lpi_ist : &vmte->spi_ist;
+
+    map_l2_istr(cs, vist, intid);
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -1978,6 +2018,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_L2_VISTR:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_l2_vistr[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMAP_L2_VISTR + 4:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_l2_vistr[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -2127,6 +2183,16 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
                              deposit64(cs->irs_vmap_vistr[domain],
                                        32, 32, data));
         return true;
+    case A_IRS_VMAP_L2_VISTR:
+        irs_vmap_l2_vistr_write(s, domain,
+                                deposit64(cs->irs_vmap_l2_vistr[domain],
+                                          0, 32, data));
+        return true;
+    case A_IRS_VMAP_L2_VISTR + 4:
+        irs_vmap_l2_vistr_write(s, domain,
+                                deposit64(cs->irs_vmap_l2_vistr[domain],
+                                          32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -2243,6 +2309,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_L2_VISTR:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = cs->irs_vmap_l2_vistr[domain];
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -2267,6 +2341,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VMAP_VISTR:
         irs_vmap_vistr_write(s, domain, data);
         return true;
+    case A_IRS_VMAP_L2_VISTR:
+        irs_vmap_l2_vistr_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 181171e000b..b52dba3d3b4 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -111,6 +111,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmap_l2_vmtr, 0, sizeof(cs->irs_vmap_l2_vmtr));
         memset(cs->irs_vmap_vmr, 0, sizeof(cs->irs_vmap_vmr));
         memset(cs->irs_vmap_vistr, 0, sizeof(cs->irs_vmap_vistr));
+        memset(cs->irs_vmap_l2_vistr, 0, sizeof(cs->irs_vmap_l2_vistr));
     }
 }
 
-- 
2.43.0


