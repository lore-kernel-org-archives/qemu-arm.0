Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D836606A333
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGCPHDTO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYfmk-0003gH-UM; Wed, 02 Dec 2026 03:33:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflg-0002fD-EZ
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:54 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflN-00025W-5t
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:33 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso5217744a12.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200348; x=1796805148; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JIVSy2dgyh1MBqvikYu7a2xQl+eQGyFeCKsX0qxNpUQ=;
 b=rGCPHDTOEIDPyEi/N6yxgbowxs8tEGYkYpKme39VWwMwGhOJ6Ul2M3WN6rapejVe7u
 Lbk+ccFEw1cPPzrgz8NkCDNmtEB2rZRA2GVyMng5wx5rf0vL02++k6R5w4fdRh6AnpsY
 t0v5k3WYhTUaAKJ/XelqiLikaOW6KoP8pJJCW9KffA0IBRnOT1Grer712CFwr8JyjxAY
 CxMetXqzauazao1jYlEtcg8EH+/ivtsxYomZf4uviw+Y9eKsFTE0O2OXxt8sMJIthMAG
 yEHkp0lDlHor7UcaMvYw1tFHemCc1E1JQhhSC0VEHmUzzN3mZl/ap4j7PMu+0S5xn5i3
 790Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200348; x=1796805148;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JIVSy2dgyh1MBqvikYu7a2xQl+eQGyFeCKsX0qxNpUQ=;
 b=XlHVGmFi1Jp3bwqo5G6nSk59x2komejBAvszudxPnpnhZSidR3prj59cXFc+62CKo9
 JAwa//YeBorPbz38t6p7AhotbncDeMh6l8GNwd6AryRHVCQ2EzfxYZV9UAWoDXZ97e5u
 xlZvclq5axDQZljQeqLWm2wGMWq5D3o2q3YX3Q3yFVrmkVcmo1sc5OkfgL5Ntk2ncDfK
 oliOUbITHpx6HYaNq4o5yK9HZe87CskNRQUEvRb0L5XQlhEAMu6A/F7aePnrpcyX+eCl
 INabNp9YCRaifLK43VAiEqFQYMhdd1YS9sDWaCKP/JbOXvLRtP4p5WVgK/6h2H29feWx
 hZxg==
X-Forwarded-Encrypted: i=1;
 AL+hErEEjbhat3k2HEVdpBUN9iSB8PMv2nNH8+mmhzccIh4Y+m7s/mDcVk3TP5q/hiQXIcx45M/bZhh+oA==@nongnu.org
X-Gm-Message-State: APuU4Z9QVesMfgkwfRBx3roKymY41VJZGTDwe2numav5Ci0JPoiigEhm
 Erb+Cmo3KYAaMA4V7+mrsP99QSOhwIb7fGOvx/1hSsQrT1EkmOFFccWG
X-Gm-Gg: AZFdTZd/TxlFtHVlpotzolClWBRyJZ2t+AQe20zTqWnt0v8zHAXWlkbNTeKU+EwUPCE
 K7fnNLVzkX+G103Ls5THob8JW3E8T2GfZV0SovyJsAgCwnnSZQtj2L5IVCihBqPTKOhiznaDGc4
 uMSRTqvimuoRN2n4DzDPSc1pV2HS8eGEu28GTmtsiqaophYJnPEaOFaMs96UUQZpZM0ZltkZ9ha
 ILhH/+74GKqO4bRBpokGJPUeGtq9iEnInmLRw2kZWXQeo4lJgXM+7dtM8VotEfwed1cLUePyu2A
 0jRuJ5Gwg3PFt8lBgK/cjT3gp9hDebdxCDyg2Uiwnt2KgTw+ebyUwr1W8EHxruBEDChrEeiiq5Q
 SVyVu/1TnBR+eqbD6K/gILGN9+HUrrzsbYIOL4zj/H63DpCnaIRACxOUL4gokZLGFscmA/oxaaE
 flwuaxXyAgcByZIjYBPTLhwfzSPbzn5qOU+pJGDt2PcB75erYuQ8YswQ5byUjEI+VpxGD2I6ElM
 CiHFKTHIlcpzQKYmbf4TyadOP2f44olQ13qNVHnENgGUiFLBt3IUvgLdblZ9v4E3cu5LMMbMVLw
 TAAg4ljtA3YEwqYhIbxHGvcZU9qSkjdJQigBqWMCbCzhOwzlsNS1l0fhcL8AHjC6xN7yqW7x/6j
 ZVsvXeERxZWRcuQ32nml4sGTIdsJSoH4=
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr14731132a91.59.1796200347792; 
 Wed, 02 Dec 2026 00:32:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:20 +0000
Subject: [PATCH 12/12] hw/gpio/sifive_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-12-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
sifive_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/sifive_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/sifive_gpio.c b/hw/gpio/sifive_gpio.c
index b7a5693..3b9e15a 100644
--- a/hw/gpio/sifive_gpio.c
+++ b/hw/gpio/sifive_gpio.c
@@ -297,9 +297,9 @@ static void sifive_gpio_set(void *opaque, int line, int value)
     update_state(s);
 }
 
-static void sifive_gpio_reset(DeviceState *dev)
+static void sifive_gpio_reset_hold(Object *obj, ResetType type)
 {
-    SIFIVEGPIOState *s = SIFIVE_GPIO(dev);
+    SIFIVEGPIOState *s = SIFIVE_GPIO(obj);
 
     s->value = 0;
     s->input_en = 0;
@@ -373,11 +373,12 @@ static void sifive_gpio_realize(DeviceState *dev, Error **errp)
 static void sifive_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, sifive_gpio_properties);
     dc->vmsd = &vmstate_sifive_gpio;
     dc->realize = sifive_gpio_realize;
-    device_class_set_legacy_reset(dc, sifive_gpio_reset);
+    rc->phases.hold = sifive_gpio_reset_hold;
     dc->desc = "SiFive GPIO";
 }
 

-- 
2.53.0


