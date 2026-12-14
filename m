Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CE3606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 19:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aucegypt.edu header.i=@aucegypt.edu header.a=rsa-sha256 header.s=google header.b=H4ywqPyi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdCA5-0007pW-KZ; Mon, 14 Dec 2026 14:56:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abdallahfathi@aucegypt.edu>)
 id 1xdB4O-0001oj-Hp
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 13:46:49 -0500
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <abdallahfathi@aucegypt.edu>)
 id 1xdB4I-0004km-6u
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 13:46:41 -0500
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3b00804c30aso3733881fa.1
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 10:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273992; cv=none;
 d=google.com; s=arc-20260327;
 b=k83DP+q+51BQiYsStZH1k0/jFz71hOXu7UxutB3hWkF7f1TlsPfCSOo0bRPbA24GSG
 jHwGN5LIlktGcVoCQUWcE1DEewmaEt2WFe/NgJDzt1nbNTq26/snZLiMXtorI0hf1f1u
 VKr0ByyvfSGV3l9VF7bWImbMNVWP34WkC8r+qo7FkuJk94LlhvHqSEZn6jWMGEwXoP3u
 q7TjNZjF2QjwQP3niGOkGLStro5GFmZ9LgaPlfVTQHfRToRvd3i75fk6gXE1DDZ8gGNy
 ZjWrtlNVaHLZsZdO3jHHjY96gVLr+WCmQUSvuYxgBMmzTzQr95IfgW3IBKa1Y2aXCjU+
 Emsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=RZk/JKvTDC60Nw4hbEEEDwv4EkLvnhZ1/0UIyRlKXP8=;
 fh=VHd1pj4oiSM8P+Xmn0j/6/y8kH79Tz7F8xIRvFeE6y0=;
 b=pcZO5RRw44PgwW/pHRwhIbCga4PYqt3fDsE2KgHL2WgC43UQrcjuFAKlE2iSWwLDxD
 wmsKQm5uSB7/aKZKOGlfjmUckGbFarS1fUM6KfqPwLI1OQFz/TwPU/4gLs1Rwz5r0W97
 MylX4ZGMhfi9/BQ+Vle97ny3v/DhSJopKFvUBTRO6Q3sflqFAN3jUrF5oCcszfv/EoE4
 OPeNCXClkEymCh50ZaTGcuEAkN/RjsdyRNqONj6NDMtZpoaXbIAUshIDCB1qV9qscjXX
 /e33ZbpPrTAigkEXz5uWm+SVVwXfJCWkJwphJPclsc6FaCqDaXiZAd4iRMtdvwM8Kxnf
 LZ3Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=aucegypt.edu; s=google; t=1797273992; x=1797878792; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RZk/JKvTDC60Nw4hbEEEDwv4EkLvnhZ1/0UIyRlKXP8=;
 b=H4ywqPyinS4vjlTJHw6nwKOeu7e676cDpEvnsdeyJkYYi7Z4N36yUukMJXini+daH3
 BO670ZSOe3VwJ9PflqoYTJ0FdAHnD35xWH4xabOX3b96DhqJucp8iWUN1ZIE1s47fp6p
 NFXtOwOYuePJV2Srp9tvKtYtyQv9m6lAEnXGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273992; x=1797878792;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RZk/JKvTDC60Nw4hbEEEDwv4EkLvnhZ1/0UIyRlKXP8=;
 b=k9Ul+eld1jb2fRwvfIrcerBNhVmCv/kF77RYq5TT5gTJnnpiq8TfoBiLNLWoFVPxkh
 hy5pWpSw9s6YKcndncwIiweoktW2UBNFzghidXuk6/Gxk/vkyHPkTHg16E+0nSbdKzLp
 559nosuiwm7Y/sp1xxqs7XHQSSt5j/wRMu2hZcirKJLKvVj400vKzG7Asa+TJQoPGhar
 GasPqzDVVemMzSFrs+mkSgHQFw7Wfc7b+rV2j1t6lhYdX7X+j21vHfWltfdKFSTt8KjE
 /htAgin2NSl9FdoLmL5hU0aAlKsWkf32CvRGcOr3S6AmVS04l0Zhfd5ZVJAUfAhudTpH
 O2kA==
