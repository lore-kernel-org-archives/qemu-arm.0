Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C39606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 24 Dec 2026 03:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlCc8YR4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgZG8-0005C6-LJ; Wed, 23 Dec 2026 22:12:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFg-0004Oi-Pb
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 22:12:29 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFe-00049B-AM
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 22:12:23 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1507381f8f.1
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 19:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081941; x=1798686741; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=irjaKN9bNLrZp7KMw8i74miYlJrYzPDkTca8AtQQHgA=;
 b=QlCc8YR4QTDUyfIL3w6ZjRkL6UkudHNTBkBPHgVOw8bXA3QobrYqvuvHmlX2RBCBQv
 4qzP/AJ2v6/WkFTCPmI5Rg/glPj/AlZ6BhXwi2aa+ISJqBnrSZUFmyE/aba1icPqUibT
 AT+z6008l5p4eciD1WQ6c/P3xrmsb3zXDKuw2qG3HFEVy1BF/ZsEQu536yxuMZ3liC75
 4A8yCe3oa3HcRAXxfICpapZwcLDuOIjQZ5t+aTd1UC3RT37yM+chav70H6856sEicemB
 zbPD8gUIoePB6bXo8mMtiWJ1JW/HSb+4gBC2UB4OOUyJQW1bi2RhCi6oJeJBVm6dyWT1
 2Qug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081941; x=1798686741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=irjaKN9bNLrZp7KMw8i74miYlJrYzPDkTca8AtQQHgA=;
 b=mbD2YxoaB6KkMijz2A5RDT57uYD+eC2OI1YHiV5D6Etj2CuOUP1YOaWHA2eLPnIhRm
 WmPzU2DmJSBfYHkaBQVioOBhwB0CrLQUrgc3IQk7pd/j+Wi3cznOAxyPq+v8oZqVaAqy
 tTa8BZ8/39D7nFFYFzH7bADsaTN0S7FVLcRN1qMF3Pf+fbkAKFkC+kjmFVNeBQxBB/pm
 ZO02CJlUFSjTjKNsVV55nviyKTjgWX1nB2tbyi44d/Cjr688WDXT/mY19cQ2XHhWKyTj
 4ELhaS5ZVukY56EjIOnWkaKqbhjfysIC5tc5PWgxMFQkvw14BBDY6Qw0xco1suJvuXGP
 0Yjg==
X-Gm-Message-State: AB4q+uGsfJa81via+jvWQnd4472HsK4P8g7ZlW1T9uOlzANAb2u/1p8T
 lWadEsu+vc7D8xIo8pixlqTAokFhf4+CDud1iKPMT6c5u+0wAwEutvjO
X-Gm-Gg: AZFdTZeXbzrLve/ZQ4UO8GHWRZQWEwynZejkJ6MggaMiljVSYx1/jFNs+okEual5Jgh
 OZJmOr6Hgdz/87D6PrHJQ7DbtM6WYZUwtCB7MS9oHuLbkxOI0Onx9GhZ53bSv4kKg4tn/GGftTZ
 YJ0S9QUFakNFbuvfgVJJgSCbfH/fJ7CybzeCrOaaAE6gZMig+SEO1GryllZPD1m0TRYLzCNMO55
 P9obP/2H+jxSKUuPTlWu2xFLLgVe5rcMSN+RcRG8p8S2kCeuCZ36anRNug3epmzAYtspiq2EzeR
 ESmlmix6Xp8IBcKptwjMRyqymMvsMvC1W0RfSx/4/++0wVcWJlnmLxo9rOewpkswypA/+akNIKn
 EPbXLiisYPSpwlSI7JAdjiN9CK5knm9vuWeY0QG4vLVf7Np11/Mtt2/XUn3B7GefQjuXtp0Z5Es
 LmyIACxJJD+c9QmiYwD3Srrr/j/wZMSGPEfkowqmJ5+u95M3ATWxShS46BMKNTfvz8M29OytfY0
 0h5jDL7Ioe0JzI3spmJho8/yDJSPYzCxUNmHZelVPKJICChrJ/sVWWMWCGQLj3DGiViecP5yOn7
 +ZdWJtNMzMQodVH0YSCULK0UI2SOcw/n5CNlfrTRXc2Wevzqb7kZRFWViio8NGp60YC7djNueEw
 0CoAUbbMDHdeKYNomFDQP
