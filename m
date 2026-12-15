Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BFC606A336
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=HVid46fR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdYNK-0006Gy-Eu; Tue, 15 Dec 2026 14:39:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNE-0006Aq-Bw
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:44 -0500
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNB-0007ph-NP
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 14:39:44 -0500
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-5722bc8ddc5so422079b6e.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 11:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363580; x=1797968380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XlJJU34co6izrl/WcwU/zG3MMZHLMMimy8nlXMIIv/0=;
 b=HVid46fR81ZhhIbEQh6SVX9fGFiS/lqQNhhmA3VpqRGH0mJ2FXgf56KSFJRLa7/OgQ
 9ChyDuO6mNmkgNLxV1aA/Geqhz2Qr8lp+av5qFdlmsn2Cyu0iXXgEmK9rjT4w2eJzLRj
 5gNSBN0pY1yk/gTPKHrKCWZGv5ovKeMpvFCj6veCdJ9AuC/GRXN9TFodNOS1xXTKzbSW
 E3y2+nQM/0iFvV2XIAsRq9sRDXoe1CQR2VArbLTbzp1TU9dRAkgxuPLCAzlsPRAXxeVx
 Iuf/XhWBJhZTJfXHZGZEqPVM6Sj38jROBIDlp9w+EaZ4KtnK8E0mrK9aw3I3yrRuN+C+
 GhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363580; x=1797968380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XlJJU34co6izrl/WcwU/zG3MMZHLMMimy8nlXMIIv/0=;
 b=m8x8vstkSzASoJSPdqP/MW3zL2L9rNmlTyjPuGMf8BsAOJFO71z1uO2O9KZx76vP/f
 pMJHMDP60k5GDwY0TaXv/WQe0nHAwLcglnLm9Aek9dHcOQEHhACimYvx5zcdrd1+xpAD
 7Q4GjwarKsZWiMmFoqdqhQmoQyma9tfcr4reO522N9eRQk9VykZ1NvxBP8OwsmgecxYK
 s0MdevLfWELdrbOK8AvG5QxSQZHBl8K42zCp3vRtB0ZHwvD3ZhzjruG/Zxh+sSyDIr2+
 x7CY707DeeVWkohnibN+qg20x6iPnjiImjMorEY8yGkzRZoJ0kFpONC4MMvaGoSSg3jC
 +9Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErGdhziJufzbHYIlzGIra4uO8F8GOacOU8LOSlIaH/fg5jJg5x17c+/FRhmEL+U9ECzuBVdVE9DcYw==@nongnu.org
X-Gm-Message-State: AB4q+uG6ymTJVF/sfm9ePVaab6tJwSvBMIQc4xFlKMkoOUeZTWzHzKhi
 o9naR4OVDSfcij7XHEv42HD3Cbfjedfazga88qRZgwjp5ZmU7C2UX0DxgdiSuNfNEyQ=
X-Gm-Gg: AZFdTZdmuXWc9c510zbREL0Hbe2x1N2yk0U1wNxp7QKBrEcUuqRfwlZdfjUaaEp+aYk
 wcne+BnZmqKRVyt8OaRzGmiWl7ZumlDEovZ3wUEY2yCuIL1lsCvr9T/PKZ4cAtqWr0SJ1J3jEqp
 NuOXWQn5JbFeBugOl8x37byn2ltpakUZvE3PK42Tl2cdCkmvklalUtdsoL5reJ+OIlkDLhl7gW8
 jIzJkmNJxTQXdGaonNNIeI31agZu6a5P/vntZzCBSOzzqyRWal1II27Y5Hf0R6bT/v95uR1i9aD
 Ap2sHr6tayJ42+aMyY28bsp9UYJHNo4wpTV00aO3uVlhxMtUqwPnTpAKDPOSiBLmdLt1ZAJUd71
 rf3TwOElmfcEuDwoNH4EoLrsQ5Qd/J1DRa7LFzfTrq92ikfxN3cfywR728PkznK6Pm3U1Wei2K3
 KGg0Pl88W3GAW3zpS9PYuRFsSd9nXmlG78PflSYzB9VJITWyWu4Y0uehBb6Yf1HzezJiZMFht9T
 PerCXB5gMgTaJc033J9vl3GGCHUJYwIrIm1q6E9N6ilAhmbMDnGZ3actzpxgXFDVpEd00h6SWjU
 Czv73FYSur6L7Vde/FzgUfWJRfjs5HDnsmXBskOwVnmG68YRz6LNh9gScNZS/h3wxp2IDxUjiCd
 WARY=
X-Received: by 2002:a05:6808:1387:b0:574:54c:4e08 with SMTP id
 5614622812f47-581f1dee023mr642909b6e.64.1797363580443; 
 Tue, 15 Dec 2026 11:39:40 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:40 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:28 -0600
Subject: [PATCH 07/17] hw/arm/fsl-imx8mp: Do not map PCI window as
 unimplemented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-7-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22d;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22d.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Beschow <shentey@gmail.com>

Now that populating the PCI window via iATUs is functional, it's no longer
necessary to cover the PCI window with an unimplemented memory region.
Previously, this workaround was required because the device model failed to map
all configured memory regions, which caused Linux to emit backtraces during
access attempts.

Signed-off-by: Bernhard Beschow <shentey@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/arm/fsl-imx8mp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/arm/fsl-imx8mp.c b/hw/arm/fsl-imx8mp.c
index fbc094b7db..7d3be59d88 100644
--- a/hw/arm/fsl-imx8mp.c
+++ b/hw/arm/fsl-imx8mp.c
@@ -728,6 +728,7 @@ static void fsl_imx8mp_realize(DeviceState *dev, Error **errp)
         case FSL_IMX8MP_I2C1 ... FSL_IMX8MP_I2C6:
         case FSL_IMX8MP_OCRAM:
         case FSL_IMX8MP_PCIE1:
+        case FSL_IMX8MP_PCIE1_MEM:
         case FSL_IMX8MP_PCIE_PHY1:
         case FSL_IMX8MP_RAM:
         case FSL_IMX8MP_SNVS_HP:

-- 
2.43.0


