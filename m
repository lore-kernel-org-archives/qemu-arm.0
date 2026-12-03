Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FEB606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jra7owmo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyeb-0008Mn-HL; Wed, 02 Dec 2026 23:42:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeZ-0008Lo-Hz
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:42:43 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeX-0003dB-Q7
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:42:43 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f04f61282dso67097855ad.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272960; x=1796877760; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MI7Bmq+d60st2OQWVUXAzkDTD9tMAvyLLwJHy/x7I0I=;
 b=jra7owmoaLjnkhAAsKUjVjRd9ljFa7XviMRdaYyHSPNFFwH+r1NCYtE7cmjfDgAQPu
 SSUOttpz9gQ/6FEvorDN9+pwDlO98AJQn8HxYqvpWnNPdimZOzi3/kxKZOaHSSF1gLYX
 yNGEBJaC/JflHu3hpuclGD4WtbX/ll/4JS8kbrUHADi5ecn6QwjkJhmZK3zPlH1OkdKz
 kI69G5bSNwvGUxVXTrUNvpY/B6/Wi7bI4KJZmCUHx4k4DXOySOCOl8iFNMzfiWyVHaMi
 p3fatujRI9we7pa+dy0s92mn3C/ZleCTQyoNlTctM+GUEXhxz8xEBCAJXLWHkuj7/zsw
 Caaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272960; x=1796877760;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MI7Bmq+d60st2OQWVUXAzkDTD9tMAvyLLwJHy/x7I0I=;
 b=mnh0aXxdwlC5ibvm32bATOVJFE4fggmZfPjhCvj2KPmyhbp9FUtcFLeFaok1qHjcA+
 2VJeMtKrwsr4tcmGkN+zTX62dsBwoKPfVRx/+BUeU9w+muWRpAn9JlULxlyrNwwPWHWa
 204tKyY8XqooTLphjLZDITqQSh7K4MBIbVrVby/k/8YuFXccju2wbOIIXSaTIcjEX33s
 pf8ylJvCI9mG80wIZZ1Miw9hxd5xGc1ox2pdx2MHB6DzfWe3Bn/XdfZbr4C5Gwm5DzLi
 ge3OaGeAlMFKE4dYf9jOWCIvRTXSFOZZGADyANnUr0cFrnT/VvvOn1L8FTZ8N5ximW6f
 65iw==
X-Forwarded-Encrypted: i=1;
 AL+hErEEAmt4/f8P10tjEylHY4Usq2/7xPs3F/ZawFB0Chha2CWjdV1jAP/+133KgZx56ezdj9OGTKNDYg==@nongnu.org
X-Gm-Message-State: APuU4Z/DAhwB1RSHnp/t1b6Naqf2O2PxQbNqRJwe2yQTYvcJYCjHDebJ
 sRV9trDmBv/IRfhI2W+BoPqi5rgLKZ3c3yza4gaESbvSQmgDsYHR+qU0
X-Gm-Gg: AZFdTZeftdJ//GC3KJgZCyBRf3luSBRJHnGDMa581lTdVrsVB+SElFDmqVpdAPaBopW
 lC1nyZ3Dw7U068lGXoWo6SeonzOHcYNBURbY4sFmFtvACAaiez6pSz14Cmjx4QUVtf2Ys/EsmCm
 Z5tBlhPa7iITpjMXPW2hxWSBEMHgYLz5gnxMBqgm9+jS8P76eDZ8Le/ezoP2MjD5daxHd0P2Tzg
 CRFMfyQrIYlTcvhjLa9XbL18XA9l8Uht2fxHjkd/QNn9Ongf83pMkDTOXSipqxPhUHO5gbrP/OP
 cYhLXEo6I8s02PPH+TCXKem9FNQxLryDXuuOMXnn+ZeX00TAN5E1gEHbCA8OY+rBV++o5JvzWaX
 qwqFkdjlCuhiBd4UrPTiyITx1T/poaJHYZvd1wCar2/TaYt50LrDBoQwjEfXTs5ixJhDxDmNRpL
 FeuoOHIDWWh/sMKPFrNq0RhkUfAza9db0qZ0LPnHHNgt7EKsQOSn4HZsKRqhL4htFuPfj8CIuKP
 sMUY1xy8iy/pkEreZtdmkxUhb7mZPlacza1TqJADseMFOoVIkH+/Z8KJFbc+CXut1GRze0Cq1DU
 2Gfysb0gRMLn+Fzot+YNLD2rDQ1jtPJR6VDPkGRSK/4GI/CFktW0yXiluOKvUGJ3bwdd5oXDBPP
 im2E1HeBlY4U+cm7iZBT/C3C6W7sGHoo=
X-Received: by 2002:a17:903:2984:b0:2ef:f656:2db8 with SMTP id
 d9443c01a7336-2f03f1a49ccmr443492525ad.30.1796272960401; 
 Wed, 02 Dec 2026 20:42:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:42:37 +0000
Subject: [PATCH 2/3] hw/timer/digic-timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-special-v1-2-61187aacc811@gmail.com>
References: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
In-Reply-To: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/digic-timer.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/timer/digic-timer.c b/hw/timer/digic-timer.c
index 352132bf21..2ed351635e 100644
--- a/hw/timer/digic-timer.c
+++ b/hw/timer/digic-timer.c
@@ -47,9 +47,9 @@ static const VMStateDescription vmstate_digic_timer = {
     }
 };
 
-static void digic_timer_reset(DeviceState *dev)
+static void digic_timer_hold_reset(Object *obj, ResetType type)
 {
-    DigicTimerState *s = DIGIC_TIMER(dev);
+    DigicTimerState *s = DIGIC_TIMER(obj);
 
     ptimer_transaction_begin(s->ptimer);
     ptimer_stop(s->ptimer);
@@ -90,7 +90,7 @@ static void digic_timer_write(void *opaque, hwaddr offset,
     switch (offset) {
     case DIGIC_TIMER_CONTROL:
         if (value & DIGIC_TIMER_CONTROL_RST) {
-            digic_timer_reset((DeviceState *)s);
+            device_cold_reset(DEVICE(s));
             break;
         }
 
@@ -164,8 +164,9 @@ static void digic_timer_finalize(Object *obj)
 static void digic_timer_class_init(ObjectClass *klass, const void *class_data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, digic_timer_reset);
+    rc->phases.hold = digic_timer_hold_reset;
     dc->vmsd = &vmstate_digic_timer;
 }
 

-- 
2.53.0


