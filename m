Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D707606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbFa4mQb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7aV-0002XC-6w; Mon, 30 Nov 2026 15:02:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aR-0002Tw-JE
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:57 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aP-0004s2-8x
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:54 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so62938845ad.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068970; x=1796673770; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=o5X23ptNATjm+BfUWrK+gDAJmjuSe2Qt+csqcUGPXq4=;
 b=nbFa4mQbxPEkMBJArnwHt91JGwI+b3TpLEixRXR/xa9cvn5Cao2C9yPyLMpc5EwMYL
 Xjx4MQdaFDPHX29UhsRLr+VLzcwTxD54TW87t3eUorYHawv1uDR8rAeqNkUr/WB7Ifs8
 rosTZGMuUgf4dZDNIxABSf/waX6V9sp7tFEOnY44uN8fBadaMMLyi8aBt4gvEaBXhu9t
 wh3A0ivkr8cH3V5zYh1ISSzwPBsmr4CKMdSsPpLbg8BAWZ4n1o5A0neLF7hF1/H199Qc
 0Em40M+2q3o8G5dY8dOVrFCRkGWp36cVGu0fXE/8tRtUnWhlN5plGQfrjQk+CzQSO1MM
 mQzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068970; x=1796673770;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=o5X23ptNATjm+BfUWrK+gDAJmjuSe2Qt+csqcUGPXq4=;
 b=lFpcBTjFhBErvqKN0IgGkKGTpt0Bm+swIHI95+C+84PTj9VTGAb11SS0h5RwLI++1A
 QinPYJKmnQWLSMEHuOWxkfusFrdTtERWfTu/Z5ifFLeo08qkM7JWQEL4Aq+A3bXr6EEO
 OuuFc9aLI5SXU7FHGzd92gQLH2So4OMQOdKhzGyKfUfxGkHO2aj0St3a4R8BdEmXpjzx
 8ZP5BWii/0LWPa0ZzCYBuawHgzPlliT3tkxk8nnqvpF61t155rjC1Z0VBHMzPvBnGxOC
 P+mbMrnzf7QYZw9sIcgRdZKwbehXY38vbfBWl0tyQeTeEs+rWNSnDzJWeEM4R+ul6Iur
 SrEw==
X-Forwarded-Encrypted: i=1;
 AL+hErGRw42DihbaNqywgdZ5/RUymAYN85SbhX6MUTKT9ae1cEIpGO6ceZG334gmrAuYqTnU6SycdGGe/g==@nongnu.org
X-Gm-Message-State: APuU4Z+JlH8cSrcvKAYZ6lF9Y+z95gouBKm7W9SKcTHmb3dTiaKn2gTM
 NVdJN7TPxmHrtnNxIgb4QgOCt+GUu3HeVM4D9HuMj89/UwwOJIUvdmv3
X-Gm-Gg: AZFdTZdaWlqy6mPzm5kyyfRNpfEshz27TXdvY7NI6mM6t0SrODs6ke5S9Htftyd6RSz
 fy07LAuajA5tykTT2ej/bNgWz7ksi2kGjXYzRna+uS0gsLc/JE1faFxaDXKGC04flpYtBEqTfXy
 zw80BKfpPDpVkfhiAhZr314cxZ7iu/ouxSlJDcPqP2qiTxu+/Vp+iD/1mmaF58fN0xOChE6B0t7
 9RpetCV0Uck4qpLULd0CxpI4X7R4eSII7WCcEA70AVsfmdD2jkk3OYiRj0Dik2CB6R0rCHWh/F5
 sJhUcT2CLTsi5/CXM91PYUfZTsdjiMAE8IWR7lvMwbr0q5o/+8AJvLuQV0GJtXNPOxq11jFYA7I
 LrCQEdAHTDrYx/gHLTxx7m+TP9hFPhDn/QZ7UuZC9lsEvvdYltdxmwqUfE+HBDKBh9TsaA764mY
 CdSas07yHGYAWsqIFffaneSedwHx5fjpj6e69wpEtToh5fgfaB5ESxSPEq+k5SFrJXiK2is8IQi
 DPZ9gN4bD5kln2a49xyKikx/6EZMlzSGUu/Ds/A2VLDYgrAqHbwRAbBv08baSCtpA1x5/i4n2Xb
 D7WqiNhbKnyeTZwsD+M5IlsJFRnVP67xGaOKNbXePMmvq4batFPCvtZCKIczeZjimyIylgazs1P
 HFhhmUdJL1ScmfJyeoUrPls0aQlW5mk7c4SSvK7OOPPTPznwSKNxX
X-Received: by 2002:a17:903:41cd:b0:2df:9556:6848 with SMTP id
 d9443c01a7336-2f03ef594famr297209105ad.4.1796068970035; 
 Mon, 30 Nov 2026 12:02:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/11] hw/usb: Convert USB host controllers and PHY to
 Resettable interface
Date: Mon, 30 Nov 2026 20:02:42 +0000
Message-Id: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJrcCCqxgXDPzVMQZMpyUkh
 LtbdPkt3tvJEBVGfbVTxKqmy1zgLhWNz2F+gHUqJl/7zrlrzdJwNuEIQ0qDvMGAb1wXQitoqXS
 fiKDb73m7/21ZXhjTOaLj+AKxDbJtdQAAAA==
X-Change-ID: 20261130-b4-usb-resettable-ee2416ff5be5
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the USB host controllers (DWC3, EHCI, OHCI, UHCI, xHCI) and the
i.MX USB PHY from the transitional device_class_set_legacy_reset()
wrapper to the ResettableClass interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (11):
      hw/usb/hcd-dwc3: Convert to Resettable interface
      hw/usb/hcd-ehci-pci: Convert to Resettable interface
      hw/usb/hcd-ehci-sysbus: Convert to Resettable interface
      hw/usb/hcd-ohci-pci: Convert to Resettable interface
      hw/usb/hcd-ohci-sysbus: Convert to Resettable interface
      hw/usb/hcd-uhci: Convert to Resettable interface
      hw/usb/hcd-xhci-pci: Convert to Resettable interface
      hw/usb/hcd-xhci-sysbus: Convert to Resettable interface
      hw/usb/hcd-xhci: Convert to Resettable interface
      hw/usb/imx-usb-phy: Convert to Resettable interface
      hw/usb/pc87560-ohci: Convert to Resettable interface

 hw/usb/hcd-dwc3.c        |  7 ++++---
 hw/usb/hcd-ehci-pci.c    |  8 ++++----
 hw/usb/hcd-ehci-sysbus.c |  8 ++++----
 hw/usb/hcd-ohci-pci.c    |  8 ++++----
 hw/usb/hcd-ohci-sysbus.c |  7 ++++---
 hw/usb/hcd-uhci.c        | 16 ++++++++++------
 hw/usb/hcd-xhci-pci.c    |  7 ++++---
 hw/usb/hcd-xhci-sysbus.c |  8 +++++++-
 hw/usb/hcd-xhci.c        | 13 +++++++++----
 hw/usb/imx-usb-phy.c     |  7 ++++---
 hw/usb/pc87560-ohci.c    |  8 ++++----
 11 files changed, 58 insertions(+), 39 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-b4-usb-resettable-ee2416ff5be5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


