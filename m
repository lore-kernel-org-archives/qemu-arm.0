Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17657606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclH8BV2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYrDA-0000Ko-NQ; Wed, 02 Dec 2026 15:45:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrD9-0000KG-KK
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:45:55 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrD7-0006UY-Tg
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:45:55 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so6434291a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244352; x=1796849152; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7f8JawqXrE9VnHjL8zUaoppQULCynCLwuvtcVVU1jEU=;
 b=yclH8BV2KEt/aD7/RyW8YoQLOcXmMma27qLfH70AKTJhkQ5bdgmPG6JT7kFntcJkQ1
 lrdSF+Qd0dp8cvBxI5J9gNkCPNoji0XtvYMzPEHu5M+XIM5g2OMqv2pZ52S9OONmt1Q/
 RYpB5XsDJyACwUDbtuCkYxCSoZh2rpRQxSMCbTq4tUyOkCVxf5zkCj6AvHQuBlRWq2zP
 5aerhi0bjAD8efftnUzpEc8c6EYzHVQEeDpgHfIfARUZxi9/qoV8M5QwEttXJf0kWFv1
 iErNgDSQPTPfa8KpGiHc281cvEdm+zsTxAb4YYFg9gVHI80xEXHmpAl2iZM1TqdeSyTO
 Dprw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244352; x=1796849152;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7f8JawqXrE9VnHjL8zUaoppQULCynCLwuvtcVVU1jEU=;
 b=ElvmWyhNbuEVQQ8LQ9l35xzr9/JMwoOW54O8lifTGYrPu72ZQGRgBqfAhAqiqQGv/i
 R36clGUr6hfxlajjIZ9iWrHpoTGFjPR46NlkZobEHnE/YhSAPo5JQtkBC6Ni2IWhoqnm
 UkNRR0X+JWiKE+ndLfdP/zsAIVJ3YLF9KPsyHEDtUhOfCNIfjgThauBjyIWKEfean//p
 YxR3Hdy46WwmVcrUx7QN71qPWdOs5rRjPtEuxXbSO5KgmSHb7OCT80XNO3AQfkOHjgX8
 zqqsuvXqtWLYWHlBAn+uAfPLbBz3pMfeTZwxuqHrU3JdGwM9GRyNqam/6PgUcVftIHKp
 QZvw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPQsK4CWF2EZuiZI0idE5uB2z6cFS3bRd5UxjMvQ7r6AG4Wojp3g7y7uc5cuhVpthbM74ybHBw/g==@nongnu.org
X-Gm-Message-State: APuU4Z/tEfL3Y03v59mU+kOzndyZ+kho9Y88vC5bUgorb8jPFLBOLTso
 Xevae+pIqLV8rRG/WiZv17x/VRD1XUDDe+1jbyPK34ICii+rbY56gWCo
X-Gm-Gg: AZFdTZdtIWAPHqiqZ7VWtFSCQFKXvzqRgKwP2wMC3D9azAyqg/5SVew9ixZEOrNr4mU
 7ANNRmCMBd48NPFTgpk7IbXnWveKn5MpckwwMS/QkVMx58rT/3IcWssRgxzK9es7AWSiHX/f+03
 amm5Z3QVCaHcPv07SnBZB3gT4C8IOhU1+6StxMlO9QyRo/VZNosmZM2GJrmUgHxDKIZhaijYuw6
 KZk21mWWF1qw8jtzf+B9mMZm0lq2yJuuvFxH5zlcqTL1WllZ65z0JJ+tRcSyxLmuf+W75RSXCjv
 omWhwwfYN8aV5+dfjH6ijt+libromqNi2Hs6yEZi8VeObheVmLQv5xKl9Uiif9ijm2PR1gatExt
 Lv0/jMA2sDcDVRN43MWILQ7173d4tBmS0cJXwzgm/iYuKaLq3ffsD4zyNW6e3PbszdMfFXnNIZA
 /FuZ+jnNJUCF4htnkRhZyCQ32xK4l2ekiuAiW+v/86TD81hL9OLj7nsXNhLzkh3MKbRG90+R52M
 bBFEAfMXvmBAuzokmeUiQGXL8ebZK/sCuPix6hjjxzQdaY5D2NHn/lqMOsMEYtxyJYdUCu/SNp0
 wDl0qv90EWbEYy2b09U5qqJ3DazEKgsnBjN3Crh8Z07zz88y/lAXiVz8CF7rbD2C8kSq4g0TbGq
 7j86Baf3yDfhauKtXsCQdMG/kDwQT6ZCc
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id
 98e67ed59e1d1-3b41c85306cmr43766917a91.1.1796244352474; 
 Wed, 02 Dec 2026 12:45:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/5] hw/display: Convert remaining display devices to
 Resettable interface
Date: Wed, 02 Dec 2026 20:45:47 +0000
Message-Id: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPXfBpFKxr1J6SOJYV8RKNkpFf
 HfT9jLwHebfSREFSvdip4hVVN5ThrkUFHo3vcDSZpMt7c3k4VZ0Ht3GEYqUnB/BlrvGVaHE1YS
 6onydIzr5/LKP59+6+AEhfVt0HCdR5A2seAAAAA==
X-Change-ID: 20261202-display-resettable-2-f9a4c0e31c74
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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

Convert the remaining display devices in hw/display/ from the deprecated
device_class_set_legacy_reset() API to the Resettable interface, and
drop an unused empty reset handler in artist.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (5):
      hw/display/artist: Drop empty legacy reset handler
      hw/display/bcm2835_fb: Convert to Resettable interface
      hw/display/dpcd: Convert to Resettable interface
      hw/display/macfb: Convert to Resettable interface
      hw/display/sm501: Convert to Resettable interface

 hw/display/artist.c     |  5 -----
 hw/display/bcm2835_fb.c |  9 +++++----
 hw/display/dpcd.c       |  7 ++++---
 hw/display/macfb.c      | 14 ++++++++------
 hw/display/sm501.c      | 14 ++++++++------
 5 files changed, 25 insertions(+), 24 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-display-resettable-2-f9a4c0e31c74

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


