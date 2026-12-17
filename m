Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DAA606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 13:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l8biEcD/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeBNA-0001IP-BG; Thu, 17 Dec 2026 08:18:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBMX-0001AI-Uy
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:17:46 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBMV-00025y-Se
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:17:37 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-680a9acf9d3so639022d50.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 05:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513454; cv=none;
 d=google.com; s=arc-20260327;
 b=OQpRoIYg3Yl8I8GJIeefecgAJRTtRB+jQaYlK7A9dBztAGeyLLz9qjdwZh/x6FoJeb
 +wAHWiYaihwJD8HwGFxs3iZHjwcwVVM7d3e1RsBnqtBt90WekRylCbGQF49baW5Y2NCE
 uXb0zq6dZ2VRk9u++5lQCzmkq9oc3Ucu84Zd7kH6KKmsI5LmD7/SoY8zX/TwXm165gVR
 LN0TqhtGDuYl0Vqkdoc6wX4vxuMc/XoFLXgoNo5SKcRGG9slRVlPjQvIVWl4+UA5WMv+
 cLTs1mPawmH22WVVeZXeGvm6wikI8kwbwnaZJlbzkG4YIT9XIJjTSiXNQ2N0gdVkWQiR
 S9GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Pvpxd+5UtAFFfwF1YboDICDoELy9vHMiN6B1TAC3KYE=;
 fh=15Dxev0OdKNUYivPNPxn2bbiKCcZZkzjIhf9yCO6Dug=;
 b=nOkzqKGdVfxbef4ln9VqB5uAgCvllS4fSzHXoL2sCfguzaSyMU2jlzgX1Yn6MJw2ag
 baY7PbeLujtayo6P/jbB6EqzUNyvx1I7Xwap8Vuqt91gy2AeXVtaQPPb29qUPS28Arx/
 kPDUDkM87AeYIh223PxHsf699vpVk/Nv0CXfE82EHOJC+qCYX+y7vZK89b8nFMi5iCX0
 hbtpQn/lz1THmatGlpqDLTiihofNHhs3my109mPQMSNcp8+CWqgasV8WFivX+mTNw+zN
 au/fuivZRcZT0TdTbT35+PV+5DrZivbC1yBiu9yW9QwjTLYb3Wd8D8If0HRhodjC0Yvo
 yjGQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797513454; x=1798118254; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Pvpxd+5UtAFFfwF1YboDICDoELy9vHMiN6B1TAC3KYE=;
 b=l8biEcD/y6dFhgyTHOxjN8sC6VmqTe1Ztk7Mw51Xwfw8LrwL+JGWlXaXbSkmbAskOK
 sxjInS1WEYiSMcWZ2kEUzhJW0a9+wOtqQyYDqOFtEh0G6c9iWFxChFA0h1fmpUppEa4x
 IgGaG3OkHp90LwkBFEkvi3bdvnjaJ+pz2YXhyYZYfiDLWTtPfNgB4Mr0wvQxWWih9LDK
 qNVicyNdrkRznT8DC/SaI4b5cPrlduYGaiKp99/aa7yQ0B7AYdeug5MnSVEk9MPpShcG
 W40C4p00vEczjgId63IG4x+iFkSdfO9iBe7gMtKm2PfONlYgmt0n1PsqzmPw/s9NvP11
 4sjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513454; x=1798118254;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pvpxd+5UtAFFfwF1YboDICDoELy9vHMiN6B1TAC3KYE=;
 b=0zJbcYUYP6g/waZ7J2Woex5cMc0JwmMmA9dLfJk4vIJsiHDkR9xj8yYpg+iKE9YBtu
 bJFDm81fzyLrs27VlduovyV4acMmb7rIM7zWCU9KtYieOIGLJqw9L22nuatlRzMIGmW/
 wIWuTS+mRitutwDTkEPnsnUEfcIQB8mGoMGHeRo11bybk7w9Eo5noOOVrSlHAetk4I89
 gM5NCbJEQT3a6Xcm4z+I13kFFX4ROWT0mxJAGh/p1p8XgVnBqRTLTpN1o5Zc6xAVSVhJ
 nVBUJf1b6hAjWb3ooaut2bVo8lHQGHo1HS+CfRXAeWo+lwfEw6bwsMjnTW7AqdU3+IFH
 eWIw==
