Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C11606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hIZLlY/E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNH-0006DT-2L; Tue, 15 Dec 2026 14:39:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNC-00069E-K6
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:42 -0500
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNA-0007pB-7n
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:42 -0500
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-4b190cdc9feso736722b6e.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363579; x=1797968379; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jlhXUe+W+bSf4WEArngjD2YhsFWC4dt4Sxb5tKLEFkw=;
 b=hIZLlY/EBsobrn6fia4LgtUP9EowtylSd0Q9HMImb2TJr8wQi+o+h98xgRLDV8ZgEF
 h2Sol7btSYsBtPp8CgN8p5xx9hwWCNaxlIOzw/aIi0X2IU/5LqDdez0DCmjvmq6F3Egs
 GtRE3FoqkQ4a/NSFRs6EBPGLpEqGAObb39EnVvIKIr9SNUvfEoEcy8qzigCEA5ihs4D/
 4nWDcDkuAoJmzaCnr4Ej15M5l1Pkai8GgnNCQ5enz47G/7Ini1Bylb23+ekVjGjX2hfX
 9OKer9BDYnyQdNAczjNmL2dZZbB3lPd8k7cctCDhKF/hVz7KWYawoA0rdjs2Mks/pNoL
 MXNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363579; x=1797968379;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jlhXUe+W+bSf4WEArngjD2YhsFWC4dt4Sxb5tKLEFkw=;
 b=DvGPkXAVoFD7PRLn0n4wEmjDYGCMiAY+wkTuRZ0eUdCnnE+Jg/1lfboITabqSZhhZ9
 4N3peoGvXKmgddMsrFrry0Ju+GQcPFQocP7YTYFynnkeUiHxCLQ/3p1iz7q54hOrAIqQ
 vtEsF0qg0vSUrvDPYO3cC+X+PPRTTh9Ih1EOnuKaEIW9l3MxWLrYd/i4mVl3n45d+7Z7
 SEns4hf68t5e7KAL03hAnxJWd4OUTavaRjhaL+dAW0tgSdVEhWSXjI8hwgMCjfcltSBx
 /NEYK2ammU3cjie0jZwJKpZwkOXfLyFSmxaN5T82cHhxvzYyEoU+QAoAVi5LrbC/hkvz
 p1RQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFSWrCm52kCE7UTaUZkiz2CwtQ6hyy4h1f3GH/Limp+Pp9KhYnoPAaP1XES3FC/bWAGGJ5GquArIA==@nongnu.org
X-Gm-Message-State: AB4q+uEGu33OGfNhiSK3Eu1tij3DLLgwOKdnBYa0P8HgKrRB2LkKgN+w
 6kyvVJIVyMCAAXQ2g4rPHXKNhyHsQKK1uW9p9crPm3lTWcrvuE4Dc3t5MINA8reov8shbHR2HRd
 jMPKx6eo=
X-Gm-Gg: AZFdTZeeBYOXXptht+hhMV/XPGzn+ktylBej0dinPuUIB3lv6SRm1CFN8XvOvhZB1zK
 MNJoLR1VRiF8O+1LOE4wZKw3OjueEQiMGiKFQDC0m8tgLpc6fL5vqVECZ5+8fjaK7djRjqBDrM3
 pwq+dGj/+JXUDAjhnhk4SM6gnZIeB3SlYVHXwXj5oGJZA8M/O3Qa8+YwbNfN9BhsUxUU/Hbxv0m
 MWIlNl8Cr0zcO026+MCSH34zLXCIGoL1d+qfqAQE8Ed0Vi+0sBcgc83HMP3bn+qHTGfFrgN5dV5
 C5dhaFpl2ywWrF3tuvd4UWu0iXkJ+DS6t4+4H1/dAUwMG/eCi35O6ZCWGi5eNSdK0VewwB0P0Bv
 CTQ3Mpg2gNobFuGaJ97g5fvxXhU6b85CJs6vFONfijShXQz17ik7pxK9Yde/DFuP/SheW3vYeFu
 bvRwfrzo+R3xbNrQVGfAJKS8ZBhRwsFdCtwr7xzIUe3bpIsyr9+cQ7zX7swXwFl949tmploMYEL
 Ffi/kAUjKZGPN9B6yq57NWYqI3a6tXjJ+riBpzxPg56gAJ3Y2Iqg/LkKRa9yk/u6YOiIHI2MLFO
 SUqBzhT7QDBWJwn0o0NcnOCy0X1//+6v0/B8zpQy3g4m4IPu4kQADyHwm2mpDMMIgYyrVL6Qoxr
 FJ4RCvmE5SUWiSGXLTUukYX7n
X-Received: by 2002:a05:6808:1512:b0:572:e8fb:2125 with SMTP id
 5614622812f47-581f1ddb38emr719358b6e.20.1797363579195; 
 Tue, 15 Dec 2026 11:39:39 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:38 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:26 -0600
Subject: [PATCH 05/17] hw/pci-host/designware: Fix I/O range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-5-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::234;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x234.google.com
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

From: Bernhard Beschow <shentey@gmail.com>

Fix the size of the I/O space to be 64KiB, as defined by the PCI
specification. This fixes illegal memory access by guests in the
imx8mp-evk machine such that the FSL_IMX8MP_PCIE1_MEM unimplemented
region can be omitted there.

Fixes: d64e5eabc4c7 ("pci: Add support for Designware IP block")
Signed-off-by: Bernhard Beschow <shentey@gmail.com>
Co-authored-by: Joel Stanley <joel@jms.id.au>
Signed-off-by: Joel Stanley <joel@jms.id.au>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 9344e6df53..054cb48ce9 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -22,6 +22,7 @@
 #include "qapi/error.h"
 #include "qemu/log.h"
 #include "qemu/bitops.h"
+#include "qemu/units.h"
 #include "hw/pci/msi.h"
 #include "hw/pci/pci_bridge.h"
 #include "hw/pci/pci_host.h"
@@ -710,7 +711,7 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
                           "pcie.reg", 4 * 1024);
     sysbus_init_mmio(sbd, &s->mmio);
 
-    memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 16);
+    memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 64 * KiB);
     memory_region_init(&s->pci.memory, OBJECT(s),
                        "pcie-bus-memory",
                        UINT64_MAX);

-- 
2.43.0


