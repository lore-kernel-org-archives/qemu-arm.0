Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFFC606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEXYwN1w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLiB-0006pt-JM; Fri, 04 Dec 2026 00:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi9-0006na-1O
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:57 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhs-0006cL-Tg
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:43 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so4311685ad.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361578; x=1796966378; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9eTk7W5aSpInRuQkUcIgk1qVaLWWD7Wzz/1XsP95lbQ=;
 b=NEXYwN1weGsUOisD5dqOdHRupf4uEQr+UEipZCIcjIuXElMR4MR3cNSpIBV5imCCf8
 3hNB67w7vNGvjh42AfDvznTFofL3natybwQiH8aFYSyel6tC6X98jsOIgIifffMDX5Z+
 tp+dTV67hu+5p2hnjk7PpmQ8bVOQVoWeF2QkF5sjzncYYh1QSKi9pv/gM3bgXUk0ij5q
 wxBNjBy44CuyS1xDat1CkfobLvrqsPbCr1sIKsDPNMoYwGDA2IwGfpygQ65/4FRA/kTX
 dyc53VcX7UeWqrScHKPPbfXqnHf9eocoSOynqFAl3ugYsoeA6Ic/6CInHs/hFLeB+Ffw
 T7bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361578; x=1796966378;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9eTk7W5aSpInRuQkUcIgk1qVaLWWD7Wzz/1XsP95lbQ=;
 b=P6xxnZQrjH/lryWxwwlprWyr5aCJ3wBJZKj4WBq2YSKlHd03RxNlhv05UBDtUxWu/j
 D3BMz+KnWNOXc7oJxHMx7ys6l6+A7p4ayhRo4impcjZJXEr496cFmm4fj2oxahfhXE2y
 b2byOLEKCIlm+LQ9xwSr5/MSbzi7aZUag9X0dwrRarivPC2GNuOPcnwktPx8RC32Gqg9
 FHUQXjxDduYizJXUcxYgPpREZMMGO0QiPlUzeHdQB/vLehBuOr0G0uzHqt/3a2IgQV3F
 pbl8oUXJZCPMfpK+tBVO/Pbs2Xwzyl8LXd5sjbMlWHmWb1LD2ZL5YXBLqCD8T1nRt0GG
 NiCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHKiw4Vj4XYJ/c8nt1e6gdYCbWO0N2WPd66p0jAvEBDo6HVm0nTm4gjq5WBMUQgj0n5bpgeMAgQnQ==@nongnu.org
X-Gm-Message-State: APuU4Z9lzg1FhHnmDDMmWc2Fu16LQPmPotGHlky6D42+JhHS9AfImrXS
 /0WupWIl35QhcQIY+lDGM+3xsFGLIDaDr6mlbOWci9zYx748ZP4lkbpV
X-Gm-Gg: AZFdTZe7imBl+7OpBzHfOt+S4tx06XhWbKRA9ZAnqUNPzzqBtLMUHVfRNKO4IkQrCKm
 UYOT3CmedPUBVmyh6hAVxh1ZbcrSQE7ecJ7KlrI6frt4ShRCUJdqfQwGkyhgij9waY1k3sY+USm
 k2C2takB9kAnfink6RqG86khjY4XVQ1GvPMHv7okzIwD0M+RtdlTo7PQ1kraj1/bArSJL/opDJO
 xhC8EFtn6VUg+gh4T/Y3qB6R6K4PrqUt9clqi5Pm41cfUNrQd2TYoQZOm1HOYxW9qnTStQNR25M
 HMTMCQh7UAwIXg7sk3ZlGbddBLCF66cMVE0S/Aa/36Ic70TBqVHbkFNyPkFyhIQtfjBvMgP+aTI
 ZrFQIxJwEHXplHYJHZJX2xkArjkidL8lIV6cHXFvMyjMnuYNb3P+kErH5+qKdkdos+i6ZTwS8+H
 m8E8/QlKvtrrk4RbuyW0eD2A/S6dRDjl8ABKhwk51okRBLeZzsX0VcJkKQ6vTWGRkB+yELKAsKc
 2qMYTqox3d4SR/WbzBvTsp0knYJxvW1ySo920PYNbT1l6jYDo6nLQZdfAgSVP2vZXxqZxrRSTZS
 KToLQTgcaC5TGS9jv3kEiLbAku0PXWH6YGnoUAJp5em6RyAo0yKWNAHs8GEhFCE2LvA+DqzBRTz
 46DmP7Pm4VXGm4l/7m7apiUJ3wvU4BL8=
X-Received: by 2002:a17:903:1ad0:b0:2ed:4b23:c417 with SMTP id
 d9443c01a7336-2f1ba0c8601mr7648735ad.11.1796361578125; 
 Thu, 03 Dec 2026 21:19:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:34 +0000
Subject: [PATCH 1/8] hw/misc/allwinner-cpucfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-1-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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

Convert hw/misc/allwinner-cpucfg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-cpucfg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-cpucfg.c b/hw/misc/allwinner-cpucfg.c
index f8dbfdd120..10078c65f6 100644
--- a/hw/misc/allwinner-cpucfg.c
+++ b/hw/misc/allwinner-cpucfg.c
@@ -225,9 +225,9 @@ static const MemoryRegionOps allwinner_cpucfg_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_cpucfg_reset(DeviceState *dev)
+static void allwinner_cpucfg_hold_reset(Object *obj, ResetType type)
 {
-    AwCpuCfgState *s = AW_CPUCFG(dev);
+    AwCpuCfgState *s = AW_CPUCFG(obj);
 
     /* Set default values for registers */
     s->gen_ctrl = REG_GEN_CTRL_RST;
@@ -261,8 +261,9 @@ static const VMStateDescription allwinner_cpucfg_vmstate = {
 static void allwinner_cpucfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_cpucfg_reset);
+    rc->phases.hold = allwinner_cpucfg_hold_reset;
     dc->vmsd = &allwinner_cpucfg_vmstate;
 }
 

-- 
2.53.0


