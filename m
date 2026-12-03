Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85FC606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIl08Xp4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrK-0006Nx-2y; Wed, 02 Dec 2026 23:55:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr9-0006Jj-0y
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:44 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyqw-0006eJ-Ac
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:34 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso9301183a12.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273727; x=1796878527; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iKvVm99lPpSsfRDD+FEk3pltnI1qkFIKysbDjsTUX6s=;
 b=nIl08Xp4zcnMcujBmlQLO/5mR6RcShFaWrvOi9QOQfJJdPheN6tdXQQDr8VlZ6qR6m
 fhUIZQVpE3a+XVTj6vH5qfADB1Orja9dHUNpQn0BzfoW8iNzlqxYUJQoJGrlgEt6LA9F
 4FN7fIf4vWkDP6wxqAw8GtyQ8ZAAZ7M4sDR7vuT0X9hwQdh+PZ59dBwRpR/Dm42Xx0K0
 5WppA68xJy2P7sKTm6i+chjjkzaU7h6bQ9srRZ7dxROXG/hxnw026pJ8fMrGAZbFw4Ee
 5D9xDKQul9V0GRskr7voEm8lWsKlL7jn7vREq2rWNjffKj9NlMmzQRErHlhZ4BGTgFCf
 irxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273727; x=1796878527;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iKvVm99lPpSsfRDD+FEk3pltnI1qkFIKysbDjsTUX6s=;
 b=meriMekiULhBbr2ayQbZ802o22NGG/9X/lbC0nnkjIbO8xTWfCfP7mBdIFItDVm0uj
 Zai48nGUyYcfAqfaUobbm2mTchx6X08bSaVJZ+E3NQ2r18KTcvwl3mnsX1MYQr90w7Sv
 QJi65NFSfBVqsZGPi7ZSCioj9b5mrUXSJY7IFAw98acPSHQObpWfvgDLocDJX1Jx9oMV
 9ptSuT+TzVtFiz777dZlUpS/MuHeZ63kWqvUQH1t2JozKXUIG4kiw8eQHpm7tZuy0Ho7
 TqiyOj69iuEC320qnL/RyiRhBR5jtr3kDr5JcXpBJus5jqdL5vD4rkwQ0d0udD324Z5w
 49bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG0rF1hFh/N64Hh8pvgoCV749NwW+xsK4Z0FcvP6tOcrHDlY/8vK5Vjp07hOg87Mwy2er82MNBXjQ==@nongnu.org
X-Gm-Message-State: APuU4Z/u6RJoK84U54msWFI2QXvhtgDvfMLBaAMnfP5FPwIbgSZ7NyIA
 aCbWUB6MZG5EMheIc5OyyA12iSKdyd3dSvU/56Z9d798oUzUoZDTGXCz
X-Gm-Gg: AZFdTZeXgjezrBFgd1yxdGj/Eqgp9F8NxeXdhRSIzSdcAJzUraF6j2POV9c+1AfO+pG
 gh2I+6b2h/FjC41uPmFSW1ZErDTRy64oYAiYuljd5Szztch1RNCCB5CIC8+2AfwOO7uHaqRxn7O
 d2lJ8MZ+5SFeffKb20P8ChjcL8duQfEJ2dUoeAlstAXnfWPHm3fJ8f6gl5rKPigeo00XR5UC8l8
 VIW4c5ubsxK8OtEkp3MwNxY2ARyoVmgRD10MBcF5kQP0Idm87v2giBaZwERzH1ydKfUV4yNwIP0
 xWWt6mGwK9akM2KPb3ep8We54/NOcLkYfWLSsG5cJghWTg+nj0Nr2y8BZAK52xuLkswy8wcqiHk
 Qq05nYclt6QlH1GyNLRs/W4L7JTCL7kOqcK/vFQAAL/jhWcohegdL3NySpkG5Mj1Mi2Md5VEcGc
 nEjaeBgk8PIaNOzyqQeI60FT/84X1LgNoCQLA2gvljj4wCdPEaZlVpRzUqrJtrW3QO4u55dv9vG
 wbGZ3hiqI2t+u21JmnCpAegfnYcbrG4wdpDBNryTGc8RzrwsCASOqDfOW81fWgZRNdOfpcMim6W
 1eq5uZsbr/y2oCA5sxOP6gS0Yvp6t77nmJETPPbSc5OzXrIuhF3d0SjbkN+k+JvHhYR2gGMvpNY
 TqShovn35TwlHGJcnuaHCP1pJblR9gEGqgni2IDkhzBZMIkhJpXoT
X-Received: by 2002:a05:6a20:ef0e:b0:3f9:7db7:735d with SMTP id
 adf61e73a8af0-4014bc55759mr38160431637.36.1796273727103; 
 Wed, 02 Dec 2026 20:55:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:22 +0000
Subject: [PATCH 01/13] hw/timer/a9gtimer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-1-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52c.google.com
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

Convert a9gtimer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/a9gtimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/a9gtimer.c b/hw/timer/a9gtimer.c
index 3a086915c8..ac589b8215 100644
--- a/hw/timer/a9gtimer.c
+++ b/hw/timer/a9gtimer.c
@@ -276,9 +276,9 @@ static const MemoryRegionOps a9_gtimer_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void a9_gtimer_reset(DeviceState *dev)
+static void a9_gtimer_hold_reset(Object *obj, ResetType type)
 {
-    A9GTimerState *s = A9_GTIMER(dev);
+    A9GTimerState *s = A9_GTIMER(obj);
     int i;
 
     s->counter = 0;
@@ -380,10 +380,11 @@ static const Property a9_gtimer_properties[] = {
 static void a9_gtimer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = a9_gtimer_realize;
     dc->vmsd = &vmstate_a9_gtimer;
-    device_class_set_legacy_reset(dc, a9_gtimer_reset);
+    rc->phases.hold = a9_gtimer_hold_reset;
     device_class_set_props(dc, a9_gtimer_properties);
 }
 

-- 
2.53.0


