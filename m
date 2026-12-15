Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5ED9606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xqSFqzac
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSZv-0001Fs-1D; Tue, 15 Dec 2026 08:28:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSZq-0001EH-HG
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:28:22 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSZo-00082X-Jp
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:28:22 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67be9601f31so678345d50.3
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:28:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341299; cv=none;
 d=google.com; s=arc-20260327;
 b=mMBNv3li6UI+DRWo8gvj664Fk/XxHLy5NOEqAyqetV5rlR3KDFs/Dr8VeM4Zhg9odI
 yXGYUVJ5osP5bfkrUqUVG2vTTRdLQs5cMuiABC0UhPzZGomN6+7q+954n2VFEFJittOi
 eyvRSG/Mi/BleFcVZN/+BowdNXcTHflPbVqUx37mU7RwPfI5g5hsAy6qEMZiuopI4y/Z
 UYICJgu7Y5j8GohwjsAXgmHEbhSKI7p4WZQxpy8OZbge5GI+bwMr55Si0PAlLSKSXB0p
 lLM2oRVLsrGDCsnWVDun7pryx1GO08bPARUe0Jfl5kHsjNICU8zndy8RKgVe2APguLTz
 qaqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Sf/nQ2Bu7HuJaIvY+ytf1qbXW0tfe03LMSuBAASgmpE=;
 fh=4rn7mHmqZ2BdokxyDInFU6UjPRWPJ5Ltz1gAd6y31eU=;
 b=EQ2DgDnz0rqsl82VSIGl4K5/lebACeN5SlNUhpYJRSirGhj3OcW9t2SIsNSmMW0DSH
 baa0KrBhqW8nX6HxrVxPrmVN4L0Fl7mo8aYl+0lbD3ALeNZkqIpO6XMnBzw+HH75w9W9
 OaCQOstO5pbav5+XpEH+rpxkG2LxmKrOuHunoLg+em5Gz6e6sdF/I1c8AwkRhFhdY9sW
 /ACSGwp3veM4lS3Uqk/1NWOB3Mir+GLxOjL8xnnuZQtC399Samb58h77NezmpxAlKxrE
 kCJyzR7BsM9h6GUE3VVlvb3Izg3GqtKTHmY3+kzE9rwmxZzu2UGaPy0+ezU7/dKYUfGa
 edIA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797341299; x=1797946099; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Sf/nQ2Bu7HuJaIvY+ytf1qbXW0tfe03LMSuBAASgmpE=;
 b=xqSFqzacEBuFcGjaG065JORwB8q3LaG3kL8U83oj0KqkFSEDPm72XyurluQrXxUw0u
 pmmxgvs486Fnisf4xsq3q4MYg1mNNHlU5nHQTKjVBD2x8+jH0VKkjiNywSodYyhr6VHj
 ZLZueZasGVnXcr+Rs3V6jqMhHv2S75/aatVlXBoFx5aegO48MMR9wIMX3b+byZ9Mtpc5
 ZQEW0kRUNnnqI5yPfYOzwiFbgM4wuzFA10CpVM2L3rtHk7n920+2kPu142hOoCwFl4/h
 1TT1vwM0UXhftbY/qxZYxA1bIIcBPCydGu8tzQSzQDI02dzWBWCzPqjluTeQwjRGryVP
 PxOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341299; x=1797946099;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Sf/nQ2Bu7HuJaIvY+ytf1qbXW0tfe03LMSuBAASgmpE=;
 b=hpr8ykFJ1cwZcQzAPe8IoXC5pR/jMIPof8d5QdQKvhzmHRUFFLT6peTuq0CR8AU2g0
 xU+/OosoGFoOSHaxaGpvwkQhmVCk+o6N2u3G6qGkaGSB7m7X+aMujhhso9cQeUY72z7V
 xGQm16+GgJi/mhzW24iU7B/vwi3V0maJZRgUYuGM8p4IBQvCs8S5YXcDMVHriBFuflMX
 vSRmVqdr4fDLsflJKEfPXjUPy44Z/qXTugHhju5KIeRS9IVxEuY8qQVs7NO+ieky6A/0
 Q+W4dWr6UKo2Y7KCjV+Rdn2DCPeYiWBkZaG9saT9T3ai4mLqHpFiW5GKt4jvzuBkXTd4
 EiNg==
X-Forwarded-Encrypted: i=1;
 AL+hErE6jDEkxsa/TNIxLDjEjtYr2h8lgb7h4UUEjL8gGMUzFX2gwrKQGNXmYfLaw5QlvE2gIz9Rys3tlQ==@nongnu.org
