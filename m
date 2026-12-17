Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67C6606A32F
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 23:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cMWvfhAK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeLDq-0002wN-Gd; Thu, 17 Dec 2026 18:49:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeLDU-0002uB-27
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:49:05 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeLDR-0001J0-4H
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:48:55 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso659027f8f.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 15:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797551331; x=1798156131; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+4hr1AgPD1K3jaIPjHMwufFreDYwQb2NNTWiEZkKIgY=;
 b=cMWvfhAKsVzBrBrFgPsA1zewPO5A+2v5tKbW9Mzs2ibu1QZGSXO9uIhCbzbJlAMkWT
 6VHO5tlSundrEiHcqTa/fKi7evWMFfEZ42HMy7ATwDqlh0JSp7HI2VKPfYeFbkEaa71Y
 2BHRFO38X0VBwWMr7E991CONZ49sdjBESWcef4IyMolv4s55EHMHMwlFdS7PrKD6FUdw
 CVUJAGca2M68t7x5+mqaBdjNikRCYB8GIfR6noNkMYkABUeKmi4wvfnDzrZryN+dawLL
 JLG187vYFWo0G7rJ6Igt/0JGYuvXSLTPKGPvHApb4oyAnsKexoLyh2BO0eRwWSjTgp3k
 BkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797551331; x=1798156131;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+4hr1AgPD1K3jaIPjHMwufFreDYwQb2NNTWiEZkKIgY=;
 b=rwU24vAZYAQ/ZG2pRvWX33qw30G+cszjtMqz5Xy1rZslODdHJ3hd2LpG+j6R5TGgTm
 Zp7uiYWLghfJPY4p3XFXQoifgyyBzbpMwaW30Bfis31uAvfZ/R3gO/ibcn+xBXM31TKu
 gXwGmaca+X2C3YUV7nS9joR2IQXizrf164+l0gN/7D1soM/jSI52PHbX5gXG/Hyv5ytN
 2bKq1ONOiHOTxtGZmOvY6XdTQ4dnEbnEA7kBWjiRZ2WhyG4PPN3Y7iaCZmOPEoPpfl65
 uk87RT4PEer3o2BlIwlaP/E+xJUvtyVLZR8IhcIYINvsF81p72iTdED7UGAdaAg4P+mx
 0T8g==
X-Forwarded-Encrypted: i=1;
 AL+hErHSzhaunlbeleFbMwVmKelF05VMmhw8LFKu0DMgd6QMPe6d/ctf51vFiOXz26cEQCunTducKgbhUA==@nongnu.org
X-Gm-Message-State: AB4q+uFuNd6bQ7n260EJILmSkBxpcNeGZHCt403ux4IlWB01oE7OCrM1
 hJ00H6iSlWB2iiWZuFOqSP5u88KIi1q0M6tAlgu1d3LBPevCfplpB0YRQreeu6Tm9sg=
X-Gm-Gg: AZFdTZeFl2NdsU2oZ+U7wza2IXzqI2ZS7ybbnQmwt/DlEAhHVn54yW4dENh3YPCbcZO
 pMFnWAcU/Oxa3VPsXhu9GJHw3dtzMeppsDBztxH2eOtda0+wylMWyWLQ7s2DnupZnsBj3mb7vPG
 0VNrlv5XbGLwocDg8ZlLL+xE6knXIochtSEAtPdSGchtRBDH8AgzLUgCxNT17bW5B+Bxo/KFEvM
 9aHQ3WFfk9oVfMovLcTsbuYbslkvqyU7NjOaW5N/+L+137fj4iWTqgWTLb+Q8xNmf/NloposrYf
 IdRhZgngQvY8f/yflvp1bBMtm2njsIgRbh6qRq0u639it5RLEHoH6J+hIyRn6GMhNFZG3fEmn9X
 Ma9pxFrJed2V3tATqVsPNF90KyxcIqYNu1CjN1BH9aId70TgtZoiNuhSBTv5EYYnp9iGdyDedsj
 2JW1/OdOJiY6FGTDUYKdJco9eEX74yI4ucfV6R6rAHEyfSR/uiCvObqjjrIY1UN+1HSY61siHV8
 iiE2VgauRBGS/QNJhij74NifEEEfh22x4vSgKffx10Tn007xqlm81+aEbiwic386Vsa0K7qr27b
 D/imPD9DsMsy2KTxUblFxSGxY9tRwf+VgRKsYR0mxhytwnzReA==
