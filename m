Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DA8606A322
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 10:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vkKHf76l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdPYP-0007wh-HY; Tue, 15 Dec 2026 05:14:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdPUV-0003rR-Ux
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 05:10:42 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdPUS-0005mj-7b
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 05:10:39 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-67be1e468a8so433720d50.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 02:10:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329431; cv=none;
 d=google.com; s=arc-20260327;
 b=cn3C1kfiWmhEmJRk6iRVc5b6yy5rEP4JU8Qlc32BzB/b2mahIOaRTFKD7XcK0b0XwC
 nYERimdWcJp64tQl9qnmQp/bYHj1vbSv5I4NMIdfCxv4urKHKG0rd9FWHqDvAmGLKB9u
 Py2eZCw6O9ZTr+mOp7JYHYmql0w39NBEKlg4nYpHOcK9b/tLsHVHErGsTSPgMMCnKr3N
 gmaQNB64SmvZut1bOIlVxFr3UvZkasqwCRjIKFv7Ebx4ePP3RuXjtTGb9jI9hugOnmKq
 CwSQKO3YRwv9zUdX03OibDKzk6J5d3EbhxRJPGhE4ty/heMc7uEfENtYuSXOytZ8atwJ
 XWwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=CGs8d4Y3ksdGr3Mq7pq+slDlcpQsV9C1yoiX+l0v/a8=;
 fh=VbqI7vLImWnxGixb14e/pZX9+UHV7mMifITPcs/Jnsw=;
 b=eFYmxF7LAtTW02vBUcTMiv1IkoNKhgKbTfyfYmM/y2rjzUG0I7P8SxEf0Ze9gZJehC
 r1NSlM4+SAqwgcfyyu+GNBh9KoueIbR7+AzOh5TwRBSy8Mq1hzs7TOFshRxw3Id/YdAo
 qGnXtv/kh6TFMNWLYl+uGgYZNIBsupzhl5RoQlL8o2OVYdEG391Nu3pHS+AWU4T5KBCP
 Pj+WKHbX5uyJMRIAwyR+XmiXskSu1b1R9jK2M1WCS/b0xCTCYyhPQlUBVf1nBp3iYavH
 kOLTZ2qxB7nO6aPk/xJnceuWcUBCTZFdh/WWYmlq6D8vZ7FWIGDXcl3QHYZAumJ7clew
 eHkQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797329431; x=1797934231; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CGs8d4Y3ksdGr3Mq7pq+slDlcpQsV9C1yoiX+l0v/a8=;
 b=vkKHf76lCwKKd++VAgLiWmjCo+2SYya/Ci4BkNeJZKlpiGQGjQtSG/HH8gxpWAqZsS
 Blyk5H02Ptft+HtCZunw5gV8s37vK8kGSChZpdWcbzxkuOQ2X2zHHs6X4nKVWgWAiCCk
 QlcaYF4WG9B5niv29hRCP+hgyLvLH4A5vVKpcxh9o9qrOGrweV8xUwKnhbCzKEVOafJS
 bY+rtulN3+VMbkZUW8KnukuXjzjmTuETK39lnd77bjAsZvTjKynUH+HIVASfXvYIDwcm
 7zyQODMGNkUKJ+Omp9WN+TOEOsRa1xhvz2xM1b2IZ3QQCfCjJKAL10Tlf8JEN9Mrdy8w
 JPtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797329431; x=1797934231;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CGs8d4Y3ksdGr3Mq7pq+slDlcpQsV9C1yoiX+l0v/a8=;
 b=wvWZqr8Xkx/MO0Mx5lUmoJxwOD3noLsT6Ai4gdiAyMSpQu11SF0hdb9GuV16InBsAM
 +z4+pUCd7Ku+0aSYX2qrK35fOhqOHWnjYXzqmGG6TUiy0aZ96uUZwfSkirwW/boE6CPm
 /DY6wCL30AxMBNC6cSRaoUp6gTOwuWOBsShBA+TZVSPZIeW7rw6rjAIhPwJp973YUhhZ
 /3r8Uc0B7BCRX1xgMzU+0uUhV+C7Hs+/pVmXDTswUbfgNbmzbScXi/ev332sijaD55rG
 EbdErrM0o+keeVN38h7km6GpTMmtqdXWdGe4aELywD9TK5bqPNruhsmWs3YyCSocrNcp
 rA0w==
X-Forwarded-Encrypted: i=1;
 AL+hErHCPs3DQcB8zKyudHSyjzQgRCvmz9vLvXHv0xO1RoJ2l/xMHqA4U4W7jnlksneMPLHGeoO/RONRpw==@nongnu.org
