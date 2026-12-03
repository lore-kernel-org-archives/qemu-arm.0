Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4E4606A683
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 09:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y+gcKKaY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ2sh-0006FE-23; Thu, 03 Dec 2026 04:13:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ2sf-0006ET-K1
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 04:13:33 -0500
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ2se-00053e-2F
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 04:13:33 -0500
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c515369b627so1619769066b.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 01:13:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796289210; cv=none;
 d=google.com; s=arc-20260327;
 b=k+H6gqArGHmMkFk3N04ik7a2mEAhJtZqS4YuUgDVqJgMAQtmx0wlUknQSDyu+b2Vdg
 NQgsIPtP4xUmDJGEtdFKMuKaArLB6VBSsuJXbJLzs6l7Qse2UR28zmyMBflcImA3+Sp8
 8PzcN+Ka+VS/kpIo+p1oxpawUjVUWuTDdoB472BP7rpN+CLLmivxjIY2PmOygkescrJe
 vNmw40pFRkMDsR/ovElTersQTQhRrGYvVZjFsqBZkLXEz8zPr2MAuRLfpEpcYcpM3cob
 ygtcP4nVZer7qzECsUn2xVFTxCEWitn84bhFhPUcbt+H5QUdbqEPMGYTZQYQ4TusGSus
 On4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7VW3DDaLyMFZkkeEeLbc1BzJAspdrrxxAcxugCNMmAM=;
 fh=dFrhlHFlrZf/kegzM1polfSHmftl1lSiXSFD8lsNJ+Q=;
 b=hdBz8LWaenAA7HeC4wYhZrO4UGo9eLxb0a0AV/Rz0YxLbSxpmboaqKD8+TKzsbT/jV
 HaQ7OcSGj46JEAlJWfvCBRJEomxbdm8KBAzveZTZvV9TU1X64iC/lKOzx/HhL/+ONyTt
 9qwh7ysTdLIBX4fK6oECrGypnIxjr7l1wVBg5yJ3kVzExkuWqAgMaX5Hhi3pXALD715n
 7ErgUlcenCbqYNRSjocIoIRL4Ee+jREE2ZDSIYP8gJOV00E+vIkjb0Cjs+S8TLY3boJy
 r6re1lXQx8l/mSaJtQ3eyjztC4Tg/9g+jxuwvsLYah6K9MO8+GjvQ6pXR1YzzfCt+jzL
 5sjg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796289210; x=1796894010; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7VW3DDaLyMFZkkeEeLbc1BzJAspdrrxxAcxugCNMmAM=;
 b=y+gcKKaYyHNOkHz2SXiZ7QLdex+r8UaEnLCCteMHLWY0+7icLWQh9jrd48eJctmsAq
 /p31w8O/LnSgXyQ/BJmc59CsuKmuAPBEQBiyFrzbdxNnJ+wkpV6fZXI49eFFMZmsm+SE
 UBJIZnb7e78RaDyKlgAHO7XatLaW5JRJYoE2PuEr1UC/86shzwGghwl7Md22xrkDBslz
 d8VRbhLeqKYXzexRme+sIHb6QoLQB1k25v0mC5GDO2xpRtgtQOZLAmcck2+zXz+MCsOd
 YqgUPPqvHPc6AwA7ye8tmiGcwNmBXkwGWHC98C2uv5q9OiWsWGa7zGblXEwqKSvJq0Gz
 034g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289210; x=1796894010;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7VW3DDaLyMFZkkeEeLbc1BzJAspdrrxxAcxugCNMmAM=;
 b=ekSPYnOO1hf52iFnG0ihRnXp7/wdInDSRqxiB+aF5DWDQYcckA+itekED4dd1I4P8y
 FeR1xUU0VE6hINEPGoEgvWdizZKfoHSo8/EQ9f6iDpwYvvCquK6FsdHt+zfxjBHz4/1p
 4EpKrOTO1ayXNz/6IGxRoocqf2w6b493OUz2CZ45WOQ5YgKfXxsaTiEdMoOdRbWYth7x
 9r4T8IQw1z9iRWGoHhlrWSY85QlJfQ7d4GukjqcDE+5Kn2fSma5sHoXICNo4pvVuDgPd
 eYQm3TFJWYp8IZCR/c698j75MglePTE97oYVOZximWHjBv7Cnmsis3bYNO+Ln2g04dfK
 SSAw==