X-Received: by 2002:a05:600c:3b97:b0:4bd:99cb:5dbc with SMTP id
 5b1f17b1804b1-4bd9df4b3f1mr59994875e9.4.1797551331052; 
 Thu, 17 Dec 2026 15:48:51 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm211715995e9.5.2026.12.17.15.48.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:48:49 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 35E325F8BB;
 Thu, 17 Dec 2026 23:48:48 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Gilles Grimaud <gilles.grimaud@univ-lille.fr>
Cc: qemu-devel@nongnu.org,  Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>,  Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,  qemu-arm@nongnu.org (open list:ARM
 TCG CPUs)
Subject: Re: [RFC PATCH 6/9] hw/misc: add RP2040 SYSINFO
In-Reply-To: <20261012165840.99050-7-gilles.grimaud@univ-lille.fr> (Gilles
 Grimaud's message of "Mon, 12 Oct 2026 18:58:36 +0200")
References: <20261012165840.99050-1-gilles.grimaud@univ-lille.fr>
 <20261012165840.99050-7-gilles.grimaud@univ-lille.fr>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Thu, 17 Dec 2026 23:48:48 +0000
Message-ID: <875wwrbh9b.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42f.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gilles Grimaud <gilles.grimaud@univ-lille.fr> writes:

> Model the read-only RP2040 identification and platform registers. The
> platform register reports an ASIC implementation, while CHIP_ID and the G=
it
> revision retain stable zero values.
>
<snip>
> diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
> index 200abf6f36..8079fcee28 100644
> --- a/tests/qtest/meson.build
> +++ b/tests/qtest/meson.build
> @@ -253,6 +253,8 @@ qtests_exynos4210 =3D \
>    ['exynos4210_uart_fifo-test']
>=20=20
>  qtests_arm =3D \
> +  (config_all_devices.has_key('CONFIG_RP2040') ?
> +   ['rp2040-sysinfo-test'] : []) + \
>    (config_all_devices.has_key('CONFIG_MPS2') ? ['sse-timer-test'] : []) =
+ \
>    (config_all_devices.has_key('CONFIG_CMSDK_APB_DUALTIMER') ? ['cmsdk-ap=
b-dualtimer-test'] : []) + \
>    (config_all_devices.has_key('CONFIG_CMSDK_APB_TIMER') ?
>  ['cmsdk-apb-timer-test'] : []) + \

We really should bit the bullet and sort this set to make conflicts less
likely.

> diff --git a/tests/qtest/rp2040-sysinfo-test.c b/tests/qtest/rp2040-sysin=
fo-test.c
> new file mode 100644
> index 0000000000..7775842420
> --- /dev/null
> +++ b/tests/qtest/rp2040-sysinfo-test.c
> @@ -0,0 +1,37 @@
> +/*
> + * QTest testcase for the RP2040 SYSINFO block.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "libqtest.h"
> +#include "qemu/bitops.h"
> +
> +#define SYSINFO_BASE          0x40000000
> +#define SYSINFO_CHIP_ID       0x00
> +#define SYSINFO_PLATFORM      0x04
> +#define SYSINFO_GITREF_RP2040 0x40
> +#define SYSINFO_PLATFORM_ASIC BIT(1)
> +
> +static void test_sysinfo_read_values(void)
> +{
> +    QTestState *qts =3D qtest_init("-machine raspi-pico");
> +
> +    g_assert_cmphex(qtest_readl(qts, SYSINFO_BASE + SYSINFO_CHIP_ID), =
=3D=3D, 0);
> +    g_assert_cmphex(qtest_readl(qts, SYSINFO_BASE + SYSINFO_PLATFORM), =
=3D=3D,
> +                    SYSINFO_PLATFORM_ASIC);
> +    g_assert_cmphex(qtest_readl(qts, SYSINFO_BASE + SYSINFO_GITREF_RP204=
0),
> +                    =3D=3D, 0);
> +
> +    qtest_quit(qts);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +    g_test_init(&argc, &argv, NULL);
> +
> +    qtest_add_func("/rp2040-sysinfo/read-values", test_sysinfo_read_valu=
es);
> +
> +    return g_test_run();
> +}

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

