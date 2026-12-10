Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DD8606A689
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 20:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVzMTbgp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbkNY-0003Me-Do; Thu, 10 Dec 2026 15:04:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yshukron70@gmail.com>)
 id 1xbi3Q-0005Dh-E6
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 12:35:40 -0500
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yshukron70@gmail.com>)
 id 1xbi3O-0001Ya-UD
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 12:35:40 -0500
Received: by mail-qt1-x82a.google.com with SMTP id
 d75a77b69052e-53664b4860bso10504201cf.1
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 09:35:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796924133; cv=none;
 d=google.com; s=arc-20260327;
 b=gC68ETISP43pFHMQlVMXBLMDLCLU/NHhAwrkS70YTu2IbDVh4ayEezQCQ8mW9r9heH
 7+zHQixdf7FiUSJ63U1RC3ogQ8hs50kIKmkqNP+kJTfiKczMWwUyCj6jFIItEZkZcvZJ
 1BAVudaYgD0JQvtNNAmQto8S/KXLqm/1oW1GTRxw4Fz3VJgW06c0Uma+fS2hBDYhbdpk
 Y/tahm93mXn8uWxsIBcdeMhKWfBBIOpSNVJ9DHROd/DJgbCxZP3x1cctCJWXa51rCP6b
 voi2wmoAjBHEb9vAyvc7AZEP587Um1vX/lsRTKnm/O+68y/mgSO67UyG9Gv33wTAKWma
 DTDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=p794QISl35bGcWonCjpiYp7KfjZOBDAaDR29gD7gPs4=;
 fh=BTQj4wDSbIWq43vNrDCXMfHPcw7jj4XRNi7fDFuMk4E=;
 b=cXBJUoS0RHKfgynHknAb3nrWQ2JrDK46st9NUgV9YDbEFd6gXCB3N+ztB9OOR5RR9+
 Cm859fe3rRczefPwCbsIfT3fyJiz4vOLwgD+s88idn9fqyw4eQFxaSCsLgMjOT+6Jrlb
 pZ2DeMOqm9GanobLdMB94KqBnD1YUFfk9rJYEePt4+FJIUpORo6bdB1XHjoA+PfLVpPI
 myCA7CJKjT3iky1q2uPWkHL2K+x562K98WhGuqUwjJ4XWqJ1MYrE1KUBeMV+sDtAitTW
 U32FcJENhU5iPV5dTP0dmrOjzHhkDZx8CJymZyHR/rHAQn7BMEYO7Y4eU4KduEXWuWvy
 Q6zQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796924133; x=1797528933; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p794QISl35bGcWonCjpiYp7KfjZOBDAaDR29gD7gPs4=;
 b=DVzMTbgpxFLecginXw9Xw9sBxzOg+XapghMoveFEYMOmzt0QHn3nJwM1VAmSX5p5K8
 ZeGPy+IdKRExSBchXgVPku5nl6jsvr0F68gw//3LPRNjWH/WPnjkw9NC2BmmMeHFDnBl
 iv3nGSfXHq2raUtTNHTKc4tmwn4seFOiZywFMBEclQBvcFRC+lUoOmI2ZehkxdZvPFD0
 AWJ4FubDXyMXkKHFY66hiX6wiqYEPVZ0mXHvv5V/PdfIx9olm2T1WUyWy+WnPc9539IZ
 NYZyiJOpukC3D4q2gZHprSbokx3iGRhleetAcgPrR3809G3hw1QC3kXpDryVwLx+I7JQ
 l/6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796924133; x=1797528933;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p794QISl35bGcWonCjpiYp7KfjZOBDAaDR29gD7gPs4=;
 b=jPCnQEji16N9ELnFR/qSffwwFowN+Iz69s6fbNB/6fYsMFtXQOGa30FikI3QemtQJy
 A4Scvvq+jGa7bV1COv0Vy30QbB8dyyj/sO3t2F+f8Aq9LypYQFVVeUOOanVaztqagvuQ
 BT+xuHZgvQ/R5xf1p+jrRBy6xLIK7KGqhTO0sumvELnBMTwTip+68OXmbF/hIIPA94fC
 UhI5/zn59//ecgj54xDHLhkbFcgGIYXWTFH6w+LoEVWnOqMSzsGAu3Z+wK7Yg3VnGuPy
 7+//lXVa6DIz6H4t54c0HA2mamwBt0kmsI/yqQtQLPPgfScDz5XFqrWH99loPMCEXrpW
 HjQQ==
