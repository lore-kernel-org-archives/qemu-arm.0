Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E8E606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g8v0f0Vb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaX6x-0006Y1-5F; Mon, 07 Dec 2026 06:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX6c-0006Re-BI
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 06:42:08 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX6U-0005V3-O8
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 06:42:03 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b595601695so27812877b3.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 03:41:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643707; cv=none;
 d=google.com; s=arc-20260327;
 b=MZO+Hb3784SX+D/q7LfQDfcI8aucAC+dFcQ8eaBMbSQ+LtuySkcwF8OyP3WYSQyOnn
 olHIECJZRR5E2sXY3qu69cDUjG2iTel31f0tvlByOf2RX+ccRZrGnQ9et6Qie5Nub+fX
 9m5DHII+i9XiLXCGf/eDO0TVuxGrp0O9kvmL+62z3f6VH/JiCXs7JYT9uvYZZ+tiHJPV
 mQ8I9jR6ptseLvnjyXS057GvIWNHB0bPwdwZvlQf9FSmbRaI/gaoU1sXV3ihaz5x2Sa+
 0H7T7IxQhRPHZ3jGuHIyGs/TK+X04xVCvfyUM/BzMVOvikjvZ0ixqVc3j8Xy1GI9TFSB
 vzmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=voAPDhgG9W06DWBuuTewtjt5JQbgbpo2X4LlnAL8wO0=;
 fh=W/VRvKULbpmtJTpBxcpLz4Q9/SM2QCEEbXY0p5Frg6c=;
 b=smWvT63f11dD5p+5Tpkr3xFNL9hLbkSH3YRTCCnqkPJAsOmfuC/OHZCpPfAgeM/OP2
 Q2D9X3ZcMRtAw/0x4flZIC7IcxHwJ4Lq3DMej45YARHl5oSE0D6URO9Mm3y9HKS9C1vM
 WL6R1inLeJHouHNX9eQRYxGrtEdsJ8Lqeb6ba6gVZtiBEQ/cxZH9Igj94RVWI8dh7KW0
 t83D4G0EhIIxojsw2rh7O5R/6LTdR0RIhRexaouZy4q4JHOTF5/djJLfO+vgEjvcpI7T
 6FOjuQiJRHEd3vSwTx3l6wduPkoo/U10xs9lF2nSqP5fo6J07W/wVjVjaKhEW9VbKiAu
 qN0w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796643707; x=1797248507; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=voAPDhgG9W06DWBuuTewtjt5JQbgbpo2X4LlnAL8wO0=;
 b=g8v0f0Vb/4zjMlLtq5AFbos86zofxTw1xttrV71LjRG81rLpnF8azK9abA+5mCx1w8
 dMPBQuFr3DIugnNbfFWJbuNwGuVido+3RmPLwv751lTWhY1CHx827frJKEE3qfXkMSX/
 4uPMdVxOAEqD7vJb27Y4z6D+0i6/EicKOLuSpiXRlEZrZHVKzrYrpZhY4Oh0T+jQ0Tyi
 1uycGdEGFtti/IOhL3H9atbnWW1r1eKCteybxPR++XE02VpakEezmvugCp4KHN0Rj9YY
 speE+s+3DrvpoUHXfDUW3f1yDGiJO3GDvEilWnPgtj50Qa4PlOzcFexjAzwKWSCnf3TH
 q/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643707; x=1797248507;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=voAPDhgG9W06DWBuuTewtjt5JQbgbpo2X4LlnAL8wO0=;
 b=uTEWLjOxZaSYQm9PvXzVxh/q9Kyi9qqM59RS9+XubAdwdDe+OCvwpnNRmoGPLGvYWV
 q2TB2Yu3Q2JO9knwxqVt6HQX7dR+3sT7V0Eu3PpYARLxHBUtxZ31kjYdyoSBTfZRITN/
 +f8AUci+3AgOY3YQQUyH968nLV5pI7KhEx6OXLz5mdEFVReczP3YuT5lLUwNXoOHGHno
 z4QfbiPKywkyj3qHfexSywlaHw8CFt3xpO5Dlq++qkUIyu9VYSGnjOm476R3bPYYxLWw
 wEvzMDaZ6e8V3Q/oZl4a1MlEdUv9/qfJ111R+pmnkveDXu3IK0hC2G109RpNWTjZ3I43
 dd3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEBANi3mrKmvfOzu6ntHWzGZiAd4lZPubjjsNXYlxRfuZ/R+t5rGfbcUCJBwXGC5FmuWN6aEjTR8Q==@nongnu.org
X-Gm-Message-State: AB4q+uG7E7vKHt/hbJzhR/J8h7/wPPewnQo/YdxPLrjEw1vpsL38lIy8
 084i8kq50/cyqeOUQPnGc+BX7d2p4oBHjUzUorETILND2kdSUOdCSZ7yDIuSayp9xU9rSwzj2dS
 Eq32GEmhWp90V4y/2azl5xzW5haAekky3mH4vCR/Wng==
X-Gm-Gg: AZFdTZe2ky0lEAgDUF9AZIYqMtzBK9ImJ/2V1dEZ1S832HlJDUlm+c9557h19cC5fGz
 XCF5gu+2KxlEcJtBOq/LtBMKM4Sn0rXT9fwnNEfgV9jNItyFqsq4GTPrmjlvo3dmMOq5TUVzpua
 8riiOQuuyfmLSmqwUycN0qg41iSTVGl9oEp7jbir1dqMxlPOK5ubx0rLC1Oe358zPgFVysqaYeE
 xbTW9uLbzV4O6n17S+SKvEh4rAVl6Nnye4xsFRydjwA0thmjt148XJiz4WphoF2aTy/6XsuUUjN
 KG7+fUJZBw/c3Cdyfbq4ppxz3tD1DUWITOtw/3mrYmeRNzjaZK/8Gqxyjx14ZFZ6GocFkMhiO00
 EEzV0oSCbeGk7RF/Q/voI62IfyXz/FdzP/kknA5bP8DggmAqHRx1i61UJNCQl4FYfPH4QuzMhl9
 71vBm890Bb1f18uRjOrpT5
X-Received: by 2002:a05:690c:9c10:b0:8b3:25ea:62c2 with SMTP id
 00721157ae682-8b6606297demr35536867b3.20.1796643706298; Mon, 07 Dec 2026
 03:41:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 11:41:33 +0000
X-Gm-Features: Aa3M54p4GV1CZ2cl89TdzzHSWScmQfKwBfz_JkHSgtHzlt2wQoR_pZi3NJ0y37Q
Message-ID: <CAFEAcA-RMxLZRRRJBbaNSUkF8UH75UvSSt69r9=8mh0sePfFOg@mail.gmail.com>
Subject: Re: [PATCH 0/6] misc: Use GLib CLAMP() macro instead of MIN(MAX()) or
 MAX(MIN())
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 10:59, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> I noticed some cumbersome (to my taste surely) uses of
> MIN/MAX macro while reviewing clamping use [*] and thought
> the GLib CLAMP equivalent is straigth-forward to figure,
> thus this Coccinelle-based conversion.
>
> [*] https://lore.kernel.org/qemu-devel/20261205150306.194227-1-fxlin0261@=
gmail.com/

I always have to take a second with these MIN(MAX()) constructs
to figure out which way round they need to go; CLAMP() is much
nicer here.

Whole series

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

