Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86941606A682
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSQ3blTy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLWr-0004mn-W9; Fri, 04 Dec 2026 00:08:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWO-0004ez-QO
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:50 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWB-0002Dv-02
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:38 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so238022b3a.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360853; x=1796965653; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZfzClSxpW5nTx0sLS1823kLis/Ed+s+ueljRGBeL5lM=;
 b=zSQ3blTyBHJe4kN58WlAVw84XfvIfelOcjfwn1/UbSEpj3VSkrZ1HOMH8NJQUAvhwx
 vCcyDTx1B0gp+aA5zn1b2J8whWNbcaN4icL2EEimhnxrT1HKFoSELQLi03Q+yQafvMT5
 bgzX7TyquWaBI3Qt1gMPC+dm2poeR2l+jOUY0JIN4z+8Ax0nsfm188YmX3pXdw9JoFHg
 eIMoJCswq5yMioZRupp7ZQJft9Qobjg5Mm6jNoL++CA204qWBxH1gkLqV6udDBCIYZdR
 rkmXlTKiy/SWGZ8/wIRhn0Ks5TntBP3t7UpbzWgM6jrCLxkb8lgpp4qVqATvxSOaCfq8
 HuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360853; x=1796965653;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZfzClSxpW5nTx0sLS1823kLis/Ed+s+ueljRGBeL5lM=;
 b=AENKdrdRw3fYrmWmTAxChVvdJm7XZ5cZCfTsbO8Ym6VIrdtw9BfOsteXD0bQH3PSem
 kr+81TIRgp+RMK2jKmRGQX5qJqBJV6wq0rKCwc/cDz41QwaIhuMtakcVtSEfZZLTj4AG
 wq7/S2C+Dw6fb7o9qhgsI+21Oxy+P8eDmEwm6LB34mgliAh4b4u26shrkCoyhZMz+jWt
 4tD2L3b4w17f1TI1Y3S711+zxgeVfli8xGBEWPu+3Yx47Y7d5ieFDYRNXQ2rM0UAIica
 Srs4VLopE9i1+OO8aBEerhpGQ5IOGgYwT+z8tuySXVDsBFY1G+d1NRJTyo8c7RctenhE
 I9Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErH4mUjGflDysPH/8PcZwp/kfiqPmWN2J5ZHyePDOUHT4tKEGjpB3qC/TvEIhyDi4SQcYrBoZut7Lg==@nongnu.org
X-Gm-Message-State: APuU4Z8b26Ttin3Is0rrXO49nKJnNqfTrvJOMespL5DYB/NVQAbsybJ7
 VjsdUzX/+ga3ZCDR6XYDF3aiR2KuP/c02ZVW9XOJtfa72zu/sEuzsFPsB5yrhfjT7CQ=
X-Gm-Gg: AZFdTZdzlVTQvQU4fsIq+e4J3irPn5cLfdhabYq1+mpZam0bbBxOEQmZ8oXMy5JY8ki
 17juRpg6njiV/4JWqAp4l57mMWCkTcHoFPFeCQxjJWSK6qJoyflneLPwbCZ3CS2PfYrybmMyvXw
 Z5ccXM3deKf8Tkj8FcohG7PQRBotlYTUrbZmKa0YYSVjv4vFl+TZWUGP/QvMNmMXsplF6+3LYXm
 ciWZlYCtUBgmsZoNf+l8w4XNVIC3w4TfEBdV86vmlqEFECaD7uNCUTEv2rnJj69M2tP+4FdmXtl
 3hw/9NvnQ/0Ov4uRkMWzttQfSS0GyaMiOubB//0ZVHI846tElBgztiBK83lMyhXrecgH1rx4a7u
 Im6dOj2k6I2g7PJVphcbH0kfnwwMv3kdVDzLT0bzrzG0+Y8Nkq7wAK7ZCzHKpfWeHL/oK4XBDh1
 ARmkRTDSkGBz5PHfaSDqOWbfTEiHgT0TPtTXgA1fT5gooZ5Cboot367NddjyB+gFQHF2nOhnGZM
 eGLCteNnGIPvy077qc5cm69nbTZvD0aLkfpJrWzQod6nKpZJlDnS0STsM+Ynq7Y7qNbQXrbcwmO
 Tn6H+AZ/7YcLfv9HCV21nOBElZyC3KevrIaaP1urdZDkPyKN3bPUv5LzCI6f8P/EWb7aVOJihRi
 ygwkRxr9nxzoeGvr9HG0v5zCTC/4Zrq0=
X-Received: by 2002:a17:90b:224e:b0:3b4:393:452a with SMTP id
 98e67ed59e1d1-3b5e063ebc6mr633735a91.23.1796360853523; 
 Thu, 03 Dec 2026 21:07:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:28 +0000
Subject: [PATCH 03/13] hw/misc/arm_sysctl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-3-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/arm_sysctl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/arm_sysctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/arm_sysctl.c b/hw/misc/arm_sysctl.c
index ebc95b9bb5..b70995c13b 100644
--- a/hw/misc/arm_sysctl.c
+++ b/hw/misc/arm_sysctl.c
@@ -93,9 +93,9 @@ static int board_id(arm_sysctl_state *s)
     return (s->sys_id >> 16) & 0xfff;
 }
 
-static void arm_sysctl_reset(DeviceState *d)
+static void arm_sysctl_hold_reset(Object *obj, ResetType type)
 {
-    arm_sysctl_state *s = ARM_SYSCTL(d);
+    arm_sysctl_state *s = ARM_SYSCTL(obj);
     int i;
 
     s->leds = 0;
@@ -635,9 +635,10 @@ static const Property arm_sysctl_properties[] = {
 static void arm_sysctl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = arm_sysctl_realize;
-    device_class_set_legacy_reset(dc, arm_sysctl_reset);
+    rc->phases.hold = arm_sysctl_hold_reset;
     dc->vmsd = &vmstate_arm_sysctl;
     device_class_set_props(dc, arm_sysctl_properties);
 }

-- 
2.53.0


