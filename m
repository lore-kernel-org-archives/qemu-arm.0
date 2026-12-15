Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C180C606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HeEM9mOS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTyy-0000FQ-IG; Tue, 15 Dec 2026 09:58:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdTyw-0000Ck-P5
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:58:22 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdTyv-00084m-B3
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:58:22 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b7a47e4595so10096557b3.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:58:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346700; cv=none;
 d=google.com; s=arc-20260327;
 b=jLuAMP4brUgI7IM/yrOUtNbYt8ykcNvxXKqaDLwt1/aSdIEMZFIlB+7+LMsimeBp5w
 81anSUiqxLM7iwTAxCA4wFt+DR4CFmYni/ka83Hc0wp+A/Efly3BksYVRYldKf6Viqy6
 aG7NoH4ykM2xUzYGYb6Y/UgQuLGzJuACOMMmSsUbpzFoEjTyCOvJznnVfFBvdy6rfE8r
 DkWYGhVuH+LMhIbIFqIBQc0jh5OcvgyF5knLwOHqcMHXb26CrdXkfPgv7/hC0cb0aaIN
 7JqGNAUkFwCrUJ8xai8L6Lf0SBSN2pHwx01qsi4VngijyD6XY7HsaCvpihsk1nENGpNs
 9g8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=W8c22FBIEwSXgPVNkaq3aS+UsC4bVf96F9OSM6cX2jg=;
 fh=YHpVqhlwi0on498rgc6779VhOBS7RoYPKYgPAS/C67I=;
 b=QNTqqCKF9mIwel2n7Km8toLosgAINeLHF6Au/ffmNOiyNRe7RThH0mv3QWYM7E7ms9
 HNi5BswlT4yks9At9YTS/IUbCekrIbfDoOLVSdiFbPlubqj4YyKOHFpGLp5MRRFcbrc/
 dYSegX7dt3ArhZj+WNb5WvGEkSpZFs5dzc1wv/Iqpik4qH2Uy6tHhASnK70adyebD07E
 sgD86JxP6Aaesw750rrQAq8sOG6r8h07cnk9N1cVyuTLSYxYBED/4ipWpcUrstM7vzo0
 hF9vQSH5Vgf4d8R45spCGmfdVRKT+7vsuilzJcM7YhQ2YLnUI31pGeEAMN+64qSvDGk2
 g3XA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797346700; x=1797951500; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W8c22FBIEwSXgPVNkaq3aS+UsC4bVf96F9OSM6cX2jg=;
 b=HeEM9mOSYP9RqMLDJt13+ytrMFIzoin06ZEArx2aY21cpQiFzfFyKojg/DGI8xXWR+
 kMxczH+kfy6k9DlfZnHPpYNajKkwU5l0N+EyHaptghQVhQ+HI2he4MkXnBt1OJWAjDVF
 K7FVefS47hWwhEFrc4Az7KaEeMR/UMxr2nCJPXPDwt3rmYKvnQVd9aHua6b+Sy6mw24P
 RN9GifCu7aVaZ4lkM0I0gKi8fACji1koswUlPYevqvCiLbqWxvSajZSL+Iya1zh2rqf5
 wi7BLIL2dnf+UgwGQ0coKTR6hYvjPXL8CpW0mgPhZl+to3wx2GkOFeEW5+DQHaaIFvEv
 OylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346700; x=1797951500;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W8c22FBIEwSXgPVNkaq3aS+UsC4bVf96F9OSM6cX2jg=;
 b=HoipiTaWfvZq8w/gFH0P2LMB9MNa7+/PrgixbXqcXwSpyO3QvESJjZrg1XmbUtndKt
 nKUow0oiNFDrO8WQEvEiaZnDlnptUwijjkR/IQbLXr9I1E+LUCRBGzrm1jT0CWsmDpOD
 Ia+nvR8Wewkb6YethkqQX4vAB1925mT22tq1a7JslzaVgy705NnzL1YB85CHSG05Wzm4
 JT2vLdfJySVzQMrVxdVGUZVAGO+PXJVSuW0+kisxBf9E2DmhC+c61oCyfZKeUvMGIUxd
 VN1L+SFNysHyw529VxxnRC5KgFwvw9Tj0yjBrxm4OwNmaeOenwiTxz1DGaR3QsgCRf+0
 w0Kg==
