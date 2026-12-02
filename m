Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242AF606A687
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWopCBs8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgWE-0003jG-0Z; Wed, 02 Dec 2026 04:20:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVi-0002JZ-97
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:23 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVa-0008Md-Hv
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:17 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-ccca948203aso8853874a12.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203206; x=1796808006; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FDY4Sdp6AXUc1oO0vp2UlKOzVpoF1NlExyHQ1Pl7kVw=;
 b=xWopCBs88sJcyxpoRcAwDIZMLfHXXKCwdIte6RqD6wLQLawACxNMRQE2bv54N5sqJT
 012TUHP7VeuxBzvp0yUszuXf8JXUJD8s+vpdr90r+jB2TilGJOziCQT55jz7AcSjV4TH
 wXU8r5yhGBDdqHI4NU9vJv0nTzh9H0CX3Gq9bjNc/fCTqfRKLbWd7TwGU2csIGu8zj0M
 7lnUaZ1Ljy8ufa6hqjgoZU+ARRtqsfKAFR23kEuXWVSKlFoK1KHxnzE1thpcmFTcWKTn
 FJku8AuCp9o1zyUhT8yMjWE+bocsILOx7ZsRaa30M07EV9Y+miTmPK8ojarasXpRRNnv
 YSfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203206; x=1796808006;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FDY4Sdp6AXUc1oO0vp2UlKOzVpoF1NlExyHQ1Pl7kVw=;
 b=GzZN0x4FBbuoJlg0RCrAQDfRRyc7IPuUVIMJONB8UUuO8YaSHZO4/WG6Y1hjrJL+XX
 e33oqhMt8iy6H/EruFisw8c7DY1J0lgjetUr1AVWGwNW6CXHjfsR4reZVIzx+JUqwtan
 5aLQobexAnUqFdAPVenRy+7X4GUoEwUNtCO6icjKZrTPbhAgngANUuhwsXFwoB9FrF8z
 MVDniCBJNLKFZzhMm9mtbc+kUF1umDQG/3WIxJwWGH7GnJklnxVkE+4jh3d1R7kSIVxD
 pEIGxkEX1zIxcYNRW5X09QS/N0UaBu1htQjlbthNUf2SI+YHuSAoSd6WSuMIW8yQcwqz
 ypQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGgxK7jJlc+RxGbyww2go9hvg4zFjS7P8OE8jXMJ/QfezUaRO0vt5mxKIjHU8X6TtbIEUk45U1Upg==@nongnu.org
X-Gm-Message-State: APuU4Z8nGpjBlowravgoHCGWLBRUIbKdRkSQxBNcDGueSAuitcsC9OnK
 vKkMmO1Orv8vGEe+rCoiSDHA0Y2OJQNzklQOKrqRmZ47WTaQLWmLkXf1
X-Gm-Gg: AZFdTZfIdGxbSZtyO1aCM4GOWgfD1C8KrGkB7K+WAniRKNR0omyPnFApHaZr6+pjc3c
 e24FncdsLVfppBvzRGqmuO9WeUqRZiTs8maUfQ6lZGmGWkJPT1yQzcamfpZcRT4oadIb7PuEr2k
 bymn8+LcF1AYk4mu1Y2jQhwepQT6jaEyEQSJJUQmShKdYdia4e+CSgSiz+TmuMlDUidr9Q5epzh
 fPHHxQsnXmLR/hEhmzpgIpT1mvRX3ovJgL77QmT1a4IIdNgggUZJt0MCtEMUFfVMY0wldNajShu
 xekLAGkmyodLIiQyK7RTXtmB/fXVNNGtnv3Bhk+UwjCOYnQ/eORCzHDlxxdGj9XPToHDhmAY46m
 In2CKfKOWRPdDzPVijzp4TMRRBJ1jWBMkT3GJCE5O/yzbrVyLnRNVHfiac/OqO/CYUukM806hCC
 dZ+8zdy+Y0tbXSCRlIjsXgh4XJNHcjj04N0n2SHNeJ1v2/aLei7BYeoXs8F0MJ5zbSKbhv1nRHx
 HwdB6vm/k3uTNb+Oz6wvtfiRxIJydt91b7a0Hp/H3eCGu2kOYYeyTbflNdIhCSBkmD7diB1S1KE
 MZWSp6IDbkaPQOPX+yTh5oqR+f9Knw9xut2bCC1VQ3DbIC1XkNeSZ4BICKd0noN3PvqW1rF6Gxc
 eU2mcsWYjRDxqzYLEvovno9x4/5RM4tA=
X-Received: by 2002:a17:90b:1c08:b0:3b3:b632:7f2b with SMTP id
 98e67ed59e1d1-3b41c98a3fdmr35786018a91.51.1796203206246; 
 Wed, 02 Dec 2026 01:20:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:20:00 +0000
Subject: [PATCH 09/11] hw/ssi/xilinx_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-9-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
xlx_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/xilinx_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/xilinx_spi.c b/hw/ssi/xilinx_spi.c
index 79f3e8b..36cb492 100644
--- a/hw/ssi/xilinx_spi.c
+++ b/hw/ssi/xilinx_spi.c
@@ -164,9 +164,9 @@ static void xlx_spi_do_reset(XilinxSPI *s)
     xlx_spi_update_cs(s);
 }
 
-static void xlx_spi_reset(DeviceState *d)
+static void xlx_spi_reset_hold(Object *obj, ResetType type)
 {
-    xlx_spi_do_reset(XILINX_SPI(d));
+    xlx_spi_do_reset(XILINX_SPI(obj));
 }
 
 static inline int spi_master_enabled(XilinxSPI *s)
@@ -382,9 +382,10 @@ static const Property xilinx_spi_properties[] = {
 static void xilinx_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = xilinx_spi_realize;
-    device_class_set_legacy_reset(dc, xlx_spi_reset);
+    rc->phases.hold = xlx_spi_reset_hold;
     device_class_set_props(dc, xilinx_spi_properties);
     dc->vmsd = &vmstate_xilinx_spi;
 }

-- 
2.53.0