X-Gm-Message-State: AB4q+uE0AJKxELkWsf3g0l4g/zZWPWC+gTOZVaicpdGbsUexGXog4GH8
 EcOcPevcyytsO2r0ktAIggNmtkiSPtpzlBz4lWcKf0Hu7ChgNaV0DrFNLVnoK3U7UA/YzNGJqI7
 2RsPF7iKXY/ziBMtP2hE0L2OIR4rhJUh2F/mML+j9Eg==
X-Gm-Gg: AZFdTZd5Fc7iXZUkHbt28Ih/TNqZiAMKxMqQti/5TWrDXmkBzNIY1MhzsGTpeNIoRio
 m/wD8T0Cw0umwxc1h37l4iu8nLej2SNoqSEjx5qfkaqUV2Pru/XBmrNNyh+HUwWJoD0VsB8r0Le
 dAxEcgKMyoP/sYBJckWBROnErwCqllywK5iiUtNUvxFxTRExKcl+7/RxVyMTX5XRRF3K05nVG2x
 UBwcCW+Fa2FEQ4RRljkGuZkjZupFewyeJqC2nGNpvdDTGCWYTDVrNBtMq6yPmD5+Xp3++XhDh5K
 B3nUniAjJvAZK8KRRCYw+iNosztap+Csh6N57kCNrGrJwykb4gY7FgI9t+0CCk7cAPvJet143Ck
 JhSo9NKEM6PPGM4QLyej3PndhjOlsu5qT8Z0BVmF5rRfQojXSgrZwwfyErhiyxJzrWCzg27CTod
 vlF3qDvi83fEREJQZAWDSFkIqZCB/Zcb4KqK7iV4zQ2A==
X-Received: by 2002:a05:690e:418b:b0:67c:11a9:bbe1 with SMTP id
 956f58d0204a3-68094450e5fmr470209d50.105.1797329430999; Tue, 15 Dec 2026
 02:10:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
 <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
In-Reply-To: <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Tue, 15 Dec 2026 10:10:19 +0000
X-Gm-Features: Aa3M54pdhGB9wy7IrlJfWhP9Gsw93h6xCqiZ6K9XaDYomeaQg7I07JS0r6oH7Pk
Message-ID: <CAFEAcA_vDo-75WA20w-O3KEVCwgyDFbMzGpC5HbfHSd9New++g@mail.gmail.com>
Subject: Re: stable-10.0: please pick 88b73373110b + 63b2c8de7139 (SVE2
 UQXTNB/UQXTNT wrong for 64-bit inputs >= 2^63)
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Abdallah Mohamed Fathi Saber Afifi <abdallahfathi@aucegypt.edu>,
 qemu-stable@nongnu.org, 
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, richard.henderson@linaro.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12a.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 19:31, Michael Tokarev <mjt@tls.msk.ru> wrote:
>
> On 12/14/26 21:46, Abdallah Mohamed Fathi Saber Afifi wrote:
> ...
> > Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose code is
> > still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB and UQXTNT
> > on 64-bit source elements use
> >
> >      #define DO_UQXTN_D(n)  do_sat_bhs(n, 0, UINT32_MAX)
> >
> > do_sat_bhs() takes int64_t, so a uint64_t input >= 2^63 becomes negative and
> > saturates to 0 instead of 0xffffffff. The inline expansion (gen_uqxtnb_vec,
> > unsigned umin) is correct, so the bug only shows when TCG calls the helper. On
> > my arm64 host that happens above 512 bits, so the instructions are wrong at
> > 1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are correct.
>
> This feels like a somewhat niche thing, no?
> I don't know what all these instructions does really.  And at the first sight,
> the change looks completely innocent and not a candidate for stable at all...
> until one reads your comment above.

These instructions are all various kinds of saturating arithmetic;
UQXTNB and UQXTNT are "unsigned saturating extract and narrow", i.e.
"take a vector of elements, and for each one put it into the new
vector as an element half the original size; if it's too big, saturate
to min/max". I think they're probably mostly going to be used in
hand-coded DSP and other processing type operations rather than
emitted by the compiler. So to run into the bug you need to be
running QEMU with a non-default vector width that's so big that no
actual hardware implements it, and also running specific kinds of
guest code. This probably mostly affects people trying to test their
code with QEMU to check that it can handle high vector widths.

It looks like we did a cleanup and didn't notice that the old code that
we were cleaning up had a bug that the new version didn't. Taking it into
stable should be fine I think: probably if we'd noticed at the time
that it was fixing a bug then we'd have cc'd stable on it.

thanks
-- PMM

