Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A94F606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrBMZV1l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY35e-00048M-54; Mon, 30 Nov 2026 10:14:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35T-00041w-GZ
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:40 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Q-0004Aj-4P
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:38 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso5201359a12.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051675; x=1796656475; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A1HtSTzRf0gklEkyxF5KgQyOgqtIazwFjKVpMQcjqG8=;
 b=FrBMZV1lj06su4tPtAI17h4LMbXayYc68ymhoCcfM/c6flLaFWb0MK3WUJLCkBKe6j
 0nb02R78ESsIQsSjatve7wTbFwjsf7jIu5HiIAgMS83r7nwKsyEF3Ccv+phs9urCF9UF
 SJAhEUq+y9Px8rltQP16nKIWGscyOKKWt1XnNPE0GRQbun6wMKoHJjzO78CVdK4pxM3I
 Uf4lwmIfCXiUZAXo+0+MFH/ksSDB0V3xFWdsoFyBSvZfjRWLtRdXXPtxgDp02Q08ffQd
 0S8MQ/pcWD86gT+UCmViIR9e8Vy6mI6LBd9SiH3/7y2GrCuu8DnLwZR+zcjYiwpbLuZl
 8qEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051675; x=1796656475;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A1HtSTzRf0gklEkyxF5KgQyOgqtIazwFjKVpMQcjqG8=;
 b=X0iZ7o+kUrbuK9pDrarCdgrNFsjek0FqLl3XuiL6ZP5wgrwSASWuf/RMfI6LTB6baj
 Gk0jU+QAbRu+G2/gJAm8t/4W+joVqbpaQvsG9dFIEYrnRbmGix5YXUgPLgI4lKikDKC9
 XwhBTD9g2F42RPZdDoBQu+a9QOOU7p1JObm7ySOq6mQq3JM4nIqAvzadX4ZHqFEaAsjK
 sRRwfRUQC+Zh+dqt8Or5iVGeZ8Hh6XEfS0r75Pg/kLlEk2tzFW+A20yg5gvP8o+dVGAR
 /gQtZDBJ5fguJVup2EJEN0v9lOyNeoN2eB+lpLsOfYhbdM59v+hVzVFuOzpaDZUBmYn5
 TwGg==
X-Forwarded-Encrypted: i=1;
 AL+hErHKFK8ODjM+vOqcT3G7JUEhFB+EqsuV4ph3E4xh7HV7zr5V0fmxR5T7MjHFFWh24p+DGB2xd7WIWA==@nongnu.org
X-Gm-Message-State: APuU4Z/f2XYxfG7Ui1BO/RVDXwIrXs4U04WguSricP+hF93MKTrRddPi
 hn46etuQePgNzhp+bxKhaJjdIcrRwr1hz2zwmlSYNRuDw1zs2GH9y2t8
X-Gm-Gg: AZFdTZebm3o688B89S0DMCKmNDqNIa2tSjYMj5upSOgSi4FOzeR29AXfG3ReZS3z/x6
 bYZ3UmobP8nabhMQYcUiCobaVhKAOgYa1yJ6bvx0OtEy7XAXHZyBWzq44hcRvQWv3BZRchu7hZf
 Vy8vSbaW3sbxuVx/jeAOIvcabjliX9dzfI6ET1z3Eh4YbdX0cM2RPbG5jma5b3b7vdyHnOV7f7z
 QsAU2h54Bsc14JBFbZjIDHm3JMgfvUVCOh5ZVfPlahho8utvacEyaTsJVDtkVfR4W2HcBUJWUtx
 2+/4oY0bbroGkhyN12cy017/PzP4YJIcI9dZ+r6ZdwC6Oy78t0YY6ITuxI9kkbziRR40h8C04tw
 mARFA/c+/OXvutADuOIUvQ95Wh/80w8xgiiv/xD5oR9BWTwbPya3XabrlQvj4kuXfgEPfjrZco1
 W/nAHt8bhEIcJhJ1gF4y4/YolQdhhPGEw35y/AryX5Uow03qBAGMB/QiLvsErJ/ezsS/h8z4n2c
 eUAYJyYsL1olPT0jk/mrwd7tR3p+GLMGQ4KYTSmQEhgKLMM4xsJjSJXMS7ow4yy+hpmozz3uPQS
 QXbB4lgsCmzwRsPhbBdMcdRelR7/mDAJdFWTg++/BYoVO9rYsHDuwl2z12CI3R418gQe8Fc/MTr
 E2/3dJIZWAE7nYNMP/CyT+1sjNcuGLx2+87uRVVXCT08yjrs4Fq9z
X-Received: by 2002:a17:90b:3f0f:b0:3b3:ba43:54bf with SMTP id
 98e67ed59e1d1-3b41c925a7amr42284001a91.27.1796051674329; 
 Mon, 30 Nov 2026 07:14:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:02 +0000
Subject: [PATCH v2 1/8] hw/sd/allwinner-sdhost: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-1-865a72f1ec6f@gmail.com>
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
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
allwinner_sdhost_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/allwinner-sdhost.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/allwinner-sdhost.c b/hw/sd/allwinner-sdhost.c
index 87bb7df..2becd08 100644
--- a/hw/sd/allwinner-sdhost.c
+++ b/hw/sd/allwinner-sdhost.c
@@ -835,9 +835,9 @@ static void allwinner_sdhost_realize(DeviceState *dev, Error **errp)
     address_space_init(&s->dma_as, s->dma_mr, "sdhost-dma");
 }
 
-static void allwinner_sdhost_reset(DeviceState *dev)
+static void allwinner_sdhost_reset_hold(Object *obj, ResetType type)
 {
-    AwSdHostState *s = AW_SDHOST(dev);
+    AwSdHostState *s = AW_SDHOST(obj);
     AwSdHostClass *sc = AW_SDHOST_GET_CLASS(s);
 
     s->global_ctl = REG_SD_GCTL_RST;
@@ -896,8 +896,9 @@ static void allwinner_sdhost_bus_class_init(ObjectClass *klass,
 static void allwinner_sdhost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sdhost_reset);
+    rc->phases.hold = allwinner_sdhost_reset_hold;
     dc->vmsd = &vmstate_allwinner_sdhost;
     dc->realize = allwinner_sdhost_realize;
     device_class_set_props(dc, allwinner_sdhost_properties);

-- 
2.53.0


