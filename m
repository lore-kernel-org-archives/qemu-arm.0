Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A496C606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdmcxGfQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYukz-0001ax-Ik; Wed, 02 Dec 2026 19:33:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukK-0001Q0-Px
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukJ-0004BY-39
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:24 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b0ae87069dso5730719a91.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257941; x=1796862741; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OvSVWkxJpD3i3vTlK+TbuBY+whjkqo4JS8DvpC8NlGU=;
 b=qdmcxGfQvjE4HgitngdJEypnUuOC+bTsU67gTO5fzJnQ8mWB0+HDM+GOyvkZlj1M+/
 h3ZhzZxdo7FLnupOuWw1sECKtWmsPO9E/tfOku+I5CNEoQFvjxkaUWcnBWY7POwrU4I3
 w/MRvnCcmmQ6cyniQ8swY5AZQvsTgUcIvRxkqkC9pAJtd8PZ/16PQ66hif/nPw8Lkun3
 zAr3COAs218HJVneuw73g6zRl/rGdonyokHMdBugiVI4QxA5bvBkRANM3fxdM7SAmCKs
 NiaqPpZr+Pnv2ThG7hacYWfH9IETWLjAgFoy256HEcHGyyPq7W7L4tYUVBnjvnRO3D06
 J7jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257941; x=1796862741;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OvSVWkxJpD3i3vTlK+TbuBY+whjkqo4JS8DvpC8NlGU=;
 b=qCRKVp0l6AisRuZIcu9k31AekqUfNKX9QEHVr42o/RXNZyauLV6E7FlIJGIlKADWPg
 vezOUmy/31a66vN8l9C8vdabyFyOGVm/F1FZbJE6Obe8kwdZhWL1ZLi9BDeTf8NfTNu+
 tzNyKzaHtAaM/QrEGDyyVyaZyepyDwzV0bWlZvRheXD3jmV+GAqSGtcVfGvIHurVK51P
 izU8nfksmS2pSI3jalOD7c/RieH/dJEkYocd6g1y7J6yWkwd7q81bieB/LBraZs00uqJ
 pgBxeCZx8N/jtGaCXdyzS4nZw6NXtR77+Lk1f84KGD3J7w2xMW1Xy3fVgAMrDzqcAScc
 Oa1A==
X-Forwarded-Encrypted: i=1;
 AL+hErHj5bn8IXuqPD7r+7V0li1Cd5ntdouQtst0gvaoqBv8ZqDO0N6Rb5A/yIcG27gC+EAx30K3SIDwVQ==@nongnu.org
X-Gm-Message-State: APuU4Z+BY89Vk5lb7qnnDpYD5VjQZJoKgK6Nto+UNoNlEICZzmUXK4LU
 53f+vBRIlZQh717ezA2vlSj/DJIgdD+Mh5nWSa7eCI3ubEgHRqdR7o/2
X-Gm-Gg: AZFdTZeIDXl732Bp5PG+cpNIqxiL5SabY+yZOMZuOq4UG7zkuvNTq/9J3lLmeXjLOPL
 7VDFwysVgjAFzlGTmicFYZT0d8NnrVVbDcC/C0aAW0785EPfqu5K6UPd0k/PW4PPiQBit4xUZJI
 7moQtz4MRqLWMy3rnXSKAte8KzApagHdAjVNjqrOqd6BlabUI3PvwdOJvWWvKj07FZi5KP/7vH3
 U7GS5aCV4GNZw9Kv1z2byv9tnkLR0T/RsT8opBqw4eI/nMHnQXvNhINO18tGQnvVhs3DUUckPvm
 agzQfE5hUNiykhwUcN7FtyO3WSL6TTcDcm7//4reDmJCA2kImEOPcPhRrSIv7gqN3RwOzgc+Cv+
 Wt/CvzxvOrfov/r4ifVTwT9oGM6rRVxDHm/LU/s9Gd5QyBkUWKx2FcwU5QVLGH4bGu+OukmLKT/
 doMJBDnRdSvmp3nvHj3UdSdj1GibMgkQhFJadZZCcZ0QuSRkJY/IbxEe/P6mufox48aTaKOFgF4
 Vfr+LY5VJ6iOJ1pOiOiRXguPOf1w/BqbiMJClaLVHyOMO1TQ0IjDz4XGweZFgUjTQTKgFGhQJkN
 0m4NEVKHr19DgREemRiIUpXvme9gQ+g2Tglq/DHGBM4JuGdbo+x9rVvGHS8d7xmYgwdjdmdAQux
 HgPYOEEcQWMXgCFgjri7FK2Id92tu1Ho=
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id
 98e67ed59e1d1-3b41c975320mr43566647a91.52.1796257940818; 
 Wed, 02 Dec 2026 16:32:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/net: Convert remaining network devices to
 Resettable interface
Date: Thu, 03 Dec 2026 00:32:04 +0000
Message-Id: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTtJmRoXXIW4KOVHh5BqOpWYE
 O5uweW3eG8jQ1YYdc1GGauavlJFe2koPkN6gHWsJnFya8V5TiicYSglDAtYWHz0Ybr6MThQzd4
 Zk37PZX//2z7DjFiOD+37D+Ror5l0AAAA
X-Change-ID: 20261203-net-resettable-2-23c3af43da0e
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining network controllers in hw/net/ from the deprecated
device_class_set_legacy_reset() API to the Resettable interface, using
device_cold_reset() for software-triggered resets.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/net/allwinner-sun8i-emac: Convert to Resettable interface
      hw/net/allwinner_emac: Convert to Resettable interface
      hw/net/imx_fec: Convert to Resettable interface
      hw/net/lan9118: Convert to Resettable interface
      hw/net/mcf_fec: Convert to Resettable interface
      hw/net/rocker/rocker: Convert to Resettable interface
      hw/net/rtl8139: Convert to Resettable interface
      hw/net/smc91c111: Convert to Resettable interface

 hw/net/allwinner-sun8i-emac.c |  9 +++++----
 hw/net/allwinner_emac.c       |  9 +++++----
 hw/net/imx_fec.c              | 10 ++++++----
 hw/net/lan9118.c              |  9 +++++----
 hw/net/mcf_fec.c              |  9 +++++----
 hw/net/rocker/rocker.c        | 11 +++++------
 hw/net/rtl8139.c              | 11 ++++++-----
 hw/net/smc91c111.c            |  9 +++++----
 8 files changed, 42 insertions(+), 35 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-net-resettable-2-23c3af43da0e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


