Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE9A606A332
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6pIeRmw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSIv-0006dB-46; Tue, 01 Dec 2026 13:10:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIq-0006VN-Hr
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:09 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIo-00089m-W7
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:08 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b66d1a08ccso8420531b3a.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148605; x=1796753405; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dkLW+kiR2PnjKjRp3IdLaQK8FC2biNdhVvaNmR6VACA=;
 b=q6pIeRmwRVCT4gxJ85JCJMTSF/GalCX03t25fOsZdSVVSHQpoOcCULd3EzzCtPhItP
 z/r4euQwytV70yHYYZZurxw9PYt//sOPXXs4fSZ4ZwO9Vq9xj/qe2VIjCrMgF8Msox+A
 DMIh/AmFtyjJ3FgT71OJ2Wvv50DDiFqF4N6F+2yW5RxK5mkiyaWI9Zh/8U1rArDSHAW7
 Df0dL3Ph51ZPkEEah5+Dx1ha9W2yEwsxnzK5Y0fdkuZD8kfbxGjAgtXz+ak/9XtadV7q
 N4M+SrWQu+HQMcUoWtqk59EOCVQIwS3l5+tTkaLrPHBIcUw5l56C/Ritwl9oeZ3CT33L
 4hmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148605; x=1796753405;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dkLW+kiR2PnjKjRp3IdLaQK8FC2biNdhVvaNmR6VACA=;
 b=AtIMzS+oh15h/ZctwM0ziT0Waf95KiLKy3GJspO8qnRGVuYHHH+PBYp0+5I8332Eiu
 uX6Cd5qPfTPE0ftYt9a4NQxYK0vzUYYdXsXTmibzgO83Egcm1lyIT/6OWvVPWLQO97Px
 L+CsngYOT4NxLSMpvJgc5nd0hUoT1njvGA3mO25WFGZoSFnFm0vQlB0J2GuRVLxRwq5C
 tiKnZnLPwpFTS6E7ZmzxkJGAePd5GbBAZdJrdoFheLbz4qhoYksXPs8Yopr3SMDjeWik
 52NLs5KgtLUUK5ahEmkvD9SU+EjOdpoyHP7daD9uI4lmpJKBKBut4mwsIYztIBbbmmKy
 i7lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHonfhHMMAJp+UsLWk8w87/RfzeTNUvB09mE4YWtahmfaIhwMGp3//ykd3fwVDL119XyhuDwOeHgA==@nongnu.org
X-Gm-Message-State: APuU4Z9kJM0XgNduoC2sC3IVohAjvpBI4U3S+10TqqAkUrWSKbOMYeZC
 bFAroiS71xG34XCAmslvvAYQMiiYNIR97zTK8qpRmg1IpD6gR9jLsse8
X-Gm-Gg: AZFdTZfQHPrXZ2n804oyKo03cbQwfkkf86gY98x9loU5SKmEqI5aHnNASWlUUMlmt/i
 R9X+dvE8ezHV98FmJ3CQpOd+i2Mz99/4sRpNrVOCFp5rFYGEvBMAG7IgwE+UWPhkA3/bJkf44nB
 TjFmcMIGU3J/7SJWpXW50B0E9vMnl75cv+xQ1rz7XnT6gIMR215DCOtbYJi6d5ZybB9P/S0ErI+
 cU0x/CeyxnK98NHCe0Bgue9tyxtN1oBVIrzcJCr/+LYPIPTkiTAAvD9NZ3cYxZedonj0sjxI9SC
 Bq3ESP/U/uYkQPtB9NBDoSAqoBeHAtD/gVUUY8UojwyrumpVLqy1ejkKtekKBCpD7ADPOyhKdcX
 RXLo05QdOR7T5I8Q+wde3Ny6NDGPxLIsg2RPzVwNZ+aWLto5EetE4o7cdK6HbqLU7s4U3iAkMtF
 juyXQrdfSitrC5aHl2xtuVoyfYVd7xuuqS8LbiYnT/hXGJ9z5RzIbDzVIP0rh5wLClygINl6A8G
 UxMrTi3dj6LdK8l0+2zO0IH6fvgdrA/Kl787mZZG9Y5Od5VFRpOJhB5fdqMAo8yOPAp5kthTTdO
 yokV1rKtSOKL1fBpt7Xe7DGN/wgZRKFyQ+Mlqi4QJny+fvgZx3qaaBj0Z9iI6MRdwyMPLxarzDS
 iVHxyQAIKKlyqGyqgENyn+nI5bKlqI40sHx26EHkR0aqSfVF01Ouv
X-Received: by 2002:a05:6a21:6b0d:b0:3fb:6e73:ce42 with SMTP id
 adf61e73a8af0-4014d56b3f9mr40882637637.74.1796148605445; 
 Tue, 01 Dec 2026 10:10:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/10] hw/dma: Convert DMA devices to Resettable interface
Date: Tue, 01 Dec 2026 18:10:02 +0000
Message-Id: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdOENgSRqxgWLfOrYxRMpxATw
 t0tsPwW762kiAKlrlgpYhGVacywZUHD048PGOFscpVrrKus4Y83EYqUfHjD8LWFrQMHvrSUo2/
 EXX7H8Naf1jm8MKT9Qtv2BzlqtjxyAAAA
X-Change-ID: 20261201-dma-resettable-d98e14bdbd78
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert the remaining DMA devices in hw/dma/ away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass interface
(hold phase), moving towards removing the legacy_reset callback from
DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Note: hw/dma/xlnx_csu_dma.c is excluded from this series as it was
already submitted separately.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (10):
      hw/dma/sparc32_dma: Convert to Resettable interface
      hw/dma/xilinx_axidma: Convert to Resettable interface
      hw/dma/xlnx-zdma: Convert to Resettable interface
      hw/dma/xlnx-zynq-devcfg: Convert to Resettable interface
      hw/dma/xlnx_dpdma: Convert to Resettable interface
      hw/dma/bcm2835_dma: Convert to Resettable interface
      hw/dma/i8257: Convert to Resettable interface
      hw/dma/pl080: Convert to Resettable interface
      hw/dma/pl330: Convert to Resettable interface
      hw/dma/rc4030: Convert to Resettable interface

 hw/dma/bcm2835_dma.c      | 9 +++++----
 hw/dma/i8257.c            | 7 ++++---
 hw/dma/pl080.c            | 7 ++++---
 hw/dma/pl330.c            | 7 ++++---
 hw/dma/rc4030.c           | 7 ++++---
 hw/dma/sparc32_dma.c      | 7 ++++---
 hw/dma/xilinx_axidma.c    | 7 ++++---
 hw/dma/xlnx-zdma.c        | 7 ++++---
 hw/dma/xlnx-zynq-devcfg.c | 7 ++++---
 hw/dma/xlnx_dpdma.c       | 7 ++++---
 10 files changed, 41 insertions(+), 31 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-dma-resettable-d98e14bdbd78

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


