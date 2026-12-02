Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0F1606A333
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wz+ut19s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYfmo-0003ld-B5; Wed, 02 Dec 2026 03:33:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflO-0002b5-CD
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:33 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0001me-LT
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:29 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso2484410a91.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200343; x=1796805143; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/jPBNd4JVVJngQbODBtV6rrSo1kbD/tCN6uPwkjRasE=;
 b=wz+ut19sLhFtesnMMbfMSBxJmpp/SO1hj3TreY8YqmMS+xSKCr56KYyIUOZpcgZiDj
 wTj4jLicN1odkuuTlKkxJ2wt4WMPky8Ibfzc8nlfJAC1dgHQ6x34UuQ1Jj09i2bkXmrS
 IeUqN41bn9oyeVt2b7W8SD98kvCNTvWCFwdh6KSMpXX2gL3sXs/1qd18VXfA6cgFWxj6
 GfRK+99v/0DakV3dwzF/nrhFRYyfRzWzcfYYVpkH2zdD2+mtn8KoUTRf1s/zyWmPKyxd
 YDsqPT2EN6vB1oMHSXerYcwIzG0fBBF6XsDEEC2d72foWrE496B0Qe9eaBy08tJUx9Lr
 lc6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200343; x=1796805143;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/jPBNd4JVVJngQbODBtV6rrSo1kbD/tCN6uPwkjRasE=;
 b=vn0J8qvhj9iBQv2qmcAhICTyv4Tj2I0U3M7l9gBgg9fFoEgss6f5ffOvBbxJD4WVBM
 zT1nEbZj/o0ogHHeYzCUPOKjd2ig9PKiMbHiegxtAmgGip2iqo8jnkt+MzRGAXd2B1tX
 USD9G6G2sgzwvKqMbAqCWaXhe2q4geH8fAZJr/TEOj9FHULFm8E7PNekpTUWgd6wvS9W
 rXROkrrhAQOxQpMvTft0UBYBWigpWDBe457VS41PRUVoxhwloN3p6CKHlWhIiJyY8tEp
 XOdlw7kDqm/QnBi8N1S3IntLy4cS+U9y6FcBJ2B5A17SOi6LPCcNqLcU6gZSVKmdn8aw
 i6tw==
X-Forwarded-Encrypted: i=1;
 AL+hErHAP0nLBlgs2FrvV061gV+8FXcR8FhnYEB6APXnYc2QJI0jQSAXIo4wNWK9ItkKw/Ar+4wUG8JXlA==@nongnu.org
X-Gm-Message-State: APuU4Z9EiHdT4oexCzsZlc1OmHscZrWxk3o/1VkhwUqBVYMja9EehKYC
 vieP7v/zA36GwMFg4WQPPQKOfIGhN4/u4E3VeT9tAjmfDviooRD2r7bt
X-Gm-Gg: AZFdTZdw1s0H9FDLiyCtVpzHKW5FxEMrDLqGHzZU731DknLk6FxO46/ZqAe8PpxXiLs
 DNYZMlpt/2zgrz2jIgQCxE6tuqP70nk1g9K4JQZagSgteEIPggIl/SEsPxsIEuE0M6gO/qLpemr
 l11HZ4Lo53khwQzDmoOxpmzULke+A8Vp7sjVccbatVp1NaJsxfPSITTPkJBJs+9zrCehnK15mGq
 WH5KK07ElaX4VjUz5s78+ouoOWeXgucu0CJH/gUuv8yvd4ZRAIZrKMv4vB664GpoJSMtpLqxIbk
 j8y4yGVwtzO6yisy9mfdvMXSvVsrFH9YbbczKcS020aMNZ/fNS5HkZgX39Dy7XRyWR/wdrMYySS
 kE/tm7N9QurG1us7wMO6oXgETCnQzSax+brn1oEeKM+5ZmFxxk5RIOYjIlhmNb+DCVFvmPgLaXY
 AM07sUk4WOUhqV0KsN0VDUvJfYJdphDWL++NfuKv7EtiJtW7W7g3VqmDjLSbQaoNldpzJUyDb5h
 uYaJeZrRvVbtoGpqw5CdmQEZI8/icKlBWmhzN10sfGK06sBOLsrGfyATqr5fUyVrQRV9XUo9c9t
 +RIHZeRzC+ljznMzu07cdPOWc50pf53z/4cPSWJW3fvJn1LhSmz2SXgrhR6WvT7argECz50iB85
 wUTsJu82XParJV8/psv9tsPJffg879ZaE
X-Received: by 2002:a17:90a:e70f:b0:3b3:c8dc:a109 with SMTP id
 98e67ed59e1d1-3b41c7abf75mr37292908a91.6.1796200342629; 
 Wed, 02 Dec 2026 00:32:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:15 +0000
Subject: [PATCH 07/12] hw/gpio/mpc8xxx: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-7-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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
mpc8xxx_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/mpc8xxx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/mpc8xxx.c b/hw/gpio/mpc8xxx.c
index 2e88232..e78eaca 100644
--- a/hw/gpio/mpc8xxx.c
+++ b/hw/gpio/mpc8xxx.c
@@ -146,9 +146,9 @@ static void mpc8xxx_gpio_write(void *opaque, hwaddr offset,
     mpc8xxx_gpio_update(s);
 }
 
-static void mpc8xxx_gpio_reset(DeviceState *dev)
+static void mpc8xxx_gpio_reset_hold(Object *obj, ResetType type)
 {
-    MPC8XXXGPIOState *s = MPC8XXX_GPIO(dev);
+    MPC8XXXGPIOState *s = MPC8XXX_GPIO(obj);
 
     s->dir = 0;
     s->odr = 0;
@@ -202,9 +202,10 @@ static void mpc8xxx_gpio_initfn(Object *obj)
 static void mpc8xxx_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_mpc8xxx_gpio;
-    device_class_set_legacy_reset(dc, mpc8xxx_gpio_reset);
+    rc->phases.hold = mpc8xxx_gpio_reset_hold;
 }
 
 static const TypeInfo mpc8xxx_gpio_types[] = {

-- 
2.53.0


