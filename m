Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8BD606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izeRZ3Ok
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOFv-0001gV-WA; Tue, 01 Dec 2026 08:50:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFu-0001fy-Am
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:50:50 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFs-0000A5-LT
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:50:49 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-677d35fd1d2so12182233d50.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133048; cv=none;
 d=google.com; s=arc-20260327;
 b=UfrR0arZ2P1gPDdU4cvG37V1+zWYFZ7MN7Fwfy8JGuTGL0EtLJRo9vJTFJkumR/3Ck
 yCnDPSywkh5Qpm6NBLHi78jZrV6ttAiuiHVlnhfdohLb8Xy58F6vHBp7CVMEWzntMiHE
 Iig+tq1oCLonBS6pxTm3oVU0OdPltPNgWT3EWRpic+zd4tHBr1YMWeRfI1PA+G2xaO4K
 4Y3Cs/TXcbepnJbWAmvvByFo4vw3CVPRmhV/SuHLo2Gbha/8VOQ7OUHfTFaJzVu3SS5q
 aXCl8d2fP20DEWVPA6Xwk4HYxRlFpAHgv0Kv+rUF15yuFwAlPIcnELpop4P0iE4B1shn
 ZT7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ts6oWhOV8WoPmCNvHslYVCLxHJfsY0fL7Q34WAqmyFA=;
 fh=/iCILq+0PdQjWxrnDsl7FhCcfoLqVIjX/nxher2cm9Q=;
 b=BkDK/YtfQNxgh1togRH3Wx+5/DV7J1Fg7yN37c5oV04Rn4xC5iI8uWz5boVY1rdDHX
 vsrR0wswv9YQee2PfrWr3t5UIk3DWv83KXATgc9cs7n7LBQQz91c8itjrfgHl42mISLR
 iCLh0rJCPCMZZNvmWmrn3xPlwfG0eJE/BHFw3rpkUOcpISYMQoWA+QRrQpiTLNi9KwFS
 pK9MTZ2QQvM6MHhUxeg3EeZOySIlkiKnVrfhzgWQbiTFzYW/amfDKg1KW9ZZF9CVH8P0
 KodJmPlWWsdvjQSZKDhoK0Iyr7VPMro0DGMHiqx79LoiBT8BVv969X36X1ztTJDGLok7
 Fbaw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133048; x=1796737848; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ts6oWhOV8WoPmCNvHslYVCLxHJfsY0fL7Q34WAqmyFA=;
 b=izeRZ3Ok35Ojd/+cD+FgVqAUdmDNPIe49u9CTQL17sqgl9HVslWu9il1OvMVCAeigr
 m17nprko7TGCJ2foFR/ixG0u6NyBU7TNtWu8KSKrdp/KHHEypd/hFLSe3Lc00wWa5Bt8
 M3R8nZ2hx0ypUug7nSJ0bpnl57xRwNN3ZhxRULOReZ6deWwyWP7FGhCDtsF4QmyRIAdM
 SLQMhhHTDmc5bZ4VrOe4/AnBcBhdJ4WnEQl+h8DcQL5AYfpGRPjUtTqnLGpb1/J0VIFE
 iFCT1exOoT9yb2PRq7Rg05Mn9PsNAggMzBHiKD+i/q9WtXh885gEHdm/ji5XrthV7YsM
 uoNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133048; x=1796737848;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ts6oWhOV8WoPmCNvHslYVCLxHJfsY0fL7Q34WAqmyFA=;
 b=yo1BA24947WrkIIRUg88Q6ICdt/5dsTYczTwESXWbfROWadBZkHuV2wQmqTQI+qcq4
 T/glI2dxCvRYYvshh9X6ajrzNYo7wwp5tDFD2SmAmjsYoI6qx+/zxzIeY9zcRfF3x9WE
 hvqo80T4AeduypDiZnqwyOjuf5Q5FnEJQdhyppvHQN8/mps8965VdxTDGu98tk70CHYT
 aslMuM525lggOvyDS8VtbPnWZnke/wIVFENACVrLc30hms5akgwlai2E9AQKXSzGB7NC
 I4AUhEAvupiAYI8kcGpnf6qzSF1RCl3/LO3mzk6BtGgE9BTiH/vJwAUYxCYan1xz+Ab6
 nkzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHKHKPnnGX9rIp9rXQhW5SqX81+c//7yzbNwQBOunyrsBvbk7NSwvBuMbiJlEE1Wx8ksKTkfiVKoQ==@nongnu.org
X-Gm-Message-State: APuU4Z9TTz7qMp77PlBWGAIxWfXQDRnOmQI6AMbdPfKNzx1lOW0DnlGj
 ri6yhzP4UKER273IS3dLqwnQl4uY54LHZhd1UsFuqHycNm3sgwGsuFqAx1lHKnnM6VgeYpdF1Jp
 0XKOOOFyY0BnTNMHf83bw0BIhWy4HiAk=
X-Gm-Gg: AZFdTZcCEYO6ImnMvtep1JAkeYDRci5AFt2oYipQjTJnaoB/NS7iWwl4vwTJ2rON22U
 tqpdzqNkoNz++EpK9qmJn9MgAG9UQXbG/j66Y2MxTOSGf3uVr5GvdHrSx0Xzbk7J4QmjFIOstS+
 NizZOrwKc2ENajY9QWUK7HanzkPX8HzJ4xcAbdGXTlzWiNf/E7AfhrVi6OVslhDEp/vVkh+bD6V
 a25epov8+mPXOadiWQcIUfmUUifa7NQIWqUkxkjxrub1KwYSjHwZzAdwJ9/ylOKP+8QliJhkOeE
 4hPKrq4FnM1ji6gS2RXFCkGHMwwzm+vi9VDsiRDm/3qbZqhK+rgp2Wqz1ePYIgH+ECyXHLAKMVm
 kIweVm0AIXvySJZWkLK8bO/6X2aI93F/omeBK7ftSOlxhkjcmwTX1WWNjuFYYOoJiaNA=
X-Received: by 2002:a05:690e:2612:b0:67c:6b98:75e with SMTP id
 956f58d0204a3-67df45049b4mr10806235d50.93.1796133047650; Tue, 01 Dec 2026
 05:50:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:50:35 +0800
X-Gm-Features: Aa3M54o-itbuqHn3by8tHeP6nAFgL58Hxz7XuHbt3Z3qcgXjA8WyrXyxAMxM_mY
Message-ID: <CAEUhbmV7X1tL7=D8UqH0-LxwGRF5oy8JdeMOxQJ6M3n-70d8mw@mail.gmail.com>
Subject: Re: [PATCH 10/11] hw/usb/imx-usb-phy: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:07=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> imx_usbphy_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/imx-usb-phy.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

