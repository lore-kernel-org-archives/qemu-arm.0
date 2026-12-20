Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C3560A2600
	for <qemu-arm@archiver.kernel.org>; Sun, 20 Dec 2026 02:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzKeNSOv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xf6p2-0005XZ-6J; Sat, 19 Dec 2026 21:38:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf6p0-0005X9-Sl
 for qemu-arm@nongnu.org; Sat, 19 Dec 2026 21:38:50 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf6oz-0006fV-Dl
 for qemu-arm@nongnu.org; Sat, 19 Dec 2026 21:38:50 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38a456f1491so9786777eec.1
 for <qemu-arm@nongnu.org>; Sat, 19 Dec 2026 18:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797734328; x=1798339128; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vTRchO2Fiy9U5G8oaEvVRupXmWYt3Iqh+ROGanX6k70=;
 b=AzKeNSOvtehEVwejYC1upalTINrHDmBENv6YyzHN0EY+Fw3oHIL+0rnkF86hfN9nUn
 QR1GglGJ+YCoN2XoloQ4uMe7ma+XngTlYoHdGEosrjjJDe1NNZg41afhwzajcFVQwgP7
 hOVPBvRp8nFQu35LgHaE4U5dKiwSmJ0AJ+PsniUxF78I8ZcLKpFF7NRgOkHaA5k5ihfP
 l3rDhQWtPxvUS+A9yZuHaOsyWqxDHJWQmjTYmK6DNhGwxc02EM9IRrJysiL+wPS+ZbeT
 3F7815SnTXYv6u2MT74byeXdv6huYXpJlnhC4ZuzCIQKxjYVbdSg2lmyIrBSocwbsUwi
 jwCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797734328; x=1798339128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vTRchO2Fiy9U5G8oaEvVRupXmWYt3Iqh+ROGanX6k70=;
 b=RIz/qCk1IrE4aZCsq9iTYz4hByb4zt26M1BRGJbjzqoFvJ6/kKV4YVjaj0mbBR6+SX
 XjdkE8i6fKA5ucWMjWSE3B0Vs7EZk4ktKOeV8GdFvBbKI8rei2ST8NXDzku1Fe1vceJX
 UxPXWSVpG6vVTDahig4il3SAGfbLmdvbE2Z1EeFSP0eUWBgzRC7cByBT9Ys33KiWDGtf
 I7qP4wSmIzf9ij/x3Qn1QTf/9Xvvtp/bkon6INBmaD/tEsWJs/jAmFFy/3es8+XOKE1K
 bl27s9vd1lMqMzP0W0MD7ph+K5Z0DApeKnTRKzLrRselnJpI5JIneruAz/Ax6mroK0WN
 nyRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGmyMTM8Ve+xUDTnsp0s92KtuBzuhR3lA5AjtR9Qa5iLorK3ar7P4R/57hsqRW5YJJRMggw6SjQWg==@nongnu.org
X-Gm-Message-State: AB4q+uH20qbFUafkIocT2nu2Zgm0o29O11o6ytftDfi+N+2PW1gfl9QZ
 j0KG+B1iJn+hdV3dwNzN/rcsdevU4L+xOZFqSTjTzb5OBq9alZTykRsz
X-Gm-Gg: AZFdTZdw7Vngs8CYYdfR4KBvNAt7CnMGzfPmlweLdy78oxKrTknIFsR8eia3DtJ9Frl
 Wt+KrfYH/oIwPHHd4koIrtz8A1QVUxkUJLW50cv1iREflFLJlbM9HwR7hAsMsrntFplwMGU9PEy
 ttyBj16k9RLwtiu+9UmhvztPE+Pb6Jj59pgN5ejM8jp5PCUvdFbgy1WpmalCrVUvJlqevTinSyq
 ET+MxG2id0zerUmMK5AnquRdLmX5IASs4ghtb2Sq8/UlPGZnVvOyxrXHzEqzH+ksArwWrpCXhlc
 +xgFSpQPRpTGWtNSqezO9WbYonLT0LGy077Ds5rckO6bWPCA9EnJxYS2L1M5GeKjlP8oy/rj5VM
 xTEr7RQC3zkc0ssFkUC0DyPTPcHMaZIs/gk2Sy6NYhhNqr2hHGKlBDj+G1Yv3tGcFJH3kcaU6WA
 9XGlEG6MWYh3Sk2TuugQdPyriSNQ8UKUcYy47O/JiojEFWxLU5SaSBEc8fVcI7l15pGkUeh95WL
 7LxsU+x0iVvni6qP3SblGX+evSLo+5Hz6lcLitNFvWBfrnPOI9wSZ8+/55cfZid0U0EywW/kxXo
 VVF+bdL7DO5nC4PqbasjkbobJ/e7QcbnFEvesMlg6wQBJXrSywq3X4od3Nb8OhkQ443ey1g8lcb
 GbVQeiWM=
X-Received: by 2002:a05:7300:4310:b0:38a:5951:97b7 with SMTP id
 5a478bee46e88-38a99cf62ffmr4702027eec.2.1797734327376; 
 Sat, 19 Dec 2026 18:38:47 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394451sm11439092eec.26.2026.12.19.18.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 18:38:47 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: Michael Tokarev <mjt@tls.msk.ru>,
	qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-stable@nongnu.org
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
Date: Sun, 20 Dec 2026 10:38:43 +0800
Message-ID: <20261220023843.2911649-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3fe2e1c9&#45; a0e4&#45; 4336&#45; 834f&#45;
 8590255f518d@tls.msk.ru>
References: <3fe2e1c9&#45;a0e4&#45;4336&#45;834f&#45;8590255f518d@tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1333.google.com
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

Yes, it is suitable for qemu-stable -- it is a small, self-contained fix
for a Security Extensions isolation bug where Non-secure software can
access GICR_WAKER (including toggling ProcessorSleep) when
GICD_CTLR.DS == 0, with low regression risk.

Thanks for picking it up,
Xudong

