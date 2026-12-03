Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC499606A33B
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDwqstt8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4kk-0007kz-Ht; Thu, 03 Dec 2026 06:13:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004Hx-VY
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jg-0001hE-1X
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:34 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so116859325e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296342; x=1796901142; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v1EtQ0EaYPSlBjaqnZJJ/EWjuy1WImlElWttGCdVTQU=;
 b=NDwqstt8KKZBGat1m4bxWmT1gJ5BK61X/CRPJ8LkuKApuJTfqY870UcwK792+PG7u3
 ZAc7N8sUdcllsZ4yUA4rb+C0lvWuO7GzvxbK3OWe8/+v4ImptTCg7TgQs1xbEQJBb0JB
 XlrHRycgohEJuEkey7XhvHHSI8Unne5oe50ocDWqNbLjMKUVTa9PJC9wARDxhpeRHho1
 dGrTbhTwZgIXc6tLOEeZm5oUFIorrkl9Q3OkaHJ/SsuA37lOKjlOHRlNSJKTLgTscHoz
 OrNdjRwImOvQyGPNkMH6vWRBMkM2SEPeSmP3v9lcIL5CuLXP3InuEeYU2g4pDdmKA43H
 fc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296342; x=1796901142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v1EtQ0EaYPSlBjaqnZJJ/EWjuy1WImlElWttGCdVTQU=;
 b=dZfUxCaE7mI2H7SMReVFOPozfQBmW13gdqH9j4AwoYpSSKdENM7mxQjEw+JdvLcslT
 eqs6r0nJR0RU1WjeTceQXM/j1LJvcuReYGs3/r/Dv3KlPEJFghTFgMh2N4hxK5TdCBGc
 bdu4TBUhs06Tn2R5klHYSVlmAzQfQMpwGg+PpYIIJVGUnu6qW/tKh0o2u6QLe1G0Nuqd
 +E05QjSa4rtBT9P02TsUpCKFkVcvpcHLFT0fuapx/iF6ocfKo4rqlFmgWOpK5buV2z0J
 IHqIbrCLtFr/xxhiRUn7J5xb99wbn/oPIcpVQNEpKUPLr6qo9lY4bqy7FC81S2hcpPpV
 zIyg==
X-Gm-Message-State: APuU4Z8e6HvxCD0+yE4hrZV/Ah0LxbxDRDarz2tpBTvljTb1ncPySQrr
 44sjM8QtjGy7rHS6WagGWBPq9fykOXcn5OaI11PCgAtntMa8v3zk0RrwoDL68YGjF/FwxFvkCUf
 4Jhta
X-Gm-Gg: AZFdTZd5UHFRzng9UCLfVlVKVh1EjAtVOZjm9McWP3LhPUXzfPaifoEK2dthc0miaLg
 bdwCrIml16647IohEApTInBtry4iVPEvfQzelYSVUsJxDRhaBcWtAs1XCd0P+KeqERU0eMw4wut
 8VvQMdCZYeOvFVbpy6zccHojG53x94DCDNpdNpDHg8eVhFIFYYTrkJC94Q7n8lwVrYXmJGoJCai
 LLaj/GkTt+yndt5QV1sGVeLAJpZOHhrD1BTjykRaL5MYa4zAmRLIXN9kTETapgEjw0wVnsYnbno
 LyBeFSmTWFkGIDbLKGBg39nqepypUYOo4cwgxzvMQAsvRBMpBh/8cCZB1wd9S/ZiDB0VKvwLb85
 IzKLJw/Lid9evhwgYZf+MQtHOAnUg4gbNDpNs9/XEkGApgIK94GEB44vjcU0ppAQ/LEN2hrB7YQ
 tPiEB4TqHA9sMpi2hWy5l4+R3R0jDRSqaNOwXwUHjz9Vk/MB5McqlrXhbIaSyeN2IzNxmlzm2Cg
 pHv6cef0YQoyHgan8s49RE+Kfk1AHcGjv1sVsBqz9XLvQnqwaO5lsAwAS2fVgAlCFWD+7QPVwgK
 Cnls6FMtFedZwO0bTwCQ8lm22fbMAbKdgdF4uUcaTGIlSx2MK2ccT7lzWwO812P+uje2lRQ1qEJ
 Y897BcRTJd+uG2m3LJwp/iqDUqz8mLd2tmKOq47way6cWDanDHVCrTpQ=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id
 5b1f17b1804b1-4bb88824b18mr845386295e9.33.1796296342512; 
 Thu, 03 Dec 2026 03:12:22 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:21 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 61/77] hw/intc/arm_gicv5: Handle virtual=true in
 gicv5_set_priority()
