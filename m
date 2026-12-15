Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9096B606A326
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=P1M/afJ/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNN-0006JE-Dq; Tue, 15 Dec 2026 14:39:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNK-0006H9-RW
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:50 -0500
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNI-0007tF-HW
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:50 -0500
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-57297329b3eso688317b6e.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363587; x=1797968387; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o1CqOtww6tYnPJZ15cGuIuQCohgEmpA+ApmHv0kOf5E=;
 b=P1M/afJ/vJjkmnyvHtVfp1Tso8AjV/5GGtHbukFoi9iEYAvTfNrrNY4d/Yvd6/fGcn
 M13Op9Vm19lKAL2IY9++ue/W4dmQ+Ofi7OBnzlV4pTVOYyPK/YS877jTrQlcqy/KY0gQ
 TORkLDFzmQkeQXhrIXTnjlrkdN2hD2/siNwHdiHRHzS0Pk6cCdwPK45yAvvDfO3ItaNe
 S60AA0TcHvIlUHjy9wEh+CGB6L4PXAexouusRkhBxaiUTAD1cSHmntgayV8J8CYZCJGj
 QuwEGdwT/koLHXE/19YHcTo3YWy1sbFWIFtLc9I8FQQu+QoZAWKwA7IlHjUgvuo89XjA
 6bjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363587; x=1797968387;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o1CqOtww6tYnPJZ15cGuIuQCohgEmpA+ApmHv0kOf5E=;
 b=xjL5JC44TcQVwrpaeF+/46jnt5Ebn+ZwukdYFzW7H3YmzSycZHe/SV4EC75QyWiz7F
 HzWf+Hk0+G7gc43rbeXsSrIPJRlAvhzd2GOdcDFUFaN+0ywdZ+QywfAopb1dTnZqNgNG
 tl+cBM+WmQIkpNaxQmYGHnOdxN4kHgH3gUM9wM0Owb6NpVcFNfUXMrWhPOm0//ysR1xM
 kKeEZPcHlF0ldMsdUzMIkvKkl3tgoZ7xoIxll9GMR2MJc3GB5dxfST725hXyov3jPh2U
 hQkJIviIKE5PKl4h46/rpERCcrT4bWx9JxdoMTKMEdSDZ+hmW1IUVhuw/3gHAlf+BAmC
 hD0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEvlNhN1u8p8ULKucP5nrGm7vMcabwAVeeGTMQXmwftICJrqhzEKivhki3fZN+pcNdqsL6N/Fi2mg==@nongnu.org
X-Gm-Message-State: AB4q+uFNrkkzY+KHEYJJiGbo0PeIsoUZVHXjZ53g1xDGXEDb3hdzZaxA
 9fJtjDKLYuFOH26ump3m13D5bEiXRnRodJ5kDCOOUZEpt3ofZoyyNhkdabnEwIQQur6EzAmIld2
 7Zrz5Pp0=
X-Gm-Gg: AZFdTZc0dIv8lHkbYkUPLojD1Ch43oLruHg74dQVaupuNveVNhsvOAERQ7OLzdOZgYy
 lStERIk0fUZSkiBmgJuy9oD3Z0cxm33jiHwo406l06oMRQ0RCwiGK4eVSSRB3iUirAU2WFCi001
 HZU0x0gMkw93tRnuyaIuyY8lryinXPlgLvuc4skhDMkSoBLwXBRBE0Sxg5JdGHgDZ6g0IbKCBVS
 +aRGmIL7ZRBeT44Djs/zuPspMolcv64oZ7+P8xdHNMx+K0IiEaGCmac6cC0OU9c4R5cL4Lg+GFb
 yPkO+jUT6LxNd9lZ6cPpRGcrmRTEWIRPg9LmEd9JyyazFJVRU0KzGRsmp/LwV1RdPXqGKGykZPe
 Ui7IRdahQMMrdAe0jtPiYw9DTcBIooFaCZIZ/ghYOa3G/VL8W5wtIO3gFgKiSlFnTCHQytL6ys9
 nlgieFAdqUI/tjmWuD/zSiApEClbT4uBQJAtWoe0dGCzpMqVsiGT2yW0pmR4jnvx4vFKBkiss7l
 xX+3IKTVOPgDP29FQ28roG/CyhQouOelbqw88JLD5wDa0k5aUWecyx32Hmc6MUi7IfNrcBCCJAO
 ym2n5I9rLa8cKfWJzaonRa94f5PLynhPLRYfw9m4VcVbJrlsbBd+u694JX/sSUTgloo33j+HDKi
 kr20=
X-Received: by 2002:a05:6808:319a:b0:580:4f2b:c466 with SMTP id
 5614622812f47-581e5864d8emr630717b6e.26.1797363587352; 
 Tue, 15 Dec 2026 11:39:47 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:47 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:37 -0600
Subject: [PATCH 16/17] hw/pci: Clear upper 16 bits of IO base/limit
 register on bridge reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-16-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22e;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22e.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_bridge_reset() doesn't clear the upper 16 bits of IO base and limit
registers on reset. On bridges that advertise 32-bit I/O capability, the
previously programmed values remain after reset. Update the function to
clear these values.

Fixes: 6864fa389720 ("sun4u: update PCI topology to include simba PCI bridges")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci/pci_bridge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/pci/pci_bridge.c b/hw/pci/pci_bridge.c
index e85932e41a..e6815c4130 100644
--- a/hw/pci/pci_bridge.c
+++ b/hw/pci/pci_bridge.c
@@ -334,6 +334,8 @@ void pci_bridge_reset(DeviceState *qdev)
                                  PCI_PREF_RANGE_MASK & 0xffff);
     pci_set_long(conf + PCI_PREF_BASE_UPPER32, 0);
     pci_set_long(conf + PCI_PREF_LIMIT_UPPER32, 0);
+    pci_set_word(conf + PCI_IO_BASE_UPPER16, 0);
+    pci_set_word(conf + PCI_IO_LIMIT_UPPER16, 0);
 
     pci_set_word(conf + PCI_BRIDGE_CONTROL, 0);
 }

-- 
2.43.0


