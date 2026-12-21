Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0667C606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 21 Dec 2026 14:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zGk6r4ur
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfeCI-00079k-JQ; Mon, 21 Dec 2026 09:17:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfeBs-0006qt-5k
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 09:16:50 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfeBm-0007rL-Jy
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 09:16:39 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-681e81eb8d5so913677d50.3
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 06:16:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797862592; cv=none;
 d=google.com; s=arc-20260327;
 b=m4oyayfRVDb8Q99WLJvFcZgL1u/sklrxatQ2mnjEH/XTZ801StpVvTlAb9tH2INW9d
 nWUgL41c51ooIw1t3N0cVpBc7H+7LuUHwPnQynK+j3DZl56O931cSRXT+b0IK03p2HOV
 0xSYCLO36WY//4F4G53qcCegTo2jPZAXdWd1z671UDmnVX5Z0N/dJa6jILj609IvkX9B
 /OpwwO7ecgu7wzzkYF9USw7/88rcsFfi6J0XEIJXikB80HhKMOYa2kH5f13y62ai2QWV
 c28ImFo/yyWn67EGGe78eJLZPXsFxGzjVBwQblHH66rlqA8RU/3TKs/KmaXI/IgD9A7a
 eAZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=vcNSvelzcvO0rfHhXtIG/GY6DvQhxETmdxVPbPAYDJ4=;
 fh=tjLGgnVZwUmUPmIBvsfLQP4K1SLVUiK256tlX2D4kpk=;
 b=kSfnwrlfP5WbFy1qRrvHzGclGvLBFbfaBp7nQWcQPtEjnNVQIunyxDGz6TS+AaIJUn
 gr/D6vHI9Ah6+9TvEeXOJVf84GfS9UADKYrbIL1wsWUeC3HRsEmzSIK9v38HPBotS558
 fa9id06uKTNCCcmxky2yEgmmbJAzIZaYxv0Akn1x9WfQErD1+XQMN+Wdr4LVlRPpe4nz
 jqVCVQyB5JsB0eZ+QJ5R6zKsYyx+UnJSQ5w8qOoc5TqPr/ZPIT1/vYqITpTwUzZyLjdC
 Q7ccL9y6nHK9tBslTpkY5edqgp+xQi6piDH5MefKsvv0KPFfQ6AWajhuwRcVB4+CjwJr
 xE/w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797862592; x=1798467392; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vcNSvelzcvO0rfHhXtIG/GY6DvQhxETmdxVPbPAYDJ4=;
 b=zGk6r4urSPYEQIj17i7W/2blz5IMrnl5NZURvde2vhaA9pxx8u5/gvnznOVHizfpLo
 qaPItAOZE8gvVwDxcPGDve9YKI9FnKpUkl45GsW1tnVlK6C8lrY+eYDFjLd4wlalAy6S
 IN57kA4DtUm8CzO2dtJWE1Evg7Jm7Kpc6gEFgK2wDZvBc+neqUlfs97FvMRtcb/gdtKQ
 atEI7wtgsbigbWanjW6MZHiufWKwwekOE7iZYrtukYFTxs/iNbdaLD2lc46hoS1p4SKf
 9bule8WUhV2wr+sMBiqSUW7uiSHOPfnkASnyrcnqsgoHUVtmx3sB+8ZZuJKUnWS0mf2D
 hFmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797862592; x=1798467392;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vcNSvelzcvO0rfHhXtIG/GY6DvQhxETmdxVPbPAYDJ4=;
 b=doroIm3zUoUbOnfDsSrkhX2coIj4pAXm4+XnjdIe+s26fgm/rYJo7LEQ7hWrwwPSNw
 OmQcMTXz+LsYXSld2NmhWx5GlgzTXXuHa3l6uBCf0agH6EDJ/Z4OJlHhb7tCATYBfEsO
 6tJHAqFTEbZDALIifGIEIhhIajAJrcr8ZKXdl/6XgSLJDFJ6BkFcVulDhK1rCRalgCSG
 0I1Egn9dWAcrXOamRph2xgipwWrFaocJcq4EntFZ5fnJN8CUeDi/l45L44VLpxWmVCoF
 yPdllT96wcXAzBywHXEhYyj47vGmNz2d3gEKbxMJ1+BFAh7bFlqXQkT6iESAa4Py8B/B
 8teg==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ7riQezWM0l1xmYRNS68UZsM2GbgRtL57PWYjAlBORtwWa0VxtLGroXdORAVNX0sh5XKptYdKXA==@nongnu.org
