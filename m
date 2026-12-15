Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C6C606A33B
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bEgo6+sr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNB-00067u-5C; Tue, 15 Dec 2026 14:39:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN9-00067M-Of
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:39 -0500
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN7-0007oJ-ES
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:39 -0500
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-57e4bd7fb1eso469192b6e.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363576; x=1797968376; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3JdFBQTSsTps6tQtdx9tuBRxTCxyp/TOi1NwadCmpeA=;
 b=bEgo6+srMB5sEzvlTFQs5D93OW9WvudmwSZoQxwziTQmEmjPXotjDHGFEvt1E7zTVC
 DgbgLRfb5fJ/Cd5ZGm8UKdgLe0CtmlHUruyKF2cb1Oqp5j2fVpvauwF37eso49sBWT+U
 hSUbeodVtEVvX4vSuIa0dxog0iugY1+a8525AYBs49cZPasyEbtqJPvc9sJDn7iLwZPL
 Xitfezgfk+d2DkKttGeeJCmFkq9c+1YbJBLttxjY1xq75APcPOo3667AWmLpPSSPbWlG
 sFB3CtSTIaZjgveFfAzL2yHDM/I7Iueebmd9O/G9QSgAEvGkmqwEcalATNhm6wX3Hh+E
 u2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363576; x=1797968376;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3JdFBQTSsTps6tQtdx9tuBRxTCxyp/TOi1NwadCmpeA=;
 b=ddsk/e1rNnfF1VyqbMUnmGORLaArSzmpqS2SpynwSopJZkXAB+AZ8okvfbSDcsmt1q
 Su7v0U4oNW3yk4gKyLV5T3dQK/NUtZ/TpIqyYwVZgadZpbon2huc/bhvDKQN3/V813wG
 mYJfykQA5/J7c3OssjE++U4JEbLpOrZ1X6xalR3Khk5/GbJ+rbNLdwoLLZgyUJgIl4Cp
 QAPtUh8tcmeCxE6Nl4dvroxx44fi/GR/oZXD/KIMCzgi0ZFNI/82Rx8OothIJi+us5VV
 lgPbCgm95OQIkJSea9euj4fF+HF3gFJuNf/5vzt7LGvRHhvzIcbS1bXp3WdxNNWVWV1J
 TNxw==
X-Forwarded-Encrypted: i=1;
 AL+hErGUJ7EmklH1GxD5j81BxqGn3l10tVhrPLXd+90zOQsKVFnjaSrRGW6mqj0sU9jTZ+uJmZpD51uEng==@nongnu.org
X-Gm-Message-State: AB4q+uF4SZ+JIF5+N/5GHFL9EQTFBCZ5FIDInKLcQDbj3i93l/CANnZL
 Iu9tvS1ggSzL08izjbH5kUE+24/6omrsMtTG76iY37qLZmIlzLKfBYnhiNsnnBbzS2M=
X-Gm-Gg: AZFdTZcu2EvcbcZex3nU5nBlTZlK8F/VwIC6FSyP/64urppstjHoklLl1dhLytrmeiz
 3XqEZR0UbzkOOKPFg2njtfNgMeA9icAsDtjaYbOph4FLU8qtR+VzQvU5d8yS9dywCweB4d1ItZ1
 O7gEngCSnJpocLbzHX7JHyV1K4eCOYn6ItMnwMTvam0FtdkjDLdLS9tnNNTY4Ik5+FYMmpRLbwN
 dqu/Vz2qdhozYc/x8EfqM/vFgJf7myqpq8IMr2ubCUBW/yehmkdQEB8H4BQcX077bBiqWkCzP1X
 T1GGgd3dWvdFGUmtuSUUz19FlFm2Y4XAfYexzU+pfLwQKJZ7xska41+RAMnUbWR1FugW2gBhdE1
 mwDTYij5GlzYUhQN+rawKVe8yvZ8anzBMhfA65D89IdyDSDoxdSQL0UcOiOleHbMLR+LJaZz4IT
 ab5DMI6FRJZKEWq8pypACUGjH7k3IMnlzn2D1+fbJO9tslNZfxwLiyP/qOX5H6IlfM8VHns6WRw
 nOG0Z/Yr6O4T1qqVrXI7U/fPg75w4/Md+PgDpWZLkaXaK681jIK5MukLdABc1lfJiOHPlJ0bMQg
 BmOro5sm6B1ys+QpYV5ULJZWJfHJ07J6b8Ljv/XRsofGBydq+cG3MUnRxG0Rxufb+GwLxKinDkI
 z30k=
