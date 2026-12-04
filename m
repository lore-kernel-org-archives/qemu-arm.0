Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAFE606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh+ABs/5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLiA-0006on-04; Fri, 04 Dec 2026 00:19:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi8-0006nP-Ei
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:56 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhr-0006bW-8z
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:42 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so6105955ad.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361577; x=1796966377; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=i5SdMM7O29/g9LzfKX3S/nIlxV5p1nvBHplhkoVHWSE=;
 b=yh+ABs/5gGGbfsjkCAjwU1f2yztCuPZbcACTdAooDFXT6MAYFhNtBulPD/TXObMl0m
 BTUXTfesSp3paKmS1qjD039GaCjyO0dsKY3HwxL9wabAW17pV+BLhQuM3vFRpJMIs7iA
 0FIdss39pVRgeeWb+aNAtK4Nuljg3FfO+fYS1UkYHjmHSlHjh9X3Q+OiYX4zKjpufx1H
 IfXGrC8esx5PSaMI/sZboU7ksjWg12GV3lBufbf0b+FnYC++Rrxcw0+3V1mdLQzWN9ti
 TYHiGSY8uyDEF548avLP8iZ9SHXDgw2M6i/AEgJHjdIlN06GX7s7ahcZJ9qSlBPI6GBe
 BgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361577; x=1796966377;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=i5SdMM7O29/g9LzfKX3S/nIlxV5p1nvBHplhkoVHWSE=;
 b=j/bepTp+4EF4jFATHl4gtc/YhPICld35OYNxvRLWVlh5VeYV5fxh158wlmidhU33lz
 02hUwdUFSV/nCSNG//4mSaeDSgF9Z9e1uMZGULkZd+CAk0Km1s1er6CISt91Y8zfa0IY
 uxhUWArV7Wswe7B664cKogwhZqwPOsG7cEIcQnYUxwoerVi3aVRWC8Q7Lesr0xyfCXzY
 whvM0FoLwV9Rq7sLcbrK9AQbNvjcGN1FBbr40yikLBf66eO1GWIJ+hK62iNe7DSGRshA
 MbWhIaVO7ud7oz3JBWO9bPYpVTj/CG3dc+AZSuyp6ktDA/WffGgLWKyiUwFkip+IgjTN
 nNWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErECfvhgJKda8jC91D2rzJe2saJevIKvZlIZNmwRDxN4PDzQ89FQVfjbI+FOdW87ygLgVf/w3B9+kw==@nongnu.org
X-Gm-Message-State: APuU4Z82213Bov4CggHuuXEpFATMsoy8h0fNIZNpIXboNbrEvJOg/qyJ
 T0P197jYzeKzLi7iIhatTIVFbyB3OH7DHTIKXgCEKlsjj3z+QX8k9IS2
X-Gm-Gg: AZFdTZd/8s/ZVjnq+obyUUdmNY7UY2aWCzivyFVXBVIgPLHbm/pvZk9IngnYBRC6tlq
 MpmD2mdpoTCHvccKi4tlixmtm7wvaIkZ0Blmq9lt/nwDe1Hp78I2HfKjiTckXU3jc/HmTDvta0c
 Blb46cB+tG3xpCc8+hItoUO+VKdivT7zATvTqXKk5H5/cdy3plYuYYhJ55Ugol8zZg5P7NHdabW
 eXueYxeLsNlnFNQTRlCncIYFEBW3kQ7zjgCuWHyYRgf5k5y4P5QOtym1uVHjgSe7l0pKFbD/iwr
 AHv6VBKgHa6ZGEj9fDswVXhGtr28QGwcas+tGvdN/Rv8BifCxCzXShljyysgI1pDpsEYbawqSPZ
 m59DHZwiAFG/4O54AgoBGHI+UGSMQlEUh/ezmhAR8hBiK2AFmoDbCc+q9f7QQumd2LJYp0z1mIb
 zGMmIj5gR1qbqZNGb4LuOmyM//dRRJfTKcpVd9z6aUqAfjFIra94Hlx7JZ/Fz7CMkkAsFTNFJmj
 NKp/2OD/xdO4RueTuRGSUM4Hj243zCBDyzp4XcIFmKXvaGelzU0ZNBVb1tT9l6BgTl6u2N61Ra3
 QAkds1g5mutmZh+9ZAyBjN6uCBcq7FSKllOJUp/cW3GUJwzesfxbNYRWJmGrWXUBzwZFJCSefyA
 4n2sRognA4ocZ1RzxspjDirUNP89rdis=
X-Received: by 2002:a17:902:fc87:b0:2ed:ebc:460f with SMTP id
 d9443c01a7336-2f1ba1903edmr7907755ad.33.1796361577303; 
 Thu, 03 Dec 2026 21:19:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/misc: Convert Allwinner devices to Resettable interface
Date: Fri, 04 Dec 2026 05:19:33 +0000
Message-Id: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQBqngVcRFEv/oSIwyk6pQe
 nejLr/FewsZVGC0HxZSPMXkXjvGzUDpEuoZLKdu8s5Po3dbvoklVhhaC7GAQykvqRXKLseMtAs
 TvKPePxRZ3r/34fi3zfGK1L5DWtcPmAYvkn0AAAA=
X-Change-ID: 20261204-misc-resettable-allwinner-0fbfec7a6e20
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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

Convert Allwinner SoC peripheral devices in hw/misc/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/misc/allwinner-cpucfg: Convert to Resettable interface
      hw/misc/allwinner-h3-ccu: Convert to Resettable interface
      hw/misc/allwinner-h3-dramc: Convert to Resettable interface
      hw/misc/allwinner-h3-sysctrl: Convert to Resettable interface
      hw/misc/allwinner-r40-ccu: Convert to Resettable interface
      hw/misc/allwinner-r40-dramc: Convert to Resettable interface
      hw/misc/allwinner-sid: Convert to Resettable interface
      hw/misc/allwinner-sramc: Convert to Resettable interface

 hw/misc/allwinner-cpucfg.c     | 7 ++++---
 hw/misc/allwinner-h3-ccu.c     | 7 ++++---
 hw/misc/allwinner-h3-dramc.c   | 7 ++++---
 hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
 hw/misc/allwinner-r40-ccu.c    | 7 ++++---
 hw/misc/allwinner-r40-dramc.c  | 7 ++++---
 hw/misc/allwinner-sid.c        | 7 ++++---
 hw/misc/allwinner-sramc.c      | 7 ++++---
 8 files changed, 32 insertions(+), 24 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-allwinner-0fbfec7a6e20

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


