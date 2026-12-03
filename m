Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C56F606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BXgz6kmw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mQ-0005Bg-Tg; Thu, 03 Dec 2026 06:15:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jr-0004J2-Ro
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jh-0001id-Ul
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:35 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so8010979f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296344; x=1796901144; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZwBrRdLPxDAFspgUzv2eZoGmnth/xc9L36H99x8+gJQ=;
 b=BXgz6kmwO8O9duA4dyNeeh+KNaRO0VavMS4SxV4fmg95UXP+yLGbZdk8e3ASaaEZrJ
 13yM3C47Y/muUe9v+lgKLn57GiJPCgfsmmDmD2RUCTG7fFSCU3Vmp+MiKTvhnI9jTDEs
 H9+CoWVy0XzPttlgnJZcCff0Y+rZ78y+UG9h1R8BBu+DjGCx0rpVqiC8vXepDB5loBrU
 7q5981AetmpSKXjd6XtT5wfLPAOxQtr6TV2R8wHxLV5lR0GmbSE1btkg2OLvjzzAQCIL
 dvPRhCIhijLGKLwR8P0u1m7nOBD3nBCEStWEC/w8XAG1l617UosI5wRRStiTkliXcM46
 016Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296344; x=1796901144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZwBrRdLPxDAFspgUzv2eZoGmnth/xc9L36H99x8+gJQ=;
 b=oD+09RdjFuteb8S2GOIm6s84Kpp4MKrfw9+5rKHK9CHE0CtLr4G0FsmCw0bwyqRLO5
 2YmuP/WVndrWYK9U5GMkyb1HA+mW4ld7Km5ObizPtbTOoa3j/g9H6SioWpZhjqqU5qoJ
 8yItyjLS0ki045FFAjTPNRpdIn0jtIct8B/lblkCQ+5QahZYqDx9bN0IxHsHX6JpqkLS
 pdVk2sXjgrHYyTQlyPxme4Pnj8lFurmGIXDoWm1xnJLUwru3vGspUxbtIh/5O271CW4P
 MIkJ60fWirQJb77DAkcrkZi/tvRNSh6sLAs3NMBbzdWA3OU+62iOgiM55Ym6PFQ14ZkG
 2h4Q==
X-Gm-Message-State: APuU4Z8JvTrpRpNhLOy36DQvtkqh1Mi/Nfh0vQwAEySOuDKmq8HjXt8f
 9K11jL/VaTtH2sEi0Nb7zTsOlrfHWP9gxWy+nCzfMflKxW4o6cB7k1NKVa0SG1vmB3U1jN7V0Si
 IFxn6
X-Gm-Gg: AZFdTZeCBTYHyB+gIWsFkyVSX+CQw3/8Gixj6VG/UYxJ89tGoFP6N1hqLfovMH8S4g6
 Eyn+/6/RGCTc7yeOPhvC83c6aIK0JLy+9jrxcdcI8MxsftfCDv1v3a860jCICdFN9zHQhJT4+/U
 uvs6jliEyCQefLy4/15Lw4C1Sxtpy4/CexCM0b36vjO9m5tvFrC+DDpGWoBJfZK9tl3aE0CUGea
 BMIUILLQ2u7ZICeqhmFekcw/KcGbne+F1oVXkiT5zcAl3jjaAzwrwpsk7yaXrYXTe2mITZrOn0V
 olsrmwV/XLYrdCTsfOc6wHiwOg6kTlAeNOZc7gbcC7C8nOMY1HzW1EkkpVtP7LHLVNP2E49fZiQ
 /XhMzL11RjPYwV7BV469fDDUrwEeK75VEiypzG3PyXzS0yCTmMpA1GvQqc4UppMcZGOgsF/dI1z
 QiqEaSm7cYYBAbvfBP8kEcYadvD1TEeH3NboLvfRFQz4//rfZdyFyflmdoVxRe6uClTW4C4iZl5
 bKpLLrxKecwAUJBlMfHHSgONpSzSze+CUOqzon/eVpihixvzSAT5VonWhuYvNuXw6uGGgpZpjUI
 cQ+67/nss85SFfzZih9DWWtoK2h7wSK6kKG4O0IfOCmxuwgZV4luBrFDrM1Ia7zykbkHo1imHmA
 nsxcEzAJnCiNDpl7T0SSvt8Md+sc6SSUJ4Q==
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id
 ffacd0b85a97d-4abb3956374mr84695017f8f.42.1796296344289; 
 Thu, 03 Dec 2026 03:12:24 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:23 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 63/77] hw/intc/arm_gicv5: Handle virtual=true for setting
 pending
Date: Thu,  3 Dec 2026 11:11:04 +0000
Message-ID: <20261203111118.1380524-64-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x432.google.com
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

Add virtual=true support to gicv5_set_pending(). This is similar
to the handling for set_priority and friends, except that the
Pending state is the one change a cpuif can make to an interrupt
that doesn't require a VPE for the VM to be resident on it.
Instead gicv5_set_pending() is passed the VM ID to operate on.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 6a42246fb95..bc542ab6a88 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -637,6 +637,7 @@ static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
 DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
 DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
 DEF_SET_FIELD_FOR_IST(handling, bool, HM)
+DEF_SET_FIELD_FOR_IST(pending, bool, PENDING)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -755,8 +756,30 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
     trace_gicv5_set_pending(domain_name[domain], inttype_name(type), virtual,
                             vm, id, pending);
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_pending: tried to set "
-                      "pending state of a virtual interrupt\n");
+        /*
+         * SetPending is the one operation on an interrupt that a cpuif
+         * can do without having a VPE for the VM resident. Instead it
+         * passes us the VM ID to operate on, and we must look up the
+         * IST to use that way rather than with ist_for_vint().
+         */
+        GICv5VMTConfig *vmcfg = &s->vmt_config[domain];
+        const GICv5ISTConfig *cfg;
+        VMTE *vmte;
+
+        if (!gicv5_domain_has_virt(cs, domain) || !vmcfg->valid) {
+            return;
+        }
+
+        vmte = g_hash_table_lookup(vmcfg->vm_cache, GINT_TO_POINTER(vm));
+        if (!vmte) {
+            return;
+        }
+
+        cfg = type == GICV5_LPI ? &vmte->lpi_ist : &vmte->spi_ist;
+        if (!set_pending_for_ist(cs, cfg, id, pending, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, vmte, iaffid);
         return;
     }
 
@@ -764,15 +787,10 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_pending_for_ist(cs, cfg, id, pending, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PENDING, pending);
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


