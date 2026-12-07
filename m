Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5206606A31F
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQaplvmC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaX3q-0005M2-Uv; Mon, 07 Dec 2026 06:39:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xaX3p-0005LH-Ay
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 06:39:13 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xaX3n-0003x0-Jo
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 06:39:13 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4cd576f2aso22936917b3.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 03:39:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643550; cv=none;
 d=google.com; s=arc-20260327;
 b=BRhobi2DPja03kBzh3bj7JT+sRXPZ5JPBaLFaaLW+42F0TJTp8RJONWaNq/wqSpEGr
 R1zM5M3obRSXslnUWeim6O6iBfn5d1+nCPS+qZtOrqV5n83cLuv2HGY6wKpciG3bsi3W
 /4UneRhi2pQWDRZvskELZNXK/1m0ZWLUESho1P9tbIdCCzLnkT+oMS2tp4mPkflEe/QH
 IMmtsKWmbVCa/b+rgk6sQoXIKKVS0lLh8ELzlr77BHgt7JkFd/xl7N/Ch7tJlRF+IFRl
 qvuSZgcCP5MgVeXq4cjSNZSendeda08JnEayDBXtZBknmlHL5EA272dylUQa5Duet9MX
 aGHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=53EtetQI0AXU/RB1CrhjHJS6bqfRT9+OEI3xcWBUWRU=;
 fh=T0PDvWuLEHNLzEypQOLl8oIzhcoC5rwhXaOztW1YXwc=;
 b=ALdH1yngKiJhHZTgyRpAxSoX3Wcu46ZCB3cw8adCLqaq+jJNojiT3IzA9uzF/XNCRi
 61+zVSGf+qbLwrhB1Aco2FL5NPrUpQ8XMTfDBQwBtoO++07N4AJezgV+mGWEHtZtSuPc
 +TwM7q1KuW2hQCWjKGEJgaQEZdMATs21OnU4gUMua94huYvmLA4TR0pTa63rskV7vEk0
 4jtC53f/kPGKagLqGRCQbz6RFE+qbpYwOREcZb2sQjAVeBT6da/7c5pPf56KPVUQnQaL
 d9xPNDGa7HtQdWn1wRrbhiwBE1ktxYZYt3BtcEuPCMwPBGiswIXEMzQocc+VDbtiXMYo
 M7xg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796643550; x=1797248350; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=53EtetQI0AXU/RB1CrhjHJS6bqfRT9+OEI3xcWBUWRU=;
 b=dQaplvmCe4/U/61r6NhKHfO/rgJo7Cvz0tFRGPpplH6K7LX6RWxLefNt6TLwyPJyIp
 MxgeBk7eZKaIyM280yKYeNf6eLC5f3cbIiAvaJwp7FP9F406pP2i4hbZfVEIh+lgyec1
 p82QtyfgKJsUw/Ruamau8Y2HZ1GaGF+SbnY4DRw0p42rHKaMZxh5nQ5IWXR1ZrmPZbGT
 Pcu7zeY2MEIsgmmDtGNodvurMEjsFIIue6ucxRUUF5h+zzb+CM9pYSaKUM1vRISlfyfG
 MDdvwy9CFHpwlWy0eBthqIDCn93NL3CAygBT+//zOYlcCtZ7R6qs+OPUb2iwrWobf/vf
 sxOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643550; x=1797248350;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=53EtetQI0AXU/RB1CrhjHJS6bqfRT9+OEI3xcWBUWRU=;
 b=TL2JeiRA7gc7iu0CIgmiRlY8OAb3coXtYgV3ge2yMWewXMKUhDAZG5ynaa2nk2pGvF
 K6yVZE53voXHSmnc7CYKlilwlmiQ61gNXdHDfvARhUOcKXVTaq9PfEuxHRHZmaGMrVLx
 5ZSc4o5GYFoTWGVCBXR7ImsUAfD4kuEhvFGbgqO8INDy72HTubTRZ5e9QiHI9igVnq5m
 RnYEE2RVVE3JpuTjl6Jkx9KjSPvU5DvM1l1HKuNyU90DZykojGT5g6zDMExazWdAUE/d
 egsgKCcYZqjzxhaWaUyT33saceNVX5VBTLfZroUQJN3Jnwx3BsBYFTk91709yxU0mcUM
 GAOw==
X-Forwarded-Encrypted: i=1;
 AL+hErGh/WMn6aKQ+llhvc7l/e/sbXAYe2NOtmsZzBYdmuyNm0c0IEtEzaGNyx61ixg+tGRPt9c9ZbVoNg==@nongnu.org
X-Gm-Message-State: AB4q+uE4gIMCh7LbYnv93q79jYojnbf74ufS1lZm1NKhjBsT+kWrTmEO
 cr9sbI0qVT6hJ32p7MuPMK1a1r5Gpgruvg04P5/hnTIKPPmGFhYNWrslXaVdOOuiDax6rRZokSQ
 bM7qiWWbYZuy8dNJCi7YlzOST/r0lL3I=
