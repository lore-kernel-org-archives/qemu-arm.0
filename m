Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CA2606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dphUIuDj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOEn-00074w-0G; Tue, 01 Dec 2026 08:49:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOE7-0006RS-50
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:49:02 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOE5-0006jc-Ov
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:48:58 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67dabd38cdfso12078196d50.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:48:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132936; cv=none;
 d=google.com; s=arc-20260327;
 b=bvkjG29qXMYkiR7PTti1nXADCZmLp8iwUupjWK9WBuWm9MZoH0og4h4oXsZ09V9DUg
 GCx4V6l6iInSlB5JnBVpBLddtyDECgJ2CyFVqMNpkJBRWzGH0VIThTv7otCrx7GSbcvA
 6hOwKxp+BcF9KjkJHxAii/di3/zSkn3LnH6Z7sJczcHwhv3Af2Jdm2DVzM+EKy8SBKiO
 ji3wSwua4XtTbo/H4Uhntfh5SHS94/imO0E0tbESDLXtEEY+Sd9qj6bETuRcEGlLodq7
 kEoT83uHqzh712kQAwWOIcsqiBg81wnqk7A42cLDRNOterTgb6WEJKlAklQwyG/eDB8B
 5hCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZiIujiMUTVf9/Ybozzj5SSes+v7QzhsJZ00Ivuinwi8=;
 fh=FZWZledeBMPr/fB9aKe0R+t2b6KgDlqsZOqHu76kvdo=;
 b=YTLIX+bAoHEja4qMAFMs25Vlcq5CpqNEiw3tQhnIy8GhpZ3ofcVrn5FDy9p5T/Vf+6
 2sSFpECUKjCUypJ3lsbzq35lz6i5V5DbNgUW5eQUN/0N9CNAmUy7XmdhdhaFliS3HSIG
 i8V7w3uI090QReB2HLbWqWyMhtTBURm80zBQXC7RK6x3Nvbp8VyB2I64U7yODZ2pSrra
 WLz5fVN3lA+RIAfUnq4yTQc9SqI7RtNSf9u3+/8ch44kFdwiLZ2Z85eHn/nEcMQOaudG
 NbFGpPow3l/24HM4ean22lBI7PbP93Cax4aIBREnpWzRQFauKKq0cxZPJVKGEsSWAy3f
 xPPg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132936; x=1796737736; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZiIujiMUTVf9/Ybozzj5SSes+v7QzhsJZ00Ivuinwi8=;
 b=dphUIuDjf5Tr79333WqzZHwpFeMbTNLQcXKPTf9RAR90vryMq+iZ6yr4fyUw40IJA/
 iPF1NIUAX4WRo2LS4XuvLF2fMjDCYTkNx0hHlShsRvDouog6I0OUC9r2Rn39OE9jHfzC
 +yoRYvxW/Ef6nEGQqab5HQs4VlX52CYFxL9FLPsfpNHTXJvXQSXou/VT335+6M0kd2z6
 3/e1fF3HhqAJFvAYAf7B3Li1dnHSEE0nALM/q8KuytS+HFmFVJ3KIDfy6bBOtA+Oec97
 vzlfGUvFFp5eaVp0c5tBjwX2nLK0LdAl6Q1F8Gph98kfJXzN/B6ybzML5g80mgVTV5a/
 3R5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132936; x=1796737736;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZiIujiMUTVf9/Ybozzj5SSes+v7QzhsJZ00Ivuinwi8=;
 b=JzNkpHRp0khZmkKWltuCnSAtFw1yUpKOfAX5iZR/HeSxJ13LrXbSNfNEesrvCyR0Nu
 IffY9PMiyWWYU6vlpGrnTccFVYW6YZDcRizMvaHiLtjTnsrwufWHLWEOOYIuksk+Ikon
 EhH/hXdcL1Yi4Ca3fTystYjlG5AbfAe1DnpkKP3zHK50EH/aboJnYWlDzaUjNaL5+gVi
 hCd/swEB9OXPFpGZ8hHNQtk4tOFnl98UlTViv25ADgFI//PW8kqlc9O0HBHArxCK7ESW
 9hy5VotIcOAfvIoqLjUkpXK/sZEDDU1xmkxQP6rn4s4wA9jfZmHnnE3I7watbU6/0b3p
 5O1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF9emavcovsIAhrQXoRcryxRVByhAhVKEEY5LBcusOxH0ml6O7A+P+5jwKScfOMv9FuzLLF2CaQ1Q==@nongnu.org
X-Gm-Message-State: APuU4Z/BTU83vQj2yt4whoY8H1ywJk+VLxqkaw8/l0GMfGt7LBSr+ykP
 Gv86YM9XdjIMqS4EVaG1AbgPSU8fyI0nE2fWTA1kSyENTCmeDBtC9r2iri6sTvH15ZTzmYH6SxD
 /RfjvvsAvoeTemlHm7YZV8IbWxMo5ZtM=
X-Gm-Gg: AZFdTZeb4hGZj0QPHfjZPomrqOnHEogOUyxcof1CpiMaTZ2paC4QO4CWxAEpXlT5xl+
 PsFM8JIBwC0Oy0gz4NF/EjnSEUbg6Nc405oSYKBKlcBZIJtuLAFk3z/bEnUnB/bnsWqhRVMBqGh
 F7bMojvrePulolJL4fprvRRxWxV1ZaMLmdlAB6drIF1uRetrID6Lryt5KEIbjsvDTnldJVAmpX0
 OG/hWbFUw1/EFVR3jq2IQhv9CLwhyJrc5yfxusq5IyTEUwzlUNN6lTZGbHA+HEQvt1ramcMnAMA
 rFKbE0dk5cBCyZc/tbPQEp22x6T94n8AukMqiySgaPueScghG8ReOTcRu4E45uR33cv6B1doR46
 2UdwfxeMQfpGz8st6uYnKJ3vftmRB5KCYH8u4pcGfR7SKuHOoXo4cUjPiqMk/+GLUyXdGb8V620
 y5KapI2SMPYfFn
X-Received: by 2002:a05:690e:43c3:b0:67b:e862:e228 with SMTP id
 956f58d0204a3-67df4464ef6mr10945358d50.86.1796132936511; Tue, 01 Dec 2026
 05:48:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:48:45 +0800
X-Gm-Features: Aa3M54opTXcaCpWClcJxmWYjahbsRLfSl3PsfheJ6cP-Mcx87qbLoBt3UiYu33k
Message-ID: <CAEUhbmV3c6H4hGHbG4oNSv++96gf9reo2gLxirpv1ZKwOwV2DQ@mail.gmail.com>
Subject: Re: [PATCH 05/11] hw/usb/hcd-ohci-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> ohci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ohci-sysbus.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

