Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7D0606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 19:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEzWt3BQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYTRi-00054u-N0; Tue, 01 Dec 2026 14:23:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ2-0003bO-R6
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:38 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ0-0003ng-P1
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:38 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so7736230a91.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 11:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152895; x=1796757695; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gvUJotHX1S/11FnaedR4cuubzlzh5rOUWecGQfQhF0s=;
 b=EEzWt3BQhxV3FeeVNr6zvuRh0+pud+XbbHtrB/1bSxr32tb0LqdNT4ikSiyZFqiG06
 5sSn1ElHECjQAD0NDjlzamjwqglS2H6aBkVQcGqRgt/IZ93yekYVkyDFs87vA/RBv+DR
 0Sj6ebOWkyhCV1nBKbrxFGG/gKadHq7M/oLGFlhlgBqkGpGC328+zi2zItlaqytyykeu
 iidA6zzIgrkE48zzLVhY3f9FZomjMXKdS0jPdJXe38zUo/7vlG1Spwiz2kRCBkbFg4aM
 2YG3sQhZCfSDkTH9Uan/PnRbp3l4yUhfqDoi8IQF+TBRvX+VjWn0nAprPS+lFYYP5ETb
 Uw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152895; x=1796757695;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gvUJotHX1S/11FnaedR4cuubzlzh5rOUWecGQfQhF0s=;
 b=yDMDgyaoP7Ztdc6Bp24Eur/3v36WBpGyvgxl6uMWFLW2glpZ9e9NuFX0UhQG8j1thJ
 BhTNEMPRk0iPqERAot7Z22jNpDIo5oO+lRNlZ3RmPTtCm8lny7RPy3eSdMh9dxoVWOqu
 fbJdC+2cewfnqOrMciz3n/1FiN66U4Bvm0VbxRJsc78vD78hjBeMoiptHHlGbAaBpzw5
 Umk9xa5NHaaJSOOCUcE4Z3YR+oDZA1mF7Aprm7cNhjolsSFTcGReW4/kjz2bCQ1T8SUj
 o24NCuiEG8wpuCdMq9/PK4Og0V/AxQbRxuPv2ZZuBPx1LXFl21ZCFJ7NESIjmKO0DUgv
 7C1w==
X-Forwarded-Encrypted: i=1;
 AL+hErFgaucWsNJRTgW7Ju3490/KKLxEkLb6ZHVfGnyLN//+wFunXieo6rTs2LbHoTpnx2EGqEpxwb5dNA==@nongnu.org
X-Gm-Message-State: APuU4Z9Q6jImbF5yeXkyn9TuOY0BqaoKBbyklqEkh/vFP0gm1ERUcW4u
 KAXKOX262A2HWpZaS842d1rJmr6i4qbcFseFxkucFbxTpiL9Wh/EUuw/
X-Gm-Gg: AZFdTZfQ5iKZyu2y26xOwVWfVqSPXvpwIc00LYyUtgbeB9254FrgKkS8mG82wMu5/Vi
 8rgGCui9HRQk8xu18Oeac4+U5KiBX/Nn5ii4xB9voZ/cVugc9AOUF22ci/e47e2cSMlK18WkmD8
 21ycGoECZmoBR+f06gv0pLGEsGNki/NOJ22jItkmBo4nWz2B+029W9c5lsHHWxMlucvckRpPHDy
 e3RbH+aEZ4q0qKATyKbx/BrE4m862v0lRim1Dig0qdUZYtSw162SDQqOT6dSyZYi72p6BZ1Hf9B
 y/N9xSSA68Phh3W8SUTQFmyKWwHrPoUsgUcrskT06rsLYmfUneZ5nOCimTxHEKN7WEmYLhXP5kj
 pA57ZEnTQ2vMpXV19OGJURUc5qKHJnwGeE8y7vJJ1kaK384EHYysTfwfs3WKRzCMF5je1oE6yVr
 PyUIQGdJy5Zuty6z1ysS6iCan/2ykA37dVNG423gv+0gSjzhvW1SToGorxob4GBfRGGi1u93zh7
 Ul6owIrkIjY8RBJTpCGijk37d9Vd9W5EqUfx4CNVd2CdwLwLHqaUyqIQDhP5hOHCWa7d5rzQr5b
 jPsbbsZXV0nKaMgWYv91PomF2NLuurHmi5tXRTIh49sYT3lXaAKjJ/Cv3MSzwTRMPI5IZUptG/u
 ftNo3rubyKMzwr9NDfpNlFLbEZHzGzRpKDvhv67JHbg3YiTgFtBxKIQ==
X-Received: by 2002:a17:90a:da87:b0:3b0:9a2e:b494 with SMTP id
 98e67ed59e1d1-3b41c95b089mr35788397a91.54.1796152895147; 
 Tue, 01 Dec 2026 11:21:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:29 +0000
Subject: [PATCH 7/7] hw/rtc/xlnx-zynqmp-rtc: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-7-a447e795eaf6@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/xlnx-zynqmp-rtc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/xlnx-zynqmp-rtc.c b/hw/rtc/xlnx-zynqmp-rtc.c
index 28ae7a2..cf6e7bb 100644
--- a/hw/rtc/xlnx-zynqmp-rtc.c
+++ b/hw/rtc/xlnx-zynqmp-rtc.c
@@ -158,9 +158,9 @@ static const RegisterAccessInfo rtc_regs_info[] = {
     }
 };
 
-static void rtc_reset(DeviceState *dev)
+static void rtc_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZynqMPRTC *s = XLNX_ZYNQMP_RTC(dev);
+    XlnxZynqMPRTC *s = XLNX_ZYNQMP_RTC(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -254,8 +254,9 @@ static const VMStateDescription vmstate_rtc = {
 static void rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, rtc_reset);
+    rc->phases.hold = rtc_reset_hold;
     dc->vmsd = &vmstate_rtc;
 }
 

-- 
2.53.0