X-Forwarded-Encrypted: i=1;
 AL+hErGq3OR8f7fnYfdJ5m6OlGRRiJAkE8AQUXIfkuiP6juRZhaZOFnS9wRKBX0prWJg0mrSFJ/8PoWqLA==@nongnu.org
X-Gm-Message-State: AB4q+uF8t9Vp5M5AEv+p2otogfps1ngPIjSk3SpSSPFkWz+Hji4wdV/K
 XlfiD/PDRvKywVp9+lzAbIpqHnBr5Ow5e5PkkNPomXhky8hhjYZmXBverLgxZ4zSMyAjBppNrYF
 pxRUeoKfb1CvKwBKJzvmbGYlK8vFOclFdmAmQ4P6/VzJe7AAOF5IQ10ts2XOO5qiVx2CTBgMMAM
 OzEEtLMCCDZTE/tmOXgg==
X-Gm-Gg: AZFdTZfajqHGSdZScY6CWZIwrR9oFcYFs/fAgFpf9L7b07qY3CEjb5/K46xDUAAkowo
 MA9QupVy8N5e77vMQVBCA0IpJqb0hCxyHdPPOmHjJY6XJl26N6XFdoYy9Y4bwprKRoq1j+pHaKL
 ryOTzJALnHDKaIdX5KG5xzU8ZX0L1VKT/vQwstdQK1it175LVYm8DRKYBcUMp+iaM3K2rYVKyGc
 qUKaEtIE4Xm8cm6YHxFmCfBWGmKB5Crz8VL9EE6R9ndPdm8Mv+wZU4TRcoAERJDGRe1drfsUbgv
 MSUvI1maEWjpwEgcEVdQaZawZQRt4RBMj3WPUCg9Ln+5BqnK6c0WV1Q7ala42wWUr9xGVUXM/bq
 3wEBA8pRkVJu47ncQ2vLO4lKPeU2BzJZzPCsdJiwLFFgtdBxAwGR3YSO77O4NFP8d/oXHHi5h6T
 0RptS76kvppppUhzzHBRSPfwm0VSuJ8WQFDyesPElCuoZz6Fz6s3P9X4ZumKLQDDV5Vd+qg61wL
 rI=
X-Received: by 2002:a05:6512:3355:b0:5c3:a2dc:1728 with SMTP id
 2adb3069b0e04-5c53b8b1888mr255818e87.17.1797273992283; Mon, 14 Dec 2026
 10:46:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Abdallah Mohamed Fathi Saber Afifi <abdallahfathi@aucegypt.edu>
Date: Mon, 14 Dec 2026 20:46:19 +0200
X-Gm-Features: Aa3M54rGBV3N5fZXEM6jFDqD3wP-1yWYZwnBE2miDONtApqB2vhgUAwS90JGQBI
Message-ID: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
Subject: stable-10.0: please pick 88b73373110b + 63b2c8de7139 (SVE2
 UQXTNB/UQXTNT wrong for 64-bit inputs >= 2^63)
To: qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, mjt@tls.msk.ru, 
 richard.henderson@linaro.org, peter.maydell@linaro.org
Content-Type: multipart/alternative; boundary="000000000000dfdd9d06629c7598"
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=abdallahfathi@aucegypt.edu; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:56:40 -0500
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000dfdd9d06629c7598
Content-Type: text/plain; charset="UTF-8"

Hello,

