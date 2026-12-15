Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516DE606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=GjB/C5VM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNO-0006Kc-Ct; Tue, 15 Dec 2026 14:39:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNJ-0006G0-I2
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:49 -0500
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNG-0007rt-52
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:49 -0500
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-4ed6d69bdfaso741716b6e.3
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363585; x=1797968385; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GZI4MIgTUSwE3ZcnMDf/KtuasOy7E3o3Yc6j2JSwwwM=;
 b=GjB/C5VMRvX6hRReOqdt1EmEa0NUkAUpnoibAOBqdwaY2TxNY/uY5tVqGUv88Si6q4
 Tm/oI3pV88aD4ouhrkqo9cN/QeS+OEVJWxRttOCnzSWeS5eUpznSYaKxsuFtEWnPGgxa
 BmyunLyOkBaYZ5csIukzahnRIUDuA3RSDAR8NH3a1dKLPLfG7bEpDVk1pbjxDI6/d9Su
 qT3sL2Y84ari0GEaCylf+lLJRdEz0HzqJQvibaNJ8MDTcj/SoNa5ybk0EmIRQqb6OHDx
 UjimIyLcJqWa3h/L3ESBE8b14kcrRrwIfH7gCGW3piDrn+CMFhP9jCoN/X5d1U1xg+hh
 BPTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363585; x=1797968385;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GZI4MIgTUSwE3ZcnMDf/KtuasOy7E3o3Yc6j2JSwwwM=;
 b=a6AwqKPf4KcTkCcRiliA+9vBL+NM1reY/Mbc9wQ7FIjxza7+ccnw9S9VeW7yp4h5/P
 FoSxUkruXZg75WTgRlc7FjDgWnW30OQVHDsQfaZCM+N1FrBSSWS6O7Voom1im1mIvV7t
 ZN/L92KZa0BcoBuw7Fcs76KlUPLpmJbwmfj/naC+ZKiIMsErGuVx4tePpWs1vtjmjw5x
 5ATCIdEH1GpFW32fhNr93DpG/PtWAaPaoN0ya3idKzDM05KpjVgZzJQ8OMCkn32orp5J
 aQ238XxPIUBYXPtB7xAfAq9UrQkzGaHmmQjBPJYLLn2GidwMJ3kp446M/IU1MFNH1fOa
 X2Ig==
X-Forwarded-Encrypted: i=1;
 AL+hErGDc6/x2eXXkvJonq2AoFxxnT+k9ATP9DvFc6rSROqGQUrCs83CuGSTXNR95NQwZE/Z0Tt3KjytwQ==@nongnu.org
X-Gm-Message-State: AB4q+uEbS2YhBBg8aB7S+GVLT2lxM50Bi7qD+tKMt8dZsD/iRlfsOJha
 pUXbfqMXPREoDpFaaTXg4rMWuEuJPdqvvOM79SW5zm5Y5gRg6sprCM0R7fNS+Ciq+DQ=
X-Gm-Gg: AZFdTZfieR5lePKf0YBYfWUUXXu7IBnUpD87bf7W4JnC8i1JGpLSbW1RDZQ4pbwDr8N
 wZsMg7nmb3VWyA0Ik1mk6pG8P15Euez36YYBRpHWeusQ7IRIHmSpYDiKzDZz6p29UCsIHK6W7iU
 T1WKG13vvo0eaexEippKzqCSFNcvHomPWzUAwfGzcwNQc5oclCfUoFLDPD/gPsauZIxCVS7vu5Z
 KP1UShXd+rt5Jk2TrJd6j9RWXC/CIzNDnli/0tvRKmHUiJFjeVJPwo1TSAfRlNZWYY46+1szTkZ
 RFCzfUmo8piO45yPzB7CfXGHO6Cuh3Ce7Pu+XnYx564m0YUwJ/hucVC5RsVvKTAgo6Qtgcr5Qqu
 MIpRyfcbfuSJRRf9cMTTcfo6DJDS9Wx5H79FShuzm39oR4td0cBlNeFB5esaGg5isSdBBs5hcQ/
 bnc5ktcCGDpLWx4Przvy0YVpqNvaKKnS48bo9J8ny626zdcJGGmkyMPCgSw8mnV3gnKz7i3rpUB
 6Kc2JTPVFuP4jMR5KmW3aACu60CjkTXQ3/J11TWOy2x6Wsv2tcOzWZ1wUEFPaBBEpX/6LKkkQ7y
 vI2D21c8EDKxwlpfnvRzBw17plv691SmgAf215glB8IjT+mAhgIy/zbPyQtuLE9AvKN844QPbr3
 x0rw=
