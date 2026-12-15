Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CC6606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hAywY1Ly
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNE-0006As-De; Tue, 15 Dec 2026 14:39:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNB-000688-Bi
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:41 -0500
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN7-0007oS-QQ
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:40 -0500
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-58041c193fcso532632b6e.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363576; x=1797968376; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mU9nxUaw/5LKbbz2XLKdwQSxSaSx5l7GS550JeeKD8A=;
 b=hAywY1LycaNC85j1lnXRxHuvWR8T/BS7e8lL+rTTC9JzfjUMVI4IbQtMwYXWkW0wtF
 fEca7kZ7DjhIED7/Dc9pZsPJOXrABKwkqBn5QLYa1lU8nTPqJZpUzkQsmNyEkzlHrwoS
 tRNYuhj4E+iW23fHgwFgBKH+BXiLCsZeSDP9ADbRmAjpErHBctIElHcrADP116Wq4fXf
 WpDRDVb48UlHgYZ7KWqALvEgzwJXMH5NJsRA7FV4MKZAzarLPleAxa8yX+RpCk+CvI6V
 1xsKstWVZHanqkkREF6PSSmnctSSjKrerHw5ERsRKWKXcpyGXuLTEAujkrt5bg7N9WlS
 jM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363576; x=1797968376;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mU9nxUaw/5LKbbz2XLKdwQSxSaSx5l7GS550JeeKD8A=;
 b=lGAsn41ysK3FE1XRC67WW39XXPUX/HTubfCL6oaiOQX2sqCM9o9w4yJbWbbfTE6j7j
 4afedZ6xTpFQEpKfvwySadScPEU8BY/zBv/9ITf927U8DYqHLgbkjAbb1m46MEwRIkSh
 KyAI5EQb6pCttGzO0wf5vMy1SMNaT1elcyx2H1pzMUNptx0JZppjf0Id31X36HGmZDLh
 zycNusxBoeWGuOE9yJrKxkYKFrQZWILi1v2pyRGbsiT41dynkjzL653krtZ5RFo65ekV
 1zbjsHj4wuRLxsd8livZTut9GI6krbMKaZ1ZckBSlofMCd0O6EdBg5k10/pVmEnBD4Ta
 Q2Dg==
X-Forwarded-Encrypted: i=1;
 AL+hErH/QrBKx0LFV9qo5obh6CB/CijXFeyRuES3VOsR1vahLcyBdMVB+tGOew9iVtPR+ZPMK99weyHPqA==@nongnu.org
X-Gm-Message-State: AB4q+uGMaIdx2/V/xSjrC3/1dikqls1x+50+3/GPu+YCXf510DR4Smfh
 BCYNPvu7lkn3r2Y8QkFaC5CjrnVsvVPeavBc9pWTpMykIK7pc9EskfTBRzn+4hpi5co=
X-Gm-Gg: AZFdTZf64Bml3eY3Lxvi94OIsBuPmQJ2rjeZgd5r9md2byTrAqo12L5xmSYwq9siaVa
 /BukNZVoO6m2LSo5I1ShkqKfUpR9+DNcKt6Lu2p+RV4vO5JXmZ0MWaFhzypzCkYSeeXHoa6Rz7q
 sF4E5RPU4o3xneP4+wWJbgqzElsFYroW6QPdYEz9enBknc1wcBUi3PMezKsF/6MvkvE9hZfB35Y
 DrX3jlCqvrJXIpY/F65ueraffumdaWV0kiXHNdL45pGd7c5M8ICy+M4YmdKbWTUa7JMN5fdyU4T
 56ZK8RB3poiu2XY9dh/GbuvAh3otsdFLj1edpNBBeyrvdF62PyV3FkdaSUhUmnRDRT8z6AYxdti
 udBlQBjAZK5CGsjE2QOFZYasCub8MbVSP0+EX0nzEB9IxO3ridI2506QlGngKdyeXwzm+j0iqZc
 INKvQunKuEouVoOIUYAUFR+zzU7mj1ZWdlqYoDGnngluPDpIy674gOFoCJ+Yx3p/4ccKbzWM4OB
 /3QzXyMZh+Bvh45Tq5MnokWmoPROZ22jvjhxSLW+e8gOUH8UsKn/3ObHY2v/ibVZ1lr1BIjhLMW
 nfM+YE3r1ybwO+OdeTJ5Ns5qRDIHDUAb72bZQMBqolgAZ/hKPkdEzpltX7OSFEyH354sjtRJVwK
 bHwpE
X-Received: by 2002:a05:6808:6ec1:b0:574:9463:5511 with SMTP id
 5614622812f47-581e574c244mr638020b6e.48.1797363576563; 
 Tue, 15 Dec 2026 11:39:36 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:36 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:22 -0600
Subject: [PATCH 01/17] hw/pci-host/designware: check only the TYPE field of
 CR1 register
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-1-835d3802030d@oss.tenstorrent.com>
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

designware_pcie_update_viewport() ends up misclassifying memory regions
as CFG because it checks the entire CR1 register, rather than the TYPE
field alone. Linux may sometimes performs write to the CR1 register
with additional bits set (e.g bit 8: ECRC TLP Digest). Check only the
bottom 5 bits (which is the TYPE field).

Fixes: d64e5eabc4c7 ("pci: Add support for Designware IP block")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 00c9449c4d..b45c109f43 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -44,7 +44,8 @@
 #define DESIGNWARE_PCIE_ATU_VIEWPORT               0x900
 #define DESIGNWARE_PCIE_ATU_REGION_INBOUND         BIT(31)
 #define DESIGNWARE_PCIE_ATU_CR1                    0x904
-#define DESIGNWARE_PCIE_ATU_TYPE_MEM               (0x0 << 0)
+#define DESIGNWARE_PCIE_ATU_TYPE_MEM               0x0
+#define DESIGNWARE_PCIE_ATU_TYPE_MASK              0x1f
 #define DESIGNWARE_PCIE_ATU_CR2                    0x908
 #define DESIGNWARE_PCIE_ATU_ENABLE                 BIT(31)
 #define DESIGNWARE_PCIE_ATU_LOWER_BASE             0x90C
@@ -279,7 +280,8 @@ static void designware_pcie_update_viewport(DesignwarePCIERoot *root,
 
     MemoryRegion *current, *other;
 
-    if (viewport->cr[0] == DESIGNWARE_PCIE_ATU_TYPE_MEM) {
+    if ((viewport->cr[0] & DESIGNWARE_PCIE_ATU_TYPE_MASK) ==
+        DESIGNWARE_PCIE_ATU_TYPE_MEM) {
         current = &viewport->mem;
         other   = &viewport->cfg;
         memory_region_set_alias_offset(current, target);

-- 
2.43.0


