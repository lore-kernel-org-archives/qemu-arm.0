Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0F2606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t3K3qwSl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4m5-0003IM-Pq; Thu, 03 Dec 2026 06:14:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ju-0004QX-2j
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jk-0001ir-8S
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so8229185f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296345; x=1796901145; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rxt5v1IKW8QQcv/t4g76q4AHtCmJ4oMZdJQ/A5hjelQ=;
 b=t3K3qwSlS5FZ8hG2RgBMw5FLvjcnjeDrJhj9IEiIoc4ufq8POEoXq39tPeaaWFFCe4
 QZ1WM+bPMq3ZMH6TUUKaB41UA0mScGUNILxTtIjlJWTy+9SyRGVIyxTDc5mDOc0u19JS
 RdkTuYZFBhFaXv6DsE9XQxROTaJvQYg5Rw9eDa/GrlgSqqMDY4Ty6wIj850zgdtRTksT
 qCYoRb5MtcW5+wZg2i170qCmgomAJaFy0P7/4p9F7yHR2eZ/dfjX3kt+J8LjXUJmUXV4
 ech7OpJ8ubgdiW0rQhB/JbCVKE/58HpFA02Vvt+KmAjp4TOqGrxLaKIc7ruVqqQOons4
 90pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296345; x=1796901145;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rxt5v1IKW8QQcv/t4g76q4AHtCmJ4oMZdJQ/A5hjelQ=;
 b=Nzuof3ICCL4/iCPNX20sd670bOOTUYQ/F4rZSsz0kduPZmFIZhR2DF9O6dBgRnm2i9
 9WGtzgPJ9pbIEgukV/dVzbo0/uUn/ApbSKpiXtiv48/R2emF4BjLeA+ukWdRc2bDrZiW
 jDAtgZjVkrD2JSqzAVz4ADFh29kINZUa9L9YN0Y/YT+tz29FwxR1oGmsE7daVYhQfTja
 TRoTg56FfFR63Cv4XFXtW2YRJA5ogMH1DXMxGa2elF+Zj/VDIorhH6Eumcl50ZbLI0LN
 jRweHoFGi2AuFFyjc+aCimKNBtEFGqo5ErpjdV1qMMJ/ggHbqQ0mv2o6adwtoWVdg057
 9/3w==
X-Gm-Message-State: APuU4Z+BaeSWOppxkSlLBsexGae0eHjm6uDaqgKhuB49wUKMiTvhs4up
 TtUzs6EXMMqvGc/QbX7n+3zfhLZbN9jn5vVGqBOpYD9PNzSlbJcesUGO94VMZ5l8otb9zz529Bm
 m2kVM
X-Gm-Gg: AZFdTZfapsH1/Mc1YuE8vkk4pndfLL1KxfsgY6aHwdIoaWhONvElwagzGt/Y+E89Veo
 620evl6bdhhH/+j9B7Z8RJtFDj9/FV1lerklzF8iF22sAS1OcCtvKWnInveVha6UDMZ4Lqw37gK
 s0HiqHHyh+B77AIJrQE9mYwik82mInQLo6LY8rBphR4BYGF93EHuo9fQ3oaFf37nOAMadRG2FoL
 KZXldxwJfoolLOoJl6iKP/InoJ+30Amc9wmH+HJTvC8Fh16idK8ycSEJD2gv1CO/vOfyeiv7qhA
 SB0nhMvxjH4t9k9Vb3bCEg95+kelL9/sYS45UTLSmV8khVmRc+QWDIBbZ85KWbLOi322fHrtU9l
 P+VtYB1e9jbaYH7ZCHjNGF6jSKIIrnBLsOFnu88MJAK/WKHXOs12ZfgfSxqoEiSj8TR3yIj6iNx
 6aDi8d7JFJBHXeSBQ8IKxOjXn+TABbMzDYjLeo+J4GE+fGlfoud00DrlLtChhp/qGY6cMQkKNhb
 I10WCRne0etvxGaG7NJ0n5SNfT2/mC70WzzRjHe+iJfz24+EovGgSLebpB3J/XvMcv52Wm8EqZG
 2OhkpEO9qSiDPU/yMjfDjC04xhCDS/Tsrsn2OB3iNqZAfH85rIyHPkqj9B4fUNtrFF1KcvK7oCH
 DVMcV3/7+RxG/goDXBluwjWyj1mjAqNfnKJlrnmshd3AG8OmL3nH7PBmu
X-Received: by 2002:a5d:64c5:0:b0:4ab:c3f8:9f65 with SMTP id
 ffacd0b85a97d-4abc3f8a051mr78478109f8f.26.1796296345329; 
 Thu, 03 Dec 2026 03:12:25 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:24 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 64/77] hw/intc/arm_gicv5: Handle virtual=true in
 gicv5_set_target()
Date: Thu,  3 Dec 2026 11:11:05 +0000
Message-ID: <20261203111118.1380524-65-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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

Support virtual=true in gicv5_set_target().  This is basically the
same approach as for the other gicv5_set_*() functions, with the
slight wrinkle that we will need to update the vHPPI for both the old
IAFFID and the new one, and that the comments and handling for (lack
of) 1-of-N routing apply equally to virtual interrupts as to physical
ones.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index bc542ab6a88..d34a72f3c3c 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -638,6 +638,7 @@ DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
 DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
 DEF_SET_FIELD_FOR_IST(handling, bool, HM)
 DEF_SET_FIELD_FOR_IST(pending, bool, PENDING)
+DEF_SET_FIELD_FOR_IST(target, uint32_t, IAFFID)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -872,11 +873,6 @@ void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
 
     trace_gicv5_set_target(domain_name[domain], inttype_name(type), virtual,
                            id, iaffid, irm);
-    if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_target: tried to set "
-                      "target of a virtual interrupt\n");
-        return;
-    }
     if (irm != GICV5_TARGETED) {
         qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_target: tried to set "
                       "1-of-N routing\n");
@@ -887,24 +883,32 @@ void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
          */
     }
 
+    /*
+     * For QEMU we do not implement 1-of-N routing, and so L2_ISTE.IRM
+     * is RES0.  We never read it, and we can skip explicitly writing
+     * it to zero: it's sufficient to update L2_ISTE.IAFFID alone via
+     * set_target_for_ist().
+     */
+
+    if (virtual) {
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_target_for_ist(cs, cfg, id, iaffid, &old_iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, old_iaffid);
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
+        return;
+    }
+
     switch (type) {
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_target_for_ist(cs, cfg, id, iaffid, &old_iaffid)) {
             return;
         }
-        /*
-         * For QEMU we do not implement 1-of-N routing, and so
-         * L2_ISTE.IRM is RES0.  We never read it, and we can skip
-         * explicitly writing it to zero here.
-         */
-        old_iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, IAFFID, iaffid);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


