Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E349606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9Y4cNu4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1y7-00058i-1p; Mon, 30 Nov 2026 09:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1w5-0004Ds-QS
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:56 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1w4-0006i6-8s
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:53 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso5983905b3a.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047251; x=1796652051; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mIvTdXUEsJRjaOEWr+LLS4jajRhKgvyZ4E4TMKSHE/U=;
 b=K9Y4cNu4YBregyNDdMjgcdEMkCNo0HXZyAPpGNjbjQJfaWUOpOJJBEol/fnkq5PPwD
 nUf8xRMhs+1DdE/sijtf2kFMasO/moOf+pAnjgUuYy2e/zkZstgSyKT7yOIMMNEOzwGf
 d7lU+A44m8MgnIRtbcCYLSeiFUN4CEGL13DqJR/weStgY6p1TZJ91Sww2UgbYV4ZYk8j
 Va7LL2f3qcfCVCn45ilUBpAg0ltcP8W7HyZLoQgX/fDVn5MISzX7a/oYk3BHZGS7ArIZ
 sGZKU5vhqEwjOp/jLw5J9eiUElAFioAVa9pkJlrxT1Li9P1SKAEiEAkgSkA9RGkv5C1k
 suQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047251; x=1796652051;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mIvTdXUEsJRjaOEWr+LLS4jajRhKgvyZ4E4TMKSHE/U=;
 b=rnToZinkSmMD0jZS/82+lEVlTY4gee5wHlafh02PkId9mQfPHuoZ4wwZMoVVZqr+FA
 FaTZK848U98zF+isyInKC7viH+bOABpoTrubEe5C/DOmFpYsPj41ys6uYLyAkjHrCDaX
 UXMTPfeVene7FPhTTbKMPFd0oNslZz0qzHziEeVPbZbtIAwCTet3rIwopCC7RP/MNo+7
 991nq5MEr8WPz3m9FhG6W1Xs2uDtawMMLPZwLhdO7kX1IneiAQ+ZQwPXSZZnp1oSnwV4
 n6ma7Mp4+cI+Db26s/qn0rc0I3lkPNKH6gejBpodGr7JApEIAE3tE9zL/ovdZTnV7eUf
 Cvvw==
X-Forwarded-Encrypted: i=1;
 AL+hErF3SPzEI8oaIbBSgg81OswepDp2QAsd7NpB+osRQt0b4Psz7A2VFKdGJ6nKqp+RPsf/Cgu0+uYVSA==@nongnu.org
X-Gm-Message-State: APuU4Z81V2ydW9OeG9vGnz8hTNTnFkoV9SFKUQOVUbYrYS+Fvaose6B4
 09c1+9OBsNkWYOYDzdwx9Jo/gwsFHwz4HrfwJIltg81uPK/3jZN9x8ag
X-Gm-Gg: AZFdTZf95yslAf0D9G8cE/PWZL4zAXZezPLmfowPoM042Ozdt84Y6jNGMAI4dN6vvr3
 Q7Ksn5d/vo2ouy4vpzOPrbqynGYVWSeCDIjh3w/S3fwii+wXjXNAC+gwDTbjelOraNPJCyOpbPf
 c+mCSxsgdg2UY9vTK1fsWPgl1zcI25CUQmEtrPK+Q6g3BJsHxYQO8tlKZzvbt//GZsNEggd07/d
 k7IYGYSxJ/0TPS0dzbboNZvZt/HdkBoKoqOjeMUFdrDgMB8r/6tARR8OZluVp5ayGY8IG1efydW
 t7hxIAvLnhxXKPxsziilXLgu5+eWpIdvN8TN7cMNSS/mWvuibr06jQyM6Pfd3+VptDpQc+nb2wy
 OsIxywSOMxUFyRpwNbowmX0KUJiI22bFJ9u0kpjsrlrw+zgPX+m/sum/5T1z3tVCWVurT9HL6eY
 KV1Mkba5LRmRAi+IHlQRuo/pTVdWz1at5Aj9MNGXiJ7tDTsO7xNxigLNnyOCsfstYGQYxQCEpwN
 1BS/P70GopD2wxVpJqEonV8/BAoaplHE5Sse0UZmcEWxRfIBALQbUeVU6f8Su2VsFonXQilWhZi
 P/9iyC/BaKyLSYBpxTxJ37nmJGv7T2C1EKH5f58K7aeL70Z9u9z+hatTCwojEJrT6GzY+t6fGlJ
 CTuausRh+RHTe89nKpomkWAH2vEkk45Y=
X-Received: by 2002:a05:6a20:4c13:b0:402:7d4f:4024 with SMTP id
 adf61e73a8af0-4027d4f45b0mr15609181637.24.1796047250693; 
 Mon, 30 Nov 2026 06:00:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:41 +0000
Subject: [PATCH 7/7] hw/i2c/ppc4xx_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-7-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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
ppc4xx_i2c_reset_hold().

Move the reset logic into ppc4xx_i2c_do_reset() so the soft-reset bit
handler does not invoke the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/ppc4xx_i2c.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/hw/i2c/ppc4xx_i2c.c b/hw/i2c/ppc4xx_i2c.c
index d38efd7..02c7e50 100644
--- a/hw/i2c/ppc4xx_i2c.c
+++ b/hw/i2c/ppc4xx_i2c.c
@@ -86,10 +86,8 @@ enum {
 #define IIC_DIRECTCNTL_MSDA (1 << 1)
 #define IIC_DIRECTCNTL_MSCL (1 << 0)
 
-static void ppc4xx_i2c_reset(DeviceState *s)
+static void ppc4xx_i2c_do_reset(PPC4xxI2CState *i2c)
 {
-    PPC4xxI2CState *i2c = PPC4xx_I2C(s);
-
     i2c->mdidx = -1;
     memset(i2c->mdata, 0, ARRAY_SIZE(i2c->mdata));
     /* [hl][ms]addr are not affected by reset */
@@ -104,6 +102,11 @@ static void ppc4xx_i2c_reset(DeviceState *s)
     i2c->directcntl = 0xf; /* all non-reserved bits set */
 }
 
+static void ppc4xx_i2c_reset_hold(Object *obj, ResetType type)
+{
+    ppc4xx_i2c_do_reset(PPC4xx_I2C(obj));
+}
+
 static uint64_t ppc4xx_i2c_readb(void *opaque, hwaddr addr, unsigned int size)
 {
     PPC4xxI2CState *i2c = PPC4xx_I2C(opaque);
@@ -308,7 +311,7 @@ static void ppc4xx_i2c_writeb(void *opaque, hwaddr addr, uint64_t value,
         i2c->xtcntlss &= ~(value & 0xf0);
         if (value & IIC_XTCNTLSS_SRST) {
             /* Is it actually a full reset? U-Boot sets some regs before */
-            ppc4xx_i2c_reset(DEVICE(i2c));
+            ppc4xx_i2c_do_reset(i2c);
             break;
         }
         break;
@@ -356,9 +359,9 @@ static void ppc4xx_i2c_init(Object *o)
 
 static void ppc4xx_i2c_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ppc4xx_i2c_reset);
+    rc->phases.hold = ppc4xx_i2c_reset_hold;
 }
 
 static const TypeInfo ppc4xx_i2c_type_info = {

-- 
2.53.0


