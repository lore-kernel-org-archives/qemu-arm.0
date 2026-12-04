Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953A7606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnE6mVkm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLmd-0002Ky-RK; Fri, 04 Dec 2026 00:24:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmZ-0002I2-PZ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:24:32 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmV-0004Oh-LJ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:24:30 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04b676219so4373985ad.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361865; x=1796966665; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JR8Tx/X1ey7P8MVjpt6fGcRnWMnt7U9PbXONXMHXDCQ=;
 b=rnE6mVkmeR7Qsm9bUPcBwbHNn+YQm8w9uuOMXUo/0z9pTuJDBrfSBsgjnT0H1HjFsC
 GqXkkvnUJHQIYeY7XgqK3aLQu+sOSDf/H4pzIfLh8Ggs/2RvZP9aczIS/8jeTHMjl3B9
 E2bvypTHMxsJllhNuYVWb/Mn7eiLtRtXW42JJ8kzfXd5Yeaw4gfHjPHxqPzHuh+BlEBJ
 xHxslSQdSwyzKDK3uGU/n0BFTTS0dpL2ZWG5B4yDERrT+s+aSyoDmNqDx693b5Y/LDsc
 V/H5BmjoxTPh3Hfiu4vYgfkperXodY88HbH9Bztynj6Z5HzDrUvPOPX3H2Ezk7jsiNyW
 anwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361865; x=1796966665;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JR8Tx/X1ey7P8MVjpt6fGcRnWMnt7U9PbXONXMHXDCQ=;
 b=P7XNi9+qLBl+kdkgOU5GO6gxNXg/ty/sFSFtnZ/dBw3AhIVbhtfQ6M3CTZMu0dgBqP
 UKWMuFP/1DYg0cYla20bptbWtPEj8zn7HrIB5xdNenq0Zl+93+GJB3+j7ThnNBq+DLnQ
 KY1Ouh4JPV8o4CRjisuzMYVuA6TAb1s1V48f7e427I7lT0fS+PIzkd30zdftDt0X2LCZ
 XlxxvaKsI4MY3G8BMrwEeEL+/kE8V+J8L3OM/CbwQbp4iMpdttlggKcNhO/zt0Ci7JaS
 XXqXx0aZN8c7V79CqRcfBLszn9CdDcIXQl4Llct2+CZ3eDq5pTvI7ixqyLddcb9+WhaW
 dQMg==
X-Forwarded-Encrypted: i=1;
 AL+hErFziQAUewLWs9kvXJcv7HJqbRs8uDMnyEZ/7+YUkurUDdXiuLOnwcSBLDg95Sboa4UYwY98oCvicg==@nongnu.org
X-Gm-Message-State: APuU4Z/patKleQV0CTwUkOLx2duJy+AmR5MOkdYE+fqeXYmWGyX2eV/I
 z02sRDDT+7jdM2Tw4em5QujnW6mBrV/CLGI9jEC4/YEXrAghC/DsLvS24F9A/exL8Ks=
X-Gm-Gg: AZFdTZe6WXo83Dsfsr1UVwvXGVl3dZOBuJ5Heq+6288bAX8IusDi9wth1TJV0OUgGND
 fySSN/a5PeJNTGvUTaI3SsfYyjQ6ycC/SFeX28lxeqmXKRFxYQX/bdXtoPK58eiCPWxEg/PHNH1
 Axlzymi56+behPe1/IP6tmQJ9+tNWdHFIe4fLvP0x5+rf6wgfNnRlt4W9OY/2DKMw7mYICkyxxs
 +H/dvO0/kuiW+x0cDT7YAB2JT7ekcWwQRN/BDfJ9IEgu7xhmzJ0x49oNkHIpKHVPnzqI/gbxyYj
 a1mVNzjtFPSjo085Xl4rNRYbyueY8xDTSXkBc/UE+YOgFraALSi7PUEsxCjyED1dWInYcRLjXxI
 U/Fp8v6uN4qyE4/avnYWiAq6ufxO3Rnwc77zc99VBdpLYTFJf0Kz/N6Li0U0y9SilDT3Z+2zN6B
 ieCPHhlYoUsl3I6KuW8S13Lz4uQ6hfl+3/yO98LFw8iKoHk7jpywYiIiZlsoPbNfNrdsXwQ0IHZ
 4SYkef448y8ZwY5tC1cCz0eD4rQeLgGaFTTR11g0jdsPRaPc6k7iX5zzNTdRQDV50LNik1SabuD
 kE1FkPlsIFHZHlLGHq8oGyRqSo0BUlsPC8fc652x1jRLUFizGSrUDpOfC2cnBihSh/P4+B/QNXS
 DP0BCMPH4L/KtM23n0qqZ7ffv16SAwbo=
X-Received: by 2002:a17:902:c402:b0:2f1:9012:79fb with SMTP id
 d9443c01a7336-2f1b9e6564dmr8645925ad.7.1796361865104; 
 Thu, 03 Dec 2026 21:24:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:17 +0000
Subject: [PATCH 6/6] hw/misc/bcm2835_thermal: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-6-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/bcm2835_thermal.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_thermal.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/bcm2835_thermal.c b/hw/misc/bcm2835_thermal.c
index 413c4179fe..8d170c4690 100644
--- a/hw/misc/bcm2835_thermal.c
+++ b/hw/misc/bcm2835_thermal.c
@@ -87,9 +87,9 @@ static const MemoryRegionOps bcm2835_thermal_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void bcm2835_thermal_reset(DeviceState *dev)
+static void bcm2835_thermal_hold_reset(Object *obj, ResetType type)
 {
-    Bcm2835ThermalState *s = BCM2835_THERMAL(dev);
+    Bcm2835ThermalState *s = BCM2835_THERMAL(obj);
 
     s->ctl = 0;
 }
@@ -116,9 +116,10 @@ static const VMStateDescription bcm2835_thermal_vmstate = {
 static void bcm2835_thermal_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = bcm2835_thermal_realize;
-    device_class_set_legacy_reset(dc, bcm2835_thermal_reset);
+    rc->phases.hold = bcm2835_thermal_hold_reset;
     dc->vmsd = &bcm2835_thermal_vmstate;
 }
 

-- 
2.53.0


