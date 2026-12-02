Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB717606A32C
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cc/U7/L6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYfmt-0003x0-J2; Wed, 02 Dec 2026 03:34:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflg-0002fN-Ob
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:54 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-00021j-Bz
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:31 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso6464854a12.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200347; x=1796805147; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWco65YTNfcCFjzeCO6QhuwjGYUEXYU9OjOowMP1ObQ=;
 b=cc/U7/L6wmODn+j2oLqf0nPMS1wxQAJjw28SZGnUDubKqpQShQb1JRZVTnQXkzsTC5
 jWVWpwYg//iDLDL+hd8WugzMmfBnNivLLOs1GuuHrkNtzQ0+NZuyIuR4EG8fA1uD9S9G
 zSK6dTdhWRtVThnhPyN1dNJgs1NPYNBTTdvAkLWaXz70H8YDndhUbyFjxBinYo6DF17L
 OwqHVcaS1kUNk3M4Db5ltDQdeN5WZjvuESR1gQTc1ktI0UDZ1TD4V+XetJUl4Wu0hWP6
 KCYbXJ0XC2WvBJ/RZlRaS6/K6/aeEy+Hy+PpvPy2+pzcRoi6V3Z5WCGj4FkEDu/+PjA/
 XDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200347; x=1796805147;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uWco65YTNfcCFjzeCO6QhuwjGYUEXYU9OjOowMP1ObQ=;
 b=uImd5vsWUOPjf96Dorw05N2wNrKKNO8qdud531vixx8n4Aqmh5XAiZ3qxctkLyLHsJ
 pvcpedmiLer5Wmabe4uwUfY3HYFi8Yq1OgUiS/m51woeJsQ6TmiCPdxRBGBf1kcN8r5O
 Gu5khTIOAxd5aT8ABmCtyu6iL9ce/G1xsuQJ0vOwi6bvvOEfdyel8k0S5tY+p0raVrAb
 M94KbbPB7zQHgjCGgZK+nKAZZNncqSR+VzcouUvzOgti+spawRGDr5R92+lCOwnyeBa+
 OCMAEoJ/7wV6mHFndfrxkwFk84mpp2KmB1ZAx7vR/7zY9dOV8gSnqgv10tbdc4oRix9/
 I67A==
X-Forwarded-Encrypted: i=1;
 AL+hErEqMR+IUTzjpoGzG1vNy6mHIYfIkiEfSUK9kI0rb+ghVPM7KtGFLR9httJ6e1HKfC6PGNKycqCPFA==@nongnu.org
X-Gm-Message-State: APuU4Z/ljb6UkYRJRv29lsv76QLrYlyXt56yLkhWviaQfb1ruKeGTYtb
 /xKHeiPifLcs72/zh4pAH8gAncAW+p12HnmzqJi37ROEJDtJNqaSPyaM
X-Gm-Gg: AZFdTZdlUcpPZeDWKF88xrR5S5fYnRxnY3su9UVltbDCUVT+7LuvYTIZD7LFPLf/0UP
 fhGLG8Qa+VaqQx7J9THfoXuZQbf9WZ0pSjgQwplUcrowr7JAo9t3EaD0D+L0lNqrarX8S+tvasx
 1jigi9OhoXxACb3d1TELudaWYH5qBpnyvMs6R59YV4zxjb4Nb4pegl3I6ZP3DhD92UqEUv3jgXH
 u2OE2WyKScw+YPrAYCb6irD+wodf8L5JLgUnQq/qSLC5HvxMzpJKbi0zNF41UQVnevdSGDGY+EF
 vW2TPsMfhq/gDQuIxQfZ5SpfwLTIlI1m7qcWZYRsqwXzcZcciAof/jnlgrOciuxJMBBzQO3XhKa
 tYqTWCUmA89VrPZsCrjegtYK1EBJzhTQyERgZ9cXquKPakRphdfSnNhK2IBRpXJ6mTMI/9TSu6s
 YzkWjTgPEcq3YPIUds00JTAnqh8qDBF4U3r72OKdxMAhondTv0zk5IhRmefkTcMlJQwAhbVhYqE
 ErKIOfV1hExNuAyq4HqumK39YyQDlEo6tklpjF+sdPhQqBrEU+YvOHpUfaRNELHQHe7pZRyVMyh
 7Lq1BnjhMTRT41Ri2pwnTUvncjWXjfeISChOvPqMQy8kuMjsCKEbvS2n0gMGw85F8Q02/P6pSvs
 Vai5Y0rCAWJOe1nyvEerIR20PIdS0Wzk=
X-Received: by 2002:a17:90b:3d92:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b41c9b2de6mr36191633a91.64.1796200346749; 
 Wed, 02 Dec 2026 00:32:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:19 +0000
Subject: [PATCH 11/12] hw/gpio/pcf8574: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-11-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52f.google.com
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
pcf8574_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/pcf8574.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/pcf8574.c b/hw/gpio/pcf8574.c
index f871f1e..ee1798b 100644
--- a/hw/gpio/pcf8574.c
+++ b/hw/gpio/pcf8574.c
@@ -47,9 +47,9 @@ struct PCF8574State {
     qemu_irq intrq;      /* External irq request */
 };
 
-static void pcf8574_reset(DeviceState *dev)
+static void pcf8574_reset_hold(Object *obj, ResetType type)
 {
-    PCF8574State *s = PCF8574(dev);
+    PCF8574State *s = PCF8574(obj);
     s->lastrq = MAKE_64BIT_MASK(0, PORTS_COUNT);
     s->input  = MAKE_64BIT_MASK(0, PORTS_COUNT);
     s->output = MAKE_64BIT_MASK(0, PORTS_COUNT);
@@ -142,11 +142,12 @@ static void pcf8574_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass   *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k  = I2C_SLAVE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->recv     = pcf8574_rx;
     k->send     = pcf8574_tx;
     dc->realize = pcf8574_realize;
-    device_class_set_legacy_reset(dc, pcf8574_reset);
+    rc->phases.hold = pcf8574_reset_hold;
     dc->vmsd    = &vmstate_pcf8574;
 }
 

-- 
2.53.0