X-Gm-Message-State: APuU4Z/TW4D/3EqRwiSdx2/sR7VFBqJy9DATwD+1JF6YKTzNKRQ95wt3
 3X8gXMiOK3Ts7zkM/3UDY+SlKO7AC+JAYbtCR1jAaIQqkEz6l1Az3cmiHTIwAVumlRUYDAadQO0
 eN3lkbpwyddv8CuuTfpjPvEAazeIpT+o=
X-Gm-Gg: AZFdTZcDT6sWBFt9GVI87jrwBACdDv8RhlqQ7RTStIYpHX+NisMjeKdHV+WBg/6oQzL
 8LRdKKaSX55f3Es9mXe9uRGK6AgivmZKcw4WU4aao7fgqkRQbVNAeDv2sg6Pvk+GGNc6PuI7egy
 rL/AXDK68GGbEQ3qFh7UhShWf6GNjpOmgcxxThIXC7+4YQ7eOnT0B1EqeiXSBhfyEP2JQ6PQqF7
 5khkWXRccJVIwrCINjB8GSJAQ7bBtHfPtp5keQcQ14rHRI/b7KLWPqpghn1H0TrkKn7J7WdVB1u
 UF1Lpr/bB2Wid5G6FSYfA0xEc1Zfq57WsGQITV+VJekfEUDnax0U8ZP5e4XXPpPRDMWs2//2Xx+
 WS7EATozd7v3QOIuIlM/M3XN+L/yFArNbEmAzKJMMjfu0A4YTKC+8PYcB9vs9wCZhdk9vq58=
X-Received: by 2002:a05:622a:64f:b0:55e:3466:b68b with SMTP id
 d75a77b69052e-55e9908fb4fmr6649321cf.16.1796924133207; Thu, 10 Dec 2026
 09:35:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Yossi Shukron <yshukron70@gmail.com>
Date: Thu, 10 Dec 2026 11:35:22 -0600
X-Gm-Features: Aa3M54qPkgiKrRWVe1MQfoEOqw-LMZwvbgCEu3uE7J94V_iGQ2zsquva-B0ZqrM
Message-ID: <CAEcR=VC5Pkv8xhuZYjrzPCp_58WRGeoeSwwPNGdW+Y3KYAP0YQ@mail.gmail.com>
Subject: [PATCH] hw/arm/npcm8xx_boards: fix flash device part number
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, kfting@nuvoton.com, wuhaotsh@google.com, 
 peter.maydell@linaro.org, peter@pjd.dev, chyhuang0417@gmail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=yshukron70@gmail.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 15:04:30 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Delevoryas <peter@pjd.dev>

Set the NPCM845 EVB boot flash to the correct device model.
We did not have this NOR hardware on Poleg NPCM7xx; it is new for NPCM845.

Signed-off-by: Peter Delevoryas <peter@pjd.dev>
Signed-off-by: Lyon Huang <chyhuang0417@gmail.com>
Signed-off-by: Yossi Shukrun <yshukron70@gmail.com>
---
 hw/arm/npcm8xx_boards.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/arm/npcm8xx_boards.c b/hw/arm/npcm8xx_boards.c
index 4b3af16503..db2ac6f2f2 100644
--- a/hw/arm/npcm8xx_boards.c
+++ b/hw/arm/npcm8xx_boards.c
@@ -196,3 +196,4 @@ static void npcm845_evb_init(MachineState *machine)
     npcm8xx_load_bootrom(machine, soc);
-    npcm8xx_connect_flash(&soc->fiu[0], 0, "w25q256", drive_get(IF_MTD, 0, 0));
+    npcm8xx_connect_flash(&soc->fiu[0], 0, "mx66l1g45g",
+                          drive_get(IF_MTD, 0, 0));
     npcm845_evb_i2c_init(soc);
-- 
2.43.0