X-Forwarded-Encrypted: i=1;
 AL+hErFiHlTF8qE5rxofrz5BGyGbIjszJOiuofUFWpPwb0yH7iT7UV2q1eLfoI4WMFRJ5ykoSrrS7x8z/g==@nongnu.org
X-Gm-Message-State: AB4q+uGDNnIU8BTpTPETtxgMZLivUIQGhemCjB9xzAZ6OQmCgHUxIGUI
 rcnoFTMae48G79de5j0euep+ONPj17w9XeCNd20dIPfrlzJRJeE2/gh50pkbT/jYnzRdAbRKuE+
 +DRnRU+TF7lWr8KcoTX++sOzn7ePmfL24M/A0aX5L6A==
X-Gm-Gg: AZFdTZfTwneh0yXGvj3O/SM+n4wM75+CnC5EB7hmLToYLuG09n0sZkrzlHfCZYo/wJ5
 /Apbr2tRq5RkFWEM9q2bDAuDu/qub44xZzXqHzpEIf3YbcTnwpT94oQcOtLcbdfc4KOGSxVe6l8
 fu5gjIHulJsHG9rq5IQNBjDSJX6wpj5YmGM4ZLlTXjh6wzd6tQPJp8EliJ5HFBnNwWkzE2lVS+y
 qPbK8j4WTNHRUHh7CXc+ZM7Ds3d29KNFFrjbsu7cn4DW0Oi/LHVXbl/ovkUkAsm6aMWqXLJJa4J
 I6KRps/p/jRQ93xkqbCcNxkMcWtgUcy9i37JBrq1EWhB5+hoN3ptu0A7vfDCk9OeNFsnouVJ0gf
 fpqfOwGUfLC2NXkNDDhSk8X9cBVDNar1itF/MOvJEgHFHiAnwxFhNnDg9AWlp+rQUHXPfHkASMF
 YIew9oMchHsECnE89EV5yXDcFCGI6scmeGOCgSis19SA==
X-Received: by 2002:a05:690e:4395:b0:67d:afb8:3924 with SMTP id
 956f58d0204a3-680bd5d8855mr450924d50.72.1797513454476; Thu, 17 Dec 2026
 05:17:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111020.3402018-1-boxzxd@gmail.com>
In-Reply-To: <20261203111020.3402018-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:17:23 +0000
X-Gm-Features: Aa3M54qoS0pY8OEFtiV1q0_4AxUVr-Ktes2Nb1MiKcQwwagiqZjd5h9YG_gXkI0
Message-ID: <CAFEAcA_hcVhQt27EgyuC34234f+pWuGeBMipa3L-snROU_xzwg@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gic: scope GICD_ICPENDR0 PPI clearing to
 accessing CPU
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:10, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> gic_dist_writeb() cleared pending masks across all CPUs instead of only t=
he
> accessing CPU when servicing GICD_ICPENDR0 writes for banked PPIs (INTIDs
> 16..31). Restrict PPI clearing to GIC_DIST_TARGET(cpu) per Arm IHI 0048B.=
b
> =C2=A74.3.8.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
>  hw/intc/arm_gic.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
> index 0236f45..7a651ba 100644
> --- a/hw/intc/arm_gic.c
> +++ b/hw/intc/arm_gic.c
> @@ -1333,17 +1333,17 @@ static void gic_dist_writeb(void *opaque, hwaddr =
offset,
>              value =3D 0;
>          }
>
> +        /* This register is banked per-cpu for PPIs */
> +        int mask =3D irq < GIC_INTERNAL ? (1 << cpu) : ALL_CPU_MASK;

QEMU coding style doesn't allow declaration of variables
in the middle of a block.

> +
>          for (i =3D 0; i < 8; i++) {
>              if (s->security_extn && !attrs.secure &&
>                  !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
>                  continue; /* Ignore Non-secure access of Group0 IRQ */
>              }
>
> -            /* ??? This currently clears the pending bit for all CPUs, e=
ven
> -               for per-CPU interrupts.  It's unclear whether this is the
> -               correct behavior.  */
>              if (value & (1 << i)) {
> -                GIC_DIST_CLEAR_PENDING(irq + i, ALL_CPU_MASK);
> +                GIC_DIST_CLEAR_PENDING(irq + i, mask);
>              }
>          }

This ends up with behaviour matching the set-pending register
handling (which makes sense). Please write this so that it matches
the structure of the set-pending register code, so the
parallelism is more obvious.

thanks
-- PMM