X-Forwarded-Encrypted: i=1;
 AL+hErE8jGSPVk/WgveMjVqQo5yNZAXnawPjkHHu4Lj7g8tZbn1DbyKuzghhlKDoHqsFntv2Lc5hPhjCNw==@nongnu.org
X-Gm-Message-State: APuU4Z8XOXhStNJrOBRFGEiuS4aEti+gfKcZXUv+keNaPM+o2YLIoI1o
 JWznnzbiMemRQVs7QTTbNLVh6KY6UocqqYNw2DxJ7wbYs9oxyMO+z4kFD47poiZEa+o4cxI3bmR
 2fJfHUNCrXvRR0vK2Abg0I4O5hZd6gHD/mL/9c5n86w==
X-Gm-Gg: AZFdTZd0Mp+7JmZhhD0Fl56gAAT8C2ZJh6+ic0Q8CnFXdxzD6qAVSK04MtUDLiFGu36
 hqMaoh/GH+LJPk8rKQxzr+46APIwZg5t5tKfb29lF74acGgy6mK29d2F6hirMrsdLGpmCQoVIEb
 DRYZSMs2kOLYYg254JYzDQUuJ0XvHICgfGGzJBbk1NdJ5zLKhnDoSNy/ZDl6/MPrTU9OuDEJ3zb
 ijoc9dtb8IjgA4gAz+mi5ZAqEk9BWj3818BTWBZRdKJjbNc/BdkPHLKqYPEIIrBUBOdLeigfSKL
 IjhAEeV9VAFIcmV0z5sDWO9Lx1E+dARVRVZEL5JE82ls+3D+xPaOz4A0oCG0xbF4Iu5+VY0FDtg
 nEak/lUBV+KFZySB85s+Rrah9bxzddb/FCXynyUoryRYC7O1gXOmECO4cfGPDRDlw7dAclclhhf
 bqOvlfH37vW4SFSrLmp6l7owQ34WJW9nRHMp7K28J8INieHYoeg8WoD7q7x+Q9OZxUhon2GntxG
 06EhiW5RKbOW/GITm1QumM=
X-Received: by 2002:a17:907:3d0c:b0:c31:c767:adfb with SMTP id
 a640c23a62f3a-c513a274fc2mr3245094466b.0.1796289209846; Thu, 03 Dec 2026
 01:13:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
 <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
In-Reply-To: <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Thu, 3 Dec 2026 11:13:04 +0200
X-Gm-Features: Aa3M54oXpNr_0xHIURI6fVor_93toaPKNS1YdZuc2n-xHhVSS5ImAHoDD2_WTGs
Message-ID: <CAAjaMXa_PaTzai9JO4Vid7UnWWBs4vPaXSMUcCvdawS_-F98JA@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Implement FEAT_HAFT
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-ej1-x634.google.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:26=E2=80=AFPM Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/2/26 00:37, Manos Pitsidianakis wrote:
> > @@ -10144,6 +10144,10 @@ ARMVAParameters aa64_va_parameters(CPUARMState=
 *env, uint64_t va,
> >           sh =3D extract32(tcr, 12, 2);
> >           ps =3D extract32(tcr, 16, 3);
> >           ha =3D extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, c=
pu);
> > +
> > +        /* TCR_EL3 or VTCR_EL2 */
> > +        haft =3D extract64(tcr, r_el =3D=3D 3 ? 42 : 44, 1)
> > +               && cpu_isar_feature(aa64_haft, cpu) && ha;
> >           hd =3D extract32(tcr, 22, 1) && cpu_isar_feature(aa64_hdbs, c=
pu);
> >           ds =3D extract64(tcr, 32, 1);
> >           mtx =3D extract64(tcr, 33, 1) && cpu_isar_feature(aa64_mte_mt=
x, cpu);
>
> This is misplaced, affecting TCR_EL2 as well.

Oh yes, I wanted to fix this before sending but I guess I forgot. (I
assume you mean we need to check TCR2_EL2).

Sending a v2.

>
> It needs to be sorted into the block above:
>
>      if (stage2) {
>          /* VTCR_EL2 */
>      } else {
>          if (r_el =3D=3D 3) {
>              /* TCR_EL3 */
>          } else {
>              /* TCR2_EL2 */
>          }
>      }
>
> You could delay the incorporation of ha and have
>
>       ha =3D extract32(tcr, 21, 1) && cpu_isar_feature(aa64_hafs, cpu);
> +    haft &=3D ha;
>
> Or move ha above the whole block.
>
>
> r~

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

