Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7D0606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Q48gPWNT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNL-0006IB-TR; Tue, 15 Dec 2026 14:39:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNH-0006Dz-Ls
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNE-0007qu-0Z
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-57f16997391so638561b6e.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363583; x=1797968383; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rRmjNsJagQnnMPa1xwX6AiaWrPBzlOk6BDkdWNjTToI=;
 b=Q48gPWNTf3jUUNd80bqQNvWYqv7ZGbTLjMz7nXle1MmfGQFP83bio2Ml7rh44Nblkm
 0pbOiMfdswkijwl/0Mt0lQgSE8LhYuO6QRmyCoAWNssauZLUiDYhIddwDD3eF/e4hnA5
 8byByNeuEfPnKgFRamAUZf1MfSgTmCzaf/fijCgSaLiNCXITY+EkHgG9c6iL2T8lNMur
 7F+CSi+gbWQj2apx536K1JfYTfvpNKhBcojjeY0MINRFVjxknI+IXVvZsOpbrD2ccX0A
 9Xs0cSUbHwreEJo5zvRaDZ12Ksjh0H+FKxsT2YLjlZZeIPUqm8V3d5+t+ZQjuaHz7ugP
 DjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363583; x=1797968383;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rRmjNsJagQnnMPa1xwX6AiaWrPBzlOk6BDkdWNjTToI=;
 b=2QkVS9HwjRwC2gFHabIw68lTarpRUX+ZnzhfW5GbjfkFmCWEe5J5P74hXVFv9t7hKX
 7MA1I25t3ekcocj6nIuztvc+gG+3ZvJT9yVpm5u5pD62tZapYEcwTp+MY2MQLEiU03SG
 EzFpGVmmK/eo9djo7m4DCEUTsAPm9THOAl3QoTinfJKRZEveF9pF3XfVarRk0OD34Epm
 BDWRexWyLD6majOTjTJeDhE4Y8LpK2nhOxqCyBqT5EUm/RDdqDv7uNMZIznDfkvMYWX5
 oVg3oKEp7aa/7HCv7U+3lWp+KVSVW4FxJgsUXK5XYQ/7MnDYk0A19l1qTNVPJF1fFdri
 iv5w==
X-Forwarded-Encrypted: i=1;
 AL+hErEsZgsBFCXDq0Gmk6o2Akyh98fJ1v8DJcq19NWeN4MRIMMYNHAf9ABbC5h33vlYKN/s7bOovbdZjQ==@nongnu.org
X-Gm-Message-State: AB4q+uHxhGjb4qpD798kYF3kI7E9iVoNXYCl2UaTGGT51n7sz/xpZ6Mp
 fazhl0hCexuZ1TFiM4nTnce0hSorz9nRzFF0UP45cEO8RKUSmfvE4JLQmBVsHsi4LM4=
X-Gm-Gg: AZFdTZdeSjHykMIWGUL6tpXD/G1IpMr//uvGLwbk2YTQf8YUGIASwWNkVt9U7XD0oAx
 JeeiX7w4i9U/l27FSYGQgXNk2v+UVQNfy+ry+Kp5858IF+3z4ghsyEKOpIR4LDRXoaQXWWEuDce
 QCQHjqVeyvZo6c9RjUeG2pgj06ltR0ofXSG+8zIxirsWpZyQLh0SeshiGFHapbtVTAxSBegecsD
 r0uTdGdXhyR3oZH69G7gd4ifkc7TQQZvQsuZ0DpJtdqjOePO6MkrMm7zqTo1XxJaBRDWElNUy9K
 kAjgSr2ult+iZ4ef9AWX3BylJjWRh/lQHs1zN0pWFM8oX5pd9lYbyC8qQczrJIMIx88MCZIJkoP
 jgIB37O7IOYuZy4rn/L4qTUOjT29rNuXlr7wP/Pcl6estRAkGSTU0LMezJDFIvZpoM3P2OPhSV1
 DgXQdUgakee6cHWvTgihiPdDVHztE2e/OLrjWTd0ewbDtzpaICyvE/W1fOAOthCyT+LuijFPsQZ
 g/09Dvi+1ffTz5ia0jftYdIas4A4WvoSY0IzNxMiWAUpLzWRvP1gwK+9SIIISi4kf8X9sxLCnoX
 GI2EAdHFnVB4sF1NfDhZftFCz5C94jZM0QqMX52jn+gn6NiTOtxpkXxPABZlg6ha3xaqNs8fQRg
 4VpM=
