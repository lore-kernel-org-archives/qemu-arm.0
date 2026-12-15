Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA3E606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bCLj7Bsh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNJ-0006FW-43; Tue, 15 Dec 2026 14:39:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNH-0006EW-VU
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:48 -0500
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNF-0007rc-BK
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-4c5d8c7f326so456508b6e.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363584; x=1797968384; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5YiI4kN1v7zjNEo9W3IAE3T5nXPrhCcidSDMkRBsEXk=;
 b=bCLj7BshoRo9egFH3dUcDAR12Nt+ggr/b7rrcX8e3QpyzUC/6pZnvPiuSK6HHeK3Yt
 IzaYnPiEvAz7GfY+0jLqOofWsuDQ2LSmojBzAa9FslBd/xbrJMOoxGptP7OQEVNoHIB5
 gs+QHHs6SHW4aP7buhaTn1wGwztfF9AqBsGC51bnO8ySgBOGr4HFVsIPmxJYyPhmYIu6
 zwlWoW64ggCrV2X1F7+EUAvCh5q+v9ZB3b1fc3QhvV7d8AJ9lzUUY5NCmb+dtJNKLQ6W
 EeodRLM7idfvCK61VX4k6NujE4TBs4EQBsTaiAnIpn+SXO/ywe1btOlDFx7CrM3q0FpW
 QYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363584; x=1797968384;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5YiI4kN1v7zjNEo9W3IAE3T5nXPrhCcidSDMkRBsEXk=;
 b=rgKQ3aEfeN9sz6H1+znatv4FlNYbgCW2NpqDR7ZrZ7T2sCF/SV+xz4O0JfA5SfucvZ
 Plm6+++UJfI45fIy1kZNcRvm8cinb6n8Zvjffs7Bj+JfLY/5xJz7IootuU5yPcNwpYAO
 uuvbZnas/RuGYfIDU6BxVvpBpbPuhuwZgb35QFYRRtO7IqcI+wVZnMJFjCxQ8ToDtZFu
 pys+cAv3rfxSy9ir4p4b422fSAkDecNjZMRykWPCkxu7cf0AMH6AGOBkRO3Iw8KLViom
 jnoQqj24t7x+mNWv9pevQiZhlo/eJ7VRNlqj3aQp4gtzMxYovmhhfYTq358ZiLCIFjm/
 9/Ww==
X-Forwarded-Encrypted: i=1;
 AL+hErGkvQvqCS3ZnBPXJbCbFFdRu6hOjKLujqB/yc3Ww1vsvSLPtzZnr1oYkpL6aAymimHwCh1dwXPgUg==@nongnu.org
X-Gm-Message-State: AB4q+uH0DDeQC2OCcTVeptypXA72t3k6KV6/kQlFQoR3SL1futauGSqv
 RxmdfGpIjxV6jXxkDdG75sTsnQsJtp1gu1OS8V5YqnVNLjZgEFXp/sYciPcQAkNsWjA=
X-Gm-Gg: AZFdTZeC0sfUNeYzJaEN7QyYNb8ezanH+MCGZ66AZK06tAsfjv+WllCLMFT/hbrX3vT
 hYRHXA/3lSwaSzwSpcSv6NRYOBdAgU03ITY62pbKh5c7thmcZa6vvrYv+cHg7j7qTfKgZzeYNQ5
 E60Wf40gQL07NQ8KxwR2JIgWX+KmDaCNy+5CZKNNbWsgUqStggK91DNZ8EnFngaXY7v2m4dAlto
 ZoEaOEEpKVcl8k9Z6w1GLZtwBgWRWjTpKZSVlfXfUz+866i01Y7KjGA7qdWP4T9+fgBmdU6J0Tb
 6FUTRIOyEek6DE5p3Pecy2YNH4IsBQRk6BH+z06fQYH5H+Xixn0TpjA3OKmyS2GatpfJESwBA/j
 Yoo5wk5WNN34BeBHubG0sldOYd8MI+FGGd/BcOhH1NAxe/5Ghq/2BqJSFvsPx4UbDOlSXQfST/4
 6EIRfxQ30My/P4Xa16BQwe2jrpdH8nuKD8L81mMEuJu4QMl0VIoBocWRMqNHwmnapqc3ygCNmq9
 /oRDCT2RF4wQP6LkT0ezfz10s2+Od0DU2tXCsW8jP03+0hHxCWCSuXFc19C4Oc5vpjnGFgW0Vvj
 njiGxFHA5pW3pRw2n/JoVdprALzbicGg6LgA7iPuS4dN5yiMP7HtxuFeR7wwJqjbLdqCQIVdmEc
 SRs8=
