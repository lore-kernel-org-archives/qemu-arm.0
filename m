Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A66606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HF6eYjnK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSRA-0001NJ-TZ; Tue, 15 Dec 2026 08:19:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xdSR9-0001Mo-Fb
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:19:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xdSR7-0003zH-F1
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:19:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340759;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hijlMtjGFmOSWJU8M419cdBk5B4FQlNTm1TA7eQtmCA=;
 b=HF6eYjnKr899OosEBM4iZIpluTWQuEzAQQzLiUMDrckOqhP7SSMiC4DRrPMJqz9WxAu0kb
 QKX0cW28xOnBpqyyRWm2UdRhdBXuXb2ld4GMFfFU4PUhwwMw/A8rdE+L/IGqA/0ufjFgr4
 cTp3cNWsqI04W2hm3JxxTj6qGG2vBPE=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-8TQtcT2YPGq8hxqWiXVFyw-1; Tue, 15 Dec 2026 13:19:17 +0000
X-MC-Unique: 8TQtcT2YPGq8hxqWiXVFyw-1
X-Mimecast-MFC-AGG-ID: 8TQtcT2YPGq8hxqWiXVFyw_1797340757
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f398eed127so11169335ad.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:19:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340757; x=1797945557;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hijlMtjGFmOSWJU8M419cdBk5B4FQlNTm1TA7eQtmCA=;
 b=dWcrYZwkn3CiW0gWW0TkNSR+X0agIp/b9Ac9mMA+kOujkzhogJs4MUwR2mbdJ7zOfe
 rBlZceeL3U6bg8TerpriPkUJU83fkRjfnBNVXrKCpbF/pi29YLU2VKnRtCWvTjUPUBNA
 aMJOk2+ikShPIf2KbcVZ2PKicdS4Qg1+Fh7PgvrRvVG5WgN58xDkzxz5ML+KHbEprfzA
 vX4DnFg/ZTvYTHuawvJ+6X4Ulo+04FCVf07tJdVPI68dNOn6yZSPmwsMP0b+7EyeLx9o
 hKq/YEneUX56HFjIKveXw2Y7SomdPDNBHugJkrWOiVWAC46Bttj1NGTMP29l/izdSSLa
 lLqg==
X-Forwarded-Encrypted: i=1;
 AL+hErHvDkj/1ahANIKfOyPsRNCgKL8/CI/ZvSRV+wPa9jF2Eteity8cxzcIVpuLPHSsD8t6MSzhmyqVOg==@nongnu.org
X-Gm-Message-State: AB4q+uHrR8nS9a06dtzm3PsaUPJRUGhsUiFomFVFSGJCo4/kbz5WNl1F
 R4X4LGpzbVQ0NFbl2yu+i2AH2kje1Gt6bKsUWhOSp4i4O7Xmt87qxUfzGJA1FYtxw85jdz3aVaR
 w5oQrQU4HIcJQmCdcgxW3QACnwhZWPCA3wqeLujq8QlwKP3Xw0cOhygrGV6oIJjXv6zLxE/FIFt
 U7r1BltagPmmGlGK/8A9uPa+w9rWNr
X-Gm-Gg: AZFdTZfTPoUH5S4d1ipVUrQ130Ov0TfUcJLx6rG0W+yNvKg8L6D7yhBI/KrOjU4Kq6H
 I4flLP1KmCVWY16xl/SGBFeFH5tmkL3Epbh9FvNiGtB+jQUJnBV/1/VIohew+/tekR7NpSnyXZy
 zG9MrHkEuQcvgrf1zPk/McA6Cnp009srCBgdsJKbXWxqqz02RFW4ZNS6RhQaUhNhVTGnHZVZpJa
 kTpfG/g6ARUSHL2qK9QzP/An3fWVj7xQ+Qd3BrnQkRsI2QLBH3CLw4ZPzC+Iflyhhfi+TpVsSP/
 fg==
X-Received: by 2002:a17:903:181:b0:2e9:77c0:c7ab with SMTP id
 d9443c01a7336-2f4a92b6265mr86211095ad.29.1797340756575; 
 Tue, 15 Dec 2026 05:19:16 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2e9:77c0:c7ab with SMTP id
 d9443c01a7336-2f4a92b6265mr86210765ad.29.1797340756040; Tue, 15 Dec 2026
 05:19:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
 <20261215131141.45430-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215131141.45430-2-mohamed.mediouni@linaro.org>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 15 Dec 2026 17:19:03 +0400
X-Gm-Features: Aa3M54qAEDTpwGfiHZ-OsE2H6g-5-szLFXqCV1AJlmWsTQRaPlikB-5tneltUHs
Message-ID: <CAMxuvayfRLeQkbuTSb5aqwRzXoMNszobuB-yXsU5X5Zk=OsG_g@mail.gmail.com>
Subject: Re: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wp-c0FgIXh1tuJuyRRNcCmOh3Ex8xM4qNntM63vnun0_1797340757
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Hi

On Tue, Dec 15, 2026 at 5:11=E2=80=AFPM Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> In the specific case of an EAGAIN, 0 bytes are written but
> that's a transient expected state instead of a failure.
>
> So in that case, return 0 as the count of bytes written.

Shouldn't we follow write() and return -1 instead? But since write()
returns 0 is also a case of no-error / no-progress, I guess returning
0 is fine.

>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  chardev/char.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/chardev/char.c b/chardev/char.c
> index 972550ba1f..57609690c7 100644
> --- a/chardev/char.c
> +++ b/chardev/char.c
> @@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uin=
t8_t *buf, size_t len)
>      }
>  }
>
> +/*
> + * qemu_chr_write_buffer
> + *
> + * @s: char device
> + * @buf: Buffer to be read
> + * @len: length of @buf
> + * @offset: Offset
> + * @write_all: Retry until the write is complete.
> + *
> + * This function returns a negative number in case
> + * of an error, or the number of bytes written otherwise.
> + *
> + * EAGAIN isn't considered as an error, but as a write
> + * of 0 bytes.
> + */
>  static int qemu_chr_write_buffer(Chardev *s,
>                                   const uint8_t *buf, int len,
>                                   int *offset, bool write_all)
> @@ -164,6 +179,9 @@ static int qemu_chr_write_buffer(Chardev *s,
>          }
>
>          if (res <=3D 0) {
> +            if (errno =3D=3D EAGAIN) {
> +                res =3D 0;
> +            }
>              break;
>          }
>
> --
> 2.54.0 (Apple Git-157)
>
>

