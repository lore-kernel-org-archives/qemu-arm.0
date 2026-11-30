Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8B9606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRrHct/6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY35l-0004FH-9y; Mon, 30 Nov 2026 10:14:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35W-00043C-T8
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:43 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35U-0004By-4Y
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:42 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so4915469a12.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051678; x=1796656478; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OYFTobVCy+m7IXuiPzrc9xLrJnN7KxshFCHaIMw69/k=;
 b=GRrHct/6DD8nhqloQh9czIZ7FyyzvnBGro8Cf+cLvbtj8ByJeKbiSIimWo2S/HIDIN
 1J86iUd6hWhHIoLBd6HrO0WfUhvXxv4DtXW3XE9/ZK6HqnHtlZqzL3jAWRBZd0RjZaT7
 iT46yr8UXJbZzjEHxJI4a4x7LV0MdYaCjZ4cbnv2RzBt9k3qnzhT14ydsooQWSgt/97Z
 dtnwRlRibjYMhg6uMKoGbxZucX24+sFxtAAxOLbJ61ZdwF8TkwA6sHcDfueHtRKjgNvp
 8OcBHLA9c9kZd8YP1azEhhg3USOKFd5w0ucoBd3xNxzudTTEb/Lk1tBogS7zxQesKNQx
 CvtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051678; x=1796656478;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OYFTobVCy+m7IXuiPzrc9xLrJnN7KxshFCHaIMw69/k=;
 b=2CWtpCV+xnMDRwAfOt15wTNesoSl6b5dnvlO74/3zsys4vEZGXe1V7HQVQHBV/I3FC
 CO8Shxp6Pfr9s69y3dj09U5FojLLRCdfItnu2PKrYTWiZ7JwmhKK+PDVZgsrTCXS8hwM
 QCM2PnGs8AC5TkkhgmN9lPQtjPiv6xzn1ot0PSX204QJyCKpmSB65ron1ybWMmJ91bz6
 plx19wfiziaL4LkPnVpV2dCWWb2SIMG9zOaU8HK2lvcy5cexYlFc40egY3QLqAoN3Xrb
 ftOedd1kXQ7cuECeoeTvDdTXjfni0caQhdrV7LJsLVMYemqBZTSeK3cxNB4YtNo2lckK
 Ew1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErELWPKBP3y/nVetS8idRcco/LZVmJZ93BV9YRxcYFLmgH2zjT3DGmfY9CvgfW+UgL67pP6LWqjaGQ==@nongnu.org
X-Gm-Message-State: APuU4Z/cG42Y8BNJWH3t5xsH+94l4D8RJARmTN7RIS6VTeQct+2PoqR6
 JND7uADVSmoxqYTuiUeDDyvyuMQLYdLe9IPBvDKBG0E2yI8lSHYP32gq
X-Gm-Gg: AZFdTZdrJT65NJ6hI8g9RJ+iC0BIce97lbL6zK6lAfI9ekzWiHUwqtK9l4fiy45zQF4
 F/vSOy5i2gBHbu0rbt8MMSZ4xOeEDCZRbU95ankUCNb7Epk5EziV5fcnr2zYhu6X/CsFoufTfWI
 IFAb0PJgz3G2sWlhcvT8crYgz8Htl695gsN59lk4iB4s8HIKdwUYys4wZFLLN/dt/6jmSUJHVnN
 Bf1rgpN7AKVU8qjIc6xJN2oNRDlTzxbX13uDaNv1aCeYBNODYaeC6B6r+7IqlvH/yqAvbP7Q3t0
 h68ET414aLBHXHUMhLBhcFgl7lOQ2IBCu7SAC1gefHG6esGLJFceQGaq+6cUKqUuBSiakInDaZn
 Lnn8ghIjv728vl41moydvtDZgHJQc+nlIlj8GzIlE2pK4VuLHuSysKsZLvhHYLD/ty3aMfRvjt8
 naSigCkfOz8I082jK7HtZGiBn8udyY6VyMBme64wYg12VGERXgGKRxYVbOgqgIbWT1wMCLZgyEV
 +s+x8c74mtONEefzR0bKr95rrv8NWqKzf7cFrZbkd3F5PM4IUtQKwD80+JpbG6vCrvxWok1Udjm
 T8FGrsOTSr3jhrbeXnsGTYi9yWIkt3Qwf7EuwZFdJm6+ckZi6ST+9XERaBMKZmg0VGkTZwaloc9
 T7ibbi7kcu1VIGROdMw==
X-Received: by 2002:a17:90a:e70c:b0:3a8:92a3:8baa with SMTP id
 98e67ed59e1d1-3b41c92ce4dmr32740923a91.27.1796051678344; 
 Mon, 30 Nov 2026 07:14:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:06 +0000
Subject: [PATCH v2 5/8] hw/sd/pl181: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-5-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
pl181_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/pl181.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/pl181.c b/hw/sd/pl181.c
index 08c34fe..62134dd 100644
--- a/hw/sd/pl181.c
+++ b/hw/sd/pl181.c
@@ -463,9 +463,9 @@ static void pl181_set_inserted(DeviceState *dev, bool level)
     qemu_set_irq(s->card_inserted, level);
 }
 
-static void pl181_reset(DeviceState *d)
+static void pl181_reset_hold(Object *obj, ResetType type)
 {
-    PL181State *s = PL181(d);
+    PL181State *s = PL181(obj);
 
     s->power = 0;
     s->cmdarg = 0;
@@ -510,9 +510,10 @@ static void pl181_init(Object *obj)
 static void pl181_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *k = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->vmsd = &vmstate_pl181;
-    device_class_set_legacy_reset(k, pl181_reset);
+    rc->phases.hold = pl181_reset_hold;
     /* Reason: output IRQs should be wired up */
     k->user_creatable = false;
 }

-- 
2.53.0