X-Forwarded-Encrypted: i=1;
 AL+hErGdTh+lWEQxEY/ZWnDINB3aCpTWiFOCe0zV/0+nQmj+PPymSRthxESDyl7wEmA3rCH+WFDtkxim+A==@nongnu.org
X-Gm-Message-State: AB4q+uFl1ceUvj5JAJ3uuWg0VLJsvFhsBaTdiTMRhg5tl9iGeesbafHA
 le0XSo0NGnxKRbehbMA/sf7MxLs+f+pyTzjiDii2gop3q7y3cyLrztukJwuJbkX8ASeg1gWIPCA
 8m/h5faLt0sGrKeQRZsRlT+H5xSKIMp2Ssk10aPDP7w==
X-Gm-Gg: AZFdTZch+N2HM2zqUnrmMgYt2KncOb9GnUQPN5Fe/QakWow26eNJqdYrqnVqJM6eRXE
 YjPeWYdFDYyKtwdhmafcBhCghsIRZFtNPmS0LaasHCklV6XGEM48W/fOFt7dEdCgYj4vZdXkEwn
 Yt3+xLLbPMpmzdcm+ZLpUlGa8pK9cj/l4Nprf/IxxTo8NYPFItyx1+cK1psj50pkRwCB21MwsQ1
 TRC5O1VbwWm8mawwfav3dYH1SZtBFvIbhWdf9sans4/hDlUBPBc0g4BeSmsEUn1Ebky+Wcu9E0y
 5N+92k0ClQH4QIMtuv2CVjGycThNn67c9aDItbExpARRUsRGm+WvR+QNrWztilvVRPsIIyL5jDE
 HJceMUT7OeNy1M51bN33/YnuMUW2RCxPeUqLewee3o/gNerVe0pCK+7WxlIqzbb3aE8Zk4W/bGm
 0vddjoBY7iljDgF1d40MP7NmFp77aUcEPyus+TsJmRBTZtL+n7NMB6cKP0W40z+HM=
X-Received: by 2002:a05:690c:16:b0:8b3:4dd:5fb5 with SMTP id
 00721157ae682-8b7a56c1ceamr10763907b3.27.1797346700094; Tue, 15 Dec 2026
 06:58:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
 <20261215141734.52419-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215141734.52419-2-mohamed.mediouni@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 14:58:08 +0000
X-Gm-Features: Aa3M54p825veciYW5duadhD_PV-C-az77MjGBPnxWTSKrg7FHbp88oAh63Ed1sk
Message-ID: <CAFEAcA84YK8hrRqMCZn2BXM5LN5af-n4RpMjLkKv1Hd0JZjwfA@mail.gmail.com>
Subject: Re: [PATCH v2 01/10] chardev: char-hub: also consider r == 0 as an
 error
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 14:17, Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> Preparing for having qemu_chr_fe_write return 0 on EAGAIN.
>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  chardev/char-hub.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/chardev/char-hub.c b/chardev/char-hub.c
> index 05cf722b5b..6c4e620bd9 100644
> --- a/chardev/char-hub.c
> +++ b/chardev/char-hub.c
> @@ -65,8 +65,8 @@ static int hub_chr_write(Chardev *chr, const uint8_t *buf, int len)
>              continue;
>          }
>          r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
> -        if (r < 0) {
> -            if (errno == EAGAIN) {
> +        if (r <= 0) {
> +            if (len != 0) {
>                  /* Set index and expect to be called soon on watch wake up */
>                  d->be_eagain_ind = i;
>              }
> --

Doesn't this change the behaviour for "returned an actual error"
from "report the error to the caller" into "retry" ?

-- PMM

