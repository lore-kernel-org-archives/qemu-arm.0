Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B65606AA7F
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q7mTPPjb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mY-0005lE-Ci; Thu, 03 Dec 2026 06:15:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4js-0004JI-EZ
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jh-0001ha-Vp
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:36 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so11731768f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296343; x=1796901143; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xe3XCmwqHBoMcWMeB/2VQ20z7K08CqKbQ0BLZeEh3Bc=;
 b=q7mTPPjb0NtVi0K1t3hwjS0ecL9nANHEoiNsezrWGJBlKkJyQC86GbTwo6a+bJn1Y5
 k96rmR0bfEfYn1WvdpwiQfWlScuW/IAItqjsqmLfeug8W26+zsxi1/o1UnTIb2wVekRx
 pAEAuv6DSWOoDLxjfmqYPc5kVNAHwc25fozrYu+sCs83Fshuq6ErROrau9B44+BOLC5d
 jpPJhqw70z3bh5nPdYVS9iLmTjTr6AtnLzRC8kDHngOpPIRlLgIa5qsw96nCQf9Rj+5l
 /smVoFONyxWU1XgTgopei2GAK6pMo7jEOoMDLvlXx0P1mx7j3xsXuPorJBXp+EItj3SW
 WRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296343; x=1796901143;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xe3XCmwqHBoMcWMeB/2VQ20z7K08CqKbQ0BLZeEh3Bc=;
 b=dQwZP+1DZqmq4UQyqMGzOyF7s3rCAQvmlukZoZ05edlK0G0CTSmDM/rGoUG2GioYXw
 51b0VvrmgGUAJxrEmLMr29xUj3gJ0gfU5okuastAosrggCxYm1O4hCGtX1ra5h5BmlAI
 YT686Ou9tT4LtL0aNYeGnJpP1eFCNMCbDyBDrrs1y8IpY8P6IVgP2iEOPxEarCOz+YgC
 nHXl/4chBaVSClr69pzTmevYTUTMVw8L1LX8ErjW2p22zseF4OhxMwTP8f5npDTcxgu8
 D/WGP8YIxqHey08BR02STQUgacK0r0EpxVO7aN576wXHBZ5YAP95HSPeIGTIiKIlPBZz
 7afg==
X-Gm-Message-State: APuU4Z+632T11UkBSfoz46FScQnPrywQboNXEFFByCCmrfA+DNenAuMf
 VBPYQzNA/1dKSLtp4x7VSgaCirg2wJ6EMqy9EaoeyZuSAXPtvydbVAPE2IJHVgQvV2i0KU0f22L
 9Ymoi
X-Gm-Gg: AZFdTZcH0ZPYvhubdeE6P/ESl62Pk//lVP7kKF8O0eDWk4gcaRa66ZwOC4sO38Cc7by
 qECl8jxTXCvUahlOMldzqQKQWyK/1PHg25sMM2Z5iPKBik1nqd7PImAm7Lj791K8VTQ+Tz1PbSm
 eZpiaaPrK6IF1okZ4EbayDIf5p0lQHDiO/WhRdHpnioeHtAy8hONmhGKo9Cz89gARCjglpN5Gg6
 clqjEVk89fts/8MU7OHAtW3jsnEN/b+7Hm5ITV4hXW62SdA0/n0I3PIjjyQ/g/pxFTUc9pbu5EK
 PXiF2xZBrV6PRx1lfZ1FDDf0WRzps9T8VrCUdiuRHhzfW7oL3usx01a2t99W7TLnXFAxImX/oTH
 mxlF8iY+9dEKIhvA1d8vwyqiyKFII6N1gEDm8cdlSZnqObdySm1LFCY0vpB6dzYnKFnU0gA77t7
 1y2wFxhJjqYeTBCkZDWH1Eg2REWKhXmxD5qzaUXBQMJGKwk34C4rwg7hdqNkNdO1tFIZleSKfMQ
 zQiEhh7oc7bds1GzQ9KlLZctd5Z7uBkpK05Eu/RBDOBKTUsUjDDYPBkyLJ1M+0JznfDzDBR6liG
 jigeG1l+v9kPQ8mISkn2TdfImbrSjjanMf9PdAc/wX/ntB0GwFr+Abjse11GRgbuBU71CLvYNWW
 zsK5Q4QGpobe72E+jByrxXYkF8PZ2LqqM1Q==
X-Received: by 2002:a05:6000:4b17:b0:48e:7508:bc20 with SMTP id
 ffacd0b85a97d-4abaa9769c4mr82215014f8f.2.1796296343441; 
 Thu, 03 Dec 2026 03:12:23 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 62/77] hw/intc/arm_gicv5: Handle virtual=true for setting
 enabled, pending, handling
Date: Thu,  3 Dec 2026 11:11:03 +0000
Message-ID: <20261203111118.1380524-63-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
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

Add virtual=true support to gicv5_set_enabled() and
gicv5_set_handling(), in the same way we already did for
gicv5_set_priority().

Note that changing the handling mode doesn't affect interrupt
prioritization, so we don't need to recalculate the vHPPI for that.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 90a925e681b..6a42246fb95 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -635,6 +635,8 @@ static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
     }
 
 DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
+DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
+DEF_SET_FIELD_FOR_IST(handling, bool, HM)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -701,8 +703,12 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
     trace_gicv5_set_enabled(domain_name[domain], inttype_name(type), virtual,
                             id, enabled);
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_enabled: tried to set "
-                      "enable state of a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_enabled_for_ist(cs, cfg, id, enabled, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
         return;
     }
 
@@ -710,15 +716,10 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_enabled_for_ist(cs, cfg, id, enabled, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, ENABLE, enabled);
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
@@ -806,8 +807,11 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
     trace_gicv5_set_handling(domain_name[domain], inttype_name(type), virtual,
                             id, handling);
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_handling: tried to set "
-                      "handling mode of a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_handling_for_ist(cs, cfg, id, handling, NULL)) {
+            return;
+        }
         return;
     }
 
@@ -815,14 +819,10 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_handling_for_ist(cs, cfg, id, handling, NULL)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, HM, handling);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


