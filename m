Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85444606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 24 Dec 2026 03:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frtq89yA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgZG2-0004ku-2K; Wed, 23 Dec 2026 22:12:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFe-0004OV-Dy
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 22:12:28 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFb-0003qW-5Q
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 22:12:20 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so18051765e9.2
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 19:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081937; x=1798686737; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+kgQLEVN7Gua8TL5Mf8TmPnxK1h8IWKW6oLz1lZoSpI=;
 b=frtq89yAPuZ9VZHjvfFGnM0ssA21MIZzDqaTRVQ3UDA8McuS6DO8A69Fl86w3LZGzF
 4audSIl3kiUssDrU5DUPL4q1+M8TOB8JvyZDXiEQicxGrQcgQ8wzLqeBGyK97uhk5+Ya
 +TCxHGrYaHa+sxj+hzw7oaeBEGjKH0a3dmnCmeFD/kW9rweOZDj0cLA7rkHpul7U+QIw
 AR5UXcknZwg/WGBwH4zV0wSCaAZ5Um/HpxPj1GY8u2FY7EyibI4JY7+IHSw/qxot22Hs
 H+QxZfiVxscb4dM4xF4jTQVa+PeZolHgs8M2IVspPFIUZKxsH4f6Vf2YzixJqM4pCEcV
 dK/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081937; x=1798686737;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+kgQLEVN7Gua8TL5Mf8TmPnxK1h8IWKW6oLz1lZoSpI=;
 b=lOGRD/qw+E74+VchD4bDyc9ePmGoFZSJUlo9GGG0Yopa4npdioO3QMmPSBcaTj1zEm
 F4i7y2bH2WZy+Nc1OVAF9lCxncZ1qrPN318nFeOzda20TrY2LXJ14RNgcw+qMK3CjqI3
 ksP/GyhhxOwNDRwIFvoo/8NqQVVCcWNsAeyfGkQ7iMWpXn9eChxFEULBb6iFxAiJDf0J
 c8mycYDyh9R8ALEL2vrGBjopgAkHI+0VQ7tDrnPYFVc31XxPxCbd+iIR9pobE5tz1t59
 sDutvEafNjfTiGTr7tCUAN2na4SvNY1W90Rv+ordbt1//OJhq8N4KqvrwKEVdQ12REMw
 7HIQ==
X-Gm-Message-State: AB4q+uFZhqba3dtUKFK13VZFm0i0rXOJ555giU7GU3w7xmWwB9pxUbRK
 ga1jQDHBRMU2MDZEkI5PJb5CdpntEky/AnJssSVl1G/zlYnAdk1d9hAM
X-Gm-Gg: AZFdTZeLTeNJ5408lwxB1jLwhDwmZzXRyzFi1PBOl2lL9HfCve4b+l6T47rE5FnEd+Q
 /fplkUWkN1gWusGNDCwFTubhM9lNJrX6D16EMffRfs45BGIrDy3KCoCfWoV9ziHp5sM3Gqnliay
 Z3ctKLdTPtipEfybnSwhMtOTi9pYoYOWc883iYPZLNuvW3/ilnz870KNKQAlYoNKqoN5j04Whse
 nHdjAL8k2zYXGiZ8ZedWP17gQu+zjqGK3d4AcsH49ANZSkiQrmuWu7xcr4yFsCERWOtFE0S/4nf
 cDEY9JMp4R5lprNGdlwRZKvgpor/cLv1BsjBF4wRikfNwS4PFwmr/B1SaO//4WsX+teleUxKiuG
 BnLmPGvIPx1sILSIHNk5Rnq4j3JtJOZPFHtVZ+sDXCSDumW6+2d1BGixH94o63T+AVIUrS4pUcl
 w/XPKx7GvhpJ9kCwIDURBtoMw2uEyJpfDk7q48En7jhHMgmPu8Yq6B0FPGky85m8xSRNv6XU9VM
 Saoy5Id3wts/5BDoiJylQ76eBlhxojcxKPA6p6H7PwM1exRu/apWuPgLIgjMZhYLCQPxBkIn0oy
 Xxg8Lv1ZBrBcedivY4s3Kh+Fu75ZivefxLgnXDU5KKWkgZktWjZDzxtcK890usNdEVyPR6hyVuw
 mybDZiI1xlX94aFqzbj/Tww==
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id
 5b1f17b1804b1-4bdcf8b9130mr129082845e9.25.1798081937235; 
 Wed, 23 Dec 2026 19:12:17 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.12.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:12:16 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com,
 "Edgar E . Iglesias" <edgar.iglesias@amd.com>
Subject: [PATCH v3 14/15] hw/core: Add Remote Port files to build
Date: Thu, 24 Dec 2026 04:11:19 +0100
Message-ID: <20261224031120.1124583-15-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wm1-x32c.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

Add the Remote Port subsystem source files to the build system.
These files are compiled when CONFIG_REMOTE_PORT is enabled.

Signed-off-by: Edgar E. Iglesias <edgar.iglesias@amd.com>
Signed-off-by: Takahiro Nakata <takahiro.nakata.wr@renesas.com>
Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/core/Kconfig     | 4 ++++
 hw/core/meson.build | 8 ++++++++
 2 files changed, 12 insertions(+)

diff --git a/hw/core/Kconfig b/hw/core/Kconfig
index d1bdf765ee..20e701395b 100644
--- a/hw/core/Kconfig
+++ b/hw/core/Kconfig
@@ -38,3 +38,7 @@ config SPLIT_IRQ
 config EIF
     bool
     depends on LIBCBOR && GNUTLS
+
+config REMOTE_PORT
+    bool
+    select PTIMER
diff --git a/hw/core/meson.build b/hw/core/meson.build
index 8fe776d2c8..8cfbff9ed2 100644
--- a/hw/core/meson.build
+++ b/hw/core/meson.build
@@ -26,6 +26,14 @@ system_ss.add(when: 'CONFIG_SPLIT_IRQ', if_true: files('split-irq.c'))
 system_ss.add(when: 'CONFIG_XILINX_AXI', if_true: files('stream.c'))
 system_ss.add(when: 'CONFIG_PLATFORM_BUS', if_true: files('sysbus-fdt.c'))
 system_ss.add(when: 'CONFIG_EIF', if_true: [files('eif.c'), zlib, libcbor, gnutls])
+system_ss.add(when: 'CONFIG_REMOTE_PORT', if_true: files(
+  'remote-port-proto.c',
+  'remote-port.c',
+  'remote-port-memory-master.c',
+  'remote-port-memory-slave.c',
+  'remote-port-gpio.c',
+))
+
 system_ss.add(files(
   'cpu-system.c',
   'fw-path-provider.c',
-- 
2.43.0


