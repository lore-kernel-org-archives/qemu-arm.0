Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B71B606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Yr3sx4s4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ586-0003BA-BP; Thu, 03 Dec 2026 06:37:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ580-0003AX-WA
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:37:36 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ57z-00067u-DT
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:37:32 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso143960025e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796297849; x=1796902649; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rwE4G3G/9JXV8NZSyhn9B3Nos8aoN4GeLn7dH4w2GNE=;
 b=Yr3sx4s4nfpMdlCnFSKdm9azS3pTi6TlP02X8IsR0EYf+Eggz5HG1KeTeToe3cudVF
 Oqt4utdOHhs3fUfV0FweAPVjdaGTOiPY6iEtzX0cK8rRCQuFrgpqanV7qBkTUr30pMn7
 Yk0OgVy5mu5W9ORcF966RbFWxXExc33vSevCY/S/7ueyoXPnALUrtMx9Oua/lIUZqkoO
 X71+fkFZ0nFJMeWpCVp8A5Lb++lJEOPs7xG0bM/goYJzv2Ao4DxbtDRFfdcSnI1sQZtm
 Oo5KZujtupi/r5OMQiU5q08RkcIMTVChP3Vpe+XUUUDxJjimglYNzZ47sN8wevT7Kbmm
 1KCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297849; x=1796902649;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rwE4G3G/9JXV8NZSyhn9B3Nos8aoN4GeLn7dH4w2GNE=;
 b=vGA7i6nBw6R1xTyr+p05GH0KYQBCpns8N6+Mhh+OzaplzzRpEY1rcjbe3uSQOdAiL+
 yXo0qCSN88q2T9RctUTnZuRUVV00EesjDMF6dWDQcSl7XA9aIXo3t3n0bULzMOSJV9ey
 zsPfW7TfJjCpiZ12Ry1JN23BtXh4j/jugCfn2hwFwQYWgtACayabKuZv+7n3hAGIsk9q
 AljliZeaYwsbENGQpcuqVCjv/x8xt2swQmRh6LJLdKEesFctrPgrLC9JTd/oUrgJi2+y
 8hJahqGVEKC0gINZQlCuXg/qwhVam2o3Unl8kk3HvTE4h9LvvOpf0nhNAtVfPHcbcXdm
 IroA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGE7yr6s4V5x+w8m0TPzJYWac7zlL2jFN9TcLzcgimbS3g8ATsGmKgMCz5xQmXQZ9Eb8DHwjGeRw==@nongnu.org
X-Gm-Message-State: APuU4Z8S05swirHs3Vcc6NVNVSSULxif9fM/3v+1OCxhhffXTYJi+aBk
 fiKLuM7IF05O9sVZnhbq6D6JAtUO7KP5m9E+E+R5bCwG8AbTTmBnH3duyxkz+hkzh1c=