X-Gm-Gg: AZFdTZcpaSjWT9IaMBmjwhE92YnrUAKLAIOvPt8+ZJCCeanFhTByT6KIzhjG4BGTKvx
 qIg7rFztBVbAbpNTGwtCOz1W3qYIjJn2bAIuEBjyNPCTjwlmyqEzkLWwqF87BEBBT0Xk1xlDPhU
 lColuSJ518yHZQjlLD1+xktidP30dIlC/DHrcNfMr/JVQYsVw8UUiOAO7FwWGolQnBru6QmSF+W
 x/O/r+tRC89kq1XbUOXbKkuuDbCpHNaUo98cySQE2zV/vdeVgHmuwvz/kSCm4zVDDYAiN9I/k2T
 l3MhGXB7ybvsnNkEm1jA92IQLKyCQhPd36b9Rf3Gzp7LrvAYe+viCzSFiunkxKnBceKE6FSTy0K
 GuNKUEXtmr2Jnq+rdvz8yhEREiieR3uW4wrABu+62H9hdDuOf+QTxVPLRmrSBglDOwcU=
X-Received: by 2002:a05:690c:6611:b0:8b4:ecc0:2fd with SMTP id
 00721157ae682-8b660d4bb52mr42565907b3.31.1796643549982; Mon, 07 Dec 2026
 03:39:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <2b14e487c5719cb70f78515304293990c0abdccd.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <c3b6b057d1ee4b070c36e43b46573749722dccd7.camel@alistair23.me>
 <ea03ee71-2c32-4184-837a-6e0fe3549c06@oss.qualcomm.com>
In-Reply-To: <ea03ee71-2c32-4184-837a-6e0fe3549c06@oss.qualcomm.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 7 Dec 2026 19:38:33 +0800
X-Gm-Features: Aa3M54qVDNilBYTWvlCrhEfpA7mNo2M-U2ErkfYCn2A9KqqYYwmpxR0yh5g2LXc
Message-ID: <CAEUhbmUgYTW_27iAhh4uJetmJq7eOOwhmPmWwPnNHH_E2nKU9g@mail.gmail.com>
Subject: Re: [PATCH 1/4] hw/block/m25p80: fix erase past the end of the flash
 device
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Alistair <alistair@alistair23.me>,
 Yifan Wang <w-yf22@mails.tsinghua.edu.cn>, 
 qemu-devel@nongnu.org, qemu-block@nongnu.org, qemu-arm@nongnu.org, 
 kwolf@redhat.com, hreitz@redhat.com, clg@kaod.org, peter.maydell@linaro.org, 
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com, farosas@suse.de, 
 lvivier@redhat.com, pbonzini@redhat.com, bin.meng@processmission.com, 
 tangtao1634@phytium.com.cn, Chao Liu <chao.liu@processmission.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1133.google.com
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 6:54=E2=80=AFPM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 7/12/26 06:51, Alistair wrote:
> > On Fri, 2026-11-13 at 17:41 +0800, Yifan Wang wrote:
> >> From: Chao Liu <chao.liu@processmission.com>
> >>
> >> Erase commands are addressed at the containing erase unit; the flash
> >> ignores the low address bits, so an erase in the last erase unit of
> >> the
> >> device must not extend past the end of the backing store.
> >>
> >> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash
> >> device")
> >> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> >> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> >
> > I think this fixes:
> > https://gitlab.com/qemu-project/qemu/-/work_items/4049
> >
> >> ---
> >>   hw/block/m25p80.c | 13 +++++++++++++
> >>   1 file changed, 13 insertions(+)
> >>
> >> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
> >> index baf798c6b5..2a882c392c 100644
> >> --- a/hw/block/m25p80.c
> >> +++ b/hw/block/m25p80.c
> >> @@ -639,6 +639,19 @@ static void flash_erase(Flash *s, int offset,
> >> FlashCMD cmd)
> >>           abort();
> >>       }
> >>
> >> +    /*
> >> +     * The flash ignores the low address bits of erase commands and
> >> erases
> >> +     * the containing erase unit. Reject requests whose erase unit
> >> is not
> >> +     * entirely within the device.
> >> +     */
> >> +    offset &=3D ~(len - 1);
> >> +    if (offset + len > s->size) {
> >> +        qemu_log_mask(LOG_GUEST_ERROR,
> >> +                      "M25P80: erase at 0x%x for %u bytes is outside
> >> the "
> >> +                      "device (size 0x%x)\n", offset, len, s->size);
> >> +        return;
> >> +    }
> >
> > This isn't the right approach though, see:
> >
> > https://lists.gnu.org/archive/html/qemu-block/2026-07/msg00293.html
>
> Likely now fixed by
> https://lore.kernel.org/qemu-devel/20261205163305.1623319-10-bin.meng@pro=
cessmission.com/
>

Yes, the gitlab issue should be fixed now by the patch above.

Regards,
Bin

