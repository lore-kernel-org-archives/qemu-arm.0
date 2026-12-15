Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42FD606A31F
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=UVLoUe3t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNN-0006JY-Kj; Tue, 15 Dec 2026 14:39:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNK-0006HF-TO
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:50 -0500
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNI-0007so-2w
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:50 -0500
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-5722bc8ddc5so422157b6e.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363587; x=1797968387; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1+fqhfK6eC2XAGrEdVakTHkAP3xfhg8ti5Sc1DVVpv4=;
 b=UVLoUe3tjsJbicMuIRJS7+ufGR3iA1qJUstr0jyFv6jqZDmf5cmFOwb6WGLH15RMc7
 Et4rjl2I6Im+I37HLjOaQ32eBE8zJR2Kp1a8ohzn4L7JvkLEo9UIyGL4A+H8RXZepsvN
 R0TjQ2ieSspnzlC72av+aYe564OsTan2NHiqPFMp3lMNgEMzGi6FiTeNY3ArCdRMcwc/
 3kLHxupFZk4gRnbPig1m82QkQqg/Tn30hLEO2uMu6cobVGx4ZPkimWFulDJ3Z7jU4Z0k
 c10UM5mah7Ie2mHmjYt4R3nUaBymH3UfMXWRN6o4wWOKKDre+nfe/HtKbFKGn7J9ECWs
 ZGpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363587; x=1797968387;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1+fqhfK6eC2XAGrEdVakTHkAP3xfhg8ti5Sc1DVVpv4=;
 b=lCRdTztr7ShWSaPhI+hIQx5SUyj3NxOZeQYLKGUL0XxruOEydJvejJhYwV63ndxxyv
 b1OQH0ILp6AZttRSzlmSiwBJZm2Y3ugLTVYvhOQCYYxXI0AirNXR9MVw6tU2RFYldIWY
 0jlEyUnlmVivdaQImcfcY516U6ZOfshrUY7irMkA283hecALQtzMAKd0E+f84WR9X9SN
 P/qgWpXzwRJCpL4ZMVIrCTBXS67jsFS8r1RllcyS+Nszsot2z4rvqyNvwHYmoHKFAFWB
 7yiP/R7C9g7Limilw2kRX79CZWVtd5tRs9l0e0WWK9Qjvrg1zUFICJAJBuZlObgowfwc
 dXzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFI78mkZapNb3PP72F2PsXEIz4WrE6qo3jXto0AU8boLxnq5v2sf9r73KPKbVv1kyMTFOafgvSDxw==@nongnu.org
X-Gm-Message-State: AB4q+uFKyXJopYPz+K4i1ceoWALSH01Q8SfDMbQdHrozclQ2bTAEzTfr
 Vm04oXxmsksi78oWRl5NwnBsZ0H+2sXLXuicpICe5e/1FTou/sFo8yr2U+TrZ6bUbQM=
X-Gm-Gg: AZFdTZeSptnetUqT3LanpME1C3Q7jzMVhkkz6foLgqtIreXL6E1HP46iFtYptXHB+Dd
 swU1dfVOeSkjRpnWixzKGv/ZE7bPDJcBffL1XeTtVPdM6RYI+nlpYn6+i/mC4k1bJZMcg5JYBM0
 Z9rKYfdxVL3ViSKqE/MwEXxVwO+mOtOsZyAOUbPyXaRmg6H4ivcYFSnnF8Aq5oF3J3kfTq8qVRI
 UMmEPSdHEoM+E+y2RiKnO/Sjluv9joULIVUHIOUIR5s63gx8MsAiCcOvL1stpQdq/c+5Ja9+YFp
 cgsLCO9ZwZBPSkYw3g0DM/usx7EZRM0P7WIvqBhR1PurWc4y/zu+VSqo9cxaQeEzcup2FgKMRwb
 ucDNV8WhLgYme/QBVYYuECFUYgeuB2iDVXPEtfc8mWzPidd8ONTiMFl2cilIZR45bl+gyHuioiO
 imDjzu1+pyFW94Wt0fwcRbI6vGkG18oV9sT5JfF9/15loPMSSx/2YCSgs3dRKRP3lFzfYfQkgLp
 oKy6CgNXylu3k6O7D5hsBdY8w9Vhpk7+ri6K1UNL2zW8q1qGdFjcVv7Aa0jnw+1eUh25XNUL/Tv
 Eg37OPoVoBfwmPb1MjqkgMtSip5kNoT31hbXuVP1TMccINxP3Y68G4xEs7sHTxciBYwpFHnhsED
 eYQY=
X-Received: by 2002:a05:6808:1818:b0:581:d85:61dc with SMTP id
 5614622812f47-581f1d554c6mr650658b6e.49.1797363586751; 
 Tue, 15 Dec 2026 11:39:46 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:46 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:36 -0600
Subject: [PATCH 15/17] hw/pci-host/designware: Allow customizing cpu-memory
 pointer used for configuring windows
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-15-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::236;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x236.google.com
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

On systems with multiple cores each having their own memory map, the
designware controller shouldn't use get_system_memory() to configure
the source/destination of windows. The configured windows might end up
referencing memory regions the CPU core cannot access.

Add a qdev property to pass in the cpu's memory region to use instead.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 10 +++++++---
 include/hw/pci-host/designware.h |  6 ++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 2490dd9455..66143acf43 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -513,7 +513,8 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
 {
     DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(dev);
     DesignwarePCIEHost *host = designware_pcie_root_to_host(root);
-    MemoryRegion *host_mem = get_system_memory();
+    MemoryRegion *host_mem =
+        host->cpu_mem ? host->cpu_mem : get_system_memory();
     MemoryRegion *address_space = &host->pci.memory;
     PCIBridge *br = PCI_BRIDGE(dev);
     DesignwarePCIEViewport *viewport;
@@ -941,8 +942,9 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
      * of -10 so that DMA/MSI accesses work.
      */
     memory_region_init_alias(&s->pci.address_space_root_default, OBJECT(s),
-                             "pcie-bus-inbound-default", get_system_memory(),
-                             0x0, UINT64_MAX);
+                             "pcie-bus-inbound-default",
+                             s->cpu_mem ? s->cpu_mem : get_system_memory(), 0x0,
+                             UINT64_MAX);
     memory_region_add_subregion_overlap(&s->pci.address_space_root, 0x0,
                                         &s->pci.address_space_root_default,
                                         -10);
@@ -978,6 +980,8 @@ static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_BOOL("unrolled-iatu", DesignwarePCIEHost, unrolled_iatu, false),
     DEFINE_PROP_BOOL("behind-iommu", DesignwarePCIEHost,
                      behind_iommu, false),
+    DEFINE_PROP_LINK("cpu-memory", DesignwarePCIEHost, cpu_mem,
+                     TYPE_MEMORY_REGION, MemoryRegion *),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 0eab410122..0bb40bd912 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -112,6 +112,12 @@ struct DesignwarePCIEHost {
     bool unrolled_iatu;
 
     bool behind_iommu;
+
+    /*
+     * Root MemoryRegion of the CPU, used when CPU's
+     * view of the memory is different from get_system_memory()
+     */
+    MemoryRegion *cpu_mem;
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