X-Received: by 2002:a05:6808:1b24:b0:580:313b:1e44 with SMTP id
 5614622812f47-581e56cc52bmr698759b6e.37.1797363575852; 
 Tue, 15 Dec 2026 11:39:35 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:35 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 00/17] Designware PCIe fixes and new functionality
Date: Tue, 15 Dec 2026 13:39:21 -0600
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGmXIWsC/yXMQQrCMBBG4auUWRtIQirqVUTKmP6t42IsmVqF0
 rsbdfnx4K1kKAKjU7NSwSImD60Iu4byjXWEk76aoo/7EEPr2IqoLGysrofJqC8u6KYs6AZ5w5x
 P4cjtwQ+JE9XPVPALdXO+/G3P6x15/o5p2z7H/4hkhQAAAA==
X-Change-ID: 20261215-asrinivasan-designware_pcie_fixes-0419a580f4a4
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series consists of fixes and feature enhancements to the designware
pcie controller model in QEMU. This controller is currently used by
some iMX6-8 machines, but endpoints connected to the controller do not
function once linux boots.

The first 8 patches are fixes to the controller to get it working on
these existing machines. A test is also added to the imx8mp-evk machine
that exercises the controller with virtio-blk (with iommu_platform=on)
and e1000 endpoints. These tests should ensure the MSI, DMA and IO
address space work properly with this controller. Some of these fixes
are adapted from Bernhard Beschow's series from last year [1].

The remaining 9 patches add additional functionality to the controller.
Some of the features added are: greater than 4G window sizes, IO address
space that sits on 32-bit addresses, unrolled iATU region, multiple RCs
in the same machine and instantiating the controller in a machine that
has it's own IOMMU. Many of these features are configurable options of
the designware IP, and qdev properties are used to enable/disable these
features.

These features are needed to get the designware pcie controller working
on RISC-V machines like the spacemit-k3 (being added to qemu here[2])
and tt-atlantis [3]. PCIe support will be added to these machines in
the future.

One missing feature from the controller (that these RISC-V systems
with this IP have) is support for more than 4 inbound/outbound
viewports. This is however not needed at the moment as the 4 outbound
viewports the controller implements covers the PCIe ranges that the host
needs to access(CFG, IO, MMIO32 and MMIO64).

[1] https://lore.kernel.org/qemu-devel/20250820211932.27302-1-shentey@gmail.com/
[2] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
[3] https://www.qemu.org/docs/master/system/riscv/tt_atlantis.html

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Anirudh Srinivasan (13):
      hw/pci-host/designware: check only the TYPE field of CR1 register
      hw/pci-host/designware: calculate viewport size correctly in 64-bit scenarios
      hw/pci-host/designware: Pass unmatched inbound accesses through to system memory
      tests/functional: Exercise the designware pcie controller in imx8mp_evk tests
      hw/pci-host/designware: Allow configuring IP version register
      hw/pci-host/designware: Add support for larger than 4G windows
      hw/pci-host/designware: Support multiple root complexes in a machine
      hw/pci-host/designware: Move atu register handling to separate function
      hw/pci-host/designware: Support unrolled iATU region
      hw/pci-host/designware: Support controllers that are behind an iommu
      hw/pci-host/designware: Allow customizing cpu-memory pointer used for configuring windows
      hw/pci: Clear upper 16 bits of IO base/limit register on bridge reset
      hw/pci-host/designware: Support 32-bit I/O addresses

Bernhard Beschow (4):
      hw/pci-host/designware: Implement I/O space
      hw/pci-host/designware: Fix I/O range
      hw/pci-host/designware: Implement device reset
      hw/arm/fsl-imx8mp: Do not map PCI window as unimplemented

 hw/arm/fsl-imx8mp.c                         |   1 +
 hw/pci-host/designware.c                    | 431 ++++++++++++++++++++++------
 hw/pci/pci_bridge.c                         |   2 +
 include/hw/pci-host/designware.h            |  23 +-
 tests/functional/aarch64/test_imx8mp_evk.py | 111 ++++---
 5 files changed, 444 insertions(+), 124 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261215-asrinivasan-designware_pcie_fixes-0419a580f4a4

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


