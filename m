Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E4B606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUsw7JSy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLiD-0006so-MJ; Fri, 04 Dec 2026 00:20:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLiB-0006q1-Tg
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:59 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi8-0006rI-Ez
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:59 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2e9ae391a05so4177935ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361584; x=1796966384; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CsfwT5qWQcvkUey4lQiUu0vqn+sp2qpzcn6FQ5BOg9c=;
 b=DUsw7JSydEgI3SULYBJ/z7v7mTfm4HI4U4cBxii/XMqDr+5x+gK+0yOgfCw5iiOPo9
 y/AOfrIlJQjI84wB8VageeTxXK9lWR90jiaflRpZZtClV9Aqo/4wp/BnmPzykawqQP9O
 qS3JSSAgEMvACGrQZtZjlMeoJwH+zsrEO8qfFOz9O+NrYkFUjOdvh/ehscPipUUuW06M
 PVNv5mwvN6Qlca7wjjq5e9wv0t3hDzv4uzgHZ/PaQ+GfN9vR0SKwCOudBL8VyN7ueVXD
 IlaT/qdRvZVUU+7TTl4HSxVmyPFO61ASgFTs2qBJ8Lv8OUK+AUdHQfbKXht3m/0SXwXg
 XZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361584; x=1796966384;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CsfwT5qWQcvkUey4lQiUu0vqn+sp2qpzcn6FQ5BOg9c=;
 b=xc0t1OEdJu8eIfWq4Eze39L7/S2uvNu6ijSKljm4iT3zzLyqoZm1l+972vYuzRenwo
 LrKVbX+B81vB3yCXoIfJJgotYRk5R+fw2PZKpRIA52U6XaYPaSWJBDTmWmjs5UrhGdYU
 0QbktNLG38rK6BWiX5BgDCvWYUNP31Qp2nrVMjB4cUb7J2McZr1hYDgvUbgcA2ZSLblH
 WfskoXojZuTAa31bTyBgIcBuIVErWvKlWbKy8NMBsBJE6+eGKHM8nf/RkiIYOuwXkR+4
 r82EluIH+1+a1tRoQthAMUNI6W354t+p1of04Lz8YvoF4Gsd1ZxNGtANRMtics3Xn9ww
 liBw==
X-Forwarded-Encrypted: i=1;
 AL+hErHogXrULsbKL929/EOhaJK9lVngRngW9VbjIVcwuUDz9L1X43MXbF/wxf4Qr8NDPmKcBu0cMb4ihQ==@nongnu.org
X-Gm-Message-State: APuU4Z85LmruMu0sWM5PDOt+DVNhbEAfCP8rmGhF0Pc8vapkuw8DNsZy
 043hUqtHQLPS+xuLQwdaQ0hlg91mzwTBlwQ+8VTr7/EulKMIoOhQdzGQz6MU7upKknA=
X-Gm-Gg: AZFdTZdiHDtN70mUHrCJd73Xz9qN+bNavjBdEGqxGg8kuLza6SzMzwl6aLkHyCR+50+
 FsRLLN1ArB0rNnhoTe6RnXOEdY4HnoIlh+TXmEn6FSMklwx0/z0yVKcrxpe7qLk7aOLZD0eIziv
 KIWVy2D97SGBSZw+Lq00EMfp6diMY3UEl2VInkgYDK7QP89vqt6Bo78iIxscHrpyFhYbEJsbw/r
 fLTogkbuQqCsHrvXppfImcUMnRo36NElg+oJv6ApI+yo7eO/daXy8xQUyD6SvU0HdQtG93SHaZ0
 iaI9OUKpzILitupdxoBJ2zI8tHgxR3uTC57hkpHEhZ7dD9TlT6DOlGqel2oq1ToxECGtrA6OGn9
 OTzHW3xNkcXPxF55ZVzh5HUpQxqLKi80BdpvTUokWyeYSdBXxCBeEJX13V6ZkqmvWjxS7AmicVm
 WQQZo2UT/mja558snBXoxyfubGokI3zgqkTxoPzDujDLc6oS9Cuok7CF3ZWtBr5NFdMDTSkBvzz
 p+1f54vfUsLjoR1MeC5F+ZJ+PxMZCuIzxoRoVWPOAaPYrPoDNukdkPlYUxEvMFgIDTBIwm+n83x
 BzZaEgTHdRX4toJCKIl6qdXJbgRiBKqx241Fklkb+E+XheOBq7MCEt1OpGTYVj/pcuOEhZecKvl
 mCwoTztMGmTCS4wJZIigngPtMLAozzUA=
X-Received: by 2002:a17:903:17c7:b0:2f0:3dc0:9bbb with SMTP id
 d9443c01a7336-2f1ba2fac9amr5315215ad.34.1796361584025; 
 Thu, 03 Dec 2026 21:19:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:41 +0000
Subject: [PATCH 8/8] hw/misc/allwinner-sramc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-8-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x636.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-sramc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-sramc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-sramc.c b/hw/misc/allwinner-sramc.c
index 1d30f8cf32..4b0d069b1d 100644
--- a/hw/misc/allwinner-sramc.c
+++ b/hw/misc/allwinner-sramc.c
@@ -123,9 +123,9 @@ static const VMStateDescription allwinner_sramc_vmstate = {
     }
 };
 
-static void allwinner_sramc_reset(DeviceState *dev)
+static void allwinner_sramc_hold_reset(Object *obj, ResetType type)
 {
-    AwSRAMCState *s = AW_SRAMC(dev);
+    AwSRAMCState *s = AW_SRAMC(obj);
     AwSRAMCClass *sc = AW_SRAMC_GET_CLASS(s);
 
     switch (sc->sram_version_code) {
@@ -138,8 +138,9 @@ static void allwinner_sramc_reset(DeviceState *dev)
 static void allwinner_sramc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sramc_reset);
+    rc->phases.hold = allwinner_sramc_hold_reset;
     dc->vmsd = &allwinner_sramc_vmstate;
 }
 

-- 
2.53.0


