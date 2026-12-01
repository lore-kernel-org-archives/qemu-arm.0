Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0631606A327
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLNg/2Xj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYTQF-0003e5-8g; Tue, 01 Dec 2026 14:21:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPy-0003Y4-Tx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:35 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPv-0003lR-Nz
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:34 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b40d23e1adso7929739a91.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 11:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152890; x=1796757690; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y6Lhy4qddJzANgcMoWsbNGQkdm/mYXo1ln60L2TJVHs=;
 b=vLNg/2Xj86PPUMZjp5FVoY5gL+6va1KhszzSey2HYSj6V2j/dO2ch0kFzY/XR2Q4M2
 PkLXdnsxOhI58EPYywusE8NluFrn2A518h3KNfsMaABsLoVTJAOn4bm1NYDpyPjF3PmY
 YwKkvRHJLnp2Mrvfj2QaczSpiIAmRXXykODIZBO/H9/MYpBoFWrcAaeg+riG3JUjEeQd
 Ndjf3NzuZA/iM4qivPiAzDgxOTRAeVa3Ucdc2Fnuz0U+hvNW2FXbs85vL8VpJPLT/mql
 vCX1EK+YK40+n51p6PPidWcyxc9vxFJGFlV21yV94a+LQ8jdvu1ArEbTLfmOzQf1LPC2
 p8mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152890; x=1796757690;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y6Lhy4qddJzANgcMoWsbNGQkdm/mYXo1ln60L2TJVHs=;
 b=bEEV4/xw8boQsUO7Z55iXDjnMAPRJ5z4m8ZDVRmrNbeDHkpA8dGTd34uXzluxic8Cb
 1re86fFFaTX0mwboo6QJqw1f0e34CPxtzduI4Y+nP0/HLEp4JJhvepF0wwYHSqrTquoY
 esrC8n8Ll7y67SxrGZZ9V+k5noNv/KjBLMNiaXGvEcKRUZHh1P+3LKWdT5SmhI/Dx98k
 e57KE8tY0b3w7NOLjpJDTG7voNg6NxxNYmYUqVOPTFbO3pkQOLnkd8UXsqyjn6Rj0fbS
 JnZJsLs40CoXYPUJPnZJLPiYu3omJX190K2pnHyF+42eo7tlDQNqC5ZUexs7jEqjreaY
 higQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGAgkT4FCnnRdymvzxHqc8DoM4d+AkYczUxujSDr9lGd2v5/W+ana3NaU+tDHuD6wdGtIj0yjUk6A==@nongnu.org
X-Gm-Message-State: APuU4Z9V7CcPeGv1fy94R/1iZvzhguOR2N0hVrYi4bYSGrL+w47VYP/Y
 9KcR2kHe/xLfqjhwQPrbvxmV3QIWQMriUcoZckf8xGQZMqT/CuTkXHkl
X-Gm-Gg: AZFdTZe3bxOA6vugixT1e363M3k9bcP/KbhIKfP4XNkRhyT0bZ93QmKYnmoeJmBHk+U
 ujqxq6gozuXHZvQx0zW1q1IRy+reydrIOoJ/N6zVe4LJi9dpMMQFCFaGXS6YpHaLz7xqMzadBuX
 QNJfZzwCyLCc/Hxx4/jnDe5gETaWoVwMJFwQ/Pfuf/X1pJqXAnnYlBcLzjSG5nGV8oHETEsw8Oh
 yuRrd5Djoq8d0aFCNwSv6BGewS+4OYuBT7z8owrPxBGBuR+CbgeeUwdnAU6mnMrpcTQbj6sjsst
 lJjxOoGr4Fi9eEEFIHjVEgnNMQkdfwsw4HWBX0zVRHWxLh7ikiPQiRjEKzYmXfG/ebzc09R+nEj
 yE4uEbGuEAC19FDaJNcfbbldY62qjmFMULmcFQTs1c9R6bxV6JvA6zh7lOh1E3+7KUsTOD29isN
 zObwodspY19Sbd3BJEpK/ZvaEClWFRQeuzPVh8NtOJqJiMe+XxdcZuACSBzDlx5dlqJ3M7MHAVQ
 omNj15KNu+t4sNLgIeZhTJMfhA8lDP71cgGWLczsGnZXCahEcv8+0ftzCOg0tfN+1hVUPbY/0xU
 w48arRPdhOFnSEAOqI9R8aevxxpMzvL7lkB/hmUzBUORzttKGmyPLnsxd31ixbCmMGQzp/juNAS
 YX8rBnaTdEC4mR+aZoN/W4TwhpKOXC2acYFGUqfidgEo+prBjC41z
X-Received: by 2002:a17:90b:3e81:b0:3ad:6090:a190 with SMTP id
 98e67ed59e1d1-3b41c9559f5mr36049057a91.41.1796152890245; 
 Tue, 01 Dec 2026 11:21:30 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:26 +0000
Subject: [PATCH 4/7] hw/rtc/ls7a_rtc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-4-a447e795eaf6@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
ls7a_rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/ls7a_rtc.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/rtc/ls7a_rtc.c b/hw/rtc/ls7a_rtc.c
index 158c815..2f08edc 100644
--- a/hw/rtc/ls7a_rtc.c
+++ b/hw/rtc/ls7a_rtc.c
@@ -406,11 +406,10 @@ static void ls7a_rtc_realize(DeviceState *dev, Error **errp)
 }
 
 /* delete timer and clear reg when reset */
-static void ls7a_rtc_reset(DeviceState *dev)
+static void ls7a_rtc_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
-    LS7ARtcState *d = LS7A_RTC(sbd);
+    LS7ARtcState *d = LS7A_RTC(obj);
     for (i = 0; i < TIMER_NUMS; i++) {
         if (toy_enabled(d)) {
             timer_del(d->toy_timer[i]);
@@ -467,9 +466,11 @@ static const VMStateDescription vmstate_ls7a_rtc = {
 static void ls7a_rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->vmsd = &vmstate_ls7a_rtc;
     dc->realize = ls7a_rtc_realize;
-    device_class_set_legacy_reset(dc, ls7a_rtc_reset);
+    rc->phases.hold = ls7a_rtc_reset_hold;
     dc->desc = "ls7a rtc";
 }
 

-- 
2.53.0