X-Received: by 2002:a05:6808:150f:b0:580:3236:6772 with SMTP id
 5614622812f47-581f1dbfb06mr671680b6e.48.1797363584989; 
 Tue, 15 Dec 2026 11:39:44 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:44 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:34 -0600
Subject: [PATCH 13/17] hw/pci-host/designware: Support unrolled iATU region
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-13-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::235;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x235.google.com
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DWC PCIe IP can be configured to have a separate register region with
the ATU registers laid out in an unrolled form, with no need to write to
ATU_VIEWPORT register to pick the ATU window to configure.

Add a qdev property to the designware pci controller model to enable
this, and make use of the atu read/write helper functions to handle
ATU register reads and writes.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 114 ++++++++++++++++++++++++++++++++++++---
 include/hw/pci-host/designware.h |   3 ++
 2 files changed, 111 insertions(+), 6 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index e613c1afa0..4f3fd688d5 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -63,6 +63,10 @@
 #define DESIGNWARE_PCIE_ATU_DEVFN(x)               (((x) >> 16) & 0xff)
 #define DESIGNWARE_PCIE_ATU_UPPER_TARGET           0x91C
 
+#define DESIGNWARE_PCIE_UNROLLED_ATU_BITS   8
+#define DESIGNWARE_PCIE_UNROLLED_ATU_SIZE   \
+        BIT(DESIGNWARE_PCIE_UNROLLED_ATU_BITS)
+
 static void designware_pcie_root_bus_class_init(ObjectClass *klass,
                                                 const void *data)
 {
@@ -235,7 +239,7 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
         break;
 
     case DESIGNWARE_PCIE_ATU_VIEWPORT:
-        val = root->atu_viewport;
+        val = host->unrolled_iatu ? 0xffffffff : root->atu_viewport;
         break;
 
     case DESIGNWARE_PCIE_ATU_LOWER_BASE:
@@ -246,7 +250,15 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
     case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
     case DESIGNWARE_PCIE_ATU_CR1:
     case DESIGNWARE_PCIE_ATU_CR2:
-        val = designware_pcie_atu_read_helper(viewport, address);
+        if (host->unrolled_iatu) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s Reading from legacy iATU registers when unrolled "
+                          "iATU is enabled\n",
+                          __func__);
+            val = 0;
+        } else {
+            val = designware_pcie_atu_read_helper(viewport, address);
+        }
         break;
 
     default:
@@ -453,9 +465,16 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
         break;
 
     case DESIGNWARE_PCIE_ATU_VIEWPORT:
-        val &= DESIGNWARE_PCIE_ATU_REGION_INBOUND |
-                (DESIGNWARE_PCIE_NUM_VIEWPORTS - 1);
-        root->atu_viewport = val;
+        if (host->unrolled_iatu) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                        "%s Writing to atu viewport register when unrolled "
+                        "iATU is enabled\n",
+                        __func__);
+        } else {
+          val &= DESIGNWARE_PCIE_ATU_REGION_INBOUND |
+                 (DESIGNWARE_PCIE_NUM_VIEWPORTS - 1);
+          root->atu_viewport = val;
+        }
         break;
 
     case DESIGNWARE_PCIE_ATU_LOWER_BASE:
@@ -466,7 +485,14 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
     case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
     case DESIGNWARE_PCIE_ATU_CR1:
     case DESIGNWARE_PCIE_ATU_CR2:
-        designware_pcie_atu_write_helper(root, viewport, address, val);
+        if (host->unrolled_iatu) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                        "%s Writing to legacy iATU registers when unrolled "
+                        "iATU is enabled\n",
+                        __func__);
+        } else {
+            designware_pcie_atu_write_helper(root, viewport, address, val);
+        }
         break;
 
     default:
@@ -757,6 +783,59 @@ static void designware_pcie_host_mmio_write(void *opaque, hwaddr addr,
                                         val, size);
 }
 
