Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF157606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8y/UJvU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYz5Q-0007NU-Fv; Thu, 03 Dec 2026 00:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-00076w-B1
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4m-0006B7-J4
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:49 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so2837477a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274587; x=1796879387; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J/YoE6DoHUWrZK7WLxlwkd6sG2m06uhvxcZ5csLm8TE=;
 b=V8y/UJvUNf/9qF8xr91bhzDWFWrPGUC36z8hevPhxzRZfa44X7F3U84obZxxnWHsaH
 QkEzZEPdPcXDIMG+XSIpJP3rAx/4zJizoq8YGhMBc/O28OX3/z7q8gyOueRTmz/V7a+g
 +FIG8eOOFivEcvs3XU8KPppC7Sl00E2puekFl3FzvkIBxCR8hKZ3f1L5yc63TpM/SPd8
 v064GAsEgz66q42hKRViZsTuB+MRqa7Vy6ZwdFfiTcKE5M1lhlzOgkux2SUQggTEYZxp
 FgHGoQjWdPOwrz+dcHoMw+lP7wgJWwrnUKyAR9p7gOzcpApRLzTP8Lm28IOIjbHikb0N
 Wecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274587; x=1796879387;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J/YoE6DoHUWrZK7WLxlwkd6sG2m06uhvxcZ5csLm8TE=;
 b=vrseU6vKZ6r0FIEZuSDka6h3B6Xph32LcsNxBTiXsdZGjyPV13ZZUipxTHLKWjEb95
 hWTt5B2PwRj8lsGKSZGd2SIR0ddDU90YtkHq0aOSaAe5cARqpZoeVM4PIhwwfqQJ+YXv
 lsdB7Di3xWWrSHuPtaeYcXC/zKpaaKLG7pXSAekTwkZs0X1O1ZiYEbMxo4iVMh8CIjXI
 nPDj5jTOYADdkO1cb+zBZ4774V5+Mm+7XiCACO5FENSiaE57UIEHKsXXbF1vyRZr+ZW9
 AmJTqtpz/n03VBrRBkcdQj8y+6I1xigkQVmViBnGyDD1rmmcPr5/Yd8KDktiqbGBjrUR
 U81A==
X-Forwarded-Encrypted: i=1;
 AL+hErFcNbSCvZ1qjh7cx+ImSV5w4tuf21w4Y49T1KG0M9urpqlvgptVul3Q5UrG4rFB1o4DkWslrEL0Gg==@nongnu.org
X-Gm-Message-State: APuU4Z+d3v/SKrbcGuy7ua+VLVjEDwJAimw8zEuboMVDjZeTo2meZ/Md
 QgbwY7sKqy6pHSnKhoQ3MuUN3ovGbmzxJJz0zB2XnWxwT+Z1bo1rwefASWIV7otg
X-Gm-Gg: AZFdTZd69DT6M2+jlotNwRJSHVy/nZphzcVt9ecmF4EVpGM1EWqiP1bbeF5mJUPdidm
 RFuNBU77GYzilBdo26mSt628dhLvoo0ivAhECzntZUE+5zDw9Vp514q5XxaysEfe4PBL3n939D/
 p4B4cmRXAFUQ6F388U8FibU6VI+exYxMIHbqNL4xoBZC24y81E4xzye8ThSETSzR709hI47VRaf
 cpztsM+toQC2YrSqwRzoUVRGYkERoCJf8cMlMNNguobfGHJwK6zjrTkReplZxhuh39Jl0a9wqlF
 fP3EimsHCE8V4ZACiFbxgHkrfIOXT///Xj+l/wAVwKi/M/6g/2rRjZAAf+0dVd/T1sr1YUbMENl
 /1lx8KQdXJNQiX4ALFDKFyJd19VQV2JcRe5f9EW/ugH4uQNy0+fOsWYBcbdyXYTrXiWtL1kc2EO
 jNH6UP5clNh11Kkbrk3nL+HcvcAB2DGWTGEmCldGariZrzfnTmqQkfhaTrDKoJcaDtuKZyER79m
 vEi2ZHQ02+e8PCuiT0uLsdxltSPmR4c+CuAqq8nQuFiHNZCK4JyZK09u1Q4cY540BdHK5r2Vr19
 xiw/7O91Ydl2TnK5JbB4AJMNbaYGz1OZVwNYujGRIQ59iCh4kgDAYcjeZ3J86HlIN4I/3f8OKdq
 a+rnOe0B5AXbiHEv2JY9MB/uiy8Q3iWA=
X-Received: by 2002:a17:90b:3810:b0:3b3:cb3b:1965 with SMTP id
 98e67ed59e1d1-3b41c8fe1f8mr42758479a91.16.1796274587020; 
 Wed, 02 Dec 2026 21:09:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:44 +0000
Subject: [PATCH 3/4] hw/intc/xlnx-pmu-iomod-intc: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-3-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert xlnx-pmu-iomod-intc from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/xlnx-pmu-iomod-intc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/xlnx-pmu-iomod-intc.c b/hw/intc/xlnx-pmu-iomod-intc.c
index 0d9e85473d..801dfe59ab 100644
--- a/hw/intc/xlnx-pmu-iomod-intc.c
+++ b/hw/intc/xlnx-pmu-iomod-intc.c
@@ -452,9 +452,9 @@ static void irq_handler(void *opaque, int irq, int level)
     xlnx_pmu_io_irq_update(s);
 }
 
-static void xlnx_pmu_io_intc_reset(DeviceState *dev)
+static void xlnx_pmu_io_intc_hold_reset(Object *obj, ResetType type)
 {
-    XlnxPMUIOIntc *s = XLNX_PMU_IO_INTC(dev);
+    XlnxPMUIOIntc *s = XLNX_PMU_IO_INTC(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -534,8 +534,9 @@ static const VMStateDescription vmstate_xlnx_pmu_io_intc = {
 static void xlnx_pmu_io_intc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_pmu_io_intc_reset);
+    rc->phases.hold = xlnx_pmu_io_intc_hold_reset;
     dc->realize = xlnx_pmu_io_intc_realize;
     dc->vmsd = &vmstate_xlnx_pmu_io_intc;
     device_class_set_props(dc, xlnx_pmu_io_intc_properties);

-- 
2.53.0