Could 63b2c8de7139 ("target/arm: Use do_[us]sat_[bhs] in sve_helper.c") be
considered for stable-10.0, together with the patch before it, 88b73373110b
("target/arm: Introduce do_[us]sat_[bhs] macros")? 63b2c8de7139 uses the
macros that 88b73373110b adds.

Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose code
is
still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB and
UQXTNT
on 64-bit source elements use

    #define DO_UQXTN_D(n)  do_sat_bhs(n, 0, UINT32_MAX)

do_sat_bhs() takes int64_t, so a uint64_t input >= 2^63 becomes negative and
saturates to 0 instead of 0xffffffff. The inline expansion (gen_uqxtnb_vec,
unsigned umin) is correct, so the bug only shows when TCG calls the helper.
On
my arm64 host that happens above 512 bits, so the instructions are wrong at
1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are correct.

I found this through Highway's demote_test (DemoteTo u64 -> u32/u16 on its
SVE2
target). With Debian trixie's qemu-user 1:10.0.13+ds-0+deb13u1, it fails at
1024 and 2048 bits; with 11.1.4 it passes. With 10.0.13 at 1024 bits, UQXTNB
and UQXTNT of 0x8000000000000000 and 0xffffffffffffffff both give
0x00000000,
where they should give 0xffffffff. 0x7fffffffffffffff is correct.
target/arm/tcg/sve_helper.c is byte-identical in v10.0.13 and v10.0.16, so
10.0.16 should behave the same. I haven't run 10.0.16 itself.

On v10.0.16, the two commits apply cleanly in order; only the line offsets
change. I haven't built or tested the result.

Thanks,
Abdallah Afifi

--000000000000dfdd9d06629c7598
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><br>Could 63b2c8de7139 (&quot;target/arm: Use do=
_[us]sat_[bhs] in sve_helper.c&quot;) be<br>considered for stable-10.0, tog=
ether with the patch before it, 88b73373110b<br>(&quot;target/arm: Introduc=
e do_[us]sat_[bhs] macros&quot;)? 63b2c8de7139 uses the<br>macros that 88b7=
3373110b adds.<br><br>Besides the clean-up, 63b2c8de7139 also fixes a wrong=
-result bug whose code is<br>still in 10.0.16. In 10.0.x, the out-of-line h=
elpers for SVE2 UQXTNB and UQXTNT<br>on 64-bit source elements use<br><br>=
=C2=A0 =C2=A0 #define DO_UQXTN_D(n) =C2=A0do_sat_bhs(n, 0, UINT32_MAX)<br><=
br>do_sat_bhs() takes int64_t, so a uint64_t input &gt;=3D 2^63 becomes neg=
ative and<br>saturates to 0 instead of 0xffffffff. The inline expansion (ge=
n_uqxtnb_vec,<br>unsigned umin) is correct, so the bug only shows when TCG =
calls the helper. On<br>my arm64 host that happens above 512 bits, so the i=
nstructions are wrong at<br>1024 and 2048 bits and right at 128 to 512. 10.=
1.0 and later are correct.<br><br>I found this through Highway&#39;s demote=
_test (DemoteTo u64 -&gt; u32/u16 on its SVE2<br>target). With Debian trixi=
e&#39;s qemu-user 1:10.0.13+ds-0+deb13u1, it fails at<br>1024 and 2048 bits=
; with 11.1.4 it passes. With 10.0.13 at 1024 bits, UQXTNB<br>and UQXTNT of=
 0x8000000000000000 and 0xffffffffffffffff both give 0x00000000,<br>where t=
hey should give 0xffffffff. 0x7fffffffffffffff is correct.<br>target/arm/tc=
g/sve_helper.c is byte-identical in v10.0.13 and v10.0.16, so<br>10.0.16 sh=
ould behave the same. I haven&#39;t run 10.0.16 itself.<br><br>On v10.0.16,=
 the two commits apply cleanly in order; only the line offsets<br>change. I=
 haven&#39;t built or tested the result.<br><br>Thanks,<br>Abdallah Afifi<b=
r></div>

--000000000000dfdd9d06629c7598--

