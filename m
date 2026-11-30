Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960E1606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDPz5P/u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2EQ-0004Va-TP; Mon, 30 Nov 2026 09:19:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EN-0004Qc-Cv
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:47 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EK-0002Om-Gk
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:46 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso63391625ad.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048383; x=1796653183; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t6NMO8Hh7/I8KNkR53IK4aHqdw4fYbczIldp/pxI0X8=;
 b=yDPz5P/uk2cWuQSAVhOmdZzoWtf8uLfNRa2QmK7z2sXyKhe059jlZr29+Ku/8ah2jT
 CQw1mwhVZLi1/YJ7ESabqEXXoRgARy4pRfoVhfWuY+V4V+mIA2ZrfKVgTMJdbNK9aYzU
 44odSXKkbloE5QnS/ICZ1yBf2DKJ9aDFxpiFDDofmR7Cy4Tp2DAoMD97uSbZBAh2MTIP
 zc0PLtvn2VWhg6nxgQUOOoWyn/VPJslJGIePSHC+/m0cd0B8ERDrs7WSEk8p09Trwm+t
 ZgNy5nKNhGrZUnYBX1pTSoNt81CAw+TWM8dpXZS6nAT4o75m8FSHRECio2kVz8cnRk3Y
 UDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048383; x=1796653183;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t6NMO8Hh7/I8KNkR53IK4aHqdw4fYbczIldp/pxI0X8=;
 b=lyqN4k4XF1OWmtd6qaoO6z7WnGjCZmX1uZAIvFx5Nd6diTrvb+TJI4/g4+FcXQuse1
 9XVs+16Pm5HlBjiN0yyG5snb+BElZk5mFLZmRfQeMQ+zZ0D/YfC/QQrT6wjNhDdXN5r1
 qs/mJgk1LSJUElqLzNMz7oxcgEcjOGG6zFO3wx/peEmLJLQj6IEQbqsjFC72kmNjq3x/
 qyq1XzBwrSixP+URgGIf0xYqAYvnDAID+rCdah2PudmhN72SREKW+yEQ47qiXAyVQqai
 5SUXzUzzHrWqfV222NF/sj66O/KvXqWvMZY9pM8xZchqf3OPFPMwQez0tjLqdsErNWPr
 EoJg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgQbNhdF+ObYnzZlBZOwFOZlfkbO3b7kRFL2d8FJ5OosfuYiKbHT2OkZoPA0TG7qfuBWoISvYG8w==@nongnu.org
X-Gm-Message-State: APuU4Z+7Gg4KHJm49IWkndcacm50MyxJ5t453qu/K0onLRxDir50UmBP
 45WWU6QNKsak3crXW4SFlQYWTH8jL4+CU71Ol7+BDz8jmCpKkNFs0j+Y
X-Gm-Gg: AZFdTZdZpn27BBRp3pv3+5hdif4FozkzrSelyXM+nozKby07ZpW/VxnTFpmPutl0YWA
 HtftA4TzPtijvC6H8V6W6/y2o94OfehGdW29Yvj97xrSeZ0Dy+VNdO2pEVl3aT0fXwpbk+SJ7s8
 L05PxJ41FFiMu7iaegpiT0/RX1N7KeJJOyu0f6FsRRe9+07EuNK8FwakLKH1rQPKthGe49JeHrR
 8OAevLqm3Zfl1w4MUuYdIn7bQAkuu2BHqon4xNsCT7dwEmX53FJ/1wMQEP+XpQq1xdUwUcTZUb7
 /UD3XG1lQOBJxlLotd/4QoUGgLNoDBmWUyzfb5KHUsMt9X4gDJErtmlQ/4o/0uz/OGGVhgukVp8
 L8gS3td82ODZEapcMWJTX81cKYR49xskzvWk5EmXz2+Gg46VR0CuqIbhSa/ggiYmTLbZ5RbeSwK
 2blQMQseU5wHOLc5+J4JXlx6grDmK/fl2bHSSfbKoGthfAYAxmBSw/9/97k7zxPIbIGQ6A7FnWi
 J8buHMe9T48kR+7qoCENwRTVUGqc7Q/UY3laalDY0o+jA9A4Nt/n2W+3TEXLdTHHi+gm93r7528
 rnJh1wIgYNWrYg4y90B+g+RFu22/AneaArhetwFwLa7qgKIYfxJIZVEvQ93dxFLNywGmQBjr645
 RqwI7IeHDf5EdJEY/dVM5dZYp84mw7KU=
X-Received: by 2002:a17:903:19cb:b0:2ef:e864:e102 with SMTP id
 d9443c01a7336-2f03ef5a35amr355975935ad.6.1796048382745; 
 Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:37 +0000
Subject: [PATCH 7/8] hw/sd/sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-7-363b45b4769d@gmail.com>
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
sdhci_poweron_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 1e70e1e..277bd16 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -332,14 +332,14 @@ static void sdhci_reset(SDHCIState *s)
     }
 }
 
-static void sdhci_poweron_reset(DeviceState *dev)
+static void sdhci_poweron_reset_hold(Object *obj, ResetType type)
 {
     /*
      * QOM (ie power-on) reset. This is identical to reset
      * commanded via device register apart from handling of the
      * 'pending insert on powerup' quirk.
      */
-    SDHCIState *s = (SDHCIState *)dev;
+    SDHCIState *s = SYSBUS_SDHCI(obj);
 
     sdhci_reset(s);
 
@@ -1696,10 +1696,11 @@ const VMStateDescription sdhci_vmstate = {
 void sdhci_common_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->vmsd = &sdhci_vmstate;
-    device_class_set_legacy_reset(dc, sdhci_poweron_reset);
+    rc->phases.hold = sdhci_poweron_reset_hold;
 }
 
 /* --- qdev SysBus --- */

-- 
2.53.0