X-Received: by 2002:a05:6808:6d92:b0:57f:b88:3976 with SMTP id
 5614622812f47-581d956c76cmr758571b6e.5.1797363582800; 
 Tue, 15 Dec 2026 11:39:42 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:42 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:31 -0600
Subject: [PATCH 10/17] hw/pci-host/designware: Add support for larger than
 4G windows
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-10-835d3802030d@oss.tenstorrent.com>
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

The Designware PCIe controller model can currently support windows of
max size 4G, because it models only a 32-bit limit register. In newer
versions of the IP, software can set the INCREASE_REGION_SIZE bit in the
CR1 register to indicate that it wants a 64-bit sized window, and makes
use of a new UPPER_LIMIT register to configure the upper 32 bits of the
window size.

In these cases, the IP is configured with a property
CX_ATU_MAX_REGION_SIZE to indicate the max window size possible. Add a
qdev property atu-addr-bits that models log2(CX_ATU_MAX_REGION_SIZE),
and use this and the UPPER_LIMIT register to allow configuration of
windows larger than 4G in size.

Since this commit changes the size of the limit register tracked in
VMState, the id version of the VMState is updated to 2.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 47 ++++++++++++++++++++++++++++++----------
 include/hw/pci-host/designware.h |  5 ++++-
 2 files changed, 40 insertions(+), 12 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 18b52f1bb3..4326443716 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -51,12 +51,14 @@
 #define DESIGNWARE_PCIE_ATU_TYPE_CFG0              0x4
 #define DESIGNWARE_PCIE_ATU_TYPE_CFG1              0x5
 #define DESIGNWARE_PCIE_ATU_TYPE_MASK              0x1f
+#define DESIGNWARE_PCIE_ATU_INCREASE_REGION_SIZE   BIT(13)
 #define DESIGNWARE_PCIE_ATU_CR2                    0x908
 #define DESIGNWARE_PCIE_ATU_ENABLE                 BIT(31)
 #define DESIGNWARE_PCIE_ATU_LOWER_BASE             0x90C
 #define DESIGNWARE_PCIE_ATU_UPPER_BASE             0x910
 #define DESIGNWARE_PCIE_ATU_LIMIT                  0x914
 #define DESIGNWARE_PCIE_ATU_LOWER_TARGET           0x918
+#define DESIGNWARE_PCIE_ATU_UPPER_LIMIT            0x924
 #define DESIGNWARE_PCIE_ATU_BUS(x)                 (((x) >> 24) & 0xff)
 #define DESIGNWARE_PCIE_ATU_DEVFN(x)               (((x) >> 16) & 0xff)
 #define DESIGNWARE_PCIE_ATU_UPPER_TARGET           0x91C
@@ -213,7 +215,10 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
         break;
 
     case DESIGNWARE_PCIE_ATU_LIMIT:
-        val = viewport->limit;
+    case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
+        val = extract64(viewport->limit,
+                        address == DESIGNWARE_PCIE_ATU_LIMIT ? 0 : 32,
+                        32);
         break;
 
     case DESIGNWARE_PCIE_ATU_CR1:
