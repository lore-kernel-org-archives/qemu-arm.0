Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F26606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JE9j7f+K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ7e7-00031u-DZ; Thu, 03 Dec 2026 09:18:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xYyFD-0003Oy-Oh
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:16:33 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xYyFB-0003Af-SP
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:16:31 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f04fab527eso104339045ad.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796271388; x=1796876188; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yKZj0mt95IVUKrRGG27l0B0jIL2i9WBOgEKuDjSkGGQ=;
 b=JE9j7f+Kpt+5/rqY4PWZxiZdnsQpIG/GOLJVWqXqxXS6cH6PQvbbTxAX3AdMQZv1D4
 5/4nDYxn/Oie5RAch1FzlPX1VQHxhZvxXELr/JbojHvQPNE50hHaBbenMOl10WZLxRAT
 v/apdakut0WxCn2s8kCU655Fwzt53tWQ/ToqKZlBkMk6P2rFkljjUZiuNkeOAWK5mH6N
 JkqGi29yRORUDCi2bdoKgYGpnfpsjiNSFx6XOBWFT7GRctFD8wZwP171DArJ0uLi5sKd
 U6ypL93tQF9jTsuZdw8moQePWuce91/NSZpsKXngq37o6pER0In5f3mT2H4eYnGxJmOT
 RXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796271388; x=1796876188;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yKZj0mt95IVUKrRGG27l0B0jIL2i9WBOgEKuDjSkGGQ=;
 b=OsV7knTaCTfYR13I3N5XXUqBNqrV7ypN4vH71KK062AFqXrHZ/H3HQ4JusLqe1E1hk
 B9LzOBkbo6TRx3Ruq7AXnHYhG+v7aVAicDG8WRReF0+FSadxbia3sYf5bmItQskAJ7EX
 gRsiRbpZKBmgJ1KP8S96e5bzD0tmoK3tXnWacAc6yYR2pwz5EUj8Z8x3Kub9cxagiO1E
 xcLzh6yB8TvowzgKxvX11jxmecahWQUauNIz3E7q67G1bAB9RYb3hIfG6Cz3kTpE4j+0
 K1X0v9Oo+aRN0z9Ac6XDbKLFxn70Wzkwj/5BClmpN0ZCeZ2kCAJblBFgRTeQ4TZ5RpOI
 Cnww==
X-Forwarded-Encrypted: i=1;
 AL+hErEtGlAjEVr+uO6vd9v//1Olbm2fEOp6AqyEFgm269qFeCkZy826vcxKXsbDU1AiS/19b6T3zpWRFw==@nongnu.org
X-Gm-Message-State: APuU4Z8580cmjG9QF5NfinYJEZgJvLLnjuqqZgRP76Cc1gdiX7MJR32o
 6xIw2aifKiPgiehYHaX2cesL3quytt7eoR1+hyoQtrsZHyllFtAdFRyz
X-Gm-Gg: AZFdTZee0Ydgsq3upWyBks0C2YSd+0e8UiJbvbCz6AspBYVKxnK/fS82llxcHCJuGAH
 0Qye8uSvD5XNB5aj9hIaGHK7c2Lpmlz4yviPkA464wZIrGHXwJSPmIXyx3icQxjiRcJc1Q9hMsF
 T1UGWnf/Qxo5VAj2Oeo/r5nGMjhnFQWv8hKUGWoweJD22UkHz+6U8UtCS4uxsw41/BEC0cuJBJ4
 qF2Hkv5GV+fZkzQy2x4UflH6vXZiLi/zUo0a6G7CtQJ2q34uXZ7TIuY/gfeQKuOeaEFycY/hW4L
 7vYUmzZAOddmlAaz0ePlRfbbwRPN1Bmw3X2olwqAQ8oitnJTurQuShbJxFaIOljOp6RoYaGBsV1
 hJcm2SpVs8IV1CBqI7OIJM3izfMTvYeLKvl5xgniQ11ow6sibsLXT5kEHrtcnSzTIghpd47vaEq
 KKm/xdCs7EGXtFGZ2/L4+ammSTTKoKFZE5xotfc/6/IHx4NWk0r0TfatO2jp2pvOMvkseRE11ul
 DVg9bVLIhfnKgIrVzDvil4W1YtHrnHGbZSSuRqoJ0bKU7Oj6WHOz0oLXP3edLMPPd0CsyOhs+lI
 cdlAfMEnhzL2SXXrBgOLn1GWysQMQ2WDBnuLUyDrAwGMEQJaO/KnJ6WuOkR3ZPHkyhMp
