Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA4B606A697
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y6cp1FqC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeJxf-00063T-2A; Thu, 17 Dec 2026 17:28:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEcQ-0001NP-5o
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:49:10 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEc6-0005jS-SJ
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:46:02 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-679a2b5fe87so898233d50.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 08:45:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525926; cv=none;
 d=google.com; s=arc-20260327;
 b=sgPK2fU6IQ60pdeU5s1noHtEoNZEWzi3ihXoPbe99HlBteM52mnKGxxdPsm0frZqzW
 GENUIf7KLtsc1Esaj9Fg2KuWFdsm1yw8PDAfuBhK4n99/hsZ+chNAd7jnPSBUNtVbpjC
 dYCv3cwKT4MoDtlKx8JPBjpB1Qy/R/QcOeed8d3jPi6vdsvvPepGiZ2AUUZPJne1NTlA
 mCPG7SMxGAbvo49c2XC1z61bQRah6mu+Y8hj3Ex8Epe3TTmiJt8cviEEtTaTPOZidq9j
 dGWjWVM2RFB9HZpJIsQMEuj0rASIn5uQMfZ1c6uBZ/rsNyyYPJ23hvSlJGVB81Ugn5Ts
 GpZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=yqLj3P6HoZ3Sp4SYwsPtSnbbcTELlMKrGC39CZmLzqk=;
 fh=STlo3ER+6H3aOvvTUqmBRmldL/n0pcWOVTJIn8l7BLU=;
 b=fmoINsDde5fnRosHbySV8fb+vNRpY29zyT95aQKwGHFNYP6JWmZzqfr9O0ji2H1cCZ
 b8Q0kPUjjRUGLgLHCGrzC+SEvoCyAq7Iqs45sh499f9a3H2EI0dJTLv0A3vekiWDdL6L
 Y9cx0lhx7mfEbYWvHSQR3cEaPoSLjGFGNG/2yUysmTcGwicyXURVti5bJThC22Pzb5yl
 GN3gNQ5c70xOfm9kfLO+nOIifedZAO3Y2iSRQgx59WO0nKNbmBZ/GCRN3ot+lgUxFRFi
 V2J3X74TOcnQtd9xr4W6wb/POsGQDujX5lkBm0ZKAXR496tPqnJYme7MPyEeD/LgbSD1
 AbQA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797525926; x=1798130726; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yqLj3P6HoZ3Sp4SYwsPtSnbbcTELlMKrGC39CZmLzqk=;
 b=Y6cp1FqCQDDMv+e+TGqg3tXUVa2zoUPkEx8ug91NiWPylwSFPCgdODtOXqCjrb1ASp
 kkcw976BLd4a/62a2mCVhFtL/tGRjW4BfVyADQg94c4EgvPBv0SqpEgNTQz9FtGD44Au
 QPigFEhcKzypBLAX0G03eNaeAdwjGb8Qq1Og0EGw8EJP+sdo7a5okGCzdblvfPVVCg3v
 wjcL7jFsYXn5AaQ/vq9Qg+U4t/n9C4R7z0JY64XK/8FY+BpYgAj9NIHgIpEgzUCdasap
 Q9bo7xxqE+vjEkcoIErnSbtAfUCw8K4hSe26PxWyrbRXPZAI6tcdjaopzZqP2xIoEAdE
 An5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525926; x=1798130726;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yqLj3P6HoZ3Sp4SYwsPtSnbbcTELlMKrGC39CZmLzqk=;
 b=i1IkIXNxWV8eHbFgR0Ue8PrsSDNj0dqkOCaqUVdsgWFGLDNmG6sYGBJRujcLnf9wNK
 g74GyJmZgRHQWEtzDrKgh0wfljQkm9opOubT8i0HTZbxoeuZUEMYjdFOxHqfWjOfQSJV
 rtNSzy6jbFjEKKisYDSt0j6qp7eGZj1L6oRdkBHk2jijYIq+8fD9hgki+qbN52FWLysJ
 DVehIX0H/YHwEWau5NLm6Ac6TzPTnZskPjRPf8qNcUNaLW4lN5PGJsMaXOOjYZjooSlT
 tsjHcU6T9WY2anWuCAfDsRFv+49dplRrLHCh4V4DQNf8dyUnBM+kXbFCwYurNsCopK5V
 LaIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhEcI/UUe4k1wAxtbCXPeMnr7tYofgnWad7edT5LkPHi+jMLCKWTSnsjcXYXRncyGeT7kUM4rDLQ==@nongnu.org
