Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67CD606A325
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrrN/EOw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJf-0007QB-4i; Tue, 01 Dec 2026 13:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ2-0006kn-DR
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIx-0000MG-9i
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:18 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso6807073b3a.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148613; x=1796753413; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1mVf6qpeJ3ddDF2H+AdsnUU1XD15o+nUxc67iUpzZJo=;
 b=FrrN/EOwRsMFvWWVMC/sW6xafzETrD6bl/DLQcbb/wUsq5YvvaCvxlIoZcr7mjRfDj
 6K5gtUp+iNF+wW6S4zMSFZIaHgrmM37x2lS8w10zhARJg0LU8yIjU46XXKWnf42F/4rl
 4+3C6RGNVM9HaXWPYmkJhg8upfZID++5fwylCydfmMZUOnaCwZTuAC4niWzed5GNgNuv
 0nnNSimxvE2qTy6lDKBwAt3fjbfd2q+e7x1s5Pl3G1nj8wUNVrKinN2xEjOjLNVbi/Nj
 2zmgRE+WHQRgmxntbGLXdR2xzgmMZvKBgEpDUcV44G2RXXE3fAzEqz2SIopXZMK7xEH1
 FrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148613; x=1796753413;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1mVf6qpeJ3ddDF2H+AdsnUU1XD15o+nUxc67iUpzZJo=;
 b=EWqHOl/umhXe0YKhG/gMdD/k0gIC0JB8NibShYfa3a/mtGYr5/xDM6qbnZIzPZ99hl
 RH3EFHhVzJGJThsNHll3CQT0HmKCcVhqft7PEeGMJWLTCJFAI3SnWgi58ot5q6RGyGjA
 sr7t9LjHrrFTdohJMw9zA4o3qteY1V4FN4O+d6yOXeeJUzMxcBQJ6eeqsCESyeHJyE2O
 SoCSgFeD2rWx0bDHLRoUk5mopojsbG8b9A0R2GWmN3/8jhnUQ4xeaeqwW/IOMvQtVHab
 UGrLd7wVKYQBTrHNvTUIqeUc6/9/B9u5IkP0wD04jwJkHk1equ8AxeCIfiMmQtgxMyLh
 7hvw==
X-Forwarded-Encrypted: i=1;
 AL+hErGN9n4lv84eR9yJ1iAg53bX8/k/vI5w/3n+yvFCI43ktmn5vX3OX+NmpLgogtF4Gz+ukR3TJLJQ+Q==@nongnu.org
X-Gm-Message-State: APuU4Z+Kbc70D8aT5inBSQQcmXmNfrEkiBkS2bZS04dJKcfBOD5HJjPw
 g9D2G+QA4E5elbDDqKYXk1mSdd57Z7lk95xnR7uiVNFRem0VFsvj3fTn
X-Gm-Gg: AZFdTZeMnjFwT3xyRjwbvFr19/y5LDA61teNDXvKBYEqIuls/lJSrSTiq+VRtulrBse
 d9QUc/v4Y1UcMHfEGUCrcGzkXEL7SVBsnZFRQn6OLrr4/vgdj9i4eKdQm8k3NqYEP9n3CSGFNfv
 TB6m9gt3xLsZKfNrAbbm118DGcMKcgTnRhGDMiYCzvxm4oq8DgpQ0sWqTEwEUumLzvRfJ17ArP7
 hbLGvibv/CyMYJf40hlkJ1HKOKaKcJP8GRUnaWwOhIKyL0NQdwm03BzmsOLHiWamRM/3r49J3l8
 qTWigXFdT528OdH//y3jlUT/HEcYp5n+U1piTPoRbXhfYmTG9zZL17acffgpznPdLnOqDw5ytwL
 7VpEqmgqHFvhHEt0JlJvDHvnHQr3bewvq9vzP0f0t5PZgE747Ite8RO+Ltqcq8XiKc8vbY5uMhF
 QbEs+HLCMK1eimvJch7SIdpZMdNYa7EIuuUa2YdfBgPeRLMPlSBrs75nGWpuWEqYQ30jLkBt1xW
 IR66UW55WeudmrDp6kNQ6B/W5gplJ5UP2IAkvHseuFNDpHJUQAqQpG7xSn6NMWfCSzt/vCDPwOc
 RTgHqDTjW0m78hlDuo4GMBt9wRdtVaQw1JPWCNv8PGCrxTsoQUXeg5lRU7RRwuv/3d5CkEawBAe
 UG7CWrKTY5EI/0dBnx0WoKppAUufPkHU=
X-Received: by 2002:a05:6a20:8c83:b0:408:3e4b:799b with SMTP id
 adf61e73a8af0-4083e4b7fc0mr13722824637.20.1796148613472; 
 Tue, 01 Dec 2026 10:10:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:09 +0000
Subject: [PATCH 07/10] hw/dma/i8257: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-7-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
i8257_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/i8257.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 8ff4cbf..89a3648 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -487,9 +487,9 @@ static void i8257_dma_schedule(IsaDma *obj)
     }
 }
 
-static void i8257_reset(DeviceState *dev)
+static void i8257_reset_hold(Object *obj, ResetType type)
 {
-    I8257State *d = I8257(dev);
+    I8257State *d = I8257(obj);
     i8257_write_cont(d, (0x05 << d->dshift), 0, 1);
 }
 
@@ -618,9 +618,10 @@ static void i8257_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     IsaDmaClass *idc = ISADMA_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = i8257_realize;
-    device_class_set_legacy_reset(dc, i8257_reset);
+    rc->phases.hold = i8257_reset_hold;
     dc->vmsd = &vmstate_i8257;
     device_class_set_props(dc, i8257_properties);
 

-- 
2.53.0


