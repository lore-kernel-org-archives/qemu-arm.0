Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CBA606A321
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DHY3EpoT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTUz-0001yN-KF; Tue, 15 Dec 2026 09:27:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdTUw-0001wO-Cl
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:27:22 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdTUt-0002uf-B3
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:27:22 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-386ab9ab619so1291369eec.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344838; cv=none;
 d=google.com; s=arc-20260327;
 b=jHlfpV6kppHrSNEZWEELqTNR9EqUPNZulaFxJ8ygowm/5XOecQx4wQOHzieRNJzRqb
 UDLO2zt5tSXoOiGiudzkI7f7gJ+ftaGmHoO6YREFvwscMFtNKWYNTDUSpW6ZYKPcXgzp
 cBkbRTA7ASN/Oy7DjNiCWuKkeoN8o/gGGn/DEAp6lpwQaXRSpwj6ajnHu546kBImfFaU
 iXhAxlTLb1n3ybmnG+wlSYsnq21632foL06OzO2ZwxZMJ+7HkuSD+cxE+csTG6I72MP+
 wmn7DGVkF0J3G+ImP+FGh37DUWtW1MDH4CXW/D23i0SYFZWl+Ycox+/hQoEr9bYfi03n
 rMaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=B+eoEM0JQgIrGeeBQNS/1Bl1LFJRhYbDE2uQvgCtNTY=;
 fh=F7QX3n5ihOJdjjrNL/OMzpdCyWnXj6Lb7UTbsMaAPMg=;
 b=Kc7Mu3K8HEZlkxN/QKSjUutD9BwtQktryVZqWkEQbI/eNS36Z1y0VO/jVvXI3/hLUz
 qccnbCL9zbD1etJI2L/RA03d/s4ISYBcpdhHDSEsmtgXEL+N3aem0RsWROMEcJJSM5hL
 Pw/4qQ7qZcYTiBGzUez1ESQSH5lCckdelHCTHjzgzH0b1acI32J78TY3KLui3vpXPXqs
 21WCbDjokxLLB73I56n4iGCSWr6B7zr6IcdrgL+3hza7zUsZDZdMRNoX6y/keuW0rlHz
 nlYu1AicUu+h2qvVmFHwWCICF6GtefDD9fdxLVix9R49f3XGJxphHao2kRnjkto6X869
 OWHQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797344838; x=1797949638; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=B+eoEM0JQgIrGeeBQNS/1Bl1LFJRhYbDE2uQvgCtNTY=;
 b=DHY3EpoTz/Ak5GEywdVmluIOw79S7GChfmfzXfx8bawC8SeJAI7KYmyBWcfKXjcWs7
 FuzCX4hkS16Dfny4cfPPxW+kKj91TvOQxXAFzMqEkoWaiFkCJtubIqL7IHsh2ATdxkN9
 W9uu9+3P3w7uuWYvNFOrVD2XlT3dmRtenfimz5dUWusVvya2/gKwB/MbTRj0075N1RMC
 RTuov3nhiWxvn4gX4BJA1iqPjzcDLrzfkU+sR5OIAcsge6SXeudDk1GA5/dNzXtpZgSm
 FUEyU9W8069E8GmrsMdYDBMZMxPMkW2B71bqZlASPFkX9RaYHq2SL/dxaxX5vbYXI4Jk
 TZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344838; x=1797949638;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B+eoEM0JQgIrGeeBQNS/1Bl1LFJRhYbDE2uQvgCtNTY=;
 b=cxtuQJHED5dive9rF+pKpUHIgb1V5CwJnxK+ZRsdzhVmZc5lRGqyZO8eeryAc7HT4k
 HoLgBfUwGzjggBbGm/ZNQXJh6rRdzSPMDpwDjk9//99Uz+Ns9kv6Pf5n4+9abFUUdcJs
 2whR8vj3lsVGu+2Mx+Y64Rf7JBG70AaSEy09isBbE7K5ovE1tyjBTHdAkW3O2PFOmAgH
 BNtMK3ssDJMQ1Jn5qIbbsOKZM+JWZHhulhlp1VKgzmicSkAkQbHewjsuluHT0qREl9VS
 KINNlGIVLS8B17m/ij8DYd8srnAouwiNsxkEj6zPRgIyc1xPqyyf1NdBmLQy8UzuqunJ
 BqMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHpr5/843B/m3xoQVU1luNriQx35n8U6NwkfCetgmz0xevJPQZaBN0uMSRbmcVcjQgHL9uIhWTGaQ==@nongnu.org