X-Received: by 2002:a05:6808:1508:b0:567:f627:67eb with SMTP id
 5614622812f47-581e564a28dmr662960b6e.25.1797363584168; 
 Tue, 15 Dec 2026 11:39:44 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:43 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:33 -0600
Subject: [PATCH 12/17] hw/pci-host/designware: Move atu register handling
 to separate function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-12-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22c.google.com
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

Move the ATU register read/write handling into separate helper functions
so that they can be referenced in the ATU region ops.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 121 ++++++++++++++++++++++++++++++++---------------
 1 file changed, 82 insertions(+), 39 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index f49994dd8b..e613c1afa0 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -142,6 +142,43 @@ designware_pcie_root_get_current_viewport(DesignwarePCIERoot *root)
     return &root->viewports[dir][idx];
 }
 
+static uint32_t
+designware_pcie_atu_read_helper(DesignwarePCIEViewport *viewport,
+                                                hwaddr address)
+{
+    uint32_t val = 0;
+
+    switch (address) {
+    case DESIGNWARE_PCIE_ATU_LOWER_BASE:
+    case DESIGNWARE_PCIE_ATU_UPPER_BASE:
+        val = extract64(viewport->base,
+                        address == DESIGNWARE_PCIE_ATU_LOWER_BASE ? 0 : 32, 32);
+        break;
+
+    case DESIGNWARE_PCIE_ATU_LOWER_TARGET:
+    case DESIGNWARE_PCIE_ATU_UPPER_TARGET:
+        val = extract64(viewport->target,
+                        address == DESIGNWARE_PCIE_ATU_LOWER_TARGET ? 0 : 32,
+                        32);
+        break;
+
+    case DESIGNWARE_PCIE_ATU_LIMIT:
+    case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
+        val = extract64(viewport->limit,
+                        address == DESIGNWARE_PCIE_ATU_LIMIT ? 0 : 32,
+                        32);
+        break;
+
+    case DESIGNWARE_PCIE_ATU_CR1:
+    case DESIGNWARE_PCIE_ATU_CR2:
+        val = viewport->cr[(address - DESIGNWARE_PCIE_ATU_CR1) /
+                           sizeof(uint32_t)];
+        break;
+    }
+
+    return val;
+}
+
 static uint32_t
 designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
 {
@@ -203,28 +240,13 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
 
     case DESIGNWARE_PCIE_ATU_LOWER_BASE:
     case DESIGNWARE_PCIE_ATU_UPPER_BASE:
-        val = extract64(viewport->base,
-                        address == DESIGNWARE_PCIE_ATU_LOWER_BASE ? 0 : 32, 32);
-        break;
-
     case DESIGNWARE_PCIE_ATU_LOWER_TARGET:
     case DESIGNWARE_PCIE_ATU_UPPER_TARGET:
-        val = extract64(viewport->target,
-                        address == DESIGNWARE_PCIE_ATU_LOWER_TARGET ? 0 : 32,
-                        32);
-        break;
-
     case DESIGNWARE_PCIE_ATU_LIMIT:
     case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
-        val = extract64(viewport->limit,
-                        address == DESIGNWARE_PCIE_ATU_LIMIT ? 0 : 32,
-                        32);
-        break;
-
     case DESIGNWARE_PCIE_ATU_CR1:
     case DESIGNWARE_PCIE_ATU_CR2:
-        val = viewport->cr[(address - DESIGNWARE_PCIE_ATU_CR1) /
-                           sizeof(uint32_t)];
+        val = designware_pcie_atu_read_helper(viewport, address);
         break;
 
     default:
@@ -348,6 +370,49 @@ static void designware_pcie_update_viewport(DesignwarePCIERoot *root,
     memory_region_set_enabled(current, enabled);
 }
 
+static void designware_pcie_atu_write_helper(DesignwarePCIERoot *root,
+                                             DesignwarePCIEViewport *viewport,
+                                             hwaddr address, uint64_t val)
+{
+    DesignwarePCIEHost *host = designware_pcie_root_to_host(root);
+
+    switch (address) {
+    case DESIGNWARE_PCIE_ATU_LOWER_BASE:
+    case DESIGNWARE_PCIE_ATU_UPPER_BASE:
+        viewport->base = deposit64(viewport->base,
+                                   address == DESIGNWARE_PCIE_ATU_LOWER_BASE
+                                   ? 0 : 32, 32, val);
+    break;
+
+    case DESIGNWARE_PCIE_ATU_LOWER_TARGET:
+    case DESIGNWARE_PCIE_ATU_UPPER_TARGET:
+        viewport->target = deposit64(viewport->target,
+                                     address == DESIGNWARE_PCIE_ATU_LOWER_TARGET
+                                     ? 0 : 32, 32, val);
+    break;
+
+    case DESIGNWARE_PCIE_ATU_LIMIT:
+        viewport->limit = deposit64(viewport->limit, 0, 32, val);
+    break;
+
+    case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
+        /* Hardware automatically zeros bits > (atu_addr_bits - 32) */
+        val &= host->atu_addr_bits > 32 ?
+               MAKE_64BIT_MASK(0, host->atu_addr_bits - 32) : 0;
+        viewport->limit = deposit64(viewport->limit, 32, 32, val);
+        break;
+    case DESIGNWARE_PCIE_ATU_CR1:
+        viewport->cr[0] = val;
+        break;
+    case DESIGNWARE_PCIE_ATU_CR2:
+        viewport->cr[1] = val;
+        designware_pcie_update_viewport(root, viewport);
+        break;
+    }
+
+    return;
+}
+
 static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
                                               uint32_t val, int len)
 {
@@ -395,35 +460,13 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
 
     case DESIGNWARE_PCIE_ATU_LOWER_BASE:
     case DESIGNWARE_PCIE_ATU_UPPER_BASE:
-        viewport->base = deposit64(viewport->base,
-                                   address == DESIGNWARE_PCIE_ATU_LOWER_BASE
-                                   ? 0 : 32, 32, val);
-        break;
-
     case DESIGNWARE_PCIE_ATU_LOWER_TARGET:
     case DESIGNWARE_PCIE_ATU_UPPER_TARGET:
-        viewport->target = deposit64(viewport->target,
-                                     address == DESIGNWARE_PCIE_ATU_LOWER_TARGET
-                                     ? 0 : 32, 32, val);
-        break;
-
     case DESIGNWARE_PCIE_ATU_LIMIT:
-        viewport->limit = deposit64(viewport->limit, 0, 32, val);
-        break;
-
     case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
-        /* Hardware automatically zeros bits > (atu_addr_bits - 32) */
-        val &= host->atu_addr_bits > 32 ?
-               MAKE_64BIT_MASK(0, host->atu_addr_bits - 32) : 0;
-        viewport->limit = deposit64(viewport->limit, 32, 32, val);
-        break;
-
     case DESIGNWARE_PCIE_ATU_CR1:
-        viewport->cr[0] = val;
-        break;
     case DESIGNWARE_PCIE_ATU_CR2:
-        viewport->cr[1] = val;
-        designware_pcie_update_viewport(root, viewport);
+        designware_pcie_atu_write_helper(root, viewport, address, val);
         break;
 
     default:

-- 
2.43.0


