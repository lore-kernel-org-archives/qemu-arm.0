Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5068606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bhqUhfRw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mR-0005KJ-UB; Thu, 03 Dec 2026 06:15:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jv-0004RE-IT
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jp-0001wl-Pi
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so147178145e9.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296351; x=1796901151; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c8WJ+ACdsM1DjCZc1vdvlieU43PvjDVcvKci0VPZSLE=;
 b=bhqUhfRwYidxPPJNOwbLn7n1f1J+kf1yK3GpUJjQbWfEcnE5JbwP2VPec8i9NalWpT
 WlD9FVoKwOPy4vu2gxk+zl1EvLZfvO0BZWxoQarGh3vGwaGl6DeGBYalIXVhwKSlCR7K
 IrUQEA7Uzoat8AO+BerXfI8WbYMi2oFd4ha7m84+O17OP9TjCuDXsf0c3XMXYXutKRnm
 AZenN04ONsc6/U6BlWwgy+ZZEij1272K1b7piSzvPxaVzUx1ruQFP5+GMUMc0EOXVWPB
 Hb3dLsFgnePl/NXHDhUuaUOnPBsPssqCKOsulaW/WTyLNlZyLtl+7M4rm/tKqy7V0Qc3
 z19A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296351; x=1796901151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c8WJ+ACdsM1DjCZc1vdvlieU43PvjDVcvKci0VPZSLE=;
 b=1KRX25bG+aI3XYNvxJG0k5VsqIvlz6DK2M32k92yLLA4ofidqEkm8vaKkXHBw3fjEb
 tU+/2tldhoC+9P6Ouoj2UWvZim0jy8QNI0NGRieiE+XamxF7PkrxM5wYQecoRxZ1WEK4
 Oojc4bjrgHCdOtNak1fSknljueYPMmP/y9D0mzsspO+UCoJRCocE/UFPdqJZ68qDCpFw
 fHwA+QtFmxo7BgbaDSVrdqujxDCoA6g+AaQvF26/4S8u9WAeMn3dnWiVTtoYDmcg8eny
 DwbszONKGaolRxICia2JV5SpJwE/4QnjEwSe+hduwIbSXwj8kisovfCMooj8HCr2gN13
 j02w==
X-Gm-Message-State: APuU4Z9k+RrHbmDle8aSiZFBLCQ8NkHNYLfEqx4xqB7SQeHQgcPR/19G
 SVJISq5Y+sSJt1d6EvicJKIOuLkBoudk5YYDXHaM5zOZkVjjb4VsCgUnzbSGoqcOV46wzGRGy9y
 1tLax
X-Gm-Gg: AZFdTZcis9UeilMWBBxSCRDNqLosx0CIYhAbljFV+RobH8M6emxaDqr3xAOnhdfVv4M
 I2h1NeDlZHVwXC4zYPqg4plZc8p1TO/HxxM9DAXmuE5N+eEPJWUDnKl6EnMXSPMXbKLk4GJumWK
 hd5sxfx8fFi6iKyHAiWREQfChPf2RkHItgU+V0/UuL2O2+jQZM9e9oKtFL3epUSOASq3bPrQzg4
 d5Xlt9ulyzLe81WSQcV6cpQeFIXBeGgD7P9ByQ2Pi4exNIpEmHoBbyPMDVQvK9LGsp0r01uLabT
 uskHskcJtbBPeY6I+AeBjz375u0t29Y4y4IzhJxLd7GE5ebELBn3kS84CoNU/c3u7sK+73cnyvR
 Uzh7XTjtX6B345bAyI4mw9qOPpGC43gy8Hf1uqRMMQToEM4bqJQojO5UY6idsPBHx9UPWOAy2tc
 WuISyjTlqcOwJmJI6Rk/H1HXLGd9T6Tx4IJ6NyXqS1MVlUsSrydJ1o70fJfaxYBqKThUAjf7g52
 9AVK82V4k24vJPw55S7N9i912l7r56QpYG5HkjdEsjJ94QNRRnEbIg8X1qTl84H0YKKN4xs+SVX
 IIw6R9w1hx9d/FbVEe0zLLcGlWLVedUQ2Uf7bmQN0P7mjAxw2FSIX2vKA1ld+/s4k2QFE00/epb
 smuE4sIPp8H2aShTPTj9uPLknHOr0EvHCUQ==
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bb8880789dmr972713245e9.13.1796296350771; 
 Thu, 03 Dec 2026 03:12:30 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:29 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 69/77] hw/intc/arm_gicv5: Recalculate vHPPIs on VIST and
 VPE mapping
Date: Thu,  3 Dec 2026 11:11:10 +0000
Message-ID: <20261203111118.1380524-70-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32e.google.com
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

If the guest maps or unmaps the vLPI or vSPI for a VM via
IRS_VMAP_VISTR, this affects the vHPPI for every VPE in that VM, so
we need to recalculate it.  Similarly, if the guest maps a VPE for a
VM via IRS_VMAP_VPER_WRITE, we need to calculate the initial vHPPI
for that VPE.

Add the calls to recalculate the vHPPI for these register writes.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 7efc9969f7b..3aae9357cef 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -607,6 +607,19 @@ static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
     /* TODO: we may need to generate a doorbell interrupt. */
 }
 
+static void irs_recalc_all_vhppi_for_vm(GICv5 *s, VMTE *vmte)
+{
+    /* Recalculate the vHPPI for all VPEs in this VM */
+
+    for (uint32_t i = 0; i < (1 << vmte->vpe_id_bits); i++) {
+        VPE *vpe = &vmte->vpet[i];
+
+        if (vpe->valid) {
+            irs_recalc_vhppi(s, vmte, i);
+        }
+    }
+}
+
 static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
                                           GICv5Common *cs,
                                           GICv5Domain domain,
@@ -2128,6 +2141,9 @@ static void irs_vmap_vistr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     default:
         g_assert_not_reached();
     }
+
+    irs_recalc_all_vhppi_for_vm(s, vmte);
+
     return;
 
 txfail:
@@ -2227,6 +2243,8 @@ static void irs_vmap_vper_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     init_vpe_from_vpete(&vmte->vpet[vpeid], vmte, vpete);
     trace_gicv5_irs_vmap_vper_write(domain_name[domain], vmte->vmid, vpeid);
 
+    irs_recalc_vhppi(s, vmte, vpeid);
+
     return;
 
 txfail:
-- 
2.43.0


