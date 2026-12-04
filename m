Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E506E606A338
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqHprj0q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZM4z-0007dJ-3s; Fri, 04 Dec 2026 00:43:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4x-0007cg-Qt
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:31 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4w-0001WM-4C
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:31 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so330662a12.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363008; x=1796967808; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7HcZYXAvJGGrX9O5ZFWRlASQHedUEwESqNz4ee1idh0=;
 b=jqHprj0qHFC4lj+ZGcNukjlrW+IudONJu5zOBptDAVlMcNOGc42deAmFFIdXSoBaif
 9cEzkUFkvUGzJjZaXXIolN4KmvqZmdCCs+teu6/ullzU3IdEJyeHd8TietW2afksbtvL
 YkW/whINnBzIBW11vnACZeBF9NzBZJPtte23Ayp5XL28qCHLd1aBDo9KR69017Otc6OL
 RlWStBw0xB9bvC5q42Egkb27btyFd/5dR7eG5ZPlX1pQLwDk9fyugcHr4T+luGhgEgLl
 /VYwq+J5WkMmxS2Y7QlnIlHTDH88mat3zSkACaKMgejTjMq61XOCTMxjueGAlGtKi5iA
 UtWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363008; x=1796967808;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7HcZYXAvJGGrX9O5ZFWRlASQHedUEwESqNz4ee1idh0=;
 b=lSaAHz0iljJx5Vol6eOPpHdxYCST/sPTg5IzNx5CuvDT8ZOPPyCGegesJidimn4hbo
 RirDzvep0OlvKUbmbqCX04edmH+iPNGpM/CSimvxp4w3i0YrhoawpL1FZiaVwNVuPmEq
 VDo2Cux1pcTBswqppObUXdW3swJAY5Md9vrfprEr/GvE7n5cHztUY3OVv7iy7SFtPjiT
 IAyAfLIT8gawYZuuJMQgnSELoKB4dhxs7mCIX/nBhBRN/EgXBnXcwCAGmQXartAKnhhU
 vNhBGugdaOAda4MhWfHSWDHDAia+mp94Wx6RBX47oMeHSzjqZp3YQJOnErNUDEG6jKI3
 xzGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHbc4/jrSgboHaxOoH6cjdNYBC/BtHng1SU540hFJH+xCXOLFNuDyJ3d+MG9wLjM6FVKsayBhnyOg==@nongnu.org
X-Gm-Message-State: APuU4Z8Sq1ujR915/yGoDQRHIkQZp8Oh0XgeqTM4mCQ6Aa+a+/UsuMma
 jxZmcGjd5r2UUGmdFpLIinfjesmt4gwzRjfjaghXEidxQV8er2xWbhI5
X-Gm-Gg: AZFdTZeywa8QFcgTWd5+7ZePMshZDY8O4bvn9tH5B4IxxG+l5ga6z8aufTkIH6dYfbL
 crRDXEezlXNrdEFcmur2wpSGS9bYq1xH76xeEY1XIpY2hc9WEhRhaUH6Sf3nDGBYtyhva/zBXEi
 DU8DG5Fa8To1hGi3iqD0cKN/hjTR3TkxHeF48PLzMw9O/YkaSqEIeQiV9EpJHLpQn3bb9qVQoEu
 Hb8O0a0CaRbC6qw9D94LGvq3AoSYMcXpkUWcva3H78FUJuojq6sUOnLqi1RWJeZ0S/11N+DSXzc
 f9XXW3SSTTBVwHl5O+6Ya3uQv3Y/hQ2SjpXb9pAvqIRjmh+u9RNB9op6cQtp39cwfmjio+4TfqR
 wrZhPfOFwdg8VwpPrWHwcI5X+J+ltw486ljsIXNqF3BzowGwjYi9qYvwAXqhuEYXbMDpLGxpSka
 nNhOzjJMWDZazbH5Xg3ngXh5frFH2YPeV/u1clvfcIEkT+7B6epQwdcB9WRar7m1Eos26XPW+3N
 rQNMofkNljyn/oumakj4k7oWr/BcNUARf72eLzfW/redkcLcCWAOHzOUZCMeo41lEdUsRBUB18C
 YmC/STXHhzUj4RuxXtWQUaUV1nmeZJ+No4cnGD25H+s5QnjI1a0tG7bzmx/KzJPd68c4RQwRE56
 1x3CAQ2J0M2t48uI2Obu6rkOCSIVcoX0=
X-Received: by 2002:a05:6a20:d529:b0:3eb:aeb4:2c2e with SMTP id
 adf61e73a8af0-4156173f078mr1063875637.14.1796363008277; 
 Thu, 03 Dec 2026 21:43:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/6] hw/misc: Convert Xilinx and PCI/generic devices to
 Resettable interface
Date: Fri, 04 Dec 2026 05:43:23 +0000
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBAAwK/InruQhCjBr5QeTLrWFZtKNpaA+
 HdTe5zL7CCUmAT6ZodEXxb+xAp9ayBMQ3wR8rMajDKdNsrimyVgIqGcB78QFl44FlwDo2utHVu
 vnVEOarAmGrlc+f3xt2x+ppB/IxzHCUScwBB+AAAA
X-Change-ID: 20261204-misc-resettable-xilinx-pci-8544f5b18208
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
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

Convert Xilinx Versal/Zynq, PCI test/shared-memory, and LED devices in
hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (6):
      hw/misc/xlnx-versal-cfu: Convert to Resettable interface
      hw/misc/xlnx-zynq-ddrc: Convert to Resettable interface
      hw/misc/iommu-testdev: Convert to Resettable interface
      hw/misc/ivshmem-pci: Convert to Resettable interface
      hw/misc/led: Convert to Resettable interface
      hw/misc/pci-testdev: Convert to Resettable interface

 hw/misc/iommu-testdev.c   | 7 ++++---
 hw/misc/ivshmem-pci.c     | 7 ++++---
 hw/misc/led.c             | 7 ++++---
 hw/misc/pci-testdev.c     | 7 ++++---
 hw/misc/xlnx-versal-cfu.c | 7 ++++---
 hw/misc/xlnx-zynq-ddrc.c  | 7 ++++---
 6 files changed, 24 insertions(+), 18 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-xilinx-pci-8544f5b18208

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


