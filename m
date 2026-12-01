Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B546B606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpMOFcuT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOFD-0000lT-GN; Tue, 01 Dec 2026 08:50:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFB-0000ic-TW
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:50:06 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOF8-00070V-TO
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:50:05 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67db6d4054eso13102836d50.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:50:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133002; cv=none;
 d=google.com; s=arc-20260327;
 b=Y80zWGgIFQq1B0zKv6WZ7o4/2aPCflWKZPp0huQxt7JcVjJ+f3zm2VE+BvELNUnx/1
 lAHc1XC4iG4NHZuyvl/4c0OVtn1IyKOaIkuklk2mQLpnjpe7ZpSBOj1EN+jrpbl/qgBi
 Zb+4UT5rNJQFagvvibBCPiDny1bRyxvOqt/kXSaLi+CYQ0lK5cEx38QnAfY8ENtauEC8
 YiPvm7Dr3bc4OvJ3brZum34SbFvwT18sV83UvycpptIpmBP7S3IBYvzJjDYTCcne8OJu
 IZFIaGgu3LPzIXZp5fSSJYO2rJ6YfkzzCCFFSPRld9t/vgZrDCs17C7oIpL6AvxIQedd
 Gdhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=j04Jqu+G7A8H40UL26Np3P+JFuCWFsAUwwL367Df6lk=;
 fh=3+OtFhlqvoxE7P3e4BE5pVn/tal7KnTZNPeJlmRHcuA=;
 b=W6lu2OL7Cl5YsxbuInfFn59ZsUy06/kXgH8hKprWEHVMvcagRxuff37T7YP2KY44dg
 CKDs0uCao1TJYGwLWjXhDBZcxAqUfXD1qW7poPUPTRUWM57YHon/wrwPWI9WrkDAhLQu
 3qCxUcXwI1I1oytQPqBlY3clJjZP8MOyc3EotpS5VnHBCqyDuyJ6OKOIpr4+0oZnvm1l
 aDbaXBud4DDma7/qZe+EHAFtZxG9TTqff+MTo+4WLJZ0e8b8hmj+5jmwuWOS2snX53Ml
 r1/LrtjmVLvaqbN3smiiz9mQxfow1E5QVQu7QbkXbZTqTJM8ll+8RuhoGmk5cBApAvaB
 hNnA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133002; x=1796737802; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j04Jqu+G7A8H40UL26Np3P+JFuCWFsAUwwL367Df6lk=;
 b=FpMOFcuTPEams0AgfU1YYxaS29gwVPk3P8cabfwngd9xNw1D+gVxth+NGVvPcthV80
 AZlsktIq/YqOjnMceyiu5Tx1tRirsQI+hUCDq/xCZNh87qihJtzRvzDs/3D4JPugD2CZ
 PXE3St0N3eFIizcGiyiktVFByPFxkiswMkLwr8Qtb+FNZow/Ak8pUUrXfGphHC3UJ3gZ
 9oTdNpVEDZI/H4TH/4dINMUJgG0NUBafcMHr4TsLgdzWrCmxqZIC/aO2H7qxd3k2ciLK
 Cz8kHCAwWeEPGz97HPkdPNZijThy4WpzWslys2bM81jhNWZxThARxhlAm3RNyjRs3/LP
 EyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133002; x=1796737802;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j04Jqu+G7A8H40UL26Np3P+JFuCWFsAUwwL367Df6lk=;
 b=VZ1hssMcgNsDvzJ3g1ptO7Vg0cTcCjMbxsKiWfJxBDFjWlekDjLaxLXh1XV8yNPNeQ
 Da2aMUKerkZ9SVFwr01BsC8dNAfDCwD4FSPZqOMPNNUGO/whcDi3DtV6mSlEyp+6tvbi
 ZeQ3qqPmFN59irVaBDkssJwlvLYTGkYKQSSJ5AkTMZggp9UJXlLqsxJjqoHFTsbdnYip
 MWuqSNJP1gW6DlWa6qfAEq3aWVdw+XxLxMuQrmBccVPg/GgiOLGBCuth6xyo8EYWGWrS
 3eztBYEdNc1TmVLUGyXCzECuyBA8zpTeSqPxehIRfn4F35vOPBBadAz4H9+U1mh/sqwG
 Vb/A==
X-Forwarded-Encrypted: i=1;
 AL+hErF7ZV2IwVEhr5tp05flQBan7ZHvSg8AlPyfUtPfMwcSqQthntH9Tnqpi8JtpSiz33MZeUkAZ47wOg==@nongnu.org
X-Gm-Message-State: APuU4Z+AV9WHEZ3peywjBhLdfLJNLCFP+8UUDot8REHXTxp9z0Laiv8H
 yQoB/YEgTI1BMgjcboCZeL9e1voTFBLbkfaRirzp42xYG8Tb1WXTijRP7WqQqVoqyB4g1+P9228
 vwxnQTSGI5mMoFdt0ArfPMiO1hD34wZ4=
X-Gm-Gg: AZFdTZcyd1iUu8/a/ab88p1HPpKLjl+SZYdX79+bG7AsVo4CMqeIQV4n428vlIk/OiD
 JNoGPrda1jKXeRgFynpYfwDMrILfHacM6HrebYYSH37N/wUI83ixspRv990SR6K21bEraGLCNDk
 pCZjAyiCYm+vSK4E0IFzVEEWk0CGsb/QL6pEQaRyZyHKERs0GJqiSIOCFc7GAtf3PK5CKbPDEfn
 KVWp8JxUkTitEo7gEEnxyP4i0KOl3vT4Og2I5xcNhUF3yfs3IFkglv//h+3iLZeyZrWjfd52GFl
 gCSWe+BluK70ES+Es1SCq7GqhJRpxe874QHEmbSg2AtC2n14XfxXTmKQRSkWhT6WDiLV80TwHU9
 vVUrP9PHz+JOZ+XrYWuDreWYHs3LXFwmxz+Orp5O+fKly65iB8C4L1xysQ/vcMbgoHg0=
X-Received: by 2002:a05:690e:479f:20b0:67c:1383:1d68 with SMTP id
 956f58d0204a3-67df4441ebfmr11079052d50.76.1796133001628; Tue, 01 Dec 2026
 05:50:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:49:49 +0800
X-Gm-Features: Aa3M54pKs_I3uGqeb2SlAmC5ob1KqMGn7wrmBZNIP-jXeJbakOUE2ep8ulePk-0
Message-ID: <CAEUhbmWy6QfJRJM4cBF3P42-mUxAqEDESwEYG_ace9ysw64YyA@mail.gmail.com>
Subject: Re: [PATCH 08/11] hw/usb/hcd-xhci-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:08=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> xhci_sysbus_reset_hold(), keeping xhci_sysbus_reset() for external caller=
s.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-xhci-sysbus.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