+static uint64_t designware_pcie_host_atu_read(void *opaque, hwaddr addr,
+                                               unsigned int size)
+{
+    PCIHostState *pci = PCI_HOST_BRIDGE(opaque);
+    PCIDevice *device = pci_find_device(pci->bus, 0, 0);
+    DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(device);
+    DesignwarePCIEViewport *viewport;
+
+    const unsigned int dir = (addr & DESIGNWARE_PCIE_UNROLLED_ATU_SIZE)
+                                 ? DESIGNWARE_PCIE_VIEWPORT_INBOUND
+                                 : DESIGNWARE_PCIE_VIEWPORT_OUTBOUND;
+    const unsigned int idx = addr >> (DESIGNWARE_PCIE_UNROLLED_ATU_BITS + 1);
+    const unsigned int offset = addr & (DESIGNWARE_PCIE_UNROLLED_ATU_SIZE - 1);
+
+    if (idx >= DESIGNWARE_PCIE_NUM_VIEWPORTS) {
+        qemu_log_mask(LOG_UNIMP,
+                      "%s viewport %u not implemented\n", __func__, idx);
+        return 0;
+    }
+
+    viewport = &root->viewports[dir][idx];
+
+    return designware_pcie_atu_read_helper(viewport,
+                                           offset + DESIGNWARE_PCIE_ATU_CR1);
+}
+
+static void designware_pcie_host_atu_write(void *opaque, hwaddr addr,
+                                            uint64_t val, unsigned int size)
+{
+    PCIHostState *pci = PCI_HOST_BRIDGE(opaque);
+    PCIDevice *device = pci_find_device(pci->bus, 0, 0);
+    DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(device);
+    DesignwarePCIEViewport *viewport;
+
+    const unsigned int dir = (addr & DESIGNWARE_PCIE_UNROLLED_ATU_SIZE)
+                                 ? DESIGNWARE_PCIE_VIEWPORT_INBOUND
+                                 : DESIGNWARE_PCIE_VIEWPORT_OUTBOUND;
+    const unsigned int idx = addr >> (DESIGNWARE_PCIE_UNROLLED_ATU_BITS + 1);
+    const unsigned int offset = addr & (DESIGNWARE_PCIE_UNROLLED_ATU_SIZE - 1);
+
+    if (idx >= DESIGNWARE_PCIE_NUM_VIEWPORTS) {
+        qemu_log_mask(LOG_UNIMP,
+                      "%s viewport %u not implemented\n", __func__, idx);
+        return;
+    }
+
+    viewport = &root->viewports[dir][idx];
+
+    return designware_pcie_atu_write_helper(root, viewport,
+                                            offset + DESIGNWARE_PCIE_ATU_CR1,
+                                            val);
+}
+
 static const MemoryRegionOps designware_pci_mmio_ops = {
     .read       = designware_pcie_host_mmio_read,
     .write      = designware_pcie_host_mmio_write,
@@ -774,6 +853,17 @@ static const MemoryRegionOps designware_pci_mmio_ops = {
     },
 };
 
+static const MemoryRegionOps designware_pci_atu_ops = {
+    .read       = designware_pcie_host_atu_read,
+    .write      = designware_pcie_host_atu_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+};
+
 static AddressSpace *designware_pcie_host_set_iommu(PCIBus *bus, void *opaque,
                                                     int devfn)
 {
@@ -813,6 +903,17 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &s->mmio);
 
     memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 64 * KiB);
+
+    if (s->unrolled_iatu) {
+        memory_region_init_io(&s->atu,
+                              OBJECT(s),
+                              &designware_pci_atu_ops,
+                              s,
+                              "pcie.atu",
+                              0x200 * (DESIGNWARE_PCIE_NUM_VIEWPORTS + 1));
+        sysbus_init_mmio(sbd, &s->atu);
+    }
+
     memory_region_init(&s->pci.memory, OBJECT(s),
                        "pcie-bus-memory",
                        UINT64_MAX);
@@ -872,6 +973,7 @@ static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_UINT32("version", DesignwarePCIEHost, version, 0),
     DEFINE_PROP_UINT8("atu-addr-bits", DesignwarePCIEHost, atu_addr_bits, 32),
     DEFINE_PROP_UINT32("domain", DesignwarePCIEHost, domain, 0),
+    DEFINE_PROP_BOOL("unrolled-iatu", DesignwarePCIEHost, unrolled_iatu, false),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 66e22854d0..b461c8fb27 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -99,6 +99,7 @@ struct DesignwarePCIEHost {
     } pci;
 
     MemoryRegion mmio;
+    MemoryRegion atu;
 
     uint32_t version; /* Designware PCIe IP version number */
 
@@ -107,6 +108,8 @@ struct DesignwarePCIEHost {
 
     uint32_t domain; /* PCI domain, for unique bus paths across instances */
     char bus_path[16]; /* root-bus path "%04x:00" derived from domain */
+
+    bool unrolled_iatu;
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


