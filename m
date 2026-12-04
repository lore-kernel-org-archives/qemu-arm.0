Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CD0606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQKeUoKe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLeY-00033j-4T; Fri, 04 Dec 2026 00:16:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd7-00027J-4Q
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:45 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd5-0007MQ-92
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:44 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so396874b3a.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361281; x=1796966081; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/NDucNNY7pJipWsO76pU2nemqd9xLnH26udn5SCRuJc=;
 b=sQKeUoKesyhK471OacJzHniq+L+DxQFjHXposmt+kbIG/kRJYsXq8KCmsSoODAtmqk
 hG44I1Qr8NDec+ED+Y1/dJ+tY0X8igWNoLT1n3fxYfSyN41fC0VsrFDhjD08KfHd1IUO
 S8rDqgNbMZ4zPc0FnB2FVK0hkiI2mWpd1whyGZvVd0+Uqdb89aDUAAgBC9b9D7rhAOSj
 htxgDotsmwnE0oc8UWgVTuvB6x4HOV9/KcL1I+CH9H6gyJLN+fgbGZg+MNHQ/BOXyXyi
 iCBaVRMsWFiCEimQWAXmfJ7mSbMizmJA9rvBoluU+lbWZYqNgSRRgoMAVRMFgN7vIHrP
 1ywQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361281; x=1796966081;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/NDucNNY7pJipWsO76pU2nemqd9xLnH26udn5SCRuJc=;
 b=ldLaWozcBfCAWy4AtahOdCUHjuuIAXq/fokDJPAjruceHS/Q3a7S3Fk7DJOfskpXiW
 536ey/db5no4zV8zgTvWaYGwd3QzvKyU/vyZksW1uKk/4Wl6OFhFQu1NZkR/is6UkSoX
 vcKb9hrbjdG6sEJb+brGzWep/YpvdlBnGvBIGVTSQAH5X3dvzX0iAgYwCQjflf1rGp0P
 Q3zkkdQNm5W1V+H19p4iQ6Ms8mtplYINYOe0BofLfaZtSKtHzAW7xroThzoT73f3ZSIs
 4o/3sILKDAOJ5DKU/9M/2UNf1NC9GoDQW95zgk5393VjYEE3V+X6PQjoGt0qiZGJxwfz
 rktA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5pMD9dO+2BY6MsT/tJXSXXnufo17/1RcxDGSNQ+MWzi+RoeJ/I+C/DVeEDs4KTyCT+I+rIhseFw==@nongnu.org
X-Gm-Message-State: APuU4Z+UhAeGRipDS1YVGYKUbIh8aRch80gSdKqYw2ZHzLpTq8jah4ZY
 7KnPy3mOEgnbhw88ZXjSapad++7aJ7T92UQs8HwTjGo4Vp74Ww4RddW1
X-Gm-Gg: AZFdTZetZyEUs2LU9FOIZD7qOv/EQPzd3YcxFicp0MdCOGmZVDVD4HLp3xSDUcSBMqg
 qr08PBjTo1T9cEvRL0K/gLcFedZOJr4oYjVPDb47Pm3Oh7UW2ll670B/SBTONOvMxZ6tJqAeb9i
 fiA1YXLMf1/sMcvNdwpltLNSnboABumsDpKiaYwmoyIAOtVTmRvgP2KuKR9RDWk5Q3PCl9Gnc3k
 e2O2skBvsOP/EOK+hYDmPzTDpWqVUBQ2XwzXKgFhQEsZBPjs1g8/roLcub79WlVX53v8I0uW6+5
 XTa8cbGGa4SomP2jxC5bmA/4k8EkSyVbeOMiA7ig8msSLWLrSHfZgBIH/DQsNQnvZYQABd5jsWU
 9XE4YitL+8yOD8MhkUOUwSmWjSbea9kxnLrn6NQOiH7cS8+L8O5OJMESsDyrwOv6NxjwBQhFwSS
 ARARv5qqgT6N72Wzotcrv+oxs8H0P5Lf0ThKke/j0rZVha0VBk/H2yy/DtgNA+IVJVEnkgJg5YS
 rhUJmZ8HbtQzcso1Rku1zn3yPWFILjc8+4wATN9w6lsxYHryYouAhz8hpFz10xKxqj8IsYopHrA
 ja8xu7XShcodKiD6c1thoXb0u4wnWsJVUa6m5Yy6jhrkYCPgObntN+btH1/0CIdi7OdZhfNYBY1
 h5p9Qn+BOF/UbXOhZCMpw0v2BsGt5lYQupL3GpMkn4DuE3IInSgoQ
X-Received: by 2002:a17:90b:4ace:b0:3a4:7730:33dd with SMTP id
 98e67ed59e1d1-3b5e06a9140mr685283a91.58.1796361281416; 
 Thu, 03 Dec 2026 21:14:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:35 +0000
Subject: [PATCH 11/11] hw/misc/imx_rngc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-11-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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

Convert hw/misc/imx_rngc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx_rngc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx_rngc.c b/hw/misc/imx_rngc.c
index 9f49bbcc2e..07b30f0226 100644
--- a/hw/misc/imx_rngc.c
+++ b/hw/misc/imx_rngc.c
@@ -234,9 +234,9 @@ static void imx_rngc_realize(DeviceState *dev, Error **errp)
                                      &dev->mem_reentrancy_guard);
 }
 
-static void imx_rngc_reset(DeviceState *dev)
+static void imx_rngc_hold_reset(Object *obj, ResetType type)
 {
-    IMXRNGCState *s = IMX_RNGC(dev);
+    IMXRNGCState *s = IMX_RNGC(obj);
 
     imx_rngc_do_reset(s);
 }
@@ -257,9 +257,10 @@ static const VMStateDescription vmstate_imx_rngc = {
 static void imx_rngc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_rngc_realize;
-    device_class_set_legacy_reset(dc, imx_rngc_reset);
+    rc->phases.hold = imx_rngc_hold_reset;
     dc->desc = RNGC_NAME,
     dc->vmsd = &vmstate_imx_rngc;
 }

-- 
2.53.0


