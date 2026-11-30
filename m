Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126B1606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5FeTmfI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2ER-0004Vh-3h; Mon, 30 Nov 2026 09:19:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EM-0004Pa-5y
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:46 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EI-0002Nk-CW
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:45 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so57082975ad.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048381; x=1796653181; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8Yz7A7woMKCcudvW6WBtmGm4X4KP7VGkXPUAmKw77Mc=;
 b=H5FeTmfIqoaDcvRYzVkt43FcHP+ZOA1kXipq8BqN61UUhU/9ag12q3EjJTqIe2+AbR
 fmtSxwVZ4a+JucV4X96D5VONVnjLKZ6xqb1McAoYYCFA8or7jwyHl+RpL5MFZA5FRAPb
 jCocKQqE6Qr10doM5VNxWHXZJYN7bsVYRkjPpADMz4GgtutYdREsCoLkgj8gKd9J8fMW
 v9nxLltD1Uk7bIJTm96M7S7jTC927+my0NVSZZMomuz9zyFHwAQZTGuV+M3UaZO8WVar
 Cp8lwHhw/fh7Y8iAkbwvchvbviAhyePpPJQH62r1JJXy2BrRpYvm1MdAROpfB2f/RPw3
 rIDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048381; x=1796653181;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8Yz7A7woMKCcudvW6WBtmGm4X4KP7VGkXPUAmKw77Mc=;
 b=GO12pjcDYVHfDWlKenUZnpHh7blbX+kR4lIPost1XA2GWv3Hj2flnI8sTxkDAYFAFq
 uWZ7QYaM0yVlCcG/D5XizKPDZ5Do/AydU6Jxt8zEw1xioU8H+IVYirxnMm1hbxBYxEi/
 1JNinlnNlp60Q/3SY31wT09Q4AH/JRiH52c1c3rJRX23255AeBshglKdNocULjDJkIEP
 k8VTyf+rWUBRw2TscNqV5eJjRkxuLhC/Jxro6b4J8y2JygJQB8ngzDT/R85t1g0A559A
 7NsFPjnH7iULcaKXy32IkKE9o2e9nicaNMr4woqllwyADhiPr0ajZwcqwR8TxZnOVXtN
 /lpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF0C5Vww2GdIGNnoZLy2E7Ax5JTlHd7A70whTkALoCA3GBMmOotWgEpzl7SbkiVMfYRePXQLJ5QZQ==@nongnu.org
X-Gm-Message-State: APuU4Z9dPi04NJo3tWf03rKho6heXSr6e64PPP40zP8gp84oyR3KGTsj
 LFuHgM0nO6zmWevnhabMMDR9uUtYwkU67EtxPO6pFZPA7PLYsPt31dzG
X-Gm-Gg: AZFdTZeXyX2PoirffMCrX3KoO387rBxNvZuGNJ2fRpt50qnUPvRW++IQYkXVhetrXuu
 yaOVdK9p98B+B/jV2opUx8mxW97nQC8hFB4sOqgOlvZXa6azUN/FXRxB0RR+KHQUmX1L+HF9w+H
 I9tUK5NPrQlAaJNxeyDFlBn+6o8wYhQAt1zqcoKxB4PNzLPPcnh56kg1C8Ej8rslLS0nIA36xS0
 jGxxDtJ4p4ghvxFPA8bnP5uyNXaL19kTtrSTnTHz1QkOXXjhXbwVO1TgKyNznpkE0IEdRdebge5
 wn7rQFw/tdY3h95Jn+8pk8Nj/bGOwi29sHrnHLsd8zPTVZ/+wJD5qCgFylVSae4kZ7G/IoPy2vq
 ptk7TUc0jyNVGyMZ/yKsZGARiKk2JKtmtHqNBtnY4P3lZSC57Ej/MJYczVvBVdUs+V+kfRvO5dG
 A6BCXIys5RaxoB3GXzGIgSDIMvwJe/JIt67jTzQIEOQdDbS/LBb3jaACb0jjG9ghei6Ibf0fKXc
 MS8d5IiMJfZAQCY7Vm+t+ocRUzCS7Pm9u2DIq+vnpJ+njehR8Pn0q9VPwl5/o0RR8lQ+V56Iu2V
 V+cOs8qtoID8t3u7IJ/BTZbj3u04Z29x3BuE/kIYO8NFD0Jiv/yvCQMcNU6kTPb4MD5noCvAcHr
 CX9qSWIURceEuQDRrXzspanibcPGeQyQ=
X-Received: by 2002:a17:903:2f87:b0:2e4:a360:fcc6 with SMTP id
 d9443c01a7336-2f03f1b6f35mr349483295ad.35.1796048380877; 
 Mon, 30 Nov 2026 06:19:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:35 +0000
Subject: [PATCH 5/8] hw/sd/pl181: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-5-363b45b4769d@gmail.com>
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pl181_reset_hold().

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