X-Gm-Message-State: AB4q+uH4rBctHKc7TdbvwS2TfDmmYj0qcFkxdSDTSSFLqCtfUBMJ9Xf/
 bX6cvd0jYBQJ20Y2geaO3szd1IVkwFaFCnO01Qt7hGRWdTt+SYrCEXWLoEqUzKziKU1TpFfwK+C
 sjYcfCerfyUl8ghECnEpjvRe6D0UOv2G7SMgWniiZKWzSAVgP3Dj7Xtw=
X-Gm-Gg: AZFdTZfjnYcahaPgr11CpU2ceZi0p941oe6WC8xekxcM331fTO1ObwkU+aHKmfb17uZ
 F3q9/aw51elrd5TskcWgJQry74Tg8B/vCW43INYy696xHQLZrFvHCWW/S+hCHGLRBJJZl35HlQh
 RstQSpuRJNl0pnWH3ECJre5WQIOm+ouZivC8qaWxQ6AWBQoUks6QtXQwOsoT3q7zyweinc2VVyC
 qIc7XZjRYo+jCGnepmlIkFVYOUIUcxQ05qnT4VKlLUHYLSuTErGnx+KcdaOGaXXf2PllZFrG77w
 uMSPO2edzxFkPFXQlCa2UM9lhFBLQ99H9Gx3P44V6bHGU7+dd/63OAajC/0c7PT80UtxNzMMyCv
 7KQsnY1J8RfJEXsGDN5PDRbZLgCOLpPVTg9NyyZ08RH5pVlCW5hFhoQv65DiwzsBJDvR8X7TJli
 Dn5FulFn2ead3E0CR7BlTpQARV2mFeGh8tUM8/N91qHA==
X-Received: by 2002:a05:690e:12cd:b0:67d:c1a6:1d25 with SMTP id
 956f58d0204a3-680bd5c3466mr803316d50.116.1797525925764; Thu, 17 Dec 2026
 08:45:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
 <ba46ad7c-4fc5-4325-9bb2-95b5fcb6836a@redhat.com>
In-Reply-To: <ba46ad7c-4fc5-4325-9bb2-95b5fcb6836a@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 16:45:14 +0000
X-Gm-Features: Aa3M54oox3ct4bbkJlVVQ5gnSGxM_d_4Nig6NAG2XEcVgQGTO1Pjwwjw6gNjAVw
Message-ID: <CAFEAcA80T7_gag5seKSZ_pJpdf241L5ZuGp2XjOcjTHroxR-2A@mail.gmail.com>
Subject: Re: [PATCH 0/6] hw/arm/smmuv3: Fix CMD_ATC_INV and register accesses
To: Eric Auger <eauger@redhat.com>
Cc: Tao Tang <tangtao1634@phytium.com.cn>, Eric Auger <eric.auger@redhat.com>, 
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, 
 Chao Liu <chao.liu@processmission.com>, Chen Baozi <chenbaozi@phytium.com.cn>, 
 Jim MacArthur <jim.macarthur@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12c.google.com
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

On Tue, 15 Dec 2026 at 18:02, Eric Auger <eauger@redhat.com> wrote:
>
> Hi Peter,
>
> On 12/15/26 4:43 AM, Tao Tang wrote:
> > Hi all,
> >
> > I've split patches 20-25 out of the v6 Secure SMMUv3 series [1].
> > These changes apply to the existing SMMUv3 model and can be merged
> > independently. I've kept all changes related to Secure state in the
> > Secure SMMUv3 series.
> >
> > The first patch fixes the checks for CMD_ATC_INV. The remaining patches
> > handle MSI configuration registers when MSI is unsupported and guard
> > writes to CR2, the stream table registers and the queue registers.
> >
> > I'll send v7 of the Secure SMMUv3 series on top of these patches.
> > GitLab CI passed on the full v7 branch, including these six patches [2].
>
> This prerequisite series of fixes have collected reviews. Please consider pulling it.



Applied to target-arm.next; thanks to everybody who reviewed.

-- PMM