X-Gm-Message-State: AB4q+uE1Bf8GDngnX7KBL/Dg1YwM5S9staq60G+pU/Xo/aGQeiaI2RKy
 qHIGj0cvNVPIgHApWvBF5VUosI0xCqwKRsOpdkDZe6ZUV0d3ec8+4tIrgg/5S1mgOe1wZpLf0ki
 w48Yu8eJC0wPMnU/+Mh/P0MDNjFrmfAOej2Kly0RcCw==
X-Gm-Gg: AZFdTZe8qE154sFpRaq46T0gxpsOfa7EWRi4CzvGFaxonaQ30GsUq5GDqBk9Agwh8hu
 J8ASNnDKcV1Fdoc2fpfZCUVSpelWgTd0zvYmvm+OejWINilYDnmkGWb2ek0ejnaaB7ErYebI23H
 QCkFaqW6QhuERrx0DnpyM9ATWwpOmhV5fKDks7KUqjF0ELDtGN8roJ+UKy4f73x2Y9a5SEzRt06
 aKn0jTuQcbmBNrFuvPylprwtLQYzDgOfyyBHp7YdX/B19Niht2TmXphBblp1LWjZHaV5ISeRK7a
 Q4zTd/Q3NA91iiLo3x7mR0rxnwNS/gX+MG70s6JTA45kYWFUeU6e2MRAKlrjm1/avL4imReYkz+
 Y3YEiMkSfc6nH0U8/ky2/jV7FSUEOcBupI+X9IjmwwgAb15+MrzFDPvz4Q/bdycLEIW5q2Le08K
 TosigEF9YYbWkTXD4tsXe4tiepJKu9cq+kfkCNDGeHhQ==
X-Received: by 2002:a05:690e:478f:10b0:67d:b023:9643 with SMTP id
 956f58d0204a3-681d9ed037fmr1575496d50.42.1797862591768; Mon, 21 Dec 2026
 06:16:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119071355.3520249-1-kchiu@axiado.com>
 <SJ0PR18MB44792CDFD84B514D8D636DB8D3592@SJ0PR18MB4479.namprd18.prod.outlook.com>
In-Reply-To: <SJ0PR18MB44792CDFD84B514D8D636DB8D3592@SJ0PR18MB4479.namprd18.prod.outlook.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 21 Dec 2026 14:16:18 +0000
X-Gm-Features: Aa3M54oq-N8aGMp0dxnyPk1r24P_WjnvDNfFspt3K00AE5F5zaMsSYyxxeowED0
Message-ID: <CAFEAcA_3W7mowyzgCvp7tF4MXszPey_AJFXq2QmyTvphtHJjMw@mail.gmail.com>
Subject: Re: [PATCH v8 00/13] Add Axiado SoC AX3005 and EVB
To: Kuan-Jui Chiu <kchiu@axiado.com>
Cc: "mark.caveayland@nutanix.com" <mark.caveayland@nutanix.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "163wangjack@gmail.com" <163wangjack@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, 
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Prasad Bolisetty <pbolisetty@axiado.com>, Ritzen Yang <ryang@axiado.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 at 07:39, Kuan-Jui Chiu <kchiu@axiado.com> wrote:
>
> Hi Reviewers
>
> You probably are too busy to review this patch set
>
> Since this patch set is too large compared to the v1 patch set
> I would like to split this patch set into individual patch set to easy the review process which would be
>
> Cadence UART fix for MMIO and BXRS register support
> Ax3000 SoC fix
> Add Ax3005 SoC/EVB, document and functional test for Axiado SoC/EVB

Yes, that sounds like a good idea.

-- PMM

