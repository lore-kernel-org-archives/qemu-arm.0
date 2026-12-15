Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64367606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YYMwOxtb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSWg-00085g-PK; Tue, 15 Dec 2026 08:25:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSWf-00084y-8R
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:25:05 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdSWc-0008WL-2g
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:25:04 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-6806c12999fso830881d50.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:25:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341100; cv=none;
 d=google.com; s=arc-20260327;
 b=VIn6hw/l4IWyCkp/vcMRRxe2bYz96Sl0vk6UAcAeI714aCXDaZMA6p0Qcz+0+3gfW3
 kbEhcmDKgYXSm81PIZ0STjbUi6ugYzi1VbtgGtNV/LMVA9avgpjVCU1S1d6ld5ggVePm
 2sOoic8nkXuM5XxsjlFJB8r192jLyLXuFDgsv4J4HJ3JVbGSDAQo8F0siDQa7xr6fgow
 1ZxALUIApmp2yeUfxyaOLpAUNKm/2UKyDR+2Qc/mksBc6x1H1puAEDRoeYLS8l9GritX
 FviKXzWznUIWrDMKmozJ7Eo2BzwDwLnPMwcGrjtL8Pe729Ib7tlQCJ9Yy7qNfwJBcaex
 3aQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=mqBZtxeI01x1Sm0ojawqtVZuwDOP2pkbb8hFb1xFwVg=;
 fh=vkRsVbDNNoirzMmw2mUL8YcAr6r2/3Y7EbgF5ZMjPY8=;
 b=Mm9GGkCQmyG0x89bbh+AUHILfmRPhq8aBNMGWDNjGqwhK+IrxVatxjw5G960Hn+IoZ
 Ws+AZsHj6cBBKGOjFAjMHiL1FHUcrobZL5JU6oUGl7awco3I/fuJP5bX8S7qeWA/yQIz
 V2Qw/dCtj6ARElK97kV/dP8vfVfVDJvrWkyhZ7NieWmaZjBZY6bLxYt9e+qSQHuDAEnE
 7UI4jDc4fMru/vNpQ7p0kFngW8gDb9UmDVzEBH+cqrdH35hB+OOakQ484rVq4314IXIy
 atB+tUfPA76rBzKPtr3fB2m/URTKFcoogU+ZLkFlOneEdLwVjCDl3PoouhiZj8qBQC5M
 Lziw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797341100; x=1797945900; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mqBZtxeI01x1Sm0ojawqtVZuwDOP2pkbb8hFb1xFwVg=;
 b=YYMwOxtbPVPkMiinLmtH5ii/FOY2xuTwurMLDo2PzoWyZOnFLY9LVNxTCKOpva0qjo
 Ii5HxXSXpUJBm7J6Dex4bz6vpWtnjghpGZnim9FuDgsXCcWu2EHNZAty2hnUEuMTGZDm
 UE2CGKjgLb47bewKrtu1sp8gCbHgG1QQX2afUxZeI/4GbV/44gY0YYSrijif/EqWMKZj
 OGRj5ve3yFyHTm6PWiaUGS+7MgEZUnbjLh9Go/E76DX7qoyZv+24+8IReXw+cWdss0TE
 C66aCCqoCYrjXXsVv0y/phzmgSvxanFSZcnh4xptePX9xmGo8utN2tj5vKfWoMvDGsH7
 TDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341100; x=1797945900;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mqBZtxeI01x1Sm0ojawqtVZuwDOP2pkbb8hFb1xFwVg=;
 b=qb2a6enpdQx2GYuRgt8qbeN3vWgrzsP01Js2tgCXytqX2T7RaEgafaGoOfV7sLZ6t1
 +eXSIl5gE6/sOjWlIRDvbwzk2NRiX+7Gc36YWX7cX9kA6xE4MwTuvp8D2ySN73AEsN7M
 JnEMeKUiOW/L0HWNZZgLBBBNAcDS7KRDfdIgCuxECsPfz1CNZuO7IUIWM9TCBuNNgHM2
 Gc+pGAh8Mso+BOChI+8Bc5h0FlTFKb4iF0VN9F/ay1tbLZUDE+PzdoAUGW82qLt1+ING
 /7CnaEN66QwKfS4U1ALEYThhF3QrT9jg8UvuFlPK6yPsHN+59c+yrSJj23/JnXCFnfZw
 dKCg==
