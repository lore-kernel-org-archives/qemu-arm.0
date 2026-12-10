Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABF1606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xicbIUw+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYq-0001I9-Kx; Thu, 10 Dec 2026 07:47:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXF-0000Ww-IN
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX9-0001rL-G4
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:08 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6a642495d81so3338669a12.2
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906761; x=1797511561; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KxnK3hyFa0SOYahf2sp4xxCmHQwi5C1VjtE9oNQ7s0A=;
 b=xicbIUw+veI78PaUyys5XcyeBvAJoCZ3FqLqYPRTpJDuC9koxNyVpkCcV1okwL52NC
 FSFj4hTBnb806iz8RcFExpPkEfRcEEBUS3aAMd6U6y3yNwG9cmeQn/qYZbBI+wTpOkbx
 eLI3Tt6FMv2GBQQkKlEoyZg54y+qTHL9ILxyJGZvlvHLGy2DzLBPTyOMZrciuXIdy9AP
 JekZRZakP3xkG7ARVakqOHbMqo8ikoS5ibzb2zl65irqcesgonJHq0Tf5ou2mDI1dPqw
 7j5NJAN1KbI4ftjcPlbxeOcKzWlBub3/h6Ygz4TfVoTX/v4qgWoYbCHQ31GR+L0Yil2s
 Oe3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906761; x=1797511561;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KxnK3hyFa0SOYahf2sp4xxCmHQwi5C1VjtE9oNQ7s0A=;
 b=ywCTzKUSck2LoPlyASaYHYTFM/BN6kIA+XQBdu8ZDbozr/Vlfp0WEtUtnpwTOYxMhH
 NWlWUA/hLvboHLf6K3PhM1lGR0fhbYZAwo7Qb8Gs98TNrTEvzaPo/PrU0N6MKlhR0DwV
 XWr3t5nr1msSX+Vsq0mnSYo+o0dCb37ebHjGiVf/b5uxmJV/dSEql9C1xHnrGlwDDCRL
 Xso+7F81pLDVwAA2a1KTbiK5hNji5/AVLUHX0k5yXOUUc3anAiMUtPfAscuD9idclSoZ
 eKW8ivow5sXB2f0WukHatfmO8INjDiIXzWJkOKWegGKGNcCs69sxz5lTMbPdeuWLTCMl
 qEoA==
X-Gm-Message-State: AB4q+uGZitzbG5BdWjZR56LgGHFx38HlduUjJaij3ZYYjFRxYWxYFwcd
 vzRpvbqIskJ5DgbkTTSPqefiL4sPglUp7lPXatul7iFxKV2E5DjsYufIdpqxyJ5S/T/Y65X/QTM
 ZgdheFfM=
X-Gm-Gg: AZFdTZfpJwsCL9T/99oHKR8J0MVFS1+eefxATvxFQqY3zDAQDyyVgGTpV5UMHPPhetQ
 WJbvJJUMQzh2JbPuVvZnZ8CyBKauGFgBfVR0EmZ9cCQUOrWiIGlbKg5Jg5w8gSZ6UO782ONdUo+
 SWixP5MyBEoH4sk/NJq7Hv4B8O5AXhzZuMMvhtfrItjrCbRHmFsxNtaAPmuIO8se97q8UPlauG0
 e9LI1ybeCv0j2XmAXnkdvHNQmgixQzCb3Jv/oB7Rsxh2pnuKMVqo1ddBFUwu8shymvpcXXPcHmO
 781N1JGNQMGxtxZobMVbHww7xk7wbXR1Xo4/NlB1aEgL6DdzsswqO0fMZrDXtGdln0fqJiONKrp
 RW3RYDasna6wUaXrfxRGESEKwe8RyOq5Tq+O6dez/scIxXJ1brUf7KLltKXR60uHRZvEQXhNbsC
 45YNdRbSz2jcFrQXrRY3yDUPNkN7m00iWOE30gWz+JQYPTUWKCuz47tJAw4cR6fPkg/u6C8PseS
 ixpnmTXADsUptXrau+ee/KTuRuv5ehd+cI6jhdFEon/WmtUHFbCBWIOnBvs2NxzVTR6cTPCL+84
 K+8ex46mtE3oNI/gtTCuPR2CgV2mnEWvx5iSTZL/SCYh7UkLTZC+L/7eKWu1uT5PUtv9+/BTHIv
 akSQwyvcHnZ++YCUNiIYXM3zppcW6QIUXPNurvNBwmlBQOGQZGyjfY9yhLoJD1gr9/w==
X-Received: by 2002:a05:6402:1f0d:b0:6bc:d93f:b587 with SMTP id
 4fb4d7f45d1cf-6be65e1a464mr3557994a12.26.1796906760533; 
 Thu, 10 Dec 2026 04:46:00 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:46:00 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 10/10] [do not merge]: hack for testing
Date: Thu, 10 Dec 2026 13:45:45 +0100
Message-ID: <20261210124545.79727-11-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x535.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

My test environment for BTI so far has been NuttX with the MPS3 AN555 target.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/arm/armsse.c  | 2 +-
 hw/arm/mps2-tz.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/arm/armsse.c b/hw/arm/armsse.c
index 8ea4caaef2..8717892bc1 100644
--- a/hw/arm/armsse.c
+++ b/hw/arm/armsse.c
@@ -721,7 +721,7 @@ static const ARMSSEInfo armsse_variants[] = {
     {
         .name = TYPE_SSE300,
         .sse_version = ARMSSE_SSE300,
-        .cpu_type = ARM_CPU_TYPE_NAME("cortex-m55"),
+        .cpu_type = ARM_CPU_TYPE_NAME("cortex-m85"),
         .sram_banks = 2,
         .sram_bank_base = 0x21000000,
         .num_cpus = 1,
diff --git a/hw/arm/mps2-tz.c b/hw/arm/mps2-tz.c
index 7f41a74df1..35be9bb9a2 100644
--- a/hw/arm/mps2-tz.c
+++ b/hw/arm/mps2-tz.c
@@ -1537,7 +1537,7 @@ static void mps3tz_an547_class_init(ObjectClass *oc, const void *data)
     MachineClass *mc = MACHINE_CLASS(oc);
     MPS2TZMachineClass *mmc = MPS2TZ_MACHINE_CLASS(oc);
     static const char * const valid_cpu_types[] = {
-        ARM_CPU_TYPE_NAME("cortex-m55"),
+        ARM_CPU_TYPE_NAME("cortex-m85"),
         NULL
     };
 
@@ -1546,7 +1546,7 @@ static void mps3tz_an547_class_init(ObjectClass *oc, const void *data)
     mc->min_cpus = mc->default_cpus;
     mc->max_cpus = mc->default_cpus;
     mmc->fpga_type = FPGA_AN547;
-    mc->default_cpu_type = ARM_CPU_TYPE_NAME("cortex-m55");
+    mc->default_cpu_type = ARM_CPU_TYPE_NAME("cortex-m85");
     mc->valid_cpu_types = valid_cpu_types;
     mmc->scc_id = 0x41055470;
     mmc->sysclk_frq = 32 * 1000 * 1000; /* 32MHz */
-- 
2.54.0 (Apple Git-157)


