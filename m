Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840A4606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSVwTM31
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYys4-0006uc-Fx; Wed, 02 Dec 2026 23:56:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006MG-QN
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006mP-Dj
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:51 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b66d1a08ccso9630539b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273730; x=1796878530; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bf1dO/1SwlhCes9TPjp/rJ1VEIKhWWIg2kFs0o76qOg=;
 b=PSVwTM31TXlAanZ3554l42OS6L4vmFQf4k9bc6iCpopQPZNelo7RJ/Ln1myfE8hFxe
 bOKBrI0gv3WUoWjgcMfovXAKjF2X3T/x6UM9vKW2BpTsz89B11F81sAdoDTIhfnaMpR9
 wcixG5iPNzIR4GSZefZDgVTEhZVKYwxJaxboa/6i/PWerZ3ZbKWLHcKamIBfrc8N81L0
 ztR14aqBJCyM5XJPlOxVK7vMho1jBVV75vtEyTCVHeKKCngh6X7d/fn5cZfeIJ/nPkOb
 EEDRODlnwNBobJtC2ZEA93r3sIcxZFmm0s7h0KuMy8KmR6o6csrhXgzz3tL1i4uajEyv
 At6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273730; x=1796878530;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bf1dO/1SwlhCes9TPjp/rJ1VEIKhWWIg2kFs0o76qOg=;
 b=01AXgGtx22iZ80l17DvKD4yJuaGWWveM4w15EptN+SCPZyTD0i+CeO5y7VCBxNzQOp
 2wXIXgZp+QcEvwpZBXfxUzItdumCG9jjjYPkON735FWcd4wxNf3RIoxgUuuJInf32ScF
 vJVGuqoYYPB4MrI2kLTPHnXJRfocgq78wDLmQuPUuMyFyYzL3VIDylSiKAALAOkmjpcx
 QpTQ5WYbMW/BPikoY2Qeqf6wuk1pWr/Arp026b2/8EJONTn5vRGAOoHPVLKuXAqTVKUQ
 Wgow+fwxK5G5hjlmNy+xbiqfHGZnrycgd9rStCCT5SaXneIpfWzc7LP0dyOfg3dhZieE
 j4NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEflp3P3K1vVWkljR6OJGCCbd79foXJkl7wi1hOenAG1YSS2VAkm99Y7LxajAJ2xYu3J/0mR86VyA==@nongnu.org
X-Gm-Message-State: APuU4Z9YFSIX9Nfgu8nl9MeUW0BVsvINLHZgsG4tCnSL+V9iveXA+3I6
 yLmhn5hUchItv710exESBpvsadi7K+vriCPx+eG/4hwrP0r0QrcpnvA6
X-Gm-Gg: AZFdTZfNEh1rFwVXpANuDnyDal4LuYpZTD8758xFBptobL2mLWKoUcOr/aVo+332Pp9
 FQI3IiMZ8t09l8i7C5kfS4KDK7pigmSeJgWmgnxqb5Svw9hCBLvxhXYlzvav6Zb/jX/aA+iYxuP
 JaLpJSTH0r0E7XdOaBV/ciFv8+eNp9EPamuEPs0v1S8xRN17kHQxDdev2vNP538mV+mNN6CyibP
 CFIk71H+v95rkiCXitYI93PttXJulPKOPQ29FJwdtT80sTmEZi4YhBNqUsib2R2HhDWzIAJ07O2
 i7CfR0qcv98TtmFyyHSfmvYB2H/5WtkprnGYfSsQM0FfJtCXsyxZxFZNwpMP0E0plpLGi234/BV
 rj+2d5xqh6Anw1G6UNrVyVQBCroD8/7fF6AHbyQibfTfRGu19zQBftKv34Gjr8pHWf02iSrleIr
 RhZmww2kjC/4atMr5V8oQ08Umyij1dcotYsWR+kWPBXwu+00DBqX2u1k4dESnczvctsKejAjuFF
 smVkZRqM+TZZk2/TOWX2MFpk3qrTbaN7IaZ2gje2K35lF5lFbWqgtbcbEr5bn6boBFvR/w42E8r
 GuEfYRU9Zkk/wLFEb5Dr0XwTYC+XHgMDaa5iMBCyHGWCJJ4YonBYVg+NDiuea4cnaBZ72ofalf8
 w/9Ubu51+cDFVZER/ojMVrXq6wb/pOCQ=
X-Received: by 2002:aa7:9303:0:b0:879:2a08:99bb with SMTP id
 d2e1a72fcca58-8c87d31d3bbmr42893150b3a.56.1796273729702; 
 Wed, 02 Dec 2026 20:55:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:25 +0000
Subject: [PATCH 04/13] hw/timer/cmsdk-apb-timer: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-4-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert cmsdk-apb-timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/cmsdk-apb-timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/cmsdk-apb-timer.c b/hw/timer/cmsdk-apb-timer.c
index 4717cec046..ff87f499d6 100644
--- a/hw/timer/cmsdk-apb-timer.c
+++ b/hw/timer/cmsdk-apb-timer.c
@@ -190,9 +190,9 @@ static void cmsdk_apb_timer_tick(void *opaque)
     }
 }
 
-static void cmsdk_apb_timer_reset(DeviceState *dev)
+static void cmsdk_apb_timer_hold_reset(Object *obj, ResetType type)
 {
-    CMSDKAPBTimer *s = CMSDK_APB_TIMER(dev);
+    CMSDKAPBTimer *s = CMSDK_APB_TIMER(obj);
 
     trace_cmsdk_apb_timer_reset();
     s->ctrl = 0;
@@ -264,10 +264,11 @@ static const VMStateDescription cmsdk_apb_timer_vmstate = {
 static void cmsdk_apb_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cmsdk_apb_timer_realize;
     dc->vmsd = &cmsdk_apb_timer_vmstate;
-    device_class_set_legacy_reset(dc, cmsdk_apb_timer_reset);
+    rc->phases.hold = cmsdk_apb_timer_hold_reset;
 }
 
 static const TypeInfo cmsdk_apb_timer_info = {

-- 
2.53.0


