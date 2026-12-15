Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3801606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=UjQolbNy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNQ-0006Ll-1V; Tue, 15 Dec 2026 14:39:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNM-0006IF-41
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:52 -0500
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNJ-0007tX-5J
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:51 -0500
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-53dbe9b8d6eso899071b6e.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363588; x=1797968388; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x5GOfjYGlyUsRMZ/1PjnRkHWWuUGoNzzbIY4NgXE9k4=;
 b=UjQolbNyOtHRT62OqmUHfveJlUwjjJWuyNPoThG6pThN4915yhDQoaQy4eQeBj88ja
 bKTqo4U12Zj8GOLPzrvFW/AA1YlQPTyIKYeM3rCgoTRCZ2CY9MQl45wNQYmgTwUDA2Pk
 lbOyabKhCp2frgPHfjPtqUbs7yX89Wv7CUiyyNaz6pv9+ZJDPT0JJikNrvRSW2cY28zQ
 /yIMQ9c5dIidP9zELXWJ6qs3EmZjtdmtEekOVd4KYmJhEYaWM+okxT7X1VT/ef8QfISy
 3LDxeGzq95+ggrTGLV8B+NuAmXMH/AZJ1GMwxtx98PfpvTQqYPyPhX4p1OeS2k2U6Bpu
 iC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363588; x=1797968388;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x5GOfjYGlyUsRMZ/1PjnRkHWWuUGoNzzbIY4NgXE9k4=;
 b=teB1mzkFLe6OuVYGpUWTZi3H/k0z9neFqVtL1eRyS7AtdsZYB6XlFGQfDoNjJAtMXS
 CbhTNcYF6IozD73UnISyu51hi6J0VSsB8Pfbtl7Ow+ig3ozYil+Wds0+lEMYLVjKFiD/
 iVbodqktDQB05WMsBWszHlRITbjImHpnBwS/84JCy9UbixRQ5aaJWxwU12pi3cfA0gej
 BvzZTQdXtlpHa6tgT2aU9BhtLiAep6R5iK9K7AhBCY2auIdLAA1BRytaHEs+z9WKZDDQ
 DAhUGmZtfRBKVWXJK2Nt2nx2KvheF9iaABfjhoRIk/0ev/IW3kryBLKskvRzn2S6XHHB
 cjFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFt2qWovCerSfxRz/+gdeaptlsdunybKAdyXUguG+uDnifARLj17dOv4AwkOB1Uq8HmJDJ06YvEmg==@nongnu.org
X-Gm-Message-State: AB4q+uFdOZZAH3VIAYHLkjz34D0YmNptUTg003y0wtEgsn6DX7H1UFi3
 2FMOHSdVWatjgXJTW2O5QBMDui2p2TSdJUplXQY54Gu12JNLPSzNriUEIYEqiR2Mz4w=
X-Gm-Gg: AZFdTZe5qCf/LlNDrlJ0WV4bs/f4EHM8HjFhXGsoNWwYYjT0+MbuQTqyAvsfSHAUzXE
 l2D32eStli7uSqUMzaQIMapN7AlO+jkrtaXx7B3mIT9ppwrQJpiKEQhJxauUDI0iJObMF1yJn2R
 uBE1nKGXLQEDOFvKNPEjgWmQt4nFvGhpr32IlW9yBY6bxe8qgYqcaZeWmf68zPfO3Jt66BzJo+0
 KMcWrxP/FChHLOE3vLW+gSZOlkcL035iDBeRC00o0xcKMYYEIUwKj019i/UlGWkntrhFVY2XllG
 fsCOveJJ4I0wJOyZkvnExk79u5FjFeFcQG/DqVIXuq7kmBlfiFp5XuDXm0Xt5D6Ab33A2XOf7dm
 AVNXrQtCGr3Onkh1om5+rJumWS/LsaNFR+Ru/ZKG0n+9BFgL43PJIXpjnkTImwyTouLxRCjCAsa
 u6FRfrz/E/QQjnNl27erKF5ZanjzT+ZUmzSTzmM6HYhLXKFCGsJFSxhKhLR1dLXBJvbDEQ61tfb
 //cjXGWB+bZP+L3/070CiTM62NKd+aa8H7NoauuR44JJGkqavwrttxNmwgdKrVD3pNSJBYFZejP
 Jm3sJSe/Nt62hgUXUxDCRneNFDluFlRFlboFtxCm8QAtoNcC18Ep9oum+LwW4dtZWKNwCEj2tgS
 PuSU=
X-Received: by 2002:a05:6808:5396:b0:580:3726:977d with SMTP id
 5614622812f47-581f1d7dcc4mr504327b6e.9.1797363588070; 
 Tue, 15 Dec 2026 11:39:48 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:47 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:38 -0600
Subject: [PATCH 17/17] hw/pci-host/designware: Support 32-bit I/O addresses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-17-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::232;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x232.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support Designware PCIe implementations that have I/O address space
beyond the 16-bit range (64K). Advertise 32-bit I/O addressing and
increase the PCI I/O space region to 4 GiB.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 66143acf43..cd7c772f64 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -534,6 +534,12 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
     pci_config_set_interrupt_pin(dev->config, 1);
     pci_bridge_initfn(dev, TYPE_PCIE_BUS);
 
+    /* Allow 32-bit IO addresses */
+    pci_set_byte(dev->config + PCI_IO_BASE, PCI_IO_RANGE_TYPE_32);
+    pci_set_byte(dev->config + PCI_IO_LIMIT, PCI_IO_RANGE_TYPE_32);
+    pci_set_word(dev->wmask + PCI_IO_BASE_UPPER16, 0xffff);
+    pci_set_word(dev->wmask + PCI_IO_LIMIT_UPPER16, 0xffff);
+
     pcie_port_init_reg(dev);
 
     pcie_cap_init(dev, 0x70, PCI_EXP_TYPE_ROOT_PORT,
@@ -903,7 +909,7 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
                           "pcie.reg", 4 * 1024);
     sysbus_init_mmio(sbd, &s->mmio);
 
-    memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 64 * KiB);
+    memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 4 * GiB);
 
     if (s->unrolled_iatu) {
         memory_region_init_io(&s->atu,

-- 
2.43.0


