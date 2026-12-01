Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BEB606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR7FNAyQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPsp-00020x-Bl; Tue, 01 Dec 2026 10:35:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsj-0001Ue-4I
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:35:02 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsh-0005ee-F5
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:35:00 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f07a960666so91809615ad.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139297; x=1796744097; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AMJiMHbdJPHXcSlxO2Wjue22hU3ExOVGbw3FeZR3jGk=;
 b=JR7FNAyQwBxG9INeVGWW+CuDGBxruimGXCAbi9KJvJ817ndhTUNmTLE16M+k8RF0U3
 mC0sNkRtSwLd7fEXUoxgfvv5X3lq9LMbwrXer0Z9oQmJ8HU6uC1YuIqhkCnZD5r1eMTo
 IrVc3vwKNu2Uqg+ZI1XYUMmQlcMTn8OHo8jV24K+MzI2ienzLqXPWmfA93TGHG9PpHcZ
 SY2Y1IEaDqZu2O/h3wyhJPUgj0jf/TzXOR6RuZBWeqhCTwZOKhv1b906v/KZSf7XMULm
 tSPYtMnffhPiwyyYHFukeAm8r6xFsi1HFagx7iWog8/RD1kOnd5y5z4AaTbhrXIc4/ar
 n48A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139297; x=1796744097;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AMJiMHbdJPHXcSlxO2Wjue22hU3ExOVGbw3FeZR3jGk=;
 b=bDFWQ/UbZbkhoNe71tzY1whONXfF9tcwF4Ps9ErJPpkRgrm90lm4mG3Ft7KDOgQavz
 70U3YXFf29ihArbxT3yPxB7rgcVRHt6rd5LPlPQUIWcUP6KI5jZeLVkN1tE4jic+zK+a
 LgfYGYZSd1d/52LyB698/iXexTOSaSjnGlqrEcXj2ivXZlcBgNn5EDEUlB8SOMrlxCDk
 YRO4DsXSoEsW56ackCEpsfSlBLsUgMdtbt5dcjE40IHNQdqKZrNj9PdXelwSerLGqXnv
 ohSxfX0ENWtGXGpoW8MVi2jUnLY5ZjE2Ek7O9LhYI/J9FDeAkuQa7kloC0JDlxBbvpX1
 kpTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHSKKIlPl8rCyteZKPGPhN9Zz3CRJV+wqkgoaGYvI6zHWP4kDBeXJjIvQ8WDabcHjDms4DDlu7XbA==@nongnu.org
X-Gm-Message-State: APuU4Z/SsaQzh4SLq0fRsAJ3T7UONm92Yuws958/K9Ip1q3Mpk5ZMUAt
 MSHO+YVRWyHhlVmDSUFLXhYqq3LFPLZ5auQHHQ7c9a1WSGDa3jKGcYEq
X-Gm-Gg: AZFdTZelwsHD+KEYTq0PEMQHU/N8e7CXBjX7bUt9IsNi40xyRcLKOlqZhwX3QPnOiSM
 MURxx3az8okwFC/egWNsAMV8d0A9BNIiIobc+6dPGddhnA+5XQbQHHqQO3MA1IDm3dSqJku7vpl
 ai/UA05ZG7GQFfewqGgyXjo2CUAVA2dUHDj9Tx5cEFsQWS6wncA8MR5o2M+U52qpoMedPpN/v66
 S3lvdiSt6P8vRI28h1z0qf/5I9+jW/L/UaZTmn5gcu2Tx7ZYEgaOqdgSP8TRwqC2FloGzzIwqr5
 wb7pqSUxcYDjGMPhDEbcW/niJo8u83rIJlUEsNnwTxQ9nLczuxcpkSyKfHDLxERAUY13nkoJVOv
 hMotIB1KN/kkE//rcbF7xVBNMoCuVHsKivGvpXNkGnBc5+bNvXNq6lyznZmFZDZi0VMn6WhQlP7
 wQuocpoqswQcdND0nP5nGXD+tujIGvD5ZWjzwAjiHYEmbhCy75OPdMC4XjzcUEMyANctRHT0ixA
 66CyrEDc5DwQkLRCBbC3y1jS+9UZQX3bWC/9wUQTGvSKsT/egebJ160YcgFqV1wliBdKrcK+xt2
 jbrBD6jkLCaPxj54FnSktw1x4aGNmTbFngKdwB8CTn4JTMFhUFYKUCW22LgBNQVa6vdU5sv3y98
 wqa3QsozRVHK49Hqqh0eYjxRV8b18+Ms=
X-Received: by 2002:a17:902:e5c5:b0:2f0:345a:25ab with SMTP id
 d9443c01a7336-2f03f18dbf9mr398751595ad.59.1796139297216; 
 Tue, 01 Dec 2026 07:34:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08164dacbsm154804915ad.68.2026.12.01.07.34.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:34:56 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/arm: Convert ARMSSE and StrongARM devices to
 Resettable interface
Date: Tue, 01 Dec 2026 15:34:51 +0000
Message-Id: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA2YOFjwKsVF1N92irVlJpaCe
 HfTuvwW721kUIFRW2yk+IjJa8nwZUHDPS43OBmzKVSh8aHyLurTKQwpxX6GY+aRYwN/qZly9FZ
 M8v0Pr91pW/sHhvS70L4f3DG8y3IAAAA=
X-Change-ID: 20261201-arm-resettable-444d4a6e1734
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x630.google.com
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

Convert the remaining devices in hw/arm/ (ARMSSE, StrongARM UART, and
StrongARM SSP) away from the deprecated device_class_set_legacy_reset()
wrapper to the ResettableClass interface (hold phase), moving towards
removing the legacy_reset callback from DeviceClass once all callers are
migrated (as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/arm/armsse: Convert to Resettable interface
      hw/arm/strongarm: Convert to Resettable interface

 hw/arm/armsse.c    |  7 ++++---
 hw/arm/strongarm.c | 14 ++++++++------
 2 files changed, 12 insertions(+), 9 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-arm-resettable-444d4a6e1734

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


