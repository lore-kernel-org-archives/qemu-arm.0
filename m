Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4119D606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoTn2iwx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLX2-0004ql-GA; Fri, 04 Dec 2026 00:08:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWT-0004gB-9c
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:53 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0002Fb-JZ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:46 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so377301a91.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360859; x=1796965659; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YybgaYQHqD0oGrXfsF69J9i35j3OWR5W95siFYeIFrQ=;
 b=aoTn2iwxqyMilUf+P7DzR7kwKJAafTFy5mQg2b9tbRrk9aj5Z4NX0Yo9RXQpeBvLDK
 YTHfM06JcxmgcliA90g3TNkWXEir0lNv5tCStp0mzbsdEU0jUsxT4bQypVeBTMywrV0u
 kWabRI89bUP0Ght+WXi/WP+8vdK150uEMQgxSX1NA0EoXFum2qXeJYp1DakC5G17hR0H
 YY1MwmtFeijl1Fl6LkPAcOqy3cBnMYq7Bj6hJFkjY23kBeoaPs6hJAqWYr2nTQj7AzIE
 oQ4s1x6mRfbotDz2JTExszVjPnnFBdCDOYFqFNz1VahbWAS8Ko4F7b99JOBWJhJIwyMD
 m/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360859; x=1796965659;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YybgaYQHqD0oGrXfsF69J9i35j3OWR5W95siFYeIFrQ=;
 b=ztjoParu63+om+A4nR5mrpZX9umfFz50R+Lk8YLe7/0ig9Og0U7EHu8BjDQoUP61zW
 2xU8WnvLmUcEUaZBjTqft184TdLMxuE2Dnnvhi8X4jlwaZcGtsGR3Lq6FYMvZ8qcfj50
 AuX5POX6PTkDxnznw7n+BuIlXFBpzFNaBzCl6LzXKG7Ho/9UFRRYhGXBLbnpMQfk7XXu
 8VaYdKeLv0KZqZT1PzhOg6afhkwq4WBQ3A4HctJmH3v7QKFa911W2jCVYCaI0tezdEiC
 c7TckynUIxi5ymzmS+eTi8CdrNM1qv1RD6egnMwSLNycYtY8D4jxfaVl3Axax7DrJ1qb
 ++6g==
X-Forwarded-Encrypted: i=1;
 AL+hErFyMaeKS2RtCX5gv7JqVbD9+0/ptL5/bX3WtKeqBFJ+HJ9OT4k5m3BCT1xzPpdsczu+/2V6Ftwi4g==@nongnu.org
X-Gm-Message-State: APuU4Z9Zk/F9Va6u6dVkR+6ZgcXb3vROJO89k20nAjDEFrDJQzIKDd0u
 W8cXjJTgU9g3JKNpA0C5rKo9i8h7qAHkx3fG0XVSwQ8f6Q4I5dKBKWaZ
X-Gm-Gg: AZFdTZd7pCt9+0ploxDmM34uxEGU7plW+2OvptmCATKP6z5u8V4yimvghmYJem0fKEN
 Ba8dBMtBcRdkI0XXPCy3/SlsAyd2GxtxGzYS8DVqrZrszNdYvp4mAdYVvGqi04wiSR8dbaTUK6I
 3rKyt1n2Pim8oN+GTQx8Gbl0Ck+UmTDrA1XZ2TdKWBDx+n359AnE6G7deGgOcwSMKLw/zYQxZvC
 TFby1OSb3+Yocg1Hxgzw+czGi457Gf8tvzfwTe7xoYm3SDIDxbu7MIjA/hS86S21vg+GJugtcsV
 m6B4zhkuxcU0/WdGy5u2jSkCoxmgYvcxKxjdoRKHocRlCV6GedwaW+asgsCiOMn+Zg4HbPCjDw8
 ASeV7kuXOXc1938U9q7WfJz4lt0MaaiX/MYXFPD8+96jc7S1auj8W7QbL1IQRnOm7ujwS48Ccvx
 +kYKjiWZC45Qqz5w05tOGrzOwDl8/5G3AL2CDFeiQKYsvw4912GRvGoBB6y0tffbxy0T8wjd/eE
 eCKK6Ku3v6y5rfYWw/I3vvFn7VZjdvFOOd/5cuM/x7+bT9oTXBuohlfCZRaTgmddSBcVi3eDHbj
 9XMuXp2QeoX3jYZwJlK26UbfMFl76AHZQasJ46N3hxSPz2iv76MW9Lj/HyvmuscQHdvuAzAeZk3
 LwY6HGWIL+tEHaiadUR9BW/hgXp2satU=
X-Received: by 2002:a17:90b:37cb:b0:3b0:9a13:c5d5 with SMTP id
 98e67ed59e1d1-3b5e063eccfmr774435a91.16.1796360858795; 
 Thu, 03 Dec 2026 21:07:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:34 +0000
Subject: [PATCH 09/13] hw/misc/mps2-scc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-9-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/mps2-scc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mps2-scc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mps2-scc.c b/hw/misc/mps2-scc.c
index 554b504c72..c838d599dd 100644
--- a/hw/misc/mps2-scc.c
+++ b/hw/misc/mps2-scc.c
@@ -357,9 +357,9 @@ static const MemoryRegionOps mps2_scc_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void mps2_scc_reset(DeviceState *dev)
+static void mps2_scc_hold_reset(Object *obj, ResetType type)
 {
-    MPS2SCC *s = MPS2_SCC(dev);
+    MPS2SCC *s = MPS2_SCC(obj);
     int i;
 
     trace_mps2_scc_reset();
@@ -470,10 +470,11 @@ static const Property mps2_scc_properties[] = {
 static void mps2_scc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mps2_scc_realize;
     dc->vmsd = &mps2_scc_vmstate;
-    device_class_set_legacy_reset(dc, mps2_scc_reset);
+    rc->phases.hold = mps2_scc_hold_reset;
     device_class_set_props(dc, mps2_scc_properties);
 }
 

-- 
2.53.0


