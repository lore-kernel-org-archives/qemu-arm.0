Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B14606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fq50zXfC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLxP-0001af-0A; Fri, 04 Dec 2026 00:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwu-0000yd-IX
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwr-00021L-Ho
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:12 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so306271b3a.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362508; x=1796967308; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HiDm2oeiKfZCPgqdAjzTSKaM2+NN6MKuecPeuT55G5Y=;
 b=fq50zXfC62LArn//K1Mj0HiEd75qMQoh6dVpYXz6VNJbaGB27pBufM6HDKg2LRBsvb
 ejQ6Y4Q94gmlQhIkFX7l/l1CKvrnboXtbLPSv3J3qMRw/cDkkII2MXqb+Jeu6r4lS1Ki
 aLFjL6G+uBaoRgftr4lumyOXGIg3d4Dk9y3VDgnQIQ1KpMdXlTqS//+2zEOnuIa4VKqQ
 qvGlRO5rneu4v1ipfkySlkKTyLGqYZz+6hKpMpWTOkFq7XS8IR+EnMiVHEa9F/LeyRWF
 ncjABKcMyQTTCDUKfUEladdPZA8sxRtBCttwKxy75NAdK60QP896Ct7terwv1X3obh8I
 zTIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362508; x=1796967308;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HiDm2oeiKfZCPgqdAjzTSKaM2+NN6MKuecPeuT55G5Y=;
 b=gG8rz8kSifBDhYDZq1zxfZ7ylzbyZ5WHpWRPyY+d2CbfgrP1MZmtac1ki/MZ+U1xH8
 smPPyQgP3rcu/1WPjxpy6OcEgBGXUcEBaD4foyfbUxIQP6Sz/jUVxNRHUtVgrDEDwrz6
 bUenxYslP7vFpoP/P7ox7+UnyxFVxPdfr6zuBxifXinFwGBGxzN8UM/nRk6399OGCp9s
 4NWrz7+NVkVoSS/RcSxp2C3IZppd3E/wG+vMrHbbd04CFMfYOgbp3SJR+/nx0jd+agOg
 csvKXNZubvgapDqTwBh8nHabQiz7XINDKNUKnv3Ju2z9mY4pdRZOYtUtBBxNA1WnxE8O
 l1mQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFZ8UaLTGe+6CtuLuj+h2nD5Sb+S0KZvSAO7pwTK61IyHF43zsGn9XmsVRQGeoIu2hAv16c6GxQRA==@nongnu.org
X-Gm-Message-State: APuU4Z97VtHatznFm72qJ7Ne/Mp6o6tX5RmbJwMi3OWfwsweDr0Jejvy
 OWRZmVwFJQ5M53I6scuiQTel6Ep1QK1GBHR7ugvkPN3mrEKWBaSn1eSf
X-Gm-Gg: AZFdTZcD5ff9sPGsdX8l+S2LG2CK1IsoYnedxDMn1m0pN3xmWqwo9T+9ZRci8gqtUMm
 cWtOKR33TeXdC803KHWOypxKj36SJ/JJivU95Uob/90il+34pwNKAYRMHjR5OPw8kD158ACQkCs
 iTGeD+p1BBovoT+AQHB09zvkwTl2z1o/PoTBeaB9OxwK7Cf+hxMKAYl0f5+T2bVrNJiBn/jhg45
 Xno4NHLC2mOcZedpRBT75ehpKnFqssMhY+Xk1fWHO6oD6TX5G7T6wauQ9i1LlKWgllALXpiHNii
 63fbdk6mlvaMcHDeXCGXxso9eLczNBA5U/DOtIOxl+FIif2xotOgLfUUqr3sYBAT9MHe6ZpKT6q
 rF68SxEjcsX1D8EHlt6kW5957NSRh1oqcT+Qe1N8H/tuXKoySn2d8UXFikexPM2KpjPg7/DqSlm
 2k9MIaqmc1egjqE5PS7uh47tGPUjzsaeEtL1f2k0WYZ0wV7BPkKwLzd9akpKvxhvPZdd3LK5glc
 zSVqf456n3W89x645Giqg6teN+SX8sDlmgVudzXxW8DPip1emxZgARDtXfgvApgLEMFEoH6ourh
 3NOEvxToojxhjP4jEX3knxAT9nNJEJOGHKcySxd4DWBDx+Ou+iSrSJjxvTTBvd9qnxQ+V/+Azx3
 xbY/5lo+RCc3vauW+sjFmntEkoSLEpoQ=
X-Received: by 2002:a05:6a00:4c19:b0:87a:3144:8c4c with SMTP id
 d2e1a72fcca58-8de2eda9beemr1017744b3a.59.1796362508212; 
 Thu, 03 Dec 2026 21:35:08 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:35:01 +0000
Subject: [PATCH 6/7] hw/misc/mips_itu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-6-76f33ab672c5@gmail.com>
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

Convert hw/misc/mips_itu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mips_itu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mips_itu.c b/hw/misc/mips_itu.c
index c20eca28a1..0fc478a4c6 100644
--- a/hw/misc/mips_itu.c
+++ b/hw/misc/mips_itu.c
@@ -521,9 +521,9 @@ static void mips_itu_realize(DeviceState *dev, Error **errp)
     s->cell = g_new(ITCStorageCell, get_num_cells(s));
 }
 
-static void mips_itu_reset(DeviceState *dev)
+static void mips_itu_hold_reset(Object *obj, ResetType type)
 {
-    MIPSITUState *s = MIPS_ITU(dev);
+    MIPSITUState *s = MIPS_ITU(obj);
 
     s->ITCAddressMap[0] = 0;
     s->ITCAddressMap[1] =
@@ -544,10 +544,11 @@ static const Property mips_itu_properties[] = {
 static void mips_itu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, mips_itu_properties);
     dc->realize = mips_itu_realize;
-    device_class_set_legacy_reset(dc, mips_itu_reset);
+    rc->phases.hold = mips_itu_hold_reset;
 }
 
 static const TypeInfo mips_itu_info = {

-- 
2.53.0


