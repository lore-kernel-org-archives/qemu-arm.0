Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C726B606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAfdWBVW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY35l-0004FA-4n; Mon, 30 Nov 2026 10:14:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Y-00046h-MK
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:47 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35W-0004DE-6X
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:44 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso1074640a91.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051681; x=1796656481; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MY1jQ4swkmeNGxv/bb1X9xDb/YfwOhnqotNcnRdjs+M=;
 b=hAfdWBVWELIyUGnltV0xrZqyAlIyTopKAY5f/lVmxjK8zB/BDsvLEZChp4wow53HUq
 rwbswgCTXbQaryZQaTifuMMY7/pRL4pR3VReX5vEaWoThlXQ0E8oOdLTI1fp8/hUHqR6
 iQcu0la4/4QohrTIzHu4ctxii388dsvS4EyaLswsvI7o4Lc5nCxIcogK9gpJ7VZGuywp
 WQf2lwkp6we0y5Uy8lZz627ntY0y+EulNMdGXbOQ7QFe9WZhtSllTcPsecZz90I+Bd05
 jvX5Oy+MOvo0KBozedRRhpJwbv6VG1nOhQAS7ASxK2e3eLk7jCITiYBeHhm3o1976whc
 FJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051681; x=1796656481;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MY1jQ4swkmeNGxv/bb1X9xDb/YfwOhnqotNcnRdjs+M=;
 b=HZtvjyv0HlVIbZ5jSPbOXPs+HrFQXwv+HyB93CazF/oVo0/LGJEl1jcDHG0D50WxQ9
 tNwmIr6TEbRR0Tod7c1egO/67MIzjKaTgVMS8I5dK5WfgjE35Rq7lEkwuV7ncMaE52eP
 R8ygiQH1biQr27qMOyoiTF+VASMNQpCGCkl3sRoC0siTQMBvyRGLWz0hnfAxQn/UKmrm
 MGjColvPhbTQXW0mLIQ0s2MmV/lGFJ00QD91ilbrnEJ0bS0nhhEybx3R4kIwSqwX7P2/
 hP3dD6n+EpAdJSjCKGXlqk7B3FBAmgvSzH98DTjO2JekeU4lqyXnqmBQ1SAXuv/YQ1OF
 Szng==
X-Forwarded-Encrypted: i=1;
 AL+hErFrqT25NKL3a2iTGWHf00Ewneqcb+eZFO5+7SdLGBS6NbdXeRh6gdeLa9bO2Nc0Agv2piQPNG8j4A==@nongnu.org
X-Gm-Message-State: APuU4Z8z4YC37SZUtllIHGRfBJuf+2HB5KY9f1XkTGjXA+fbr2HJtAIt
 Wyyjp8XeOvZ3hbkiuPDNQKQuWbSFYbBh/+ek6u7pXyF0FHuZbgo5taDj
X-Gm-Gg: AZFdTZd+o7xvta2QThN1rR7zFMOsWOU0k8G/4kcvyKs4ex4BY41xTPucfQZiZlNj/e/
 WbpPREVeX4iThuyioYeD1ctDUdF/dj2UvTNfWGY/R0veZmPmA8As233yWQTHD5SmtBergik4Isr
 ayC8WNwP+3O2wnX63y+wLQ3LN05kBu6OCV7ddLPd1sgSEhJCJWVvxhPtg6eitztyf//5OTnkgv4
 EyTH4HCJ+utrtU9IaOdMyJbKRIoLz95+x6NGorZTNw0p+NWzHLsN7TiNCWhrB/pNHQS4YQ64Fgd
 36iuDVprCSWZG8vDRvBdQJSKDLOhKLMBtVlJJk5XvmwUXyTvISV3Gs0FM7N1xouboUlMEYb0atm
 wSprOj1JDVrxeO2PArVuWFlXAP2i+Tqlw4dQmjUwC623VElyps9Gfm0iPen7z0U9FlkCtWlfFZu
 W0vNNFHgPDHFrDF4aO6enABLfgy3F5k8GKUoVcC6OwtFuTGT8GD/Z2DceGJk8aohJrAJEPDXKTY
 EdGLeWpuBcD0uLCAjtlZXBywr7lbnTzKJXOB/y+TJsz8yDJ6x3thTjso306aKNrMRfDdMuezF/b
 NxUDReehE0LUItZ3zRRIwe25emJx1uXZW+4SKWtvVZhetpMgj5Q15aOUF6sE8220S5hQl3CqPgS
 2udwlM3u77LfF2o8URxn1oUh+aKuZEg4=
X-Received: by 2002:a17:90b:3d4d:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b41c8d49abmr35424097a91.12.1796051680688; 
 Mon, 30 Nov 2026 07:14:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:08 +0000
Subject: [PATCH v2 7/8] hw/sd/sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-7-865a72f1ec6f@gmail.com>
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
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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
sdhci_poweron_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 1e70e1e..3465ea7 100644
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
+    SDHCIState *s = (SDHCIState *)obj;
 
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