X-Received: by 2002:a17:902:e788:b0:2f0:6a92:721d with SMTP id
 d9443c01a7336-2f06a9273d7mr396474585ad.36.1796271388337; 
 Wed, 02 Dec 2026 20:16:28 -0800 (PST)
Received: from [127.0.1.1] ([2402:e280:3e29:628:70c7:ab63:5fe6:92a3])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0bc695f31sm155102095ad.49.2026.12.02.20.16.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:16:27 -0800 (PST)
From: Chaitanya Dhere <dherechaitanya@gmail.com>
Date: Thu, 03 Dec 2026 09:46:23 +0530
Subject: [PATCH] hw/misc/i2c-echo: Fix quick smbus transfer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fix-i2c-echo-bug-v1-1-32dde8137769@gmail.com>
X-B4-Tracking: v=1; b=H4sIABbtEGsC/yWMzQpAUBBGX0WzNsXN/6vIwh2DsUD3IiXvbrD56
 tR3zgWenbCHKrjA8SFellkhDgOgsZ0HRumUwUQmi3WwlxPFEDKNC9p9wKTMbZS2hbHEoNrqWD9
 fsm5+9rudmLa3A/f9AKd46fd0AAAA
X-Change-ID: 20261202-fix-i2c-echo-bug-497b05a82bce
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>, 
 qemu-arm@nongnu.org, Chaitanya Dhere <dherechaitanya@gmail.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=dherechaitanya@gmail.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:18:33 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avoid initiating a echo transfer when I2C_FINISH
is received with zero payload bytes. This is
observed during an quick transfer leading to a
interrupt mismatch.

Fix the i2c-echo code to handle both the cases
when payload is zero and otherwise. Add a check
in functional test to validate the change.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4457

Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
---
 hw/misc/i2c-echo.c                                    | 10 +++++++---
 tests/functional/arm/test_aspeed_ast2600_buildroot.py |  6 ++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/misc/i2c-echo.c b/hw/misc/i2c-echo.c
index 54d07db6fa..936a4cc05b 100644
--- a/hw/misc/i2c-echo.c
+++ b/hw/misc/i2c-echo.c
@@ -90,9 +90,13 @@ static int i2c_echo_event(I2CSlave *s, enum i2c_event event)
         break;
 
     case I2C_FINISH:
-        state->pos = 0;
-        state->state = I2C_ECHO_STATE_START_SEND;
-        i2c_bus_master(state->bus, state->bh);
+        if (state->pos == 0) {
+            state->state = I2C_ECHO_STATE_IDLE;
+        } else {
+            state->pos = 0;
+            state->state = I2C_ECHO_STATE_START_SEND;
+            i2c_bus_master(state->bus, state->bh);
+        }
 
         trace_i2c_echo_event(DEVICE(s)->canonical_path, "I2C_FINISH");
         break;
diff --git a/tests/functional/arm/test_aspeed_ast2600_buildroot.py b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
index cc5ab9796a..5d7ff56738 100755
--- a/tests/functional/arm/test_aspeed_ast2600_buildroot.py
+++ b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
@@ -51,6 +51,12 @@ def test_arm_ast2600_evb_buildroot(self):
         year = time.strftime("%Y")
         exec_command_and_wait_for_pattern(self, 'hwclock -f /dev/rtc1', year)
 
+        exec_command_and_wait_for_pattern(self,
+            "i2cdetect -y 3 0x42 0x42 | grep -q '42' && "
+            "printf 'I2C_ECHO_QUICK_%s\\n' OK",
+            "I2C_ECHO_QUICK_OK",
+            "irq handled != irq")
+
         exec_command_and_wait_for_pattern(self,
              'echo slave-24c02 0x1064 > /sys/bus/i2c/devices/i2c-3/new_device',
              'i2c i2c-3: new_device: Instantiated device slave-24c02 at 0x64')

---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-fix-i2c-echo-bug-497b05a82bce

Best regards,
--  
Chaitanya Dhere <dherechaitanya@gmail.com>


