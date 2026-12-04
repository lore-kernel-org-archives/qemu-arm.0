Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1E4606A32F
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x0SbSQ5O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLxI-00018S-MT; Fri, 04 Dec 2026 00:35:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwv-0000yk-K5
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwt-00022H-4m
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so460403b3a.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362509; x=1796967309; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MEa2djwsu1GTvxpeuNtsbfGFl2D42YuF/PbMaSIOv3A=;
 b=x0SbSQ5OM2mGcNxPmpVmKyXqlQtt6gBfovE/Y1LJYGbJtegbGBc3/0mN5i2PL29SXI
 Joqe0Fh7ZvDp1RZa2jIcPrlIEmXpTfBK1Fnt3RXrMGzy2Kb5RLoN1pHAGSW7AKKXC4bM
 KHhnQRgnuZUBLRmZ/Y7H0tt/RAMYJ7zBKsLh1+bGzrE/m64n0I0D20daqaulD0bwiiv7
 BBcNuLITvTJboTT/QD+xW+w1jXXuNhXgnKg+WxSyzkIYe/ps6k0hnAcJshq+PNsXP/nd
 dHX6dCgIBpTrvofmKmbS3UUI1ljTlZ1FgcfcN9J+ZQwIcKc7R/vMpmKlHM1J/EvAVACJ
 tBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362509; x=1796967309;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MEa2djwsu1GTvxpeuNtsbfGFl2D42YuF/PbMaSIOv3A=;
 b=D8s1Nh9W/7obRxyPSdvR5+mS5gEESkXZiDqtyLx8w2bVa56bCMdONtEuDGQf31p0a5
 E7+3FkXINep0vpZIGqHu/jqZdUEGNGtCrAIoQZcoNGB0iWPfcWvqfBlejJIFdUO8rP50
 4u0h64mg2x8VV9OBiLAg/hThRaXbpRLy1axwmtpvMv12JCHFT41pK0t4kpmfpaWiisqk
 9wa+II847xOnCsNO04zZiLfrzPCsD26oA2kuBmvWJ41SkP5u3PaY030VzLZjZEZCr67r
 xccv0sqIzBOFgs5IPXaU9fZiZBCXgVkRKdbMvz20LnFkPM+v6BtTqvhjA++W8A9gRhqf
 QiVg==
X-Forwarded-Encrypted: i=1;
 AL+hErGKvrJbi0cP+rm48BC1IOZbcSAbpI9Gku0aPPyt5Uv1RFftWoJIbPcy/M38ik5lq0O03ROFqK06KQ==@nongnu.org
X-Gm-Message-State: APuU4Z8PeLnEalm5Akhmqak61JNKXKBwnKZmruCW6dliUVwsGexYhcAN
 xxafyT3uAC3F9r4miZHHx4OYVNQaTRnNUkuDdUjSjLlWHQ33cCRlcOvL
X-Gm-Gg: AZFdTZflNvLhQi6wemVnAf/PiuB7EAUE4Re7JX6JEt9nDzZnM9JTGGbNs9ODZTZQpN/
 P0qrBTqo3nUqKsCByXEMLtO3agFiFv/s9pxEv1aR1ie1FC/pEfHjaWPO7eZOk0GSED497zoXvyL
 rx/8r2OwPo9NIyyfAO/lEKAwmyKHfY8wehMx3mhgzKRhlwnrG7/pKsrq4oqGIhwONfDfkxwSYhg
 OJFEZEomUEA6Nb03vxWJ/p6Cgxjh355BaKT3LlKFmjPmRCl4hSvYvDq0n0nDISas/+CRDjhKNLc
 iVVgb8r8B44Uo1BLBKuWPKGa/WsZdGvXIjIUMvXqyPzuxoVo54Q5F00bzWgMxTjN5zEmLRQU+pT
 pAInokgCkoMxg0FfO+2W/W6y/YtdIAZVW63I5rmEf/WneZuMMR8SJo6Xa6t3hQUw4CHrqlQymsy
 c3rTWzbrdNW56WJmf1/17+W9jAhzuYHj8pxOk6RU+XdXugss5jDHBY1vu/WZyUn+ao6XwK8EWq9
 3o8iWPYc13Gmb2KYbzaObSSUPM9AZKiQioBSNAYB/5x5aJKQ+ZFk2UJ2EkEd87iTDRnNDy/WuYG
 yaI+mUN/IjtSEtI3n3iEJjEnCEY51P23MbYgxvxz5UpWGEyH5yQE5Y4l4T7p/cagD2Jf/RJqiNm
 B0VJ/dVymzR7dK+Zgy9/nuhWI4/mjujY=
X-Received: by 2002:aa7:9a84:0:b0:89a:19ae:10e9 with SMTP id
 d2e1a72fcca58-8de2d816391mr1045749b3a.38.1796362509463; 
 Thu, 03 Dec 2026 21:35:09 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:08 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:35:02 +0000
Subject: [PATCH 7/7] hw/misc/msf2-sysreg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-7-76f33ab672c5@gmail.com>
References: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
In-Reply-To: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/msf2-sysreg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/msf2-sysreg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/msf2-sysreg.c b/hw/misc/msf2-sysreg.c
index 90c786e95a..393bd1f3da 100644
--- a/hw/misc/msf2-sysreg.c
+++ b/hw/misc/msf2-sysreg.c
@@ -29,9 +29,9 @@ static inline int msf2_divbits(uint32_t div)
     return (div < 8) ? r : r + 1;
 }
 
-static void msf2_sysreg_reset(DeviceState *d)
+static void msf2_sysreg_hold_reset(Object *obj, ResetType type)
 {
-    MSF2SysregState *s = MSF2_SYSREG(d);
+    MSF2SysregState *s = MSF2_SYSREG(obj);
 
     s->regs[MSSDDR_PLL_STATUS_LOW_CR] = 0x021A2358;
     s->regs[MSSDDR_PLL_STATUS] = 0x3;
@@ -139,9 +139,10 @@ static void msf2_sysreg_realize(DeviceState *dev, Error **errp)
 static void msf2_sysreg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_msf2_sysreg;
-    device_class_set_legacy_reset(dc, msf2_sysreg_reset);
+    rc->phases.hold = msf2_sysreg_hold_reset;
     device_class_set_props(dc, msf2_sysreg_properties);
     dc->realize = msf2_sysreg_realize;
 }

-- 
2.53.0


