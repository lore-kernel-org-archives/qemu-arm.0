Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7565606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHgF2hA7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4m9-0003YP-Mj; Thu, 03 Dec 2026 06:14:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jw-0004a1-Uk
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:41 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jp-00023M-R0
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:40 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso132571565e9.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296352; x=1796901152; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fdi5P6x76B/gSB7ScPQPLde5Q0el2DhasSfpyGuBjbA=;
 b=aHgF2hA7t1msedozjwbaDaWcvdznkFnxIXiYJUXk0bQjHrm4cIkEClACuLaqxfdyPx
 86+EvHZfcAaQr4hNiGsoOaj/X4I5xccDyAfQ9EJpGRbEODErRYM1ZtEFmZj02czTP2p/
 zTvJI4A+wgdi2cNskNeQoVFypI/0BJ+hltXc6ve+vLMBDt8QF4DPnmS4c+W65z5NgmqO
 g4fd3QkTmye8VgmwXv55mHoOax7mKLn/W3/5BdOeenqVDUXpG/eHF1HH4cl9QSV6AhMb
 T8Z+Y7jeoIjDRehNC/PdJOONrYdvgjAQDBSnPjKD8J8VzZ4HbhKnttyLiX5qaTAqv5uO
 snHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296352; x=1796901152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fdi5P6x76B/gSB7ScPQPLde5Q0el2DhasSfpyGuBjbA=;
 b=hAAYVsll+4UaUPItZmo4+xZKyKjGAcrBrPoHX104P8pe6BF+C8AjpMi1rSP7/NkAga
 B8MFSlFR2h6s18WqUuNbc3m5+3tqP8yr+ZsG0LppiTuRgvFVcfWAMKWBHsiupyKHj/bd
 1wiX7Ldbu3SrHJmhOanDNVoUHQ3B5sbnRs16gUTa0fH7DUDa2jBUxCrqQgwzfsrzRQxe
 qzU5T8jlEGp8A4sEcb2RpPjdbS2JyMDNaLHjIFEmYVe4LJjai3U0vo39aAqB24ww6gry
 g5C0LY+stgRO0QPVMI2XI7SvqI8MfC/1Kq4YUmsphnEEOiJZNt7MdOzwW09RZzzrh1pu
 x1Lw==
X-Gm-Message-State: APuU4Z/eWCsk+rjL8AopNRnPvigxFbAijW5OMlWRVz3KZE+wLU8T+CsB
 Q7YUSiMVeDbJaaTDnqyKAQnlMQ9eaySRqPYw2BRGB3fzhQchOwg/i96NB5vvhi/Hm6cQc6ZbUmC
 GUVBB
X-Gm-Gg: AZFdTZc9nejUVvnRwYrIqWKm0oqt4Tm2tRjWgYV0y28O8lRiBTjhJcqYo4+kfppgX7e
 qSkSJMiMdzR8aM1B8MHnTUJeTRtgaTpeRBgNUwcZqKMrjORv1ANaWep5zh7ar17m4XPpQxACqSK
 xee19PUAYOBdfoinXOp+DD5MOGS03k5qdHA8vmNJzykqPBHQ7eCrzc7Vsa3MhBqZF2Dobd6Mtph
 q8m6uzUFZwQpgPcUf8atgI+AxW4s97ZTap1TpQ8D2Zz+3YZr/BdbRng0zgpkzRTd4UFOob2Osuq
 NCNUQzujjPRzLRj5wobRW9Qq9yHQj0yZ4aNocx9CrEZ8OHrLSN/oBck8t/TWsWjKDsFFVF5bCPF
 oTDtyt5/I/A/NMJ7JSrbPbwgIObYtxLpob99bMSKIrITPGQ9Lnq3Fdc6IR+S4ewjLm94IzyEWTE
 Jwg2BKZo+hP63KDCKWAEOOU1li63CC3ZamJsW5mZrdvSCBG1JP6IRW62MCZk/OcEeUMEiCz1nEj
 xuAtjyrZ2xFcgvnMRClpo9YCIMZ8jHdiY9j5vOUtTUcEospyqq8XzZj4J1V/PliTfBZGSCT8g85
 fH/eR8C4k5qyLksCVXF/ehYJEOSgGrp0Y68T11wk3/7nyd8nx/B2yyhzNjqlUaWiZMtKbAWsrLa
 +2EJxYhJbWqBxV2MaH1OaP2RanIAkDk02LFY=
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr829687675e9.24.1796296352141; 
 Thu, 03 Dec 2026 03:12:32 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:31 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 70/77] hw/intc/arm_gicv5: Add virtual support to
 gicv5_get_hppi()
Date: Thu,  3 Dec 2026 11:11:11 +0000
Message-ID: <20261203111118.1380524-71-peter.maydell@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a CPU asks for the virtual HPPI for its resident VPE, return it.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 3aae9357cef..af00c099be5 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -349,11 +349,13 @@ GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
     assert(cpuidx < cs->num_cpus);
 
     if (virtual) {
-        /*
-         * Until we implement virtualization there is never
-         * an available virtual HPPI candidate.
-         */
-         return GICV5_PENDING_IRQ_NONE;
+        VPE *vpe = s->res_vpe[cpuidx];
+
+        if (!vpe || vpe->vmte->domain != domain) {
+            return GICV5_PENDING_IRQ_NONE;
+        }
+
+        return vpe->vhppi;
     }
     return s->hppi[domain][cpuidx];
 }
-- 
2.43.0