X-Received: by 2002:a05:6000:45ca:b0:4ef:d1ec:db47 with SMTP id
 ffacd0b85a97d-4effbcbfc25mr9485424f8f.13.1798081940883; 
 Wed, 23 Dec 2026 19:12:20 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.12.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:12:19 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com
Subject: [PATCH v3 15/15] hw/arm/virt: add support of dynamic remote port
 devices
Date: Thu, 24 Dec 2026 04:11:20 +0100
Message-ID: <20261224031120.1124583-16-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

Add support to dynamically instantiate Remote Port's
memory master and gpio devices.

The RP's memory master allows guests to communicate with
models implemented by remote peers on external simulators
such as SystemC.
The RP gpio allows such external models to generate IRQs
to guests.

The example invocation is:

    ./qemu -M virt -cpu cortex-a53 -dtb <file>
...
    -chardev socket,id=pl-rp,path=<socket> \
    -device remote-port,id=rp0,chrdev-id=pl-rp,sync=on \
    -device remote-port-memory-master,rp-adaptor0=rp0,rp-chan0=0,map-num=1,map-offset=0x3c000000,map-size=0x1000 \
    -device remote-port-gpio,rp-adaptor0=rp0,rp-chan0=2,num-gpios=1

The guest device tree would need an entry covering address
range and IRQs.

As of now, the guest's visible address range and IRQ depends
on '-device' order.

Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/arm/Kconfig       | 1 +
 hw/arm/virt.c        | 4 ++++
 hw/core/sysbus-fdt.c | 4 ++++
 3 files changed, 9 insertions(+)

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 852e33fbcc..0d4727c5a8 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -9,6 +9,7 @@ config ARM_VIRT
     imply TPM_TIS_I2C
     imply NVDIMM
     imply IOMMUFD
+    imply REMOTE_PORT
     select ARM_GIC
     select ARM_GICV5 if TCG
     select ACPI
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..f67697be18 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -94,6 +94,8 @@
 #include "hw/cxl/cxl_host.h"
 #include "qemu/guest-random.h"
 #include "hw/watchdog/sbsa_gwdt.h"
+#include "hw/core/remote-port-gpio.h"
+#include "hw/core/remote-port-memory-master.h"
 
 static GlobalProperty arm_virt_compat_defaults[] = {
     { TYPE_VIRTIO_IOMMU_PCI, "aw-bits", "48" },
@@ -4180,6 +4182,8 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_UEFI_VARS_SYSBUS);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_ARM_SMMUV3);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_WDT_SBSA);
+    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_REMOTE_PORT_MEMORY_MASTER);
+    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_REMOTE_PORT_GPIO);
 #ifdef CONFIG_TPM
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_TPM_TIS_SYSBUS);
 #endif
diff --git a/hw/core/sysbus-fdt.c b/hw/core/sysbus-fdt.c
index 12238570b5..bafd72a0ab 100644
--- a/hw/core/sysbus-fdt.c
+++ b/hw/core/sysbus-fdt.c
@@ -37,6 +37,8 @@
 #include "hw/uefi/var-service-api.h"
 #include "hw/arm/fdt.h"
 #include "hw/watchdog/sbsa_gwdt.h"
+#include "hw/core/remote-port-memory-master.h"
+#include "hw/core/remote-port-gpio.h"
 
 /*
  * internal struct that contains the information to create dynamic
@@ -142,6 +144,8 @@ static const BindingEntry bindings[] = {
     TYPE_BINDING(TYPE_RAMFB_DEVICE, no_fdt_node),
     TYPE_BINDING(TYPE_UEFI_VARS_SYSBUS, add_uefi_vars_node),
     TYPE_BINDING(TYPE_WDT_SBSA, no_fdt_node),
+    TYPE_BINDING(TYPE_REMOTE_PORT_MEMORY_MASTER, no_fdt_node),
+    TYPE_BINDING(TYPE_REMOTE_PORT_GPIO, no_fdt_node),
     TYPE_BINDING("", NULL), /* last element */
 };
 
-- 
2.43.0


