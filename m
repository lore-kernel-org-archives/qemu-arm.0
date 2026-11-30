Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36EB606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhuyGgxH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1rn-0000HW-2s; Mon, 30 Nov 2026 08:56:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwlp-0003t6-FF
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 03:29:58 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwll-0000nH-T5
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 03:29:55 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso5307627b3a.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 00:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796027392; x=1796632192; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J8yVGWZ/OH60gQk8/x4VwA0oE6uRxm7YkndOM4c7nXQ=;
 b=GhuyGgxHMk8kdLcoRjwM2ioyqqDfDcNzrNG4gIwphh3lCkTNHmw2STCMpigYWkxdx0
 Y0+E38tauMbMQlST/xoDsWtbXLs4xvg9bzygD5N15qMJckwDa7kiKpc9Jx6hV32bB84g
 ut/FJNxbk1lTrgx4ypuTs2jy/YzDphHUuWclEOpVChbcqFJzVxNPIL/EUgpn6wnjvskb
 WV6lDj+hFWiD+YWvMxetKb96u6MlGHx1fcKYyqOIGbB89+Nb3FBLnTHBlr7vrEzZchjn
 5jjtVIdSHiSt5itk0YTCBe6FvLuw5Cp9q5e2xPVdgFZSWevribWsKn1lNCrKZohTz98B
 F3bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027392; x=1796632192;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J8yVGWZ/OH60gQk8/x4VwA0oE6uRxm7YkndOM4c7nXQ=;
 b=mhmYL17jGS9dAdqx1BlaBKvFtldiBCf9fq4M5nWkqKfmICDldVYUb1Cs7avRuB4zjH
 S/Ne7mVH5ft0LcpPPK36pJoigdaJRuk87+2fvt8pBR6NpYZUt694KM/J8c5NqTXAc62u
 DOw/id+BpT143xvtjhObOUawcSdeqnnriHhaHpSnb7MMMfqNFiEnzj1sJGhxBceE3Ehh
 rNCLqBaO/pjgKdKqDpmmTqs+N7wMH0q3QRK7LO1okv5sjGARaFIYFjP7psAbGPZ+aknL
 23jTzLB/aTMSvlfeD3DipcCpR4wxfqFjG/0QmImUUEL+lpnTPog1Lfq3C6WfeDp1SJZ2
 M3Jw==
X-Forwarded-Encrypted: i=1;
 AL+hErEVfY/iIw48mvlkt61rlvwb0lcBQDeyNxuo4NZrdO6DEEFaQhKjgv8h9+59fXkk4cM2WWH3XWiEpA==@nongnu.org
X-Gm-Message-State: APuU4Z/UMB2Afw3/Uo5IDLgrY9LJM60Cj8HNa9vgoqgzL/wrNxLDzDCU
 W9HqVCuQFrIi8R9D3B1cqU+sDnmbSVOH2xGy5iDdfMRsHkIaSNIt+dl7
X-Gm-Gg: AZFdTZeIBHnEwXCKNWdJQB8oDYRC+SCFdk5r6+2PoyNbVUOqvZQdGSl84m43HHStBv5
 trBZAt2T6ttMoVdK3bIYET2QpiQbymNBshBNv3HQBTuXngaA44lHZ7O1MMW1jS9Vh9+9Y9tRWkn
 FoE6zveCEp7xmutTQWh/xZdlrHpICf5vBeaFE1zG6Ba41W9MVSTJtTHxSExk8Vgsaw5nXTqcpFu
 uaCJbHZ4GLUX92ijp6ZcL2yAbU+w8cIPG6/d6W645eaaqDBgxeFY7JjxlUT+efwTYWrexmKiSTy
 QL7dy5StPGwrM2ofepCB4Cak/qfsYB7WCpnUI5/zUktkUAe/J8yBYu+jPL9gRFtsfIDv6lhDhlr
 eUTkiqXttQat3Ktu7QPpYQkI71brpRBnMeTkqCdtsSlKUldzy/bnEhDLH78aNtlJIkb0ujs3VJR
 D/fuOV8BQd6uWFlGwE7FY1uzy0GCjykRbhEBjGlvv7gyV3rrkmJHyM/2vUGPFSkM755lDv5ZObM
 OANsXJmqTgo8pubSMEViMRNZZ3JP25UNO0ZXz20W6/0hP0bA0em5uqJHS61bAfXsJhrtyX67VtE
 YpQzqo7Kdey6+MA8cqHPmrOxcgGHVvGeXmKqdkaZ7wClw8/huQnI4EIasv5CUNp72YKnU66p0QO
 8O1SLcbjKebRQaRy8G0PvR2EAbLVKIIuG6XmTJKZV2oSv6C0Ifr5a4A==
X-Received: by 2002:a05:6a00:2e9c:b0:8a0:1bc5:b172 with SMTP id
 d2e1a72fcca58-8c87d022b03mr21686246b3a.20.1796027392210; 
 Mon, 30 Nov 2026 00:29:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm11533712b3a.49.2026.11.30.00.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:29:51 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:29:49 +0000
Subject: [PATCH 2/2] hw/dma/xlnx_csu_dma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-xlnx-csu-dma-cleanups-v1-2-6a56557f5428@gmail.com>
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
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
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 08:56:01 -0500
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

Replace deprecated device_class_set_legacy_reset() with the three-phase
Resettable interface by setting rc->phases.hold.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx_csu_dma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx_csu_dma.c b/hw/dma/xlnx_csu_dma.c
index 9031323..490fa6a 100644
--- a/hw/dma/xlnx_csu_dma.c
+++ b/hw/dma/xlnx_csu_dma.c
@@ -629,9 +629,9 @@ static bool xlnx_csu_dma_stream_can_push(StreamSink *obj,
     }
 }
 
-static void xlnx_csu_dma_reset(DeviceState *dev)
+static void xlnx_csu_dma_reset(Object *obj, ResetType type)
 {
-    XlnxCSUDMA *s = XLNX_CSU_DMA(dev);
+    XlnxCSUDMA *s = XLNX_CSU_DMA(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -715,10 +715,11 @@ static const Property xlnx_csu_dma_properties[] = {
 static void xlnx_csu_dma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     StreamSinkClass *ssc = STREAM_SINK_CLASS(klass);
     XlnxCSUDMAClass *xcdc = XLNX_CSU_DMA_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_csu_dma_reset);
+    rc->phases.hold = xlnx_csu_dma_reset;
     dc->realize = xlnx_csu_dma_realize;
     dc->vmsd = &vmstate_xlnx_csu_dma;
     device_class_set_props(dc, xlnx_csu_dma_properties);

-- 
2.53.0


