Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DCA606A339
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuBjtBkC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgW7-0003Ym-JX; Wed, 02 Dec 2026 04:20:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVb-0002Ha-4l
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVU-0007oE-GP
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:11 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so6052703a12.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203201; x=1796808001; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bb1BBSMNUd949zdo9anmBr+CE5JFjIZzxF8th/trAsk=;
 b=PuBjtBkCLnzkPM2mIsgEQYrD7rbrxHPIxEeLEO9h1O/yVABNnTfZcVYm1EfvqGCzAM
 FVgv5nJtBKakInNySdYuTmNi+W4VK30EQ78YDMZhwNo+QseTb0xEAkRFw8J1DjMfg9lP
 yydW2E2wHTgTiiSS5UlctbzCZi+wmWFBS3E041JbaIZK3OkpACrHjjoZ2mKrI2xvJGKH
 BjLPs8QghH40otw/7KzYTOP+uuxgid3JejHZxpJH8y+fqRzaRSjI19+i7scvYPoHqwKk
 2XwLyZvecanhOxCaT9jgXLLt0ngEFqTYwFqmmalr/MsILnMPfW0HDAO4ei01iluvIoGp
 FENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203201; x=1796808001;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bb1BBSMNUd949zdo9anmBr+CE5JFjIZzxF8th/trAsk=;
 b=ZcI9Z+7s34hLhCD4+pqgok6vJiE3JpBOyr1nl6gBkreggcUg5aCeJ3wDNS8WJEKEvQ
 qmUx9ClNtzZMLM6yd9bV7aI5od9bXITC82qO6zx2ZIeKuslOCsAMrWcPKh3nSkxgiKjY
 lNMgLuoSjxtTxkz8gX0yipffS/hoLXWeOw14EHTsyal8PQwVpODO0yAzHC3CycoIcaOS
 T+Qo8ZZU7fEqKfN+Kwr8uBRR2utq5zJeEo7JchV/mQ9zr7gSYcwa1wn8mOd9BThSae99
 Mo9eWh5Rw8L/d/FaYNdZL3KkzWUTT23JORTBhlsQLrWcA94BW1arcwXcfAvzH/Cl42q9
 Kk5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHVmvtUKiyPkpZLiey8PZjRYKdZYaUk5VUk6401iZXO08LCfJP27znSub0p4WWhbhHk9ikFuOMWiA==@nongnu.org
X-Gm-Message-State: APuU4Z+t0LtMKH5j6/PdSLCfRWWFUHLbYL5qp/68NYRqeX2UqQywcMI7
 FJnUbxUMkWcIMoWrqEDOdIP2o/46Ma4UtWyeVmi245CjvrFwruDo4WfE
X-Gm-Gg: AZFdTZd6dpXH5zSkUyLIlYByLD2rCYoJ6wX8DPa4qLhH5eSfK57Z8Cl730Ou1/8Nmii
 kWdJKCupVeM2pUnSzV1y4R/4F+TwcxgsoT9REX5s8MODvEfyvHwfiQvxLNqDTQgGOH2gWpVKspq
 hvrilqmLa9U8bKaKgw+jtzcUfP4bLjjwg1WBIHr6o50sKZJW59vP+j3AiJoNhPo07U1LCI/C4iP
 Ap/hByovZfUb+k6KVkLy5G+lhhCSeScy6jZERBpxFZARjHf5ghh7ZwpMpyR98MyjhRw7PMdln7a
 fJ4kiIsQeJcNQ/LnmC8vTpgf/NiZ1Tgg1SwEpEM+foDZglPPWHyrWMMsOO/gHM5VDpm4wrt5uYY
 3D3SgFtzudTEyg5qdG6z4jnwuEru/g7bEhYXSzsQmFCvD8NlFPC3uZFceeGajrNLuxHp8Z9uuEs
 qRh+omdwoBota7autOvC2MvVcgjlU8nmLEg7r6ULq7Vr6R+YfUJSLrzRbzka6obVjUnam692PXn
 9pVTmV5DRgQ3DaUTgyseqXTOUjsyyPkluKBUoxfSZ2dzXmoR+gQyU9GFaw8MvwFOsMew/KPJOQN
 RkjsTgMrT7MXact/poFVfDH6IkdDkFnTVNSE2C+w9fOaiyC2aW4YcpxUlQR3Muklj567C/4+IQB
 7jwW6u/ANpkQikLxeQsSD6XKyHQ5utfE=
X-Received: by 2002:a17:90b:4b0e:b0:3b1:8380:a9a0 with SMTP id
 98e67ed59e1d1-3b41c95c18dmr42259763a91.46.1796203201195; 
 Wed, 02 Dec 2026 01:20:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:56 +0000
Subject: [PATCH 05/11] hw/ssi/pl022: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-5-87fe635d023e@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pl022_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/pl022.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/pl022.c b/hw/ssi/pl022.c
index 715a2d2..4ac1d34 100644
--- a/hw/ssi/pl022.c
+++ b/hw/ssi/pl022.c
@@ -214,9 +214,9 @@ static void pl022_write(void *opaque, hwaddr offset,
     }
 }
 
-static void pl022_reset(DeviceState *dev)
+static void pl022_reset_hold(Object *obj, ResetType type)
 {
-    PL022State *s = PL022(dev);
+    PL022State *s = PL022(obj);
 
     s->rx_fifo_len = 0;
     s->tx_fifo_len = 0;
@@ -295,8 +295,9 @@ static void pl022_realize(DeviceState *dev, Error **errp)
 static void pl022_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pl022_reset);
+    rc->phases.hold = pl022_reset_hold;
     dc->vmsd = &vmstate_pl022;
     dc->realize = pl022_realize;
 }

-- 
2.53.0


