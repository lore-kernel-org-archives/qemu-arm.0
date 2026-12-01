Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB83606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 19:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9EljgNM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYTRZ-0004Nu-He; Tue, 01 Dec 2026 14:23:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ2-0003b8-7k
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:38 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ0-0003nJ-0W
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:37 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b567ae3c66so1632986a91.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 11:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152894; x=1796757694; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sk2SeeaoiF6JEW5oRaCiTbmRiNFaEitKs0itOYUUv8M=;
 b=L9EljgNMYqSLvLUVyImI6tqoGlejEYeMFKddsXAOayu5YUByW8josDalS5Mvl8YvbP
 p1zU/4gaLpmtiHvKVC53bBN5g9h8YQYRgYYaNI5lm1BSgGvfvLp02d9jeHJr0nkV1mPI
 tIhF3egUl+efotPEso4ZQr1FMH2Dz5X3kahWjct04iC6c/wsxJtSy922a0KlvocVXHTf
 xzfAKjAQLV5osFivicSFXSN5xn6wABuvncF876CqOFg1qb9TLhxh4n/Td0D6doa+ykiB
 o0uAQWScImtT9AhhCxHvPjAMOKLX2GmQ43DZWBrKMfty55FoFKcvBsVC5fNSGAdVmo3H
 g04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152894; x=1796757694;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sk2SeeaoiF6JEW5oRaCiTbmRiNFaEitKs0itOYUUv8M=;
 b=HMw21n2vfV3PYjFO9LTBFZzmcoB1KzRHoJp/2phodeUdgk9U1RRBDQyE7/gs/g165R
 xwS2pXlt+Zluc84xOUkhdu3IxhnzeXkQyOr+Oh/1x3D34kL42tJ+ukgAem48MJwhPQpf
 hLjydbSoUKvEjm9+cZl3pZAcOMd6Sb192wwkAGnQH36LrcfMibHmN1KlvZqtqxwFe5Jq
 6bViScnH9r3DVT66XETmg5BnalNCulWzGdor52XK7RxyD6ZkYePaaKYuRNM6iYK8inSV
 /eMo8H2tZyUDysgCnr2537iVbgvS2HFcuFT4lb7oMSXq2auncq0z1EzxPmNrWDq5yarS
 VIxA==
X-Forwarded-Encrypted: i=1;
 AL+hErExvSb+rqOvSEedcX/ALfc8KyesLl/R9hVTg5WktEi8NAeW52Zd6yNrsJD6YWAzwDcXlEnJv9x8LQ==@nongnu.org
X-Gm-Message-State: APuU4Z8Zz3aRxDPzrVJJhvjo/i5myibi0g7Ps8x4Ne+JmYfZT0zYFUNw
 bv8cuCIx3SbmrO2bNGsOJnCV8HA2vR+dHPyqzO0TREL2h2lYYGvmcWE9
X-Gm-Gg: AZFdTZdJNtQIWuOdxKAr2xxbOT9hPElOoK0tBAtuMrvbHyvaEzUpAHcPvfxy/GMJ6yo
 nQsUqzLmR0TQoDG29vhq+u3nk/gfQZy6mzcx30HX7etchrcR+ZcXmO+N+la785paif9anMN0Qcn
 lZfOSj0neQFU/mU5xdpn34qRMxFCA9VBAZDzPLeLr591hTSG2Cz6+2aO8gJzYPXqU06/Vud8kp2
 ESeyYpsFk398IqHpNL4Z/2TX0lusNkkmvRsOuh612t6SEWRCtlp2qFz+6eL3ZsHVq2iBYMv8OBk
 cw10PVPfGVMYDim56Jh0yVTeaObt2YzFIeuRGnh/uBKePtBiMfLCMhxvbH1GH0Fk/kuRBRKemi6
 JCe6AKNJyJIKeRIl1oR+VJXfG3VfBdiBppnv0fC2B3745/jGWW0lzKzLfbgV/GPazc4UZrTDs9G
 x/SzpHA7Vsxf6UWlFpNbJssALxBHWNVxWbM1BFCJkVH7eKoQoi+uc7bA14aR3mXJZMh9RE0rRtI
 v39ASIKEvM6wl3OtApxaKZNjMQ1KlI6318rEPJNY82I/sigffstqQePyJ039tUloBZh+ZI7JDNm
 17UUC9xsR11zBQoXAgiIRn4lM9hbctlHy3hPCvWTa6qELwHkI8eiH8cpTKVreUCVGJJtVXZ/3mm
 0flzoXayuBZr/47ufJlayLUta30hGnZk=
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id
 98e67ed59e1d1-3b4fcba964fmr21469743a91.20.1796152894200; 
 Tue, 01 Dec 2026 11:21:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:28 +0000
Subject: [PATCH 6/7] hw/rtc/m48t59: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-6-a447e795eaf6@gmail.com>
References: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
In-Reply-To: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
m48t59_reset_sysbus_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/m48t59.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/m48t59.c b/hw/rtc/m48t59.c
index be4196b..f6fc638 100644
--- a/hw/rtc/m48t59.c
+++ b/hw/rtc/m48t59.c
@@ -545,9 +545,9 @@ void m48t59_reset_common(M48t59State *NVRAM)
         timer_del(NVRAM->wd_timer);
 }
 
-static void m48t59_reset_sysbus(DeviceState *d)
+static void m48t59_reset_sysbus_hold(Object *obj, ResetType type)
 {
-    M48txxSysBusState *sys = M48TXX_SYS_BUS(d);
+    M48txxSysBusState *sys = M48TXX_SYS_BUS(obj);
     M48t59State *NVRAM = &sys->state;
 
     m48t59_reset_common(NVRAM);
@@ -626,9 +626,10 @@ static void m48txx_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     NvramClass *nc = NVRAM_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = m48t59_realize;
-    device_class_set_legacy_reset(dc, m48t59_reset_sysbus);
+    rc->phases.hold = m48t59_reset_sysbus_hold;
     device_class_set_props(dc, m48t59_sysbus_properties);
     dc->vmsd = &vmstate_m48t59;
     nc->read = m48txx_sysbus_read;

-- 
2.53.0