X-Gm-Message-State: AB4q+uHUROngxAq5HxDaGQh2h3pkW/mAlfJMbtyCpnV85mIfqXz7HliC
 S68zWIAczMaSOPyJSkiyLGdmJaRwiQEzbVwOlnqp83qXOPzf4L8HOApj7zs8sHldOuJ8TUiHxO1
 8SpzkGxJXQAHa60Ep5BnlY2s7299KIXc=
X-Gm-Gg: AZFdTZezABLNKyRqR7oVHy7mzWfbSYIEnT1AQDMau8hpsdAxkWleZK8Dbmmf0LfIoFd
 qj3Itu2RVMKc04lTe7kXd21HHdlRnoTyuPxVOr6Wtn2WHICDLhFTZ6qeXpoWiIMFQEbCmLIXLxZ
 2PGLLWXc9jXlsVpPHboeiLI1izZEg6k6JBdDRyyr95qQHUkGIdEc11cWQCW5GGtvbUc4X3XljaJ
 jLH4plq9L4I76a7LuH1T+uRmzL0kKSsHXFqh7AOJGy2cxqO936wEKxCm8fJEsBU/zdiQIV80gD5
 9K5npjO5c/2kC8gWIRRA8dCCkwTFdC1vxdywRfMbEbKIkUfRTGwhHO+Ky68hSqZSwIOR30CliAB
 TEaNy2q/GO9ApUmRKxRckvEEasobdZcMNSah+52jgO3AtlZgiPkq7+bO8K/v58IfqapcpIEfhsg
 yPU94BkgHVqOsCng==
X-Received: by 2002:a05:7300:7241:b0:387:217d:98d with SMTP id
 5a478bee46e88-38a40b5e706mr2809523eec.32.1797344837510; Tue, 15 Dec 2026
 06:27:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
 <20261215141734.52419-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215141734.52419-2-mohamed.mediouni@linaro.org>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 15 Dec 2026 18:27:05 +0400
X-Gm-Features: Aa3M54qSRiYv1FxrRZ6XeZBf4TIru8xayAm1LpyBTyF6AnLtJ2P9PR6vuo4vObM
Message-ID: <CAJ+F1CKKdboDRDP+bc6SB_Thg4L70YdRmx1ameRR-qPhfu9m2g@mail.gmail.com>
Subject: Re: [PATCH v2 01/10] chardev: char-hub: also consider r == 0 as an
 error
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x132b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 6:23=E2=80=AFPM Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> Preparing for having qemu_chr_fe_write return 0 on EAGAIN.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  chardev/char-hub.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/chardev/char-hub.c b/chardev/char-hub.c
> index 05cf722b5b..6c4e620bd9 100644
> --- a/chardev/char-hub.c
> +++ b/chardev/char-hub.c
> @@ -65,8 +65,8 @@ static int hub_chr_write(Chardev *chr, const uint8_t *b=
uf, int len)
>              continue;
>          }
>          r =3D qemu_chr_fe_write(&d->backends[i].fe, buf, len);
> -        if (r < 0) {
> -            if (errno =3D=3D EAGAIN) {
> +        if (r <=3D 0) {
> +            if (len !=3D 0) {
>                  /* Set index and expect to be called soon on watch wake =
up */
>                  d->be_eagain_ind =3D i;
>              }
> --
> 2.54.0 (Apple Git-157)
>
>