X-Gm-Gg: AZFdTZe5T/wSRdUruwn9QuvN3kJOPiLB18f5ZgnfUO0nnavsLZtpAvVfXMax/bQfrq4
 i21F82WVhbQytxOTIWwbxqQRxoB+hC6H5B3ov8k38JfZClw8uhD6w/u7kYHg3wRChaoyRZckGFR
 xJudq1zfgTroMpTe7/ID6qPsJqcd8iO+Yk7qA/Ob8WfYBc4xchBC2GRbuPDbQ/g7ZZ9D7LsNz8R
 eUusGU9YT+Ey0fhMrw9gGeN+l6lLhvTCWsLutpZ0Cm665rWis/mxf4IWHlyS8elVewhI1h6x5Pz
 HzSoVkGZGPzGL0eV+auJw3vxyd27XG6gyIfGaQsNWM8LTtC11RMFv/uiUZLV+23cQSoILr5h8hM
 KsRS7qPvgcKCUAj4QXiaWQTzvEPSTqZGQQBQoI7hoZjQx9R2Eowhsa0vbDg36nDZ/oSMdm6gdff
 iycHu01TLq0HoAMWvtqQWlzAYLMO5lKAZLZd7UAvVfitkJyq8fjdbrfVuzdsJlGvGdiphgyErBp
 hMBCj4ebM3ZxB+FlMG3ZFYVDtfMLBtZiiZkTJjinMgAiOXNmM6h5nvh7j+LLRosLDCSQlz95I+B
 4MoT6qChYj8CwN/LH0YmDSd8H1EPBGR7hndmKlrbJqFMWG65Ark1FA4exNG+4UMUU4iQpcWQ7OG
 QycG9UKg21xrUyajirLzwgy9WCj+0na2QKjYRGrhE1xaZwrNBGt/fYe0/505g9NicxmVHaeF46d
 8RuUZhGJIZgI3oxw7ygs/P39XQHxe8VXjwTc8TRxHxbN/nOoXRFAkwPMsXZeVKl72048ZgLStEc
 e7oTc7jOtFWiTC7Uw==
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bb8880abafmr1024459815e9.9.1796297849344; 
 Thu, 03 Dec 2026 03:37:29 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0032c82sm74794265e9.1.2026.12.03.03.37.29
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:37:29 -0800 (PST)
Date: Thu, 03 Dec 2026 13:34:04 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 03/77] hw/intc/arm_gicv5: Fix various errors in
 register definitions
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-4-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-4-peter.maydell@linaro.org>
Message-ID: <tpgwag.quwmu0caabac@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>The register definitions for the GIC IRS have some mistakes.  Luckily
>these are all in definitions for registers we don't currently
>implement, so the errors are currently harmless.  Correct them now,
>before we try to make use of them.

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> hw/intc/arm_gicv5.c | 14 +++++++-------
> 1 file changed, 7 insertions(+), 7 deletions(-)
>
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index 28ef3e71e3f..bbe141da1a3 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -198,7 +198,7 @@ REG64(IRS_VPE_DBR, 0x248)
>     FIELD(IRS_VPE_DBR, REQ_DB, 62, 1)
>     FIELD(IRS_VPE_DBR, DBV, 63, 1)
> 
>-REG32(IRS_VPE_HPPIR, 0x250)
>+REG64(IRS_VPE_HPPIR, 0x250)
>     FIELD(IRS_VPE_HPPIR, ID, 0, 24)
>     FIELD(IRS_VPE_HPPIR, TYPE, 29, 3)
>     FIELD(IRS_VPE_HPPIR, HPPIV, 32, 1)
>@@ -260,7 +260,7 @@ REG32(IRS_MEC_IDR, 0x340)
>     FIELD(IRS_MEC_IDR, MECIDSIZE, 0, 4)
> 
> REG32(IRS_MEC_MECID_R, 0x344)
>-    FIELD(IRS_MEC_MICID_R, MECID, 0, 16)
>+    FIELD(IRS_MEC_MECID_R, MECID, 0, 16)
> 
> REG32(IRS_MPAM_IDR, 0x380)
>     FIELD(IRS_MPAM_IDR, PARTID_MAX, 0, 16)
>@@ -268,10 +268,10 @@ REG32(IRS_MPAM_IDR, 0x380)
>     FIELD(IRS_MPAM_IDR, HAS_MPAM_SP, 24, 1)
> 
> REG32(IRS_MPAM_PARTID_R, 0x384)
>-    FIELD(IRS_MPAM_IDR, PARTID, 0, 16)
>-    FIELD(IRS_MPAM_IDR, PMG, 16, 8)
>-    FIELD(IRS_MPAM_IDR, MPAM_SP, 24, 2)
>-    FIELD(IRS_MPAM_IDR, IDLE, 31, 1)
>+    FIELD(IRS_MPAM_PARTID, PARTID, 0, 16)
>+    FIELD(IRS_MPAM_PARTID, PMG, 16, 8)
>+    FIELD(IRS_MPAM_PARTID, MPAM_SP, 24, 2)
>+    FIELD(IRS_MPAM_PARTID, IDLE, 31, 1)
> 
> REG64(IRS_SWERR_STATUSR, 0x3c0)
>     FIELD(IRS_SWERR_STATUSR, V, 0, 1)
>@@ -288,7 +288,7 @@ REG64(IRS_SWERR_SYNDROMER0, 0x3c8)
>     FIELD(IRS_SWERR_SYNDROMER0, VIRTUAL, 63, 1)
> 
> REG64(IRS_SWERR_SYNDROMER1, 0x3d0)
>-    FIELD(IRS_SWERR_SYNDROMER2, ADDR, 3, 53)
>+    FIELD(IRS_SWERR_SYNDROMER1, ADDR, 3, 53)
> 
> REG32(IRS_IDREGS, 0xffd0)
> REG32(IRS_DEVARCH, 0xffbc)
>-- 
>2.43.0
>