X-Forwarded-Encrypted: i=1;
 AL+hErFsZgpKzC1TDKBqtKrkOJ3bJCbvgUEz86W+xxqnd2buDVY16UGSaiba7aOy8KkuJD6OPm+QHVEtWQ==@nongnu.org
X-Gm-Message-State: AB4q+uGSf+RE/HISSYXB56bJCogU1A8hLLKakgBDD0fOs9X+rwGt+97G
 WjlDR1pxYFF+i2U04p8W+s44t/eoKvYr3IkdC5U6QEKGDQ+rATkuri0lpKp5yjM5zQgPh+CR4pd
 rjEkyzcvtqDMDUq4vNkM/x5P3qEo59EEfbjlWPUblLA==
X-Gm-Gg: AZFdTZcDksVtvBseym058HeW2D46WCk0DijPza0RYJVyPH2/036e1T994kOeiO1I36R
 g4LXQDUwcsamZyWHFQqchJrV1EfRm6iG/QYGcfjuZHfrNH3wj+N1ebwz3DhX2Z9+1h3ov1eW6KN
 16kuos0yu2jazSNsFxCONkcsm3QsUSsTZUWDkD46y4jjlF4xNsuuhnuAosmITEi4RcOjw/waxjy
 cwd58MwdnktZ5pK5CHwtEHI/Oe0VZgRNjfvBGG1o5U4fnz4oltecGTbIsOgaVNrLJ4FzA9s6BTW
 e1fCdAubz+Q1vDXdyQ0qaxyz/UeEXQBv4+aoxuyCLYhUQF1VNeyWq+UnEvGqlLNJu3sr/FAG/+l
 zjydQ6N6shZPUCNTlKENqZxPW7NV94A8YYk5zNHeUJrEzaQsJkwtjTzIo8aLoA7vvgDbal5vZu8
 VTolLpkxF6enjNugiczosstv1NpJhQerkRvnhcJ5aWYg==
X-Received: by 2002:a05:690e:12c8:b0:680:95cf:3a56 with SMTP id
 956f58d0204a3-68095cf425amr666930d50.69.1797341099938; Tue, 15 Dec 2026
 05:24:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
 <20261215131141.45430-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215131141.45430-2-mohamed.mediouni@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 13:24:47 +0000
X-Gm-Features: Aa3M54rS-1qZfsBK8P5KEWwo-dXZZJVeKlYeklu63u5FT5Ap_I8cAFDvyrIXb20
Message-ID: <CAFEAcA9LrQ=Whxv9Y-iQUvG=fv8jo=WSC_XCER02p8a06FZTTA@mail.gmail.com>
Subject: Re: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb129.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 13:11, Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> In the specific case of an EAGAIN, 0 bytes are written but
> that's a transient expected state instead of a failure.
>
> So in that case, return 0 as the count of bytes written.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  chardev/char.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/chardev/char.c b/chardev/char.c
> index 972550ba1f..57609690c7 100644
> --- a/chardev/char.c
> +++ b/chardev/char.c
> @@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uint8_t *buf, size_t len)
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

The return value from this function is passed through as the
return value from qemu_chr_fe_write(). Some callers of that
assume that the EAGAIN case will be a return value < 0, not 0,
for instance in char-hub.c:

        r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
        if (r < 0) {
            if (errno == EAGAIN) {
                /* Set index and expect to be called soon on watch wake up */
                d->be_eagain_ind = i;
            }
            return r;
        }

I suspect you need to fix up the callsites to handle both
"returns 0" and "returns -1 with errno EAGAIN" first.

thanks
-- PMM

