Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8C1606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+WI0wbQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYz5F-0007K0-8F; Thu, 03 Dec 2026 00:10:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4r-00077z-Mt
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:58 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-0006FV-0H
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:53 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so4053863a91.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274588; x=1796879388; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HcN1nqNh/AynJYpUWTHVns5IljFZoF5UgvpGt4MIm/o=;
 b=n+WI0wbQJ6ww8N7IdxWi16C6FKcXbRBLLhAPJRB3sNaDvEXDmFiSswHx3MeLO6x+Zb
 0dP98qCiwP9HZkDnSp5shSEqS6JzfjiaUBeIwWDDaDWqYIqt53cO527DahO2F0TAX7dX
 T6UEpWAMkGTR/StexrrKwNiAvbRd8xdvWbd1LsNvjckS7SeNxL4BqT2KA+5kdohosr7A
 6CibIlY6WSL7RUEioFcUBHRp9bUz+bop2yb7iCOggJDj23hooNwBSmia32f3bRlOjAeX
 oehOa0wjIPU9az/OP+JlvtegjmCBtYreqrMS/njiDEDy8woeUyGpqYymj4hPRZm3sLgu
 D9UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274588; x=1796879388;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HcN1nqNh/AynJYpUWTHVns5IljFZoF5UgvpGt4MIm/o=;
 b=L0S6mY4vWjkV+Ky+cRp5d4q0HiKJ5Em9CFFlRCPKxSX98BPAUiQkPNWcPyNZV1aqYH
 iQ23dvtGPW7/FWz342JvKVmDQ3LKjX6ewApCHalwE62r4WDkApkrsT8dHP0pokTKAVyX
 7URQt8c1hOPzMdbV5tfxhJODYX5NhImro8IcawXwQzGIRorR0v5HQBcwW22aYsKQU82x
 +Svjf3PaqwFy4n+SMceCCB37E23a6TaiaL9lRxs762tNBRu47oYfGtRIE9Yf9xiwYGHl
 qKjzkOclnsJZaEyiTpwQXiKH4j8cuyNthmpWDED6I14fYi+I8qnptBHqj/nF97PmDx4c
 j0cA==
X-Forwarded-Encrypted: i=1;
 AL+hErFax/+pFBoJw61UcpgDz57eKweOcwG+cKvRVrrOsFqlerGiXcuHbeVc33XKBZDZA/j45xJeWwSuyQ==@nongnu.org
X-Gm-Message-State: APuU4Z+MKu7sdy1C3Ul4bJRQAWriy+VxlcOAOroorBgo4g4cfb1mpLA+
 9wtWJLnvQO+pwkvdgnRA43K2JWjeCA6c7q9PIUi/yoZ78VBRkn2v2sYFFyyJJGa4
X-Gm-Gg: AZFdTZekjNVMcckOSTobkF+cu/wtfT3BaPIuZF25HK2FshxrPtKLOgtz75ypBsQp3CO
 BCsTBxcKFX+GtRvUS+VAfoRpqAsJUfPolcPNbHcVJtFSSJE6FfNuTce8buFHimzBa7FZAAoLGZF
 8jbWHT4fcVFUYcZ33P8rnAGk+h1Gu2Nfa4oQslyOm3RGQwonCiYzjYUX84SFklgBVkhysDJHvFv
 AAcYye7PCfHTH6hTEd+0Vh9oIj6aOZaqI5qmeoIlgp8FCzOjXLOmqUo7BOnnxSmBdK1rNrKUEd4
 gnPK1c8vE/1QlVRyMtgwQHLaMnFkzv6FML2t2Xa1bcv6etleU0mkxAe3dvm5cj/anpNobpjc2cc
 +ZwWLbjtiowWdBIMnnKtgpJhMVHjOW5uqlUIMQY1Zk8a9RVt1y0NZ9/r8CU0+voYwyxP1/QmVLn
 gIz8QS24IJwd0uzryO52VXl2nvReNwmzYqnoQoCqykOt4qeqIsJcQ1Qgmg7tSrv+eaUJK8t+HnG
 9Vw8JPRcBkF7i1eZdaeBPoe0bGr7mRFG0JsU1NMQP1ZsIATOWJE+GKsGdOl9G6zmjeQtWFnBhR1
 iuxZLebFiS86mPqfUlll0mNUt3Wf5F/VmglmLvZLTRFThh7P5QANq3Qnqo1cimVkBs2Y4uG9rbf
 BVHLDomXddPev0HmCgC/b18g/J1GzbYA3IcfM+/a1IlpIf+ZSVPW4
X-Received: by 2002:a17:90b:2b50:b0:3b4:c66d:262e with SMTP id
 98e67ed59e1d1-3b4c66d27a6mr28564105a91.64.1796274587808; 
 Wed, 02 Dec 2026 21:09:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:45 +0000
Subject: [PATCH 4/4] hw/intc/xlnx-zynqmp-ipi: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-4-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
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

Convert xlnx-zynqmp-ipi from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/xlnx-zynqmp-ipi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/xlnx-zynqmp-ipi.c b/hw/intc/xlnx-zynqmp-ipi.c
index 3538a0e5db..5fca0be985 100644
--- a/hw/intc/xlnx-zynqmp-ipi.c
+++ b/hw/intc/xlnx-zynqmp-ipi.c
@@ -260,9 +260,9 @@ static const RegisterAccessInfo xlnx_zynqmp_ipi_regs_info[] = {
     }
 };
 
-static void xlnx_zynqmp_ipi_reset(DeviceState *dev)
+static void xlnx_zynqmp_ipi_hold_reset(Object *obj, ResetType type)
 {
-    XlnxZynqMPIPI *s = XLNX_ZYNQMP_IPI(dev);
+    XlnxZynqMPIPI *s = XLNX_ZYNQMP_IPI(obj);
     int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -358,8 +358,9 @@ static const VMStateDescription vmstate_zynqmp_pmu_ipi = {
 static void xlnx_zynqmp_ipi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_zynqmp_ipi_reset);
+    rc->phases.hold = xlnx_zynqmp_ipi_hold_reset;
     dc->realize = xlnx_zynqmp_ipi_realize;
     dc->vmsd = &vmstate_zynqmp_pmu_ipi;
 }

-- 
2.53.0


