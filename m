Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A24606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=a1OU7EsT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNK-0006H4-MS; Tue, 15 Dec 2026 14:39:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNH-0006E2-NI
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNE-0007rD-RQ
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-4b28d9537bcso781840b6e.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363583; x=1797968383; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hKcgl8OQYQlanc6R4W0OPfEvYOobUQZpjI9iOwjbb34=;
 b=a1OU7EsT/Dk/L99inTElE4WxrFBk93jpEy7VbPUmBl9/GOMSJAtLAu80FPofQo+got
 gQCctTMJ68jQ4t2HJNyrXQNo1bDws64gKj+WbrTl8ZYuN/3QPFB4oJd7qdK+rqWdpf5n
 iBtdUeorK/89R6xxa5rOuPrbvOpe8XyAjHnE9Xk8UzGN68Y+wMfARgaOtSMlqg1GFPxQ
 JN+EgWWWCLgfct8O4rpSpBoflsoYbtbNP9GwZz1tOO7afMlU2qRG+/MxfCIBs5PMgrSR
 cXpThjbM/GUUSt6jrq+7woT0EjDTdBZILXTf9VPD3SOsxEnDWci/ihiiubu0atf4TuZ8
 E7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363583; x=1797968383;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hKcgl8OQYQlanc6R4W0OPfEvYOobUQZpjI9iOwjbb34=;
 b=bA37T5oPRrh533z2xvS5XfQhmDmfQb6MzuThTae5GNri99ezCqPr4GFKOs4DxOOoV/
 h5fRHvVQJfW4etkTclmccpl61xkgM4U8KP3jc7C4egrg/0j+o4PWHvzw0Nls3xxU6BOL
 BDHC4O80ZyQ8vSN3HJGivVrDdxJQhnrRt+5lYX/+Z2xea+NDA7EAKIxv77ms97JDHxPU
 OxNQtGpDPeJk4Vp9Tx516IQSG/Zw2DuVvngOjOXTJvWY8lwpsxMUzKLEyC6LopzvquiM
 qp8nJLlQGAwUAQVIpdf0ky37XX871YiqlwVqay9kP/tHeJdP6oebagsLblfn6FTX11lF
 w2Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErHGs3ZqoMCtNCRMeY6cs7EabYz0wDVa9RBTxGNwmOXD8SxL9uKJiHrVomTHRJOsK5GBh2JmU+6LAw==@nongnu.org
X-Gm-Message-State: AB4q+uHrai/heum3U2p9uJmkyVpHsm2zJ9LerMFlCXBNNLoPUO760XLX
 DGrV5tOQss2xKvjoM4VfV/44/G3S0XYN/bGqhufgQE6Unx/20922LSIczd3cReAyC5I=
X-Gm-Gg: AZFdTZdlmYqZRlCYis+sPsTHqZtiPcpzIcQo8ccsDy67R9Ut1M9h4B5XBiNsI4vOfNm
 CD5S3CT/8lAL4O5oCVIwPEQYx2g5v1OF/xTRKO7a8NuVbe9mvzSSBQa3OFhikkhFmEURp2mjqRu
 Q0QHb1xcuXs5Z4LE40o/rROyOAgezi/TukaLRS37sMDYc5FByJdLO0bYcTPBSYUGBZ9KWxEylAS
 FB3Bt8RTLH/o+ph84siSvgM761zU6ebaFmA6ppt0is1JdwCweZrHj9ABpzQlaLUFj0VjB0UlEhK
 pNkpdLgusDZAnzOSklZz78zFnZBvQj930Njn1KE5vPY14pL6gYPmlmgBohnYYAO50iVvGfJAD2v
 /2hMM+TiFeXhAKlGlaF+978kydJG7N2QHxJnq+Purzz5SuAQkDUyMUjAMcv8u0ImyEgWBQpoEsE
 rS/qkSzNh/4u1EuwrsdcqoMWbgd5uzSznsMp8gBTuGPbn2KlnLv8I/ducIzyvYFKrOAQnwnL5ZF
 9xmpn1WhsaTnr++rHzk4oTKdTGpvzURoKcEZDM6yDjQIpQOjflTKJPoaSiX6PtBZ4XCkwkT0wn4
 qqew/UtlBVrwZ2o2GkH3uH1g5xMBtwHMu8pbcb0W9G1mJCeB4kqsk7xfM8Iu23ov8z25SImAdEs
 ast8=
X-Received: by 2002:a05:6808:16a4:b0:4f3:68d6:f07a with SMTP id
 5614622812f47-581f1f70740mr442035b6e.30.1797363583430; 
 Tue, 15 Dec 2026 11:39:43 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:43 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:32 -0600
Subject: [PATCH 11/17] hw/pci-host/designware: Support multiple root
 complexes in a machine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-11-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22a.google.com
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

Multiple copies of the designware pcie controller cannot be instantiated
within a machine currently, as they all return the same hardcoded
0000:00 bus path and this causes conflicts.

Allow setting the domain ID via qdev property while instantiating the
controller, so that a machine can have multiple root complexes.

The pcie bus naming scheme is also updated from dw-pcie to dw-pcie.$idx.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 9 +++++++--
 include/hw/pci-host/designware.h | 3 +++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 4326443716..f49994dd8b 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -456,7 +456,7 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
     const uint64_t dummy_size = 4;
     size_t i;
 
-    br->bus_name  = "dw-pcie";
+    br->bus_name = g_strdup_printf("dw-pcie.%u", host->domain);
 
     pci_set_word(dev->config + PCI_COMMAND,
                  PCI_COMMAND_MEMORY | PCI_COMMAND_MASTER);
@@ -596,7 +596,9 @@ static void designware_pcie_set_irq(void *opaque, int irq_num, int level)
 static const char *
 designware_pcie_host_root_bus_path(PCIHostState *host_bridge, PCIBus *rootbus)
 {
-    return "0000:00";
+    DesignwarePCIEHost *host = DESIGNWARE_PCIE_HOST(host_bridge);
+
+    return host->bus_path;
 }
 
 static const VMStateDescription vmstate_designware_pcie_msi_bank = {
@@ -753,6 +755,8 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
         return;
     }
 
+    snprintf(s->bus_path, sizeof(s->bus_path), "%04x:00", s->domain);
+
     for (i = 0; i < ARRAY_SIZE(s->pci.irqs); i++) {
         sysbus_init_irq(sbd, &s->pci.irqs[i]);
     }
@@ -824,6 +828,7 @@ static const VMStateDescription vmstate_designware_pcie_host = {
 static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_UINT32("version", DesignwarePCIEHost, version, 0),
     DEFINE_PROP_UINT8("atu-addr-bits", DesignwarePCIEHost, atu_addr_bits, 32),
+    DEFINE_PROP_UINT32("domain", DesignwarePCIEHost, domain, 0),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 472a903f2b..66e22854d0 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -104,6 +104,9 @@ struct DesignwarePCIEHost {
 
     /* log2(CX_ATU_MAX_REGION_SIZE) as configured in the IP */
     uint8_t atu_addr_bits;
+
+    uint32_t domain; /* PCI domain, for unique bus paths across instances */
+    char bus_path[16]; /* root-bus path "%04x:00" derived from domain */
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


