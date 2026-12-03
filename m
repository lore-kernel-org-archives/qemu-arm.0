Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E20B606A682
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UaIJuRIX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZAPc-0007Ia-R2; Thu, 03 Dec 2026 12:16:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZAPa-00074v-Fy
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:16:02 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZAPY-0001ZW-Ep
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:16:02 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so1033055ad.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 09:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796318159; x=1796922959; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CN3YlJyzpjcf8jSLC2Cr8Pqyhv1Rtw/Xd4rJD69cdCY=;
 b=UaIJuRIXVk/lY3mDnfoTPArgUMOWCXwbwdScaW5hQXpShJJr4cC0VlK2uz61OtBM8g
 9qTI1kTUxKia6W7PFr+pDlZtmv+2H1JffSJRdyjEYVEN1sKaQMQHikooDf2Pxi+/wXH3
 flsxzvD8QgKdnr3BMwrIvCTm95OKZiQOulZKmTZZWqM1AlmYc4qPYxBhq8PcJYsY1Ih7
 ThdKmC7iH7TYM3T+0n1DYwcpNeArU7QisNjf4OzpsjZuWXfA6WLtGkuJXBZ4IiQpFuIj
 ohOupzLgnXwaXXLANp4a45x6oUcyJd5upvSatxxxN5+O9a9q6DVBAf0UgtA32TZLzQcy
 /FrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318159; x=1796922959;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CN3YlJyzpjcf8jSLC2Cr8Pqyhv1Rtw/Xd4rJD69cdCY=;
 b=tXcbmh0HBTLSmDfcjEQoAOM2azXJVYnOtuvWjoAY6IQaeZ75ClkO4J/yx/GSXdfDJM
 82+WWMzpY8VAnPq4A+omzgI0CodL42aABMoo9/Hdp/9r37NHUI95UVp9tkbXKAt0j0vB
 WlMQ4UKBQ4OSNsLhCyuX5xsDCWI6hkZKCTaFR6nV30EI+Ut65ODBvDyZaadcCllalm6k
 Cr3Iazdys8BJxZdXW4ZWD3nNr2HiaiJ9q5VkTsRqz5jsFN4D0AXRFz3tZLitVgLnVHgw
 AYxdSJ9v+58ipywyuGXpokMMFftaH08zhb7ULxqSr0XCCSRx4gcv+wfh7WI38wZeX8Jl
 Vjww==
X-Forwarded-Encrypted: i=1;
 AL+hErHxENC2uVbpYaxWWSRPhOiJxt5U4E46SwHkylotx9EDuyUI6kJXDdsAzrNNrkylWrPMeUw2FMaIEQ==@nongnu.org
X-Gm-Message-State: APuU4Z/8CJLYsvKdQuwQmTwne8DwAWACMdTydOp47FLetCOmXJgTx+dE
 96NNmY62Ep2JnfJi/TvbvcELA7rsqnRaxL8Ifi8FmOEiVTvRJxLfXOYF
X-Gm-Gg: AZFdTZd4YvRoiigQJZLY7IACD8fPVs6duZXEVdZ9fTW4pp24DutHsFHcLsJ3+QoLlOW
 o8tBVuzud5vgcZyI1Rs6JOjvmp1BHM8cuo2SUrVQv+UCdgfgazpiGg965oKeAtwxOy95Icc6JZO
 3zv0zFgXdY9mpGj/83zcJTfmwjw78N53i5q34HB6QSqqpT0XwZgqbUEXQJLHJh1A/K8DJvUEalS
 vM4/MmwuZEY9XHe5zwat8l7Qul8POoDA8ZPyZcVvBPBdi7B9Ftdg0TU7dMCM88x0lI5S5DKxnJ9
 V2DwpDTGV3UyE3+hDvVy7JqUarRY5+qq4y5511WFMCGVAoZdtwD4LEeJMjNeTE1FAtDFMVkYXIR
 meGRVfj5RN6i98Xj00TiKCIXqhfYt3SCwjGGcnJgzzgZdvzjj5+kDWcA5rOb1o4K54vStUhKuz+
 KXvtuMx/lt6eITbg69EYWzwjCLqTmDi1h4f2pHViAy62PelN5iPNdOXeLUj2ypwnDcEG5v6vLVH
 KGkQAkKOtOfLxyqXRgFisH0fn4bCLVIeGPz6Ij5lpmvNvkW6OpfSf/5OCFfyhfiUsY3bOcT+ZWa
 tmzFq4NGJTVHLXqWsKePns8EJku5hHvsma35EfbwfaDP+HPCWKO2y9WsvhfWpV3H4wQUURBhp8M
 YP5Dqp5AkKoJiSz0RYDAnDB+nEv6YqXI=
