Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BC3606A32D
	for <qemu-arm@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIwnP+yC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xelHn-0001Gp-ES; Fri, 18 Dec 2026 22:39:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHi-0001G7-Th
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:39:02 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHh-0002tF-GE
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:39:02 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-33fb4680717so4360165eec.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 19:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651540; x=1798256340; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=WIwnP+yCRnYl+ZxRzFNqkBn7HsH0GcHC5vdFfVzqyyF2iqIyLAga49lsgzKBDGpFCP
 DE6JhKsaaxnEoIwDg+ZbEsK9o0rAvrksnghpwO11QyKL42U8cxKP0jYbdbKyQlTNKy2D
 bzpBMxrIw+hXc54jpqezJPflBzp7vXo4E7TsOxtxCWkC06whQCmJrRWQvbOymwoqRQxA
 O1dbpDXyVo6Po5kl3CSQawsobxfKbO4evoR9bXQoaPtHfNsszoPg1VveA53J9dNrmsFV
 01e4kbxMAruDSg/yziWlaG0E8x/FoYgpUIx1ZHyUfR8bXqTSMu3GxS3m7JdevlJBaHsz
 rqHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651540; x=1798256340;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=rwlgOzw8hKMF4FUpupTRTrTaUWv5L+ZuyFuM04Bs8DPEB4ZH+pqVh25FvZvpkLsXTZ
 6qlhC1hETq2blQs0AaFTyIe6DIwQoW/HhD5SDo8AeM+TOOSFrsBgzOhgfuV/t5fx0sN/
 zWVoMBJDDQo72Je4Vlp/ctztbR5qtsqnrv3rmDavCIFLe046Z7dbd00UIUOu6nrLkvWk
 HChc3N6ra295jxt+P7K+i6T7UGIKzQ5DN0X71busIoqW7lwVvekSPos8F+Wdh/nYVHas
 +IdUYub2dn130bVMcpssKEjMRlQgnlfeb43qx7Rerrwig15s6IDye1QlxQ21dA1gM9/p
 2rnw==
X-Gm-Message-State: AB4q+uH2YU3x29gPHMh1E+4cvXTtVDQK7zlZfchGaENmPohmdUNQIf6x
 2G6YZBpE+sjQqjA83g6Ji+US2iIm6NZ6knctvmCpZRIFV8GNt7pr0oRo
X-Gm-Gg: AZFdTZdUdfN2c9VOtQapAzAr66To+n3N+XMsb4yudumQb19V5NM0FHhseXlO+ubFynn
 uRqlTqTvmAvHml9evsQTsew4efdvpi7oT/EVicOqjzOdqoK/urad8F5DxCD9QAkHLgPRfWZ9viI
 rQm7prE2kI51x7H1zT5VwXOritSwsycZhitcKlKyjMfQCiTrJZvuan4qVrVy1O7K/61FAPf4l36
 bqIszZenUIE9kmdDy/0l1ZCyihzXE894H8EUCmevd9FxHJzUT2mkKXFG4idpyeT0EFJyobZubiA
 oXQk4eSu9UY6mvRm6OB7/C88rY0OHKy1zrgO5qURDXaEOOZQ7O9G40veyZmtkhXCKDw9DbkISs5
 8nTF85wOxwKlAE7P1g3sSXHqKAKdQ2Ao/VHear/iyEedbeMoO/lOOXH/UAkXriC3JtPI1a7G59n
 JCUMF+Nnr8SkW1cAryq4s/kyDXuMRtcm52T+cqi12lGJ3A0/5MNzsnQcwwPt55pZXo7csw92bpm
 u5lQ/eWVJyoVR7cXWILBEzzZIa0/23aElss5pUU2GtoZ5CxqWEkcaQE5NRHebTua2AhtVDJgYca
 eSbHJ+SaEYry+Bx3Lf4WuqHfQGvS7YcsHvsHi4nB7BK4ILt94Pd29dz2tT/gKAvOYkYSAZntnP3
 hC1l9wWWwWRFc5Q==
X-Received: by 2002:a05:7300:e68c:b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-38a9a4c71e8mr951389eec.30.1797651540098; 
 Fri, 18 Dec 2026 19:39:00 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394418sm1651472eec.27.2026.12.18.19.38.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:59 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH RESEND] target/arm: Aggregate PE power states in PSCI
 AFFINITY_INFO above level 0
Date: Sat, 19 Dec 2026 11:38:56 +0800
Message-ID: <20261219033856.3162623-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094811.5124-1-q1969730106@gmail.com>
References: <20261210094811.5124-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

Gentle ping whenever you have a moment to take a look -- no rush with
the holidays coming up, and happy to rebase or adjust if needed.

Thanks,
Wei

