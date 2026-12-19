Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99344606A333
	for <qemu-arm@archiver.kernel.org>; Sat, 19 Dec 2026 03:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtXh6awL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xelHs-0001IL-Rt; Fri, 18 Dec 2026 22:39:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHp-0001Gy-BP
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:39:10 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHm-0003Iw-MY
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:39:09 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so3421025c88.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 19:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651544; x=1798256344; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=QtXh6awLvdMTwjOhJhvt0iG+vjQ2zxYmNsyvoTO/pL4j46ZJgrG1rXbfXIcD1Qz/+S
 N+LKdiPbaUrT734FtK4hvh9JWn842x9gV6uQBYw4qFyPsymJ0h9GU9pZAonz92VmnyKR
 +VSh9x4wP9FXANH6k4k+wuBv9oCm5vVO1fYQWppPuk8X4t++sJaz22QdkngrnQZr+cyG
 AcIQUx+HBqVTfOZQ67vii3gKMbU8NZPvgD75p+9QC1zo95rUdsX84CEYV+fKcFnbbvOA
 dwat+7OkKl6IXzZkSQKssD0XBNjgpcHtP/ch3VFIgsNWhpd3m5Sboqt+y+fsWI/f32C5
 Uwrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651544; x=1798256344;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=VIbW1ridgKamKSPbCyTBE7VCx4TLQ2vY2v8yY1uvnfqy344Q/KwQYE16jrXvepcAaI
 5k7kiIIcWB1ho/Ej1L8srQtEfpermmbnjLPLj2cNRbnhXy323XoBM66IM/6AyDdv0axJ
 HTnuFyOq1HsczMMNtLOld2rX9OXs9LXmv6dgNKWsqAxd3ALD4+/5tCgH2CJ+woT+Pfzl
 s1hHaZ2ih9xvKVUfJgR9tGvEBjsiaAi2eGECWM9oSXF4k0hqPy5oKpxKppWM4Pzw8kfL
 yoi2D6IpLDMXP/NsohYDZ9D6UlrViF7OfjdcI4vZlpO0zU6zSjTwv1wNXTl7yGwMdGnk
 Cs2A==
X-Gm-Message-State: AB4q+uHE8xpSUEDppbBBQqCYBRboSNQMN9gHGLFfSqjX7sR7Tf7wsMxx
 1eGR71j80hQZb9mied1uxeN6zQ4j78BhQRDV+9ED0ubmJ4NEDloxWIz2
X-Gm-Gg: AZFdTZe9HKDG4q8C1c52E8wq3K44vjfOc4GdoxsIuMdsLky56P+h/zNN9fW0rQvdZpD
 9p7qJV+mwLDUJFVp6RuyxJHM4e1AUwaM7fqDNOMxD2j7Jkvb/OL9DoFWOc/KmIqwJsA05tLKFXN
 FObK1RrY5L7LPCKxcQan/V/XBWi49NdPJ9fviAlK0peO1VuEUSRiD2k+yX9ooYOJwFSY0pduCTY
 xgyMHH6s6/SvKqS9QFHz5vRWCse7tBBwBlbaMT+FgF8SMnKEKZef44/0QtQNzntH86irxBnk+3X
 vceNZF6mByY4Vy+HsF4jFE71MJD3YKsEZlgBGwP/037gM4qRIZBDuIIFrEH6GA28MEPfrbRj4hX
 fjEJH7DPpUQNEjhbXF7qK8seKxrRf8JmdfFTnwW4i5LRYdoQuPetbS2z6GESZ86zgNrHkwEZ2QD
 S6PSdihMD4Bu7m+w4RuAfg3sgyrkwvilhxldVMsS2kcYjQPZ9FXaJi1PK6i2veKt53Hl8a7gL+F
 xrMM4dtpQEVCqctAsXw0t0qubvM6VEc+IHZ3FAhCTm8LDHq8udP3EK7S45YO/GVSRClnjl/KL40
 7Yd1dv02y2FULpFbdcZP4FOs9cxH0cfz9wX9dTmuZzygDBG7ag+n1w9ZRa83ngOpkYxYYq+h/x7
 eoq6EgxlpFPo1cA==
X-Received: by 2002:a05:7022:b158:20b0:1b5:e38d:302b with SMTP id
 a92af1059eb24-1c150c80830mr741130c88.27.1797651544118; 
 Fri, 18 Dec 2026 19:39:04 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm2017496c88.8.2026.12.18.19.39.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:39:03 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	peter.maydell@linaro.org
Subject: Re: [PATCH RESEND] hw/intc/arm_gic: Bank GICD_ICFGR1 PPI trigger
 configuration per CPU
Date: Sat, 19 Dec 2026 11:39:00 +0800
Message-ID: <20261219033900.3162656-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094825.5125-1-q1969730106@gmail.com>
References: <20261210094825.5125-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x122c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping whenever you have a moment to take a look -- no rush with
the holidays coming up, and happy to rebase or adjust if needed.

Thanks,
Wei

