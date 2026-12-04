Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8166606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndUD+GdZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLdA-00028C-JK; Fri, 04 Dec 2026 00:14:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd6-00026f-37
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:44 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd4-0007M6-CD
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:43 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so284335a12.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361281; x=1796966081; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0vNL04HbfA1EysZwwtOTu65chR/4d7de/XcIDt8UGeY=;
 b=ndUD+GdZue8qI1yUXkRqw+GmRpaMmfltRRdPhgdpacXj+OUvnpicBQXJPL/JO3SwVR
 HOG8YCPUR1rYMEyk78vrswrspBNXUrMz0eiV0BwVNXBPKg6vSs/QCZ2ob7cUSylqNOzM
 McOSNUY0zPnhtAm4IC1jecA/2+dVLRLLqtWq1wFwbNja8StBDSncCUQZT37h0QaARz6q
 cHDbj7wb8tJ8juwYHXpDBn3JryzoPmbAgOQQ9Vx8Rs9FZ2oueR6pmZRtSzP7qpSv0UTb
 jIpSkvGwQbyB+uuqs8wc8bv8UaxR04Q4Es4sZ6CHmqbK7/IO4cj0hbwvOUbfWjGaUQZx
 ESnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361281; x=1796966081;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0vNL04HbfA1EysZwwtOTu65chR/4d7de/XcIDt8UGeY=;
 b=QI3hId0/ze8SbVpOg9cjbVlmEcMg4dw/QnvR/PsZBLpZWCazTe6Nkg/0XWy1sDCUYx
 lb//faM172rX8URuDb3AX8IWUK7Wn82GM3OconxUreUncKlRPqSmX/FWu4H/+D2AVWBK
 GoIe3Mv+hrjwl0nvgH4qAXkE3CTIX1SHV9aa9om2RHskAcJBWB9Hf/j9qFTPy1lJT2l5
 UhfankzeTjnbZ0/jGxVpuEOlGMJot54tYrcvcK9cy2CPmtuJxaYWsm5dO72NGZK6NfGH
 2/sCodlCdlXjqtF2qUzfcQLEbsVcm5uf4afV1hA5XVkHGRe1rIZLJoD6TLKb6ZHlfdtp
 2JOw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3RvbTzeifBfkvXwh2pFKL26x6Wae2tpaeiHQ9oJHi+8yAaA9sFfaqnkI0oBMKouNueyJ20M+NgQ==@nongnu.org
X-Gm-Message-State: APuU4Z+SQT+r1hkZZr/vZv1ONE7oxR6HRW4Kh7WHVkBZreep/gI46PJB
 tLkxcqMMDp2uZTbM9bdEzpwlPfK8dajLoekubbYV6i6LXK0vsvNBecaP
X-Gm-Gg: AZFdTZfcDG4IFo3+hTFNs/Lg0IAzZfKspLifg99Qj3b58De8FkzLbPfS2j8DU3XCnDQ
 4TJIjk+7x10GYbjgIp9kNxH8jlUEXojmLOb08lNEm8dHsltVXLZhSiXgBZqkVn6VkESNxQcVBlL
 hwQ6e72xdbFyKLFR0lp7zI9RAQ7tRMLEaOOd/4qHvBGVpMQQM7MU+nZciA8YVgpZhNld8zq44mW
 cq/KxKzkent24jV1krULtna3ViiGuTy1qNrq71IMyx8qqLnpANkxvqdJQS6jo2oEdexSF1OB3+Z
 hj95PnZIjdrH4p8++lrXu8jNQNEUjayc5R3CpdvUvzB2xYikUZmZfWGTRXuyZgN/doWPNfVCUV5
 D+mvMY2yfpuS5XyOpVNJ/G1IjI+iBW5/Pfq+wa6QyJzvI/D+NAXuO2S/RuzepSy/ckTwEor1idA
 yAATDokj7wYBl5uQQeFPda9sOsSoUlb3z06+Oj2weEl0WeBp79b63HYJN4985lpXCeZQvswGO8y
 9ovC1vzesrMp7z0McC6qYYDDAAUIQbr86Yy6P8GbiXaTgFfjDY4OwtXuSDaAuyWaQZ1nq8ORA8g
 rhlBaMKZjIXJIFQ0fC7fdRz6KN83zoO/VfS/tzQCzEKhgWLObuZ8K0cwipDGYRPzO5Wq+yNnPek
 Q6/xldAaH4cmsI7sAGKSQOcGGN9mAltg=
X-Received: by 2002:a17:90a:d44d:b0:3b0:9183:23ef with SMTP id
 98e67ed59e1d1-3b5e054f7a9mr778613a91.3.1796361280635; 
 Thu, 03 Dec 2026 21:14:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:34 +0000
Subject: [PATCH 10/11] hw/misc/imx8mp_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-10-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx8mp_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx8mp_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx8mp_ccm.c b/hw/misc/imx8mp_ccm.c
index 97d363e79d..da4ce52a70 100644
--- a/hw/misc/imx8mp_ccm.c
+++ b/hw/misc/imx8mp_ccm.c
@@ -18,9 +18,9 @@
 
 #define CKIH_FREQ 16000000 /* 16MHz crystal input */
 
-static void imx8mp_ccm_reset(DeviceState *dev)
+static void imx8mp_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX8MPCCMState *s = IMX8MP_CCM(dev);
+    IMX8MPCCMState *s = IMX8MP_CCM(obj);
 
     memset(s->ccm, 0, sizeof(s->ccm));
 }
@@ -156,9 +156,10 @@ static uint32_t imx8mp_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
 static void imx8mp_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx8mp_ccm_reset);
+    rc->phases.hold = imx8mp_ccm_hold_reset;
     dc->vmsd  = &imx8mp_ccm_vmstate;
     dc->desc  = "i.MX 8M Plus Clock Control Module";
 

-- 
2.53.0


