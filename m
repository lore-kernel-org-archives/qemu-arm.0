Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6F9606A334
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPI/TIqe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNeH-0008DM-82; Tue, 01 Dec 2026 08:11:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeF-00084z-0P
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:11:55 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeC-0007RY-KN
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:11:54 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10802202d50.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130711; cv=none;
 d=google.com; s=arc-20260327;
 b=in41VRaR3BkDDgDup+HUS0nDuW/DR2D3NSyJN05iRXuBo2PRWNLOe9ceGs79ppvcjp
 d8UUvdjuRe9znTqBn3PU+1PZv5UgNeCxyZVAT+GWAHgmQOVDiGgN94SfGOD+tU+eDs94
 U/HRIxm5QXoVpNrgOx9TiQAy3OQECzw6YXLT+pPnRrchpcc8UQjXmgZ7/N4ULerUVcIh
 9wLnc/WO9a0sCgvmTFKwULsTGAtt0OBnLIZPEOZZ9+K6Cw5eMEip7pM1c267ursURUda
 NN3VPoBv+9kaB5nVIJ/XSFGw+ROq/+peX9v1RtvuLP7BR8jY8Bl0zCYs8Sfqb1kKweQ2
 cs3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UTgL/Zkuu87745/2WmCDcqunvqYxZojOy9Pm/nvtWy0=;
 fh=XkVNjxGdOyc334BRlW1xS3gMzYLGxGbjNCrFyl/fHuM=;
 b=s9lRN48TfWd2ppLnZ7FqgOWm3dDMsQyonnprpckRjg4rokYEmBh0jRiQ+b8KVVeK2k
 2m9ysZhBOjBChZujOQ1YklQ3luS0likptcpKS5bBJ9OJhAejkje+M6qBPbgSgewrFODl
 wCAJBkIpV1i6JkcqpccddKLjAMX/Cz6frJyGL8IUxFrZwWQOXPRYN4Eo5yITt3k/EZEZ
 B6KGChU4Mc8cCi/RHOPPQDEbnrer2UlNqbhDex/2v5VFMv3YLblluW/pApdLszIqIq4+
 NZToXsiN5mPmlh+2G+1sQavKJHQbQ2UbEFHSc22oAJjoj4zhacH3a0cS+xXKIy2xD1xH
 7odA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130711; x=1796735511; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UTgL/Zkuu87745/2WmCDcqunvqYxZojOy9Pm/nvtWy0=;
 b=MPI/TIqe3hsqgy6Oh5Mi+SEjGTnh4N+Lyh9UZ3ExMS+rmWCE7tmlLqsxx2rvVK4bmh
 l5m4bwVxW+C6zVRN2js7dokI7qdNzoPWi+grBoFTZw4OTY3rSlOUdftwq7gyGR4L4aeS
 a4wujjpGqqwXPTByZjJbnNEzzoqvocT7JQpLHhizUUpLqY1fKoTyMTFnjBaOMUO3B4V9
 FVjJLYpjUm/jkpSmrU9eNgtbkGjdkQqOV9Lo+6lOEK+0U5mtwUINAJqJ5I76LnLdUSSk
 h9NB7x7F3fsUnV7YM1BxALW5rZU+62UUPZ8S709p1+R4TnxI/toF39O+UpPALW8qwNnr
 ifQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130711; x=1796735511;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UTgL/Zkuu87745/2WmCDcqunvqYxZojOy9Pm/nvtWy0=;
 b=rSZq2EvTkSq/vS4vhztAAvsFVX+ntLWZKuwbMNxSgUmNpXT8V7kzvV8LAtYZGCvCRj
 kjqE22OcMRb2fOqZSWzgLUdf/WRSRAMwYCplXdh9EZ6IGBi8j7wggR2KfhLdbTm9fPnF
 N9E6J4P5ckos4TyfhW+dqKD9NKtneczG80IEkL1Fy6M62nx64JfZxYrIOWqKuXsnTDj9
 BZPSB4z8rFbVtMoejn4dzZyfnXdXWIUockPo4nqB2f9nwdNGBGs2yhT9xS91Xwc9U6tc
 p2X3hLZR33M7hJ1eyx6iloKL98VXLEUtSnjfkO7gLv+HFGllED4pba9gAjvtFpR//RNz
 fi/g==
X-Forwarded-Encrypted: i=1;
 AL+hErEdXw2ash+sDNy4d2JVuKN1iOiU7dhl+Y/67hoTrai6zNGeUOEgSMf606Zon7TSkqL+eB9+yprQSQ==@nongnu.org
X-Gm-Message-State: APuU4Z/kJfWeVVC5kHiNwbg3xxCkBnGRCXI5L09kmC6A+wizdmtequIw
 B4arddLM4TTsm2nYTgOe9P4SPDZVPQGXLfKRXpmm6Fuxd/E/AIy2sEnCS581uRtKn7se2zsPr+6
 1683WDobD0+4YOMGkEIhIZRgCnI5jz54=
X-Gm-Gg: AZFdTZfhI/skzfBoVK5CYzxlgcVZhGtA8EJOLf7JcCQsh9S90yRqYlqkEH666l0QkmT
 3a4WQL73NnZg47bjVy+eTSqSes8HxzN4KdF9NUW8oLbvtNCMbflTeMxXHgC33k+INlHJ7wYb0U7
 8CKZF5OIelWJ66dH+kmz40CEPgNZesW6HnOeXmp3Ai+KcXgi948VAkUeaifgl34+tEp7GCTMiaK
 7wG+I7DYibBsBQg8V5Fv/rHOES0sQu3VG4mBdzgfg+US9LzWSedELYjRDMUi5QU353aQma+lqqV
 u15BTSKdlQeRt8CPgWsfL5RpSS0vDs2InDD8LMUieMo5zbt30bbPlEl/K9miMb6HjWeOdd+F5pb
 xIGo+4auSZoGlGr6EwbCRD99xZvylYA/VzfE10X1ZUBzVOROCWkb/AqNG8RWxCfI+qmQmj0ZMkH
 tym105D+p/viD7
X-Received: by 2002:a05:690e:4814:b0:67c:332f:3fd3 with SMTP id
 956f58d0204a3-67df4423182mr7550188d50.28.1796130711247; Tue, 01 Dec 2026
 05:11:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:11:40 +0800
X-Gm-Features: Aa3M54pdNlw-I0Cv1eLzuQ6Guz8Z-lHQ4WRQ2buTzYNkhgoOW8qLiHA4XNJSSoU
Message-ID: <CAEUhbmVaFnHiCfP1QaTsJngptFsk=NONHAGsLOfLJ8Bnr+VHxQ@mail.gmail.com>
Subject: Re: [PATCH 2/7] hw/i2c/exynos4210_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> exynos4210_i2c_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/exynos4210_i2c.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

