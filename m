Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DD9606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSJ2qLNJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLiB-0006pp-AG; Fri, 04 Dec 2026 00:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi9-0006oB-Cm
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:57 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhv-0006pi-4P
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:54 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f07a960666so5862255ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361580; x=1796966380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gD1F5ij7qsMljjMLEZ9emKx/kmTYhlDMaBQ3oENYkH8=;
 b=rSJ2qLNJ7FAK0n7ZA/YsYG8islE2LglGDZ8BFh//RhfHS2HIkBULHvh901dShbWAE0
 A473O8ZvTqmcaxjEtzfIeAOTp3Zw2AHUjv0bo0orkAKj38L8Mca1tnlbnfqHT0yVPwJW
 wV1rsGguGacWMkmEU5tHYXHvhMteHJU5AZX1JwmIW3rX/7dXiEhSD0PNnSYxFc5sOPpb
 awObKLgMAflvcVpx/HCrW8cZ+NMsMYzrMimeGUssTgzop5qhaUic19YMTayScPHRZL4s
 LxcU7rjqEVyhp//E//SJnMG2y5WUYtfHeH7697d097ClfA3Sgi7wH8/YY41WQnkkF9Bs
 LqKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361580; x=1796966380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gD1F5ij7qsMljjMLEZ9emKx/kmTYhlDMaBQ3oENYkH8=;
 b=1jeJrs/H5zskXft9/aK47Dfz9Kk5JKP4M3miCom3BpbVhfmBCCHwTQINAAFL/iTBPd
 WH2MTHIXcy3kI3SDFQVJPpoYiPg6DgOF7ebEjLaWCy/xpmN3bm2qs504k9jzKYwJ88eG
 8rQLOH7Bxvq0sHlJLFiLQ5/bKDlGQ/V2kTwIm+S74v9oI9h3Y/IhVGu6LBhtmjbk3qxN
 P30J2z5Sb2juooIP9KGa92MVb/+5LRXw31MJsNcpDtdJ7KTaChkkLVyF6NYqgcivBj2S
 PSYWJ7TtMmI4c31/eUTiWKCCIigt1NiKUSubm8iEKymZK6ZnqrZoFkFgpBT2hqECrZpk
 srPw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/FCzYx3SQIm0N6/E5P5bbJsqhViCZ/pGAFdfepNAq4kfvWUnb6yFzENyEVrg3c2IM8Il+cliYjg==@nongnu.org
X-Gm-Message-State: APuU4Z8F6aeQwoF5IWeonxuniiPSu6vf2esksEEMh2oXn0G90FrmnxL/
 ZyiDQnks59ObyV5EufBXE/PH/Dawy1eolwE8NRhmHQ6y0WNCz7SRD2w+mE5WgNVxedY=
X-Gm-Gg: AZFdTZeK+A/lrixDK5j+23PJMGinWZEzhR10qi/7RD1+KpWkb6LeW7WUhi7qplcDRPr
 soAhjeyHC2MF51GGVLcojY8RMDOJ8TGPlD5E+UmbSUfAvZViEsb53PnSDgieuoRnzctdmhYEb4M
 nLCBPBaCsUmQErjxUllZrKTnAjPzlUonPztPJPqoB9iiLIZAolmhsH4coryIIGe81ErR+Pdd6Db
 pqz8TqeiyEL+kSy7EWjQHDQdKv2WEs2puGGQi8W649h59fwqBuSP3kTZHvNzNumPpKLRA2aAMqe
 7KvZMD1N8JIG/q0hRyDNdqUvpZE1dmTg6lzeuyJy956CaVcWeIwV+dRheRSYiwH+Spx2RFMJ8yW
 09r1zTmWY/hTHx1L/9h3hKZ3Pb2rHpru/ZNDDfz9f5dxdAxCwAiq3mmQzbNyHLMJwaPd71pJ7bz
 qa2anuD3yLzVZA1kMiekHSBv/NAXrS8ak6FNOZL0TbO7L9X1qRqPpZrFtfpxXUCSVx7OmMvksL8
 nk/KEuR279caIMsCABniKCjwaUreTT8o8JO9ODdFZXTX4oli1lCpysOCwJ2cEO24E8XBkvb10VE
 qs+mcWmRXXCUUsNtM1W2bNuOq9ZKNIZxpzQTMiVj9kUgUfdsNUNJlsuUNsAsHSBPoGXoYMTqbOZ
 vGiA4MJyc+yZuskG9Fbg/5LEVpFk0HhPbJK3TzDtqtIK2pEkSrj3m
X-Received: by 2002:a17:903:1ae6:b0:2f0:6cc3:74e9 with SMTP id
 d9443c01a7336-2f1ba2455aemr8373085ad.57.1796361580530; 
 Thu, 03 Dec 2026 21:19:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:37 +0000
Subject: [PATCH 4/8] hw/misc/allwinner-h3-sysctrl: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-4-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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

Convert hw/misc/allwinner-h3-sysctrl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-h3-sysctrl.c b/hw/misc/allwinner-h3-sysctrl.c
index d37c0a6e26..c49f4eb016 100644
--- a/hw/misc/allwinner-h3-sysctrl.c
+++ b/hw/misc/allwinner-h3-sysctrl.c
@@ -86,9 +86,9 @@ static const MemoryRegionOps allwinner_h3_sysctrl_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_h3_sysctrl_reset(DeviceState *dev)
+static void allwinner_h3_sysctrl_hold_reset(Object *obj, ResetType type)
 {
-    AwH3SysCtrlState *s = AW_H3_SYSCTRL(dev);
+    AwH3SysCtrlState *s = AW_H3_SYSCTRL(obj);
 
     /* Set default values for registers */
     s->regs[REG_INDEX(REG_VER)] = REG_VER_RST;
@@ -120,8 +120,9 @@ static void allwinner_h3_sysctrl_class_init(ObjectClass *klass,
                                             const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_h3_sysctrl_reset);
+    rc->phases.hold = allwinner_h3_sysctrl_hold_reset;
     dc->vmsd = &allwinner_h3_sysctrl_vmstate;
 }
 

-- 
2.53.0


