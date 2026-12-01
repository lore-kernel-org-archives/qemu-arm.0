Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1F6606A332
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tisKNHRH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYUOc-0007o7-7R; Tue, 01 Dec 2026 15:24:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUNC-0006zz-DT
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:48 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN7-0008S1-GF
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:44 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cd69954c755so8817283a12.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 12:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156542; x=1796761342; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7wxJy8ZMpyoyYV38GY6BCsnO8JMMnc3cb0IW+yJLP8U=;
 b=tisKNHRHxcQvZE+hFc3Btxj+9FxmIms8k4ZtW5/nDkwuWvm295i/r/RS/tTqW3abiN
 iN36ouh2QqaA+bdyXo/y4ze6slpJlLk5N3wv1zHoqCCQw3HNdfABGSZVxc8cVAv4iwUB
 jX7NhfLw8bxjc52NoaE4zt5GL7gmG4DPx1rMiFkTvBUzlplsmFj6XHU1Dv7aLqgGEvlM
 cPOJNdUGCdjO7G++qpc+gbEexRc28A3EBU1UzytEp8DPFAZNt20vbjWVqSFrQFdki58K
 nUI7CWghxxxdCd4lVFHgwj0TJF+I+dO+t7VoduzNdMMIM2bs1GDRE3zQpN/m4IqBziUn
 WDXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156542; x=1796761342;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7wxJy8ZMpyoyYV38GY6BCsnO8JMMnc3cb0IW+yJLP8U=;
 b=A6goMMDwgFDdsUc5ReKkXZg83IlnbjsfmZzCOirYO4NLxTryPogsDB1Z29rNFDh6L0
 tk3w38UKH2gWb3UOQXKFct0qS6mp/WER7l8hUcyieoxa3dzW+c37MQB+L12axgxVMPDQ
 acwByE/ObiVTtpRX5eHVe36cYw5YplMHMcMOZk+BID56diFtOkue1lUQixW2CXS9kLfl
 ZsIS1/VpeHUmfPNItyuMyfBT2lxj5L9KNqlg0E2Cr5tN/cpfjEgk2Tq8uQ0LmABI9N3k
 GHN6/+raaFHzanvTiT4uQBK4fHArGp6n5Xq+80CoeP9MixZYoY/LtITd00ozZC6/cO0T
 avnw==
X-Forwarded-Encrypted: i=1;
 AL+hErEGS2VkHO7U8ANjmdIYnzZuDhHz04miU67t/CbL6EuMbMyOizsNYQoeoaf9RSDbnOwBjcGKrGz9FQ==@nongnu.org
X-Gm-Message-State: APuU4Z8FfCc6LynpSNZNX6xiiQrL9uGq+UNZ0jAo3S6jgsg6iLjb+Lx5
 zr7K2xknm9QC40EIXCzQxOP/rx9DxOtY3pV/CBTkspnVyifRISpb8gaK
X-Gm-Gg: AZFdTZcLddEBXTntLX2Jd+o84AfoYAmGPiV1aGBAGwFKhA4L3bha3GQ72fI14ooX/0N
 cETmWqSifxL3go9x2ocmagIL44iiZFEvsNZWJki1hq9FZdbUKAAzGOww0rO9ahB+2DQm0lQscOu
 JmqvoY2ATFf8bVghO0RZRSHwe1Hzi02e17w8DFB81ZEFjIcADmtjm2oe4bWLeFtmY9HaeN0BYdj
 9AnQ7q267eMYRzdHcwRi9k+ZqwOdAUugeyvrKWJEcpDIHpVQ828SuwPVspIvmRXOBUzRZ5vC4Sz
 0Rj5zApakKLaTQSSKgCS73lc7nEbjlwxUYv7UconjWXXcYcEXCR4PFVWt4pZWf7dHVZg2rrAD2X
 mJ3jtgYu6x5+AnxIBvYSKbfUVf1iVVm5+qZUt3+tNNd/grz0xlGm2eyBMSJaDhA4PE1iIyLAiQI
 99vdR7DrQ7hQAVmkqAfmgTl6vtM92iohG8YHte527wrVT5RWJegBiF/BlP7Ju/ouatlHJVZFnjF
 ab/k3LPjmeBMfgG1mfserWyLi3zQgEmwgBkrki9/QFIdRlCL7Jr33tz2kno5iaCVYfBp3Epzvo+
 ljVUt0wxmiWzCIwJ7o1NaQO4mRaZjx6COQPj6k+0v/X9xQCKlr2LrrPuRm95vmuJOIwV9sPbK2C
 xR4wYPC2I2vrZbQjeKAr4VrtO95f8D9Y=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr39491900a91.28.1796156542369; 
 Tue, 01 Dec 2026 12:22:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:16 +0000
Subject: [PATCH 7/8] hw/pci-host/sabre: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-7-df08972f92c3@gmail.com>
References: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
In-Reply-To: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
sabre_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/sabre.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/sabre.c b/hw/pci-host/sabre.c
index cd2328a..e2af1f4 100644
--- a/hw/pci-host/sabre.c
+++ b/hw/pci-host/sabre.c
@@ -329,9 +329,9 @@ static void pci_sabre_set_irq(void *opaque, int irq_num, int level)
     }
 }
 
-static void sabre_reset(DeviceState *d)
+static void sabre_reset_hold(Object *obj, ResetType type)
 {
-    SabreState *s = SABRE(d);
+    SabreState *s = SABRE(obj);
     PCIDevice *pci_dev;
     unsigned int i;
     uint16_t cmd;
@@ -501,9 +501,10 @@ static void sabre_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SysBusDeviceClass *sbc = SYS_BUS_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sabre_realize;
-    device_class_set_legacy_reset(dc, sabre_reset);
+    rc->phases.hold = sabre_reset_hold;
     device_class_set_props(dc, sabre_properties);
     dc->fw_name = "pci";
     sbc->explicit_ofw_unit_address = sabre_ofw_unit_address;

-- 
2.53.0


