Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2EA606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5gdX4kg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyeZ-0008Le-6g; Wed, 02 Dec 2026 23:42:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeY-0008L4-4b
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:42:42 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeW-0003cr-I6
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:42:41 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f04b676219so75668365ad.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272958; x=1796877758; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QwyZoUxIuXdbLLu5AMkwz9pKLSVmujvbMEIOBbnjUBM=;
 b=M5gdX4kgbgwjf9Jv3R9hnzYifn6PKbE8jX94Q9jg8Hq9HTIyNAf7XcURzf1lze6Grn
 gdARERICS7L9RZeUIBaQvZYy8s2pWnHIaqkJWXi3ln2j4TTHULPX/LZs5pBP0MY88CDK
 kycpLHNOJ9By3JLYq62Ok+ektFmhjqHViQS1Qi0W93nm+4NUOdrCnOW1Ap7qGw0KwGog
 jLksKTfmYU1ZT5OdZZQaB07sSc+KuT4xhm3aCji6z/pSZMfkBSwy8eKBOZAo1vgyl+Px
 wQavHFP8AyqVDeolqwrInL32bOtL+eF8bT+81K7kFKfrQVszhZFEoLDpV6kZTmj/3J5J
 KsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272958; x=1796877758;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QwyZoUxIuXdbLLu5AMkwz9pKLSVmujvbMEIOBbnjUBM=;
 b=w/cByRSbW/8Vrn0qKm9xriLTyt1ckR0PA7ZvYyaPOAynlHJ9JFZiec3xL5QTngqdDX
 K+m4XczgIXThhcIwybej+L/J8vbvMI8KdFtcxDLz02/oQNTNx1RMlKRL47VvQn9HRf5m
 203h2tm3XmEUSXtgg9Od2P8ly05FTH+RTq/sjb2CpQ4wlxc+rHAA33DXiiFn+PtmOvv8
 MpvK/k0c5JXNCgOzf/AISOu7DpXmP4N5yDL8+Z0XhyoUQ5b141pL3zppo8fiuAOq1g72
 hnxuUd/hvldB7whdIwaqatvWP5PdJJPzBSK5y1XxCyxqkJWQuQ0jqzdGqrUKY+dng0Z+
 xktQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgxDkFee3wCndFk2e70PbKPwhb8FERelKXJiuvJ2AmuD1c2NxcnayY7rTpScEA6UIqcn4WU1B7CA==@nongnu.org
X-Gm-Message-State: APuU4Z/vpIbVEsA4yLHJZkCqeLGdZuZjXEdiJnEd4LtPVdWHt1zHolBw
 lXagNzK3c4/CkQtvBCo9Y6KxOQS7saqRNn7eEFyo7TdbWvsvb8NEoSU1
X-Gm-Gg: AZFdTZdrowx/Xt/DW3F9zgbyob3oph13DoKcSIUHkd9p8M8VrTnPw0KCW5LEJ4WlNLO
 d/Lj8DLAO04OKrJsN5KGtlpdvxhHIG3P+dq0i2xk7jMMBenzVQvTB4jX6N7scrXE1r+fTQYHv/f
 PwsuZT3F26bg2E79C/XSHVZnc9hteG0KeIYHUsnE8onwkCpsB6uO1ZrGlVXw6j5n7beRZKDoLeg
 VLPq18eOqVyjVSQhPvmdoBJAPLSZGtrcPHg4WfWI2VpEKwjaELRDMGnWpOEBHs5CvZUlinQ7AA2
 PWhWgvdT0z8emapPKTlNE4UfBpHXUeuVk/KIWIP6uknqbYY3cLirn5Iwj4yt8MeTSGBzVEdB5XS
 o1YuHBwSJ2nKPq/u1+qaYyXIDZnSzEmUL7AAWMd9EMK9xRz5WIfxRmIiDrav/CbeYesJ5tUAm/I
 r2MAKUjtYc5gI/BLDoa4mTMaYnE9Yqsc7RsdI2wp/7GwyNZVsuCGoad5lPqRkJmKVpVbl4e3c+h
 IDeFeMLy3YngGk8K1iuA48yWtP5yTbVlKUQb3wbxBpscaLe7y0bJW+zwLEei3NiH1TV/UI3vpKd
 Dq//M7aI89+/Uyvb7jcHVdJyfBSPljrkghu3YMSmlAQE6Syb2oKOsqYo5Q19ZYC1Ox1i4HMXnvM
 mjDgEDxrNQAj0b54GQMvU2kg9YqqlILjUmKwvVmKvuT+q4HQefLGq
X-Received: by 2002:a17:902:e88d:b0:2ef:e864:e0fd with SMTP id
 d9443c01a7336-2f03ef870f4mr450188275ad.5.1796272958464; 
 Wed, 02 Dec 2026 20:42:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/timer: Migrate avr_timer16, digic-timer, and i8254
 to Resettable
Date: Thu, 03 Dec 2026 04:42:35 +0000
Message-Id: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAxG4atUnrHUBOSBqyCGJPyAEZTKThFS1
 bs3hfEb3pvJYQqnYzeT4aOu76Eh7Doq9zTcwHpppthHCbHfs8FRueoLxj6iaHpylAzJIkEOiVo
 5Gq76/V1P5799yg+Uuq1oWVZFLnFkdwAAAA==
X-Change-ID: 20261203-reset-timer-special-26be6b66164a
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series migrates avr_timer16, digic-timer, and i8254 from the
deprecated device_class_set_legacy_reset() interface to the three-phase
Resettable interface, implementing the hold phase.

In avr_timer16 and digic-timer, internal calls to the device reset
handler from the power-reduction GPIO and control register write paths
are updated to use device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/timer/avr_timer16: Migrate from legacy_reset to Resettable
      hw/timer/digic-timer: Migrate from legacy_reset to Resettable
      hw/timer/i8254: Migrate from legacy_reset to Resettable

 hw/timer/avr_timer16.c | 9 +++++----
 hw/timer/digic-timer.c | 9 +++++----
 hw/timer/i8254.c       | 7 ++++---
 3 files changed, 14 insertions(+), 11 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-timer-special-26be6b66164a

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


