Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEF3606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxxjMt1a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOEr-0007JW-VU; Tue, 01 Dec 2026 08:49:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEn-000796-W6
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:49:44 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEm-0006uq-9a
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:49:41 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-6798eb0d190so9449942d50.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132979; cv=none;
 d=google.com; s=arc-20260327;
 b=Eokxd5uAxXtM1FPIu0WYuB4NttzsBBGD2x9k+o6dzlTvVQDxY+azv0Fqhp0e3UiBzr
 gd9bSkXFQVMpxOHtcGhAJoGlJ4+mwn2PNRulaZ4uehJjRmRaHjXaP6anTqDiyvnM7oiO
 i1i1zBLT4wgsjsI6c0HmrjwMjkOBQQLj0LpuK2CmhajMebho7fPuU3KaMrNSRuwWhPCW
 aaGaEu3FgqsP8aAklTvHUJipRW0k3FcOHCBcFtr5IPocYVvFyvMShyxQBpy7r0zptkv5
 ItSQDdh+RpbdekW/0wJzgxi4Ay9gvdOveDfswJzQ76pALz4eQtwFUFrCpjHMn9N2MG2g
 X4xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Q4eBF8YkdIvjmSazIOrMIzetfI6ISm0ApwB057q5gEI=;
 fh=SkX5vqIcavEwIafNZWSWmlgZWRzpy7Vapm9dwNya0Nc=;
 b=PD8DArZTeDT/olIohk4Ei0nkjlksKr0vdst3n7EUuODvuwHhfL5xvaB0dOA2Qi4i0E
 fR2NQZtZIMtMqqcTNudd3wGgw1CD73GErlhVkxU9O85KVeLxKuUFqLWJcOF+xfSjTyhw
 KuyZ8Ddx0kb3T8GWWg9wURxd4q1dmpm6PPWeKUiG36Jmeh0X//ExsLehjUMcM2zixczw
 epsi+L8xGhLlMqnz/2r6a3bQndznFVHTFo6aHT+uwgCYn654/xLAAQq0H+YaabBb2mXE
 lXbrTzhJsmcn9mmA/pkrTUuWbmQ4VVEZkjBXPR05i59eQM2fmtvOP2AFiznc1OY8SFZB
 1MJw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132979; x=1796737779; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q4eBF8YkdIvjmSazIOrMIzetfI6ISm0ApwB057q5gEI=;
 b=zxxjMt1aB7HP997+AB4CVfURg1xs449fV6jjLfLVFU0BmdEPJrk7xFHy6W37ZA+SEQ
 Z+rrTXwF968puohMXjNNU3JfTqqy5Gl1UQnL0TxF3SfEZ+ac0oM/EXOVuJZ8reOA9rFY
 r/qrLEL7f9cWADiOa8OX8a9BGwDT9EuoAS9Kiu23RDPytrvOF0fabBs3MbxDPHTAI0l2
 2dVKBunM1U27VOyQtXznUYX5ydyjvBxGJ4b8nkLMUnmhXAul1vYp2p2AEIxZp4An0h0V
 4wslaD7iksb2rEIiLGp1hHwmY/BYRgCgCWct8BQn7HRb4jbEpmQmzuMLFRRNf2GgqDIq
 9WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132979; x=1796737779;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q4eBF8YkdIvjmSazIOrMIzetfI6ISm0ApwB057q5gEI=;
 b=ci8WuVR1G+ph6jKTSDx09RDPOhRkFbJXAC8WThZFfmBZB7tms8VRhq29nFrsEwA9lf
 ymzc2E0m6QCs8xbIM/BausbX5y+n2NtBEdUYZoFOq8Bd0KioMwWnFLeSZWmpzIPkm/5S
 dSYUhELYNSId1LiwN5EcIyKnQg4ROa6uEu0Ky6iJzcX/luFNa1mQlyKu27KPT+PBBRz3
 u2WFoUbVnD3EeVM3pZAc9LZ08Rahb5Jb1jDJtvrEsIeRVuPtyixR6B8gF+6XcoeReU5O
 k+Z6OXDRRu0Pdq5j43DrH9O0+sjCBoi5B1A9FOzkg8DUakPskvWtKtCaQUP2Ebt8zPia
 ntXA==
X-Forwarded-Encrypted: i=1;
 AL+hErG7TS3u9RjRMPhyXzPz8PcRPWsk0zvGTaKoI9m10hc6713bn/tdLBnJ/b98EK/03zzYEpXnq19qkg==@nongnu.org
X-Gm-Message-State: APuU4Z/CBVTAMpGB4/kt0zzX20cqXZJhMsz+FlVk76fJCMnpMqd4O9c0
 cDNmGjpn/HMavmn+HcLWOW5aO2KxCaFmhAQp7Cv+82oiIC/0ESFbFwIzWaNIpYlS3ylwNdlGXFB
 1Wwnz+VlPdaWUA8ULbHBw6y6yDnmq/Tw=
X-Gm-Gg: AZFdTZfnr0ekPOMdkM+XNX5W6reUav9BYCBMPaRGISHkrICmbDjVQeGgy5lJMgsBInM
 6wJ4fKQ6fdERIX7kE3jIFGAhXwoHl2hJaKPFVnl0ar6iY6W5IlpnzLs5KXte7KVT1e/rFzQz5iS
 tJI3RAzKBhSJ4/iXN2A1rtVFlMtzgkg/iMgfFeNQTqFvVqResI6etH6upVi81LMahFeOwjgywfX
 NQqIsVUOIbvwD0RrocVP+u/RjRaqfymDWp5u9QFMn2hTDtFKgwv0gjeHlNqIfm/jOdB5rBeMVBA
 RKoqMaiCrj3tjUwszf0tZTb/a3nyKeuLpSqm91252Ci2Rqr1zdt07WG+WT/gIQm9km2+qC1F82J
 uJRCKuKNQ/hbGzi9AhvDXgPH94gRaRL7t+ZqmKj3tyxoc5lCCfxmk1/mqzc9TDR9/Ky/D
X-Received: by 2002:a05:690e:1687:b0:67d:9899:e492 with SMTP id
 956f58d0204a3-67df43f7decmr17543122d50.39.1796132978766; Tue, 01 Dec 2026
 05:49:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:49:28 +0800
X-Gm-Features: Aa3M54rFyO5NZhKMYbOVQeB_c3gd1zvOTeL_OYReJhecbwzvyDTTBE5IbcNKK5I
Message-ID: <CAEUhbmX22QQXZb+7nZ4R2cC9Hs62Eb=zM2zE24qGptSGwe83AQ@mail.gmail.com>
Subject: Re: [PATCH 07/11] hw/usb/hcd-xhci-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:06=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> xhci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-xhci-pci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