@@ -283,16 +288,23 @@ static const MemoryRegionOps designware_pci_host_conf_ops = {
 static void designware_pcie_update_viewport(DesignwarePCIERoot *root,
                                             DesignwarePCIEViewport *viewport)
 {
+    DesignwarePCIEHost *host = designware_pcie_root_to_host(root);
     const uint64_t target = viewport->target;
     const uint64_t base   = viewport->base;
-    const uint64_t limit_upper = base & ~MAKE_64BIT_MASK(0, 32);
-    const uint64_t limit_lower = viewport->limit;
-    const uint64_t limit  = limit_upper | limit_lower;
-    const uint64_t size   = limit - base + 1;
-    const bool enabled    = viewport->cr[1] & DESIGNWARE_PCIE_ATU_ENABLE;
-
+    const bool enabled = viewport->cr[1] & DESIGNWARE_PCIE_ATU_ENABLE;
+    uint64_t limit_lower, limit_upper, limit, size;
     MemoryRegion *current, *other[2];
 
+    if (viewport->cr[0] & DESIGNWARE_PCIE_ATU_INCREASE_REGION_SIZE) {
+        limit_upper = base & ~MAKE_64BIT_MASK(0, host->atu_addr_bits);
+        limit_lower = viewport->limit;
+    } else {
+        limit_upper = base & ~MAKE_64BIT_MASK(0, 32);
+        limit_lower = viewport->limit & MAKE_64BIT_MASK(0, 32);
+    }
+    limit  = limit_upper | limit_lower;
+    size   = limit - base + 1;
+
     switch (viewport->cr[0] & DESIGNWARE_PCIE_ATU_TYPE_MASK) {
     case DESIGNWARE_PCIE_ATU_TYPE_IO:
         if (viewport->inbound) {
@@ -396,7 +408,14 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
         break;
 
     case DESIGNWARE_PCIE_ATU_LIMIT:
-        viewport->limit = val;
+        viewport->limit = deposit64(viewport->limit, 0, 32, val);
+        break;
+
+    case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
+        /* Hardware automatically zeros bits > (atu_addr_bits - 32) */
+        val &= host->atu_addr_bits > 32 ?
+               MAKE_64BIT_MASK(0, host->atu_addr_bits - 32) : 0;
+        viewport->limit = deposit64(viewport->limit, 32, 32, val);
         break;
 
     case DESIGNWARE_PCIE_ATU_CR1:
@@ -610,12 +629,12 @@ static const VMStateDescription vmstate_designware_pcie_msi = {
 
 static const VMStateDescription vmstate_designware_pcie_viewport = {
     .name = "designware-pcie-viewport",
-    .version_id = 1,
-    .minimum_version_id = 1,
+    .version_id = 2,
+    .minimum_version_id = 2,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT64(base, DesignwarePCIEViewport),
         VMSTATE_UINT64(target, DesignwarePCIEViewport),
-        VMSTATE_UINT32(limit, DesignwarePCIEViewport),
+        VMSTATE_UINT64(limit, DesignwarePCIEViewport),
         VMSTATE_UINT32_ARRAY(cr, DesignwarePCIEViewport, 2),
         VMSTATE_END_OF_LIST()
     }
@@ -729,6 +748,11 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
     SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
     size_t i;
 
+    if (s->atu_addr_bits < 32 || s->atu_addr_bits > 63) {
+        error_setg(errp, "atu-addr-bits must be between 32 and 63");
+        return;
+    }
+
     for (i = 0; i < ARRAY_SIZE(s->pci.irqs); i++) {
         sysbus_init_irq(sbd, &s->pci.irqs[i]);
     }
@@ -799,6 +823,7 @@ static const VMStateDescription vmstate_designware_pcie_host = {
 
 static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_UINT32("version", DesignwarePCIEHost, version, 0),
+    DEFINE_PROP_UINT8("atu-addr-bits", DesignwarePCIEHost, atu_addr_bits, 32),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 1ebea74d67..472a903f2b 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -47,7 +47,7 @@ typedef struct DesignwarePCIEViewport {
 
     uint64_t base;
     uint64_t target;
-    uint32_t limit;
+    uint64_t limit;
     uint32_t cr[2];
 
     bool inbound;
@@ -101,6 +101,9 @@ struct DesignwarePCIEHost {
     MemoryRegion mmio;
 
     uint32_t version; /* Designware PCIe IP version number */
+
+    /* log2(CX_ATU_MAX_REGION_SIZE) as configured in the IP */
+    uint8_t atu_addr_bits;
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