X-Received: by 2002:a17:90b:2c84:b0:3b4:a90:7f2e with SMTP id
 98e67ed59e1d1-3b41c7c4e5cmr46888533a91.5.1796318158817; 
 Thu, 03 Dec 2026 09:15:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7649b90sm5155715a91.4.2026.12.03.09.15.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:15:58 -0800 (PST)
From: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>, qemu-devel@nongnu.org,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Herv=C3=A9=20Poussineau?= <hpoussin@reactos.org>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Jean-Christophe Dubois <jcd@tribudubois.net>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [PATCH 00/15] hw/display: Convert display devices to Resettable
 interface
Date: Thu,  3 Dec 2026 17:14:39 +0000
Message-ID: <20261203171446.2853781-1-aleszlucero@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <07126b79-b419-c61a-8fe8-f090e48233fa@eik.bme.hu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zoltan,

I don't keep a single monolithic branch—each subsystem is split into its own b4 series on top of master. Here is the diffstat per branch across the 59 Resettable series submitted so far:

  b4/acpi-resettable                  | 2 files changed, 6 insertions(+), 6 deletions(-)
  b4/adc-resettable                   | 2 files changed, 8 insertions(+), 6 deletions(-)
  b4/arm-resettable                   | 2 files changed, 12 insertions(+), 9 deletions(-)
  b4/audio-resettable                 | 8 files changed, 42 insertions(+), 26 deletions(-)
  b4/block-resettable                 | 6 files changed, 30 insertions(+), 18 deletions(-)
  b4/can-resettable                   | 5 files changed, 20 insertions(+), 15 deletions(-)
  b4/char-resettable-1                | 10 files changed, 42 insertions(+), 32 deletions(-)
  b4/char-resettable-2                | 10 files changed, 41 insertions(+), 30 deletions(-)
  b4/cxl-resettable                   | 2 files changed, 17 insertions(+), 3 deletions(-)
  b4/display-resettable-1             | 15 files changed, 60 insertions(+), 45 deletions(-)
  b4/display-resettable-2             | 5 files changed, 25 insertions(+), 24 deletions(-)
  b4/dma-resettable                   | 10 files changed, 41 insertions(+), 31 deletions(-)
  b4/fsi-resettable                   | 3 files changed, 12 insertions(+), 9 deletions(-)
  b4/gpio-resettable                  | 12 files changed, 48 insertions(+), 36 deletions(-)
  b4/hyperv-resettable                | 2 files changed, 6 insertions(+), 6 deletions(-)
  b4/i2c-resettable                   | 7 files changed, 49 insertions(+), 31 deletions(-)
  b4/i2c-smbus-eeprom-resettable      | 1 file changed, 5 insertions(+), 4 deletions(-)
  b4/i386-kvm-resettable              | 4 files changed, 16 insertions(+), 12 deletions(-)
  b4/i386-resettable                  | 4 files changed, 16 insertions(+), 12 deletions(-)
  b4/ide-resettable                   | 9 files changed, 29 insertions(+), 29 deletions(-)
  b4/input-resettable                 | 3 files changed, 16 insertions(+), 14 deletions(-)
  b4/isa-resettable                   | 4 files changed, 32 insertions(+), 26 deletions(-)
  b4/m68k-resettable                  | 3 files changed, 12 insertions(+), 9 deletions(-)
  b4/macio-resettable                 | 4 files changed, 16 insertions(+), 12 deletions(-)
  b4/net-resettable-1                 | 17 files changed, 68 insertions(+), 51 deletions(-)
  b4/net-resettable-2                 | 8 files changed, 42 insertions(+), 35 deletions(-)
  b4/nvme-resettable                  | 1 file changed, 4 insertions(+), 4 deletions(-)
  b4/nvram-resettable                 | 4 files changed, 12 insertions(+), 14 deletions(-)
  b4/pci-bridge-resettable            | 4 files changed, 24 insertions(+), 16 deletions(-)
  b4/pci-host-resettable              | 8 files changed, 37 insertions(+), 28 deletions(-)
  b4/ppc-resettable                   | 7 files changed, 71 insertions(+), 41 deletions(-)
  b4/ppc-spapr-cpu-core-resettable    | 1 file changed, 6 insertions(+), 5 deletions(-)
  b4/remote-proxy-resettable          | 1 file changed, 5 insertions(+), 4 deletions(-)
  b4/reset-intc-arm-soc               | 7 files changed, 28 insertions(+), 21 deletions(-)
  b4/reset-intc-arm-xilinx            | 4 files changed, 16 insertions(+), 12 deletions(-)
  b4/reset-intc-misc-arch             | 7 files changed, 28 insertions(+), 21 deletions(-)
  b4/reset-intc-ppc                   | 4 files changed, 17 insertions(+), 14 deletions(-)
  b4/reset-intc-x86                   | 3 files changed, 15 insertions(+), 7 deletions(-)
  b4/reset-timer-arm                  | 13 files changed, 52 insertions(+), 39 deletions(-)
  b4/reset-timer-imx                  | 2 files changed, 8 insertions(+), 6 deletions(-)
  b4/reset-timer-nonarm               | 7 files changed, 29 insertions(+), 22 deletions(-)
  b4/reset-timer-special              | 3 files changed, 14 insertions(+), 11 deletions(-)
  b4/rtc-resettable                   | 7 files changed, 29 insertions(+), 22 deletions(-)
  b4/s390x-resettable                 | 4 files changed, 20 insertions(+), 12 deletions(-)
  b4/scsi-resettable                  | 9 files changed, 45 insertions(+), 28 deletions(-)
  b4/sd-resettable                    | 8 files changed, 42 insertions(+), 28 deletions(-)
  b4/sensor-resettable                | 3 files changed, 12 insertions(+), 10 deletions(-)
  b4/sparc-iommu-resettable           | 1 file changed, 4 insertions(+), 3 deletions(-)
  b4/sparc64-iommu-resettable         | 1 file changed, 4 insertions(+), 3 deletions(-)
  b4/ssi-resettable                   | 12 files changed, 59 insertions(+), 39 deletions(-)
  b4/tpm-resettable                   | 3 files changed, 15 insertions(+), 12 deletions(-)
  b4/uefi-vars-resettable             | 1 file changed, 4 insertions(+), 3 deletions(-)
  b4/usb-resettable                   | 11 files changed, 58 insertions(+), 39 deletions(-)
  b4/vfio-resettable                  | 3 files changed, 15 insertions(+), 9 deletions(-)
  b4/virtio-mmio-resettable           | 1 file changed, 4 insertions(+), 3 deletions(-)
  b4/watchdog-resettable              | 5 files changed, 25 insertions(+), 17 deletions(-)
  b4/watchdog-resettable-part2        | 2 files changed, 11 insertions(+), 9 deletions(-)
  b4/xen-platform-resettable          | 1 file changed, 4 insertions(+), 3 deletions(-)
  b4/xlnx-csu-dma-cleanups            | 1 file changed, 10 insertions(+), 9 deletions(-)
  Total across submitted series       | 307 files changed, 1438 insertions(+), 1045 deletions(-) (net +393 lines)

Most standalone devices add 1 net line (declaring `ResettableClass *rc = RESETTABLE_CLASS(klass);`).

On current master, 76 files under hw/ still call device_class_set_legacy_reset() (64 in hw/misc/ and 12 across hw/core/, hw/pci-bridge/, hw/pci-host/, hw/ppc/, and hw/vfio-user/ waiting on in-flight series). I am splitting the remaining hw/misc/ conversions into small per-architecture/maintainer batches, so let me know if you prefer a different grouping or pace.

Best regards,
Oscar

