Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B14606A33F
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4dxvXqm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1rt-0000R7-45; Mon, 30 Nov 2026 08:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXvL3-0002lt-SQ
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 01:58:15 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXvL2-0003P4-2g
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 01:58:13 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so6012544b3a.0
 for <qemu-arm@nongnu.org>; Sun, 29 Nov 2026 22:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796021890; x=1796626690; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/M0jN0sRj0T4S0En/zX6zd9UVSm93KCGJjrjAFBgj4k=;
 b=E4dxvXqmA5nEugNmI/h3ZlRPxCZYr+H3X18uXWps6WRNGJ0OAdDVLdq7wy1XnQYQS+
 khcCActDrQvE1/txJd50EZTYdBHHzItkPAmkHdDRmpTtb9QGKRlWtE8kBbG8O4Kvk4SA
 hZXFjXd8iHIYP59wlhsiQuup8Qn1MO/EXnBp4HhMlE+89vrO3OaWMxi2g5M3tZLooL7s
 /QfdeZCxIW1UpeLLBBjpOUaEdEtIHCex4msE2xnxGpWYCcDV01taPm7h0ZxBoizL4+QC
 xBwPl7n69mrN0Ygae15rWaRJXiCXYlUSahvB6dvNZO773kZPXwH2uedsuzMVFOcVpr5+
 n19A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021890; x=1796626690;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/M0jN0sRj0T4S0En/zX6zd9UVSm93KCGJjrjAFBgj4k=;
 b=RS7Hyc124q2x3bmCv+H5MpC16ep+je8bjKDRdjTY+LkQ3ZcjlDj/gc0ZS4yQbKcifw
 alLwV2A1Fz50mbf5fixLcvt/Y3A5oLDfziyRnypfkkSKL0U8HRoVmDsrT0OCEVVZ/4Zh
 D43im1guQmAQc3ZsxkQ0nKDc8gF8pEXH8F8CkSesPwDphUynYBsSwYalb7uDwM8qLk7q
 Du23q3jeDTQMcq+r0s9Z8j7FpQQc8VnFQ5lYvJiakajzyW6D9b6DaI1LIof1eJDYUy7M
 JRv9M7BVhWLRHFA8GJokn+jpSrr2jwjbvNxLyuPCJybC0cCU582aYY5sVeUOYxgcwnvQ
 R5GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEmux3c8RdDyGD/gyRv/rymHlHHTn+HNNWZSW5B9dxZC81d1C0qx16N5h+IDvyGIzHUMosBM1E42w==@nongnu.org
X-Gm-Message-State: APuU4Z8ikemRXy0QWT4QLTHBEgBExrrWvxqcy+KWwqPbCy18gSmcEOCE
 fE0bbPKeWzvOW8d3aEyLrsmR9+DfBgUvx7rJehbgRbX+Isveq78ve/c4
X-Gm-Gg: AZFdTZcZUjgXgnNpGDNaSnZbcotlR2zzfEJ5yuQ+d74Hg0C0HNNAnWURBaxOQB/iIbx
 8MhCIDNBEolyqtbUBbx/5tkkQeOMbfouxEEcDyU0/PvgnPBzXlVTq4QA9+lqRhFzLTOwYa+8xQC
 K5YXzM2qsyjYZdKA8plsY2jMC4g+lNjzMH2BHybAHJnx4PPOV1KEp83l/NOwiSnJD7qwksJPNzw
 JFaHjxJ7RKAzVoV3bVzwqE8JUjnwAweEdV/uDWee9+jZSabh8zHj4c/7R1R26Zr4GWOXqt+n+RM
 CieezD9qVKG3bzrIWEdv/9/D7rGX2BCkvOY097rG+r96Abr48E8NSm8riYyNMRBpfFOmgmZa5zx
 gNQdIky7TcgdIyR178zHcUTol2bQfUrfHv+iEm3zrUMhwGLmYssO+VyFe0RCMKIDyJ8xmph10uz
 uxwHSIW7DwNkuVWrJ5lHN2TPfOLZYiMznR52wnUKLTt34pNjwV51dEo4nlfnqd6OozSpPWhsZ+s
 Xrd3OJjFhJg1Tdo7YMwTMTB2XuySu5pk5cwJ338wn1IzqtMc1b3d6aC8X5pQbhiG+uV+Wg/kbd8
 5/6fHa4NR2N1VTDitn0eVhN8nsziqxVuYclIJBAMjbLmA6mmIarcmzPzkumH48lCtlQbV9jIkCG
 E22qhlpf0WDHe2AZIP50BmuXKkHKnZcA=
X-Received: by 2002:a05:6a00:3386:b0:8b5:c1f1:e947 with SMTP id
 d2e1a72fcca58-8c87ce33ad5mr30061058b3a.50.1796021890457; 
 Sun, 29 Nov 2026 22:58:10 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfbe269b9sm11390930b3a.20.2026.11.29.22.58.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:58:10 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:57:20 +0000
Subject: [PATCH] hw/arm/virt: Use g_assert_not_reached() in virt_get_caches()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm3C8KfhKsZFLQXqYiDtSEwId
 2fU5bd4bwcXU3Hoix1MNnVdYka4FMAzxUlQh2yoyqoLoS5xU0tInrOEcUloQjzLgLeGO6pDeyV
 uIderyaif3/n++Nvfz5dw+u7gOE7O8RBIewAAAA==
X-Change-ID: 20261130-virt-assert-not-reached-84c6a3157ac5
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 08:55:52 -0500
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

Replace error_setg(&error_abort, ...) on an unreachable branch with
g_assert_not_reached(), as documented in include/qapi/error.h.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/arm/virt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e..278882e 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -383,8 +383,7 @@ unsigned int virt_get_caches(const VirtMachineState *vms, CPUCoreCaches *caches)
             set_cpu_cache(&caches[num_cache++], INSTRUCTION_CACHE, cache_level,
                           true);
         } else {
-            error_setg(&error_abort, "Unrecognized cache type");
-            return 0;
+            g_assert_not_reached();
         }
     }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-virt-assert-not-reached-84c6a3157ac5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