Date: Thu,  3 Dec 2026 11:11:02 +0000
Message-ID: <20261203111118.1380524-62-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32f.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gicv5_set_priority() function has a 'bool virtual' argument so the
CPU interface can tell us whether it is setting a virtual or physical
interrupt's priority. Implement the handling for this.

What we need to do is identical to what we do for physical LPIs,
except that we need to do it on the IST for vLPIs or vSPIs for the
resident vCPU.  So we can factor out the "update the appropriate
field in the L2 ISTE".  We do this via a macro, because we're going
to want identical behaviour for the other fields in an L2_ISTE that
gicv5_set_enabled(), gicv5_set_pending(), etc update.

Actually recalculating the vHPPI for the affected vCPU will be
implemented in a later commit.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 90 +++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 82 insertions(+), 8 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 3d7d87a2ff0..90a925e681b 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -561,6 +561,81 @@ static hwaddr l1_vmte_addr(GICv5Common *cs, const GICv5VMTConfig *cfg,
     return cfg->base + (l1_index * 8);
 }
 
+static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
+{
+    /*
+     * Recalculate the highest priority pending virtual interrupt for
+     * the specified VM and vCPU.
+     *
+     * TODO: we will implement this in a future commit.
+     */
+}
+
+static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
+                                          GICv5Common *cs,
+                                          GICv5Domain domain,
+                                          GICv5IntType type,
+                                          uint32_t cpuidx)
+{
+    /*
+     * Return the GICv5ISTConfig to use to look up the virtual interrupt.
+     * Return NULL for any case where the operation should be a NOP.
+     */
+    VMTE *vmte;
+    VPE *vpe;
+
+    if (!gicv5_domain_has_virt(cs, domain)) {
+        return NULL;
+    }
+
+    vpe = s->res_vpe[cpuidx];
+    if (!vpe) {
+        return NULL;
+    }
+    vmte = vpe->vmte;
+    if (vmte->domain != domain) {
+        /* Ignore commands for the wrong domain (see R_PYWKM) */
+        return NULL;
+    }
+
+    return type == GICV5_LPI ? &vmte->lpi_ist : &vmte->spi_ist;
+}
+
+/*
+ * Define a function that, given a GICv5ISTConfig and an interrupt ID,
+ * will update the L2_ISTE entry for that interrupt in that IST to
+ * set the given field to a new value. The function returns true on
+ * success and if iaffid is non-NULL updates *iaffid with the IAFFID from
+ * the L2_ISTE (which is the IAFFID whose current HPPI will need to be
+ * recalculated).
+ */
+#define DEF_SET_FIELD_FOR_IST(NAME, TYPE, FIELDNAME)                    \
+    static bool set_##NAME##_for_ist(GICv5Common *cs,                   \
+                                     const GICv5ISTConfig *cfg,         \
+                                     uint32_t id,                       \
+                                     TYPE NAME,                         \
+                                     uint32_t *iaffid)                  \
+    {                                                                   \
+        L2_ISTE_Handle h;                                               \
+        uint32_t *l2_iste_p;                                            \
+        if (!cfg) {                                                     \
+            return false;                                               \
+        }                                                               \
+        l2_iste_p = get_l2_iste(cs, cfg, id, &h);                       \
+        if (!l2_iste_p) {                                               \
+            return false;                                               \
+        }                                                               \
+        /* read IAFFID first in case we are about to write to it */     \
+        if (iaffid) {                                                   \
+            *iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);          \
+        }                                                               \
+        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, FIELDNAME, NAME);  \
+        put_l2_iste(cs, cfg, &h);                                       \
+        return true;                                                    \
+    }
+
+DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
+
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
                         uint32_t cpuidx)
@@ -574,8 +649,12 @@ void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
     priority &= MAKE_64BIT_MASK(5 - QEMU_GICV5_PRI_BITS, QEMU_GICV5_PRI_BITS);
 
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_priority: tried to set "
-                      "priority of a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_priority_for_ist(cs, cfg, id, priority, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
         return;
     }
 
@@ -583,15 +662,10 @@ void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_priority_for_ist(cs, cfg, id, priority, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PRIORITY, priority);
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


