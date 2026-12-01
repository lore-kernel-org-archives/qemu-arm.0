Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143C7606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7Slab/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNg5-0003Qz-GE; Tue, 01 Dec 2026 08:13:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfb-0002ze-JX
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:13:30 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfX-00075e-Sk
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:13:18 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b4f4095a7aso104271807b3.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:13:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130794; cv=none;
 d=google.com; s=arc-20260327;
 b=jhXqfEq572u6zBczwMg9CrHn3lLqnEJ0LgL33Xv6ubFDnnQ1vKTDbyJEnK8HuGIT/X
 Mc8vRzpgldma/GISt80YHH5iYs+7WXEu0XouNqWxG3vDdZRfEGPnTOznHx5FK6d9MZGD
 u4KZTCNFP9jI0Yom8jp4N0OJQ9AcjORqb/cjkgPxs1+VPt0ihvvI/HAk2MOclOaf/WLU
 hzZD4tcA1sza8qTuG+dpwVAH5pWpjdp5rljsUsqtpvs176Rk+Z5CHDXWMAPqpkPpXUhw
 QeOvLLUUFWtrXL1PKO65bjUWy/7JrjvxV0Oy+wSz9T5bEUSGf5b8ogFbCPPhTfUL9C6o
 W+dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Q9sUHYWI9XPGP4Z29da0knMLJmZznoeiQ4crbcQ4srU=;
 fh=yUZudn0akuLko660z3GKJnAg5zFQybygOsNY4b3V2Hc=;
 b=H/33ZurCK6Aoqn2uvzH1uHet6bBR0tEkI5vwYnX+qED8gldAZf4n0WRzrn3FR3TKU6
 OubPOhTq0n4FetbvmYDj7R2PvEIb5dKE1n9l0+wA5zm/gR0XvZ+k2qgWE381gFGu8RQY
 TLujwB8Sn19/pgzXfN2W0uUG/IIfwBkV0okl1j/s0sheZ3hDkQVVyb17Py8oX1jrdS0S
 nfobpnWyvLCAzU2IEUFU0wugmnoiZZfdT8ibT9TmCUl8jAY7rutUdNTR4goN5PoXazq3
 X+dB+FIj2ITGj2LWy7Hqey9Xjkgi3UaELjYYF9OccGDgsS6W5zaJBsEMrvjrxj3g+diF
 2a8Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130794; x=1796735594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q9sUHYWI9XPGP4Z29da0knMLJmZznoeiQ4crbcQ4srU=;
 b=W7Slab/lBnmo1grrPDY/Nbd+f20/QO0JNac5VVKCDz4Hf6W7gmR50L6VKpVUqbe4FA
 fknxaioBRU34TFJwPYX/7zdA8obzWvitqjb8qXKgf/Z9JkmAkg1MCsaeeX4TQ36Ax0Fq
 Z85wHrDnkKJYYu+4mWxobOSM7GLk5x00N+ojCVR3kC3kvkbQht6JhMusQr7DQop42gVb
 fiPP4TrZU2HMox1Wyr5mFrhqCdmrR0bWUtgR9e9Bh+6I/dB5ZG2F7I5DSFIKOoPajCfl
 i3rIs3n29bsjtmN8AyJXBo6HDEGz/wLJF+D65IaL2laBbzng7rezSUNug94g+nax2Xiu
 ESgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130794; x=1796735594;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q9sUHYWI9XPGP4Z29da0knMLJmZznoeiQ4crbcQ4srU=;
 b=Cy5Jooy/0YQbEx6b7FkepmMg4p3V8Nc3dyrg+FpqDx1VTpaTl1UEPB1i7HqNVDcq/B
 ITr1Vq1nFUN+qoOuXoY1YbJd5q+ZN8vplUPlxjAygBuedh9xpmTjnKFD9e//xUvlqEI8
 9flNyHUwiUt2zmCpNcN60zdiB7fiAhKoua+XZBVa+8qHs2XIzhhsq6Fz8KS+eYIQ4J7+
 +QwE5PvUixTjD0T3JrmGCpswPdcN3t9ETctkqaYLsPu2m14pxEAe30Y/xB5K5OkIH4A8
 jPTs5i1ctYEwwi2JD8OHq0pAPo/FZ0kK9KcbYIdRw3IES0Q7XrFHKawrg1gGbJ5p96TP
 8PpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHCDxUdhdOn0ISMYZLlBMEJlQOyrXHkbPaH4/sEWgiY8n8xgb7xfASUlbAB5DOcqGKAYaY/X9b6bg==@nongnu.org
X-Gm-Message-State: APuU4Z+a6GxvSvWe5AjhoHWuIhfvW9IrqQpGrKiKJqkQGgZ9lKhdSDaB
 0Ttx0vNApZr1tHOYPx2fTxSpCz9ctnUFpMgIrhnvfrTEefetRdT5EBICsKgtRbH++KLGDW/oEAI
 c3JwN0olm0oUiyORwi5QJbmYdmrUtv/Y=
X-Gm-Gg: AZFdTZcnzheDu2pO7FoY/n7ZvuvJSYQyXGn6PFpVN6jGYONGPoctqn/tpJmWEj7IErb
 JNLlnOj1sg9hJixTD17ycM77ciL0WPB0d3hbgL2HdBtqaAMBgwljnItTwf3c0dvfQgK0Ty86d/z
 9JfQqd+lc9vJhzDBTl3h8etZJCV7sI7CXEHuQEMWAh6IHiTHtUts+gLhPrSg1vx1anx83wDfIw1
 S53CFMVYGEWUAX9mbhWItEijegodtqFo9x7vylBltakMlDoJW1SvXGn5e5azxY3ZB5UWRWze2wI
 cEVxCXa91pnedsihbl+X7XpjKzRgGBQ0xa8KQv7D+ZP1O28f6SBht2/GWesa8ThFuU8RmT2tKPa
 zjcwkA+xJTvFt63lws+QmLxllaf7WkVNo+nCLWtwwDv4XvOI8krTqE9TFIXMqGwix+ybe
X-Received: by 2002:a05:690e:144a:b0:67b:fad3:5fa0 with SMTP id
 956f58d0204a3-67df4490467mr21380811d50.87.1796130794400; Tue, 01 Dec 2026
 05:13:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:13:04 +0800
X-Gm-Features: Aa3M54ovT_11Lu6uGFyp8NIqJrKGLvN-0zvKHP6d37_hhQL0PohPIThReh1WWho
Message-ID: <CAEUhbmW=Ok__tYem5bhcQkGkCGjosOJ46rAVxvrWLx7TzeUCFA@mail.gmail.com>
Subject: Re: [PATCH 6/7] hw/i2c/omap_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:03=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> omap_i2c_reset_hold().
>
> Move the reset logic into omap_i2c_do_reset() so MMIO soft-reset writes
> do not call the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/omap_i2c.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

