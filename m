Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E09606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiqUXq7q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPk8-0003dn-8s; Tue, 01 Dec 2026 10:26:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk5-0003b5-2G
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:26:06 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk3-000070-H0
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:26:04 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b904d10882so4941952b3a.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138761; x=1796743561; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4lwTn5erH2gNWBcjntS0VYWXNphTblbqHZecUGHwu3A=;
 b=wiqUXq7qcbAMh9aqwJMiw6g26lXnyaFDyTbGsxGM+3hQ5yKon86vJB/HlwX92b0vE8
 f54KQeUwVatsDFBDXW2ifl5rXsbEofwItMurJ2bPz0garwZtfgeugotJuHT0Mlx1o4xd
 3B/h9Lq2ABGtyKif1Sp7KbMYlyLI9mt5okLceIZkeGTMBQ56iJwR+nqmuMHPV4MlOjXl
 JEfR8Sy7Q2gebs35I0GYUA/ZIDMcpjTT6uIneYiXevTcBPwMh33WrgHFpjyfTutJ2ubC
 Pus5olUkshfomZ1XEo54HhlSG+E7z09oPPVX2AJtsDuB+K5vbCmV2hscWnzRhN7TSGmA
 AnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138761; x=1796743561;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4lwTn5erH2gNWBcjntS0VYWXNphTblbqHZecUGHwu3A=;
 b=rNrDhrZf/CLQh/I8K4g8RY/WnQcLJr4/FHl4a62izrPGpcVOliAUvycsf1P5e9Ze1o
 kzzaZ9mtflolW9Pg9UxYQm5m8ZTHiTDD6V4x2AP5D+2lIcyDcgLdMuZDJCzS/FPxLblk
 08JiDXdD/fV21Yi2zRUqIqbK4PQsIaEgJE/2oc/ipeOxslzXcy0OiI6K7A/6o6szVWiL
 3WkIcEAlYHcD9HckM8w0iHMnNNcIBKOWObettLX9lEcMGnT0Hcfv2owTO/gjwQbSRqrZ
 Q0HKSxA409ptV0YsLAsDaNqV5f4g/muJodauKuKUAQo8FoPbuOlufHDF4q+K0l9817We
 y6aA==
X-Forwarded-Encrypted: i=1;
 AL+hErEwojv1mo7I/6nfRyaD5OAjcDS7OXQJAjHU/LNIxU2kksbKj1w1gXJZsRL4wKCc8+dmKO1wBV8IPQ==@nongnu.org
X-Gm-Message-State: APuU4Z+XjZoal1EfKiY6G1JFma2kWpG1XgFHtuzA0G/k1ep3SvOZc+qF
 8XqeuxckvaXijedhirgxhqj0mC8BPXDtHN23AzFv2DBjnSEAjaQy5vcX
X-Gm-Gg: AZFdTZfVann4h3c96xiFQAVd7aPs5HDf7HpTNvHuXBeE4DZFWlh/tiS4QFpNMASQLKe
 ZXoEQjwF/Cm2cM5mOn+NL5rj5hwceCq3xnKrKaiwxz398k1FYcsfmvUAIZ2uqfUlQ7f0Hf61OlH
 7saywLUE/Lqs0nJycLSeRLz89xV68f4yTim33gU+AYBz58k+rr3jcJ4Bi9IBBlmCBeARXXFQugH
 a+9VIQCvnVnweaQ/VorWGcfyF/hJogZdnQdfg+CVZJbTpzR3yxoz5GF8WYfVIsZs2S3TY/V3k7P
 ZkzC8sZ+ohqawpBHLB2Te/5+DQDSdTQ28fblClVcEXmWtj7YYtvFB8i9CSzsXlF4+KJIKZtrak5
 BG0VjnATT8FGS1iTMPLgW2vJqBJkM1lIgO8nkJBfQcAtPrfGlpWCvOSiKgulhXo5RLdgplWwVV+
 /cZ3KEX9gA0fB0Xbnj9E0mCt95/0YKoQw7VWb2XO18Jhqlqk+eYt+rLgYcWEEX0jtfegGro8gum
 nCd8T5svSGWtt0nQvoItYHvkThA9zEjBOfbVCKU7QhIg/Acp13bgl7MLfK+umY8xd2JKZo8C3XJ
 9pFgnnsIcZ1bLPgNN4kM4tpyYvaCwFTNyYO3TUuUxY5cHA30zquXF9JaGArFDVnJstFBG5aA6xb
 VJxJu6PHXNjmioP5BfNPQM4F6TSmd5l4=
X-Received: by 2002:a05:6a00:23d6:b0:89e:8242:f35f with SMTP id
 d2e1a72fcca58-8c87bdb52cemr40822290b3a.13.1796138761479; 
 Tue, 01 Dec 2026 07:26:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm20349983b3a.22.2026.12.01.07.26.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:26:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/adc: Convert ADC devices to Resettable interface
Date: Tue, 01 Dec 2026 15:25:56 +0000
Message-Id: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWduEqUDUqxgWQ/sDYwyaTjUmh
 LtTdfkt3lvJkBRGl2qlhLeaPpYCPlQUZlkmOI3F5Gvfsa/ZSQwuwZCzDHc4xqnp2vNRhCOV6Jk
 w6uc3vPZ/22u4IeTvhbZtB3Zy2StyAAAA
X-Change-ID: 20261201-adc-resettable-1e846593aa1d
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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

Convert the remaining ADC devices in hw/adc/ away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass
interface (hold phase), moving towards removing the legacy_reset
callback from DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/adc/stm32f2xx_adc: Convert to Resettable interface
      hw/adc/zynq-xadc: Convert to Resettable interface

 hw/adc/stm32f2xx_adc.c | 7 ++++---
 hw/adc/zynq-xadc.c     | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-adc-resettable-1e846593aa1d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