X-Gm-Message-State: AB4q+uFcQWrxRsM/LdlBRg1oX/5N3wNvUCNrIEmIWKcRs30EqqIXBaxD
 B9U2L0XLljsCA+OU7opw958QFw0G8UY8xcYQ0rW+rNUYE0fapGLarTKOsyR0RuqKsSoVLWCw6PO
 RJsnnkDHWRHAPtZTGEfNtTlp9JRE9CiqtoRCFPd6qzw==
X-Gm-Gg: AZFdTZdNmYH19WeLIRkZlJfcxMlZEjddDQr5vEbOXGykVGlWpgdSaNE93xmiv5ckCaW
 v8W5BHp8kwXesGFr0LMo0jQuZI5t9VAT0TqOmqsRZ9e+aOiJC/F2KGO7vIpqvSBprylpZYMc6D/
 VFBihMn3ruflJ2k6unwoV/oW5fb4052BeW7ykr3BM/iny3cglPbgrPMrGNAobsOfFTvadsijthw
 ynJA5AiYHsSMbnDddS0jpSWJ6LgXYUoqFGZHQ7NTmaFzqntsyu8T95o0hz/H4bM/qZNqW1bCn9x
 lmhyNyhNT/0lPmZhpRLjWmA/n0pQhgyxvC+YkLqCXVjHcO6AM2BQNmBnllzLCh7Ylf7RI3eWrDR
 Sa0syTG+dMkhEYRq2D3E497j77s0vh9258aPAK+zBEOuxHBufAu67Acsyx+v1hP6BOM++DEaM5d
 wTY9rZXnd36gR8MT7ARNQpiOd5oVGceqkwRbtU4AfVfsqGY8ev2PTVdTxVv7jBSu4=
X-Received: by 2002:a05:690e:d58:b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-68067e8ab6cmr2066519d50.87.1797341299031; Tue, 15 Dec 2026
 05:28:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
 <20261215131141.45430-2-mohamed.mediouni@linaro.org>
 <CAFEAcA9LrQ=Whxv9Y-iQUvG=fv8jo=WSC_XCER02p8a06FZTTA@mail.gmail.com>
In-Reply-To: <CAFEAcA9LrQ=Whxv9Y-iQUvG=fv8jo=WSC_XCER02p8a06FZTTA@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 13:28:07 +0000
X-Gm-Features: Aa3M54ppMsqSsVir8jdgR0kEslo1fLJkG7HFLwS8dgy9masfhkOufQexwNO60yY
Message-ID: <CAFEAcA-NdP_tej9M6u-rT1GrWTrvcPe89qDF_nSGmuNh2NEmeA@mail.gmail.com>
Subject: Re: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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

On Tue, 15 Dec 2026 at 13:24, Peter Maydell <peter.maydell@linaro.org> wrote:
>
> On Tue, 15 Dec 2026 at 13:11, Mohamed Mediouni
> <mohamed.mediouni@linaro.org> wrote:
> >
> > In the specific case of an EAGAIN, 0 bytes are written but
> > that's a transient expected state instead of a failure.
> >
> > So in that case, return 0 as the count of bytes written.
> >
> > Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> > +/*
> > + * qemu_chr_write_buffer
> > + *
> > + * @s: char device
> > + * @buf: Buffer to be read
> > + * @len: length of @buf
> > + * @offset: Offset
> > + * @write_all: Retry until the write is complete.
> > + *
> > + * This function returns a negative number in case
> > + * of an error, or the number of bytes written otherwise.
> > + *
> > + * EAGAIN isn't considered as an error, but as a write
> > + * of 0 bytes.
> > + */
> >  static int qemu_chr_write_buffer(Chardev *s,
> >                                   const uint8_t *buf, int len,
> >                                   int *offset, bool write_all)
>
> The return value from this function is passed through as the
> return value from qemu_chr_fe_write(). Some callers of that
> assume that the EAGAIN case will be a return value < 0, not 0,
> for instance in char-hub.c:
>
>         r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
>         if (r < 0) {
>             if (errno == EAGAIN) {
>                 /* Set index and expect to be called soon on watch wake up */
>                 d->be_eagain_ind = i;
>             }
>             return r;
>         }
>
> I suspect you need to fix up the callsites to handle both
> "returns 0" and "returns -1 with errno EAGAIN" first.

See also this thread from an earlier spin of Phil's patches:

https://lore.kernel.org/qemu-devel/CAFEAcA_kEndvNtw4EHySXWwQPoGs029yAzZGGBcV=zGHaj7KUQ@mail.gmail.com/

-- PMM

