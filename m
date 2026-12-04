Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A24606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXn1hv92
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLme-0002LS-NS; Fri, 04 Dec 2026 00:24:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmX-0002HM-7o
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:24:29 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmT-0004OA-F8
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:24:27 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f02f04a426so2892855ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361863; x=1796966663; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/DCNHzW2Nh3bHuDGEvLgKfQBawDLwS+aJdFMxR1fsXI=;
 b=yXn1hv9286UN1yIbO4BYK/yAGJV1ia1Gkjv/2NlhN11cEXQ1gkmVGxe9iLTT2NvZZJ
 t9AHQ6qUf98Z3slNl20JR0v86cjPvEfMfAi64anjEx98usqiS3OF48pfqIzSSHL5AfqL
 m7d4AOs+Q6UtqyxwuOSNgN0dd/CC6K0odGpLi0zvvolzRuuBmBiJ2uwWU2ju5hA2pYu1
 siabklIme7X34JutevsdXxYwoU1Tl/LGInKxlrBVp9ONjsmv5FMEYERcDVyh0+0gIJjC
 jfLTMPDWqADnULyG2NuyiisLIPr4HiRtPhZB4mmn1hFijpmvw3liQopaI7sUJ1gBPcJL
 GBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361863; x=1796966663;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/DCNHzW2Nh3bHuDGEvLgKfQBawDLwS+aJdFMxR1fsXI=;
 b=xj7vlSODRDKMbap+4fi01JGfV5lqzqWGnlxzpcX540FT9rlFctQ4PDq0oz5Vc4zNBZ
 d/NRAHnYtLrhEMgs9YQPVarZJF1VTzH12Q8irp0l0bE2WUu0z34ln5qjSNT/CkuQtS4Z
 EiB+4SKopzS99Bk+SBGTuPrFqnb4TeE45Sy5OfhvHuscHsf2ZqejeNq1LNvU6klih6kr
 P3K3hdrFdHPukEjLQAPT4svQw9HHrdfFyXoBnFD/c1hddxen3+M007v2XVbQPdrcYwoK
 XHS0md1dQYO8NbwBZxvkJclXWcdWq4BMN2HFRXNruKkvKwGeG5QgRWpGKjUsU+5VmtQ3
 Swbg==
X-Forwarded-Encrypted: i=1;
 AL+hErEBXHw7q0rS8ZNLaXQORYeloCqQcMuRbBdY87xxKmPtWpaH/105AxmsNc5R8d17U2TCrbqVjPDpQQ==@nongnu.org
X-Gm-Message-State: APuU4Z9Wqqk+LJMBvuh30vJGQzTrD+7WjQoHy38WAQsdrauGldY/ZmPz
 ENFchUSxUZTG9gox/Atl9uOLAPS2NAjpvyMAXWWlhC5QTxSU09Ss/kLP9sWpEo5p3cI=
X-Gm-Gg: AZFdTZf53WX+abHl2qJsn/PGUEaEpLby5T1ZuO36e1Jl5wFJ7+z07ptg3InI7U4hSz8
 53NVLdWDvyjqVKdq+aIjm7/4l4NARdjwu6PWKN0kGMI4sjINWWH+A0R23QEjzyO9r0V1XyO+tAy
 UZQXvIwZvu5B5yssD2ERbq6ik/EWoBL9aQAJEOyDv//BaaBG5Pv5aomD55N0SrwwZR/GLFyik4U
 7YEyWGXgD9KWzaHnUi9bD+rVLZUAh+tLxFl9SCK7gT7R6Q8VtmXZyr23ccF5PWXvLl8OxMay1mk
 +OVmKJ2L1OHwFLS3Ll7gW9BIS2bS/dphHTktb0a463X3X7siMkZ8ryZDQOUxQ4IFRVvG3qqI5wZ
 keXDbYrtwpHhaK3ZCnCuDFlSjBmMItbUnkzUvMynLMo2SH6mBTZljpfMYtBQXN0yN50Dlv9v42n
 guhFdIYleTZf9Hd4K+eN7t6Yfj2C0oPo1eD3nuLIOfaH44J+/gZsim5d7VEwg83f7Vz/LYUC1TE
 RvWEvHAJFMhIVfJ8DcVLX+pkYchuZliLwV1nt7MWpG5xI846LjUi0fgeNJwvnppGhN3dZcLjCZZ
 VKPmbKm0IM2T1CA1A2MtKAdAxIJdksK5jGTvBT2jilZp5K8Z9fD2wcLodmqJ4PbqAXU5SavSOAD
 yAexG7n4sDHhQyk0RdZbFOhKzriK15N8=
X-Received: by 2002:a17:902:f650:b0:2f0:42b6:eba8 with SMTP id
 d9443c01a7336-2f1ba16a284mr8105635ad.27.1796361862817; 
 Thu, 03 Dec 2026 21:24:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:14 +0000
Subject: [PATCH 3/6] hw/misc/bcm2835_mphi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-3-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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

Convert hw/misc/bcm2835_mphi.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_mphi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/bcm2835_mphi.c b/hw/misc/bcm2835_mphi.c
index 55d79e7e87..8f993004d6 100644
--- a/hw/misc/bcm2835_mphi.c
+++ b/hw/misc/bcm2835_mphi.c
@@ -124,9 +124,9 @@ static const MemoryRegionOps mphi_mmio_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void mphi_reset(DeviceState *dev)
+static void mphi_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835MphiState *s = BCM2835_MPHI(dev);
+    BCM2835MphiState *s = BCM2835_MPHI(obj);
 
     s->outdda = 0;
     s->outddb = 0;
@@ -169,9 +169,10 @@ const VMStateDescription vmstate_mphi_state = {
 static void mphi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mphi_realize;
-    device_class_set_legacy_reset(dc, mphi_reset);
+    rc->phases.hold = mphi_hold_reset;
     dc->vmsd = &vmstate_mphi_state;
 }
 

-- 
2.53.0


