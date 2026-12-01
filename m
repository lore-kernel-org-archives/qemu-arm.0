Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9A2606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SapWMjhe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYUNA-0006yb-9h; Tue, 01 Dec 2026 15:22:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMk-0006ti-AJ
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:19 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMi-0007rM-Ea
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:17 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so918626a91.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 12:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156534; x=1796761334; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TbVnG9YWKrNdA0PfVscCUJhu3LlkoJJotSiS0dtC9WE=;
 b=SapWMjheYk7wNFWYhLxAdjv+uW95DBov1Cz1a78G7yAeSuYCI+SEyqPLRj38uYL9rp
 pJBUrQSQxfqXJuiq+t7mG2GPhYrTgJ92CgJ+crpYHW/NtDaXues5hojbphjG/6I94vFz
 svghTrOaEhAlAQTuPbsuhAJcPI26wZS89wifZY/XkHKZ0u7tgsiMywaJd9OJdm4FaKpQ
 /SR5PA0W4AwUer6Ibg+TFz0tfVNLzV4StmEbvn/Lmxy99MuAcPUZRixNkujZJsc0PRQj
 8E29vKDnOzsS6Vs12fkpse0RWgf/zswRCFFMPSXoDjyB6erf8rRCay7Mr3LWHFKsjGz7
 INXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156534; x=1796761334;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TbVnG9YWKrNdA0PfVscCUJhu3LlkoJJotSiS0dtC9WE=;
 b=UskWABOXN+RCGKOr4Lop8pnzhgXpzlAapAq0i1bQp+/lpAu7fPChNYfw2Lc+86eC+9
 DKBRRLDqutl5JH0M5RCnpN2rYFoGRRJtP97C71R+Xocx4Z3hVU/pZdiRHwa8aWfvzNmx
 AG41EBYBLjadv0wHBi6gYikZ3HqU9Skt4DQSpsvRe/WczG8hTaT9HeDVKSK/tqYLkPCC
 th6B5OooAWVlH5iZLndBWeGUOjVUKsufQ9pBn9UR9J+lagMZnOvddKNmnEk8qG+wBbVM
 AmKALEQcTVrlkc9fK0zt2AXQyUiRWDYOHIw0rxgbtjSODBwiVqBTqR6PEzh+eM3oa/jK
 AfPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFOG/3S0p47lPuvOqTpv3l+e+a4/ssBDUoiSF7yUF9uBKpjgic73QPdwTmcFGITYW3P/E+eVVP17A==@nongnu.org
X-Gm-Message-State: APuU4Z/XUxOUWre0dkINGKxgN4jnTXPQpjsaYx0Whl1RVmFZrK82ZQjq
 BxaJxDsHR+jltkpyAfPtOhVxLOv/hnZKTbwWEFAp47OGBZYrb+Blq+ZL
X-Gm-Gg: AZFdTZe1CS0TVSb2/CP0Nsxy7DpoIp4Y51cQZkHLK+tT/q3hRRW1+uPhzOPxO+DtUzs
 LWUF7Snqf+5yumAeCZjhFNi4K3zpxwNBfojuUljGZDEVweTkfarSrDCX1NWMXHsrYHu4Ipd2a+s
 BykdJe57dHlcKj2rE1k2jHO1p17MxBv0yLDlcrti1SkOZVaMJMVlPWIy16pwYA3sv46t6qd7gmz
 XAP0O+q7nKomDbRnYDmXn/ZKYUJYnBn3Q8iMkzqje0TBGCwatYRUFd8goc7w7SS8Da746LPjd40
 hye1Lt0buZRHIFPFaKKpTSvHAMea4bf61Ol0L+4AhqFczBEnAVTIau7nvcXGfmKwqb5EQHL09ux
 3GzefZevBqp9XMqc9dk49mMi3wg23NyehQubezSPROciHMwirtNshSZjtsmzqZoHfe2ugq9y3oe
 kzPWBlNDoLoTD7sTZoFAN8nmfgFe646LPyUFWCGdrlCzVD52gyXnjk6EFUT+pdQZx2lx7JYwbU3
 9RI4CCALpBjhQyI6LFCe4+xoFIiQySQ5IABtd1OqgSgJ/pJOzPWA712oRBPbReE9ACsvGMOgCts
 k4PUAn7xj8bSlVnG4yIcMoobwteoWbPAyo+AlKCrSjenxizzhwTBbLasKDdpykB55NIJYkDQ8nz
 MXLdTnW7mCJxZ+iTI4KZpg504G/HVz3fUcQtHYJ20td6nGwqfLNzw
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id
 98e67ed59e1d1-3b4f983e5f7mr16166208a91.5.1796156533747; 
 Tue, 01 Dec 2026 12:22:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/pci-host: Convert PCI host bridges to Resettable
 interface
Date: Tue, 01 Dec 2026 20:22:09 +0000
Message-Id: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MBNHiVcRFJ/7alNKWyShC6
 d076vJbvLeSIxucLs1KGW9zm6eKeGhI+256gu1eTRLkFCVEXtS4n71whqOULo3go55FYgpB0VI
 tl4yHfX7X6+1vf6UBWr4r2rYdtJ0vsXcAAAA=
X-Change-ID: 20261201-pci-host-resettable-4c7221b00ce8
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the standalone PCI host bridge and MCH devices in hw/pci-host/
from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Note: hw/pci-host/designware.c and hw/pci-host/xilinx-pcie.c inherit
from TYPE_PCI_BRIDGE and are left out of this series until the parent
pci-bridge Resettable conversion lands.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/pci-host/dino: Convert to Resettable interface
      hw/pci-host/gt64120: Convert to Resettable interface
      hw/pci-host/mv64361: Convert to Resettable interface
      hw/pci-host/astro: Convert to Resettable interface
      hw/pci-host/ppc440_pcix: Convert to Resettable interface
      hw/pci-host/q35: Convert to Resettable interface
      hw/pci-host/sabre: Convert to Resettable interface
      hw/pci-host/versatile: Convert to Resettable interface

 hw/pci-host/astro.c       | 16 +++++++++-------
 hw/pci-host/dino.c        |  7 ++++---
 hw/pci-host/gt64120.c     |  7 ++++---
 hw/pci-host/mv64361.c     |  7 ++++---
 hw/pci-host/ppc440_pcix.c |  7 ++++---
 hw/pci-host/q35.c         |  7 ++++---
 hw/pci-host/sabre.c       |  7 ++++---
 hw/pci-host/versatile.c   |  7 ++++---
 8 files changed, 37 insertions(+), 28 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-pci-host-resettable-4c7221b00ce8

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


