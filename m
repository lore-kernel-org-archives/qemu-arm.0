Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4EE606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDZTadHs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLws-0000yG-20; Fri, 04 Dec 2026 00:35:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwn-0000wd-OJ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:05 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwm-0001w8-71
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:05 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so403868b3a.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362503; x=1796967303; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f0C5N3iwpKsK5+OpbNHALVYzCIkFk0kLelQt9VdFpMk=;
 b=fDZTadHsgxMtSSD1BFWclrUO3kY0JNziNcRdGUDqB5gFaXMV2jNjmpSj5MAzZFkJG+
 LWYY30yW58Jd08+CrYOBK3/qGHmRxBKSJaEtkvgWvDo8r5d1zceb7ynZgZ0OcAT23RzP
 YmkGorhSjWENctvPUSeVDFm9n57Cbtr0RgnqYUFWX6z8noWR885lrrouLiQSMwRAjzgv
 pNG7FD1SfBpekGSlkxPEbhCltufSjtJbwHxJyR+th2n2sy5ow3Fz+uLvRFEdSHLqm0Ol
 baYuC1QSWhmtLU4TfVbejAZXwaTTKX7Ek/u7reGHcm4Lyv7uKE8HO85q+t1wndEO5O+6
 mQsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362503; x=1796967303;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=f0C5N3iwpKsK5+OpbNHALVYzCIkFk0kLelQt9VdFpMk=;
 b=RftZW1AxO8W1XcxYjClGjJ07uOmz331RvJFqIYjLTHJMQZvJE5iIABwtvCpVUj02qt
 JThD+JrfBT90tHT+tkKDSH2rb9G84mBO2QjTFCTGH1+LO20GXV8afSZsQWAg3C7+pE1G
 +um86TxNFwB0RlBpK4bfCjt9shL4hRbUWHDxeafnyx0EqdXKXrVA/CDlUoqwUo4NCBpw
 s2RGEas8k1Ckou4OwhH3dJSDSjPYWCu8ehmvHw67XbEJ4gIkQBEnj4G8OTVHn9AT5sb/
 h/NG74GbPJkI1nvvQxWq/5FSS1P4cfO3N01TDLKTXwz6hQXVKFEDqSwwSG3f/Ze1avhm
 IPNw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7PkXb6t+X9WwrEx2/XhAZN1Xbv+SZYRDKuRQYgP3pdfxib7DZPW7YPAqPbHb4505j6t5wKBGofw==@nongnu.org
X-Gm-Message-State: APuU4Z/X9VLRpq5kI2imRsbnasdmpQQ9TzsR4wKhJIuIG/xxQqJOuFRs
 99G+EQTisBb5ENSZBhCUrh7M0j9yOqWXXPoMuw/ikE454zkFjVR5dPCK
X-Gm-Gg: AZFdTZdlyq47gUeXfIs1HMWZyX+gFLWZG75Dr0g9s5lT74t/xN/VJ7t2BknLt8ZnNPu
 R8ekVsJMRAPEyTaTiaqM18rSepxNWGP6Y/HHTfzLo964ZBFS9RlfKjhmXMIws5lBOeBlnI5LRJe
 z+cFfzLxZfnyOyau312LHJB5IFMwJP/Iudfa+qHk3br2nlh4MOlfPerRupNK/2X35E4ChH8vBks
 pg5/QKRkv+q/mpq9vd4xgb/6UfUYts/H5mNoXpONy9psIg1h1HMuKQ4EkPXdtpQp8I4moMgcY4G
 z07LBqO9aMLUoIy6glZEJyMDRFF6SkzHKCWHRWUWUvxMt0f3hkcgCiL4CMtDoda10qmpZxRJkWd
 KLcEKEjEm05n85VDPUl3P2KYwVXsxHhcCSZvnrv+h5vDKPOAfHOpJHsyBnwXuJZ1rSyfBLZRxwl
 uzKeVlnmEnHUOfTYFRSwlbcT72ivncpW0gHq/sbS/6rlrj0AmUKJ8MZ7B+2TIdub/jZjOs3CoJN
 0YX7RFeo7MeO3yJszthupPgtNAeJqvXsBB+dIr5y/T+6ujPg1zhTCienAfcgwh6R/Is1MZxhmrH
 eTgs/OnMBXYHdmb+h4DA2FkLbWq7Hsj2GIuK87Hlc0na95wXPt6Av151SzV5WwMYQSZGtKtC+cG
 vXEct9N9/T1KJ2kfL8n1IXCrSZVew3M/PB0Z0MXGwrBRGCj8g29g1
X-Received: by 2002:a05:6a00:3906:b0:8dd:171c:77b9 with SMTP id
 d2e1a72fcca58-8de2deefe4amr1143811b3a.45.1796362502829; 
 Thu, 03 Dec 2026 21:35:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/misc: Convert RISC-V, MIPS, and Microsemi devices
 to Resettable
Date: Fri, 04 Dec 2026 05:34:55 +0000
Message-Id: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm0yDEiIVzEuYPjRGkXSjsSEc
 HeqLr+3eCsZVGB0KlZSLGLymhzloaB066YrWAY3xRCbMoaan2KJFYacu/4BVvfidTZuqjTEcKz
 aMLbkg1kxyuc3P1/+tnd/R8rfI23bDjtsuxR+AAAA
X-Change-ID: 20261204-misc-resettable-riscv-mips-63cd205380f8
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert RISC-V, MIPS, and Microsemi SmartFusion2 peripheral devices in
hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/misc/riscv_cmgcr: Convert to Resettable interface
      hw/misc/sifive_e_aon: Convert to Resettable interface
      hw/misc/sifive_u_prci: Convert to Resettable interface
      hw/misc/mips_cmgcr: Convert to Resettable interface
      hw/misc/mips_cpc: Convert to Resettable interface
      hw/misc/mips_itu: Convert to Resettable interface
      hw/misc/msf2-sysreg: Convert to Resettable interface

 hw/misc/mips_cmgcr.c    | 7 ++++---
 hw/misc/mips_cpc.c      | 7 ++++---
 hw/misc/mips_itu.c      | 7 ++++---
 hw/misc/msf2-sysreg.c   | 7 ++++---
 hw/misc/riscv_cmgcr.c   | 7 ++++---
 hw/misc/sifive_e_aon.c  | 7 ++++---
 hw/misc/sifive_u_prci.c | 7 ++++---
 7 files changed, 28 insertions(+), 21 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-riscv-mips-63cd205380f8

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


