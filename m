Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0150F606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHiFj9G+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLd0-00021u-Of; Fri, 04 Dec 2026 00:14:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcz-00020o-9H
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:37 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcx-0007Ig-Lh
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:36 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso1117177a91.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361274; x=1796966074; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F+QgwcSlpBjd+Htjb/3FyWGoxjoa5xDg8XUcHwdIQ08=;
 b=fHiFj9G+Px9IKc1I6BvkoqQN0WqdbIrBckpxkfYUOPeowVZBMXYq4r9MdZsaKycCYg
 Xna1B7ri53bDyz+mavev9ZiQgNmS1ehgBWQCNl+QnZRU6qC4TdKrdVgD47o98QHl3BO2
 hbdl8Qt3PY1oYlksiGglSyPvtstd3bwgJaNoI3EHMyygj/J5QDQL3xc24Hy4F9rcb2ug
 IlW86/KWIh1uvTrJh8ZgQK2zVRDtLajym1aPeCOo6tRPACzwW16+sH2RBw9+/a38Sv0B
 FjDETwY4eTE6wT0dypTNEXVivPopAIysSIiCmm23PLgale/lwlkfBnqU3ffiUoo3bDlD
 0XJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361274; x=1796966074;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F+QgwcSlpBjd+Htjb/3FyWGoxjoa5xDg8XUcHwdIQ08=;
 b=DS5F3FNAZ3+NhQM/5L5od4Azhc2/DA6qrFdg0wGU2ogDhmdVw+2qIqu1/cSzMMXhTR
 b3Ef0QvbPNB3et6Z1qZICBJX3h4T2+XWxJPi7xlJ0T1SIHVxKkea0YDTJZF3p8Ic1t7+
 6t+LZdJERh9fOqjLXxOsZj9ZUyxR3E34tDvCndDqx46WxQRAwb1FVkzoFeLOqKhGMCpJ
 Ra/tsOHaFlD2+MaKytH33UuVLyrTCQU1ri6//nmFBdk+dm06nPbtvtoqFIuR6LgUps6I
 FXom07Bp3JaInfrLqLLqIiqAWsHFO5rzZS5ZzRb7NT8F2uQlBDPt4t1wntIKk4o6e+c3
 kNjw==
X-Forwarded-Encrypted: i=1;
 AL+hErGy1VPsr09g2Qw5lpQ1TXA9W6urPNw/+7ZLI6QT6rqbCMhTXl5wsrMRNquVAdcct0qNN2D3Doj2fw==@nongnu.org
X-Gm-Message-State: APuU4Z9suwiko3z0r49gAkXNRlF8dpUEyxW2Z69KfgFIuDBaBMbkxFZ+
 rntKY5ZZpZaXtt7Ty/OOtU+n2MTeMKBIhv16uhXrZdvayUo9Af2Px83E
X-Gm-Gg: AZFdTZcSwmTEeuCJJJuQWO0HY+M/ugsG+SLnuH1sntJiCeCg2aTIa5P68ZWuBzUBFWs
 xPEys3ls23czaZzMlRzx9JVG474rVBhY8UyLduEhEQYXDGJFvDDa4mLdVO1jfj3UEcVVf20HeSe
 l+8oFg5FYshAS6ZQ+cQKoECFteoyAT+0DqxMzsen1ExdlwE3r4sBSw4+KS/Qr5fk+MUcVBkVMEm
 7K3u6WyW7yhXGoz3Bag5+0+HOMHR1N2m3Lj3IgONmplpfJm/iXT6GSE/1z7Ar3UroXqDNR9jeEn
 7XDg6FTJGo46WGXZDBiZqLwHF9aGTRNmVWzBjSGkoQFD0Ht2xtVBhdc8FTTvdODlGcEHua7nkql
 ssR+NXkEZY1+6qiVoAxQXfRgb2Cq2RgRAzBtN4E2YJmRanBkqnDn+2RqfW+CKSPmQ38oYXFV3+E
 9/A+FjDlCaOe873v4Tf5Qr2j+K7NBrZLOGYfMxyGyOvLOIukJCsbu6BEUEkGHKbVHi0nL3PCUnX
 F0Bc41CvUt0v9WTBLr2wl0wUdVKUz86eTSMbrMnGEl2Lt/b3z+mee9LPrbC3tVAPVS8UWQAS/iB
 E0sLahW69oJUtqW6Z/2glpuaQNdpKImB8gtyhh/pkCr2ybf6o9XqAonmvrAo3s8me/tETMfO7dQ
 EKnrGTCchryr/SeVqMOUc3X4nA5t35dA=
X-Received: by 2002:a17:90b:3a50:b0:3b3:b562:899c with SMTP id
 98e67ed59e1d1-3b5e0619048mr470749a91.9.1796361274165; 
 Thu, 03 Dec 2026 21:14:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:26 +0000
Subject: [PATCH 02/11] hw/misc/imx31_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-2-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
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

Convert hw/misc/imx31_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx31_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx31_ccm.c b/hw/misc/imx31_ccm.c
index 3cb9f44fab..ac0d9f3adf 100644
--- a/hw/misc/imx31_ccm.c
+++ b/hw/misc/imx31_ccm.c
@@ -195,9 +195,9 @@ static uint32_t imx31_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
     return freq;
 }
 
-static void imx31_ccm_reset(DeviceState *dev)
+static void imx31_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX31CCMState *s = IMX31_CCM(dev);
+    IMX31CCMState *s = IMX31_CCM(obj);
 
     memset(s->reg, 0, sizeof(uint32_t) * IMX31_CCM_MAX_REG);
 
@@ -307,9 +307,10 @@ static void imx31_ccm_init(Object *obj)
 static void imx31_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc  = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx31_ccm_reset);
+    rc->phases.hold = imx31_ccm_hold_reset;
     dc->vmsd  = &vmstate_imx31_ccm;
     dc->desc  = "i.MX31 Clock Control Module";
 

-- 
2.53.0


