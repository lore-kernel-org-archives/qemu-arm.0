Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D21606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 19:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpMwGlYi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZYpK-0001OX-2b; Fri, 04 Dec 2026 14:20:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nieklinnenbank@gmail.com>)
 id 1xZYpH-0001O3-5p
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 14:20:11 -0500
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nieklinnenbank@gmail.com>)
 id 1xZYpD-0001rf-JZ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 14:20:10 -0500
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-57148b8ec14so596902b6e.3
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 11:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796412004; cv=none;
 d=google.com; s=arc-20260327;
 b=bWrTmo+zMqPxTrpe8BuHDQm5TPEMQfAzfsDDH56tNis0CVpaFvkXgVtBYk5bWlG3RP
 RmLweq+BTDxx15EdL10o3Jz1z1jvdzpev1v7g3v1dtyQcJBrIc0k0G3qLA7caYjylxz2
 wdrtbJeMN68O+spKG3qCGoZm2WcID3i5IzVnCwXLbcCeOGwSKS/wiL3O5M+e14QnyIKv
 oymhOIqbV/4pPziYXXouDQgEOogFaQgIfBwUgpeJtuKseNn1LrHvP8lCoy8jMWXqw0kA
 kN4TgJOuHN/RTjIEQ2GzznqT7Zp46cKVac54BIgRVY1qfOmZZPwgjR6yJiZk2o2VW/Ks
 1tIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=soQY68oP0iqLmlgktk2jzYBLmwPoJh01l3fzGOCFIR0=;
 fh=c+qKIuaRqLhtp7jf7uDWux/Ft8pTviDGV9Zf7FHLcv8=;
 b=EOv8VkiGjiC2HPzrp2SGrhVoHkECjeMTqtPXdpNboGlPlVETY2OD7E3XksvxUUEu+8
 8wCRWO6DeBDHRxCoMvF7B7d97iKk33usY6NN0KRMYMUBnjVbplO8/MKg61KbumD70zFX
 4mPj/MGx6xHlWnaYYOUDMXBBjr5XRPFWaapC6AkxMceN86epW8f8yL3rX3nffDKvCFzX
 R4/q1falu1evgjimkYjQVxtiGt+qozaT4syfrTLgW035aOAv9oI3tzrwaG6pnnM5IiAI
 5aLyV6vosMzyhq95sg4m/UmuefjUU9qEa3VCxnLW3JFlMr97tyxeY3Q7aZkJRobWFonb
 4gyg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796412004; x=1797016804; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=soQY68oP0iqLmlgktk2jzYBLmwPoJh01l3fzGOCFIR0=;
 b=rpMwGlYisGYM0ApOQw2EHl8mGkVYV0RFQu4aEPT++fvcPmvtYBqGOxiq1jhhNxSj9/
 fPKQSNBOf9FJQJFPc4tD6mw/6iSFLeC6EhtEHaTC3HDxROCzdK5QJrcuLOjrDSzIIXKP
 GX1nhaDPGTrd1fLUoi9g+eQzQSlYpCGi3JO4xQvk3Bhol+JGfpCfT3yPxucZasmTermk
 TXrxBfXDekQY+zmKvrGuQa9OS4JumVM5ChiZybNxKzs2KJNhsPPysrdz4+wFX6+/fyEK
 t6OuaUnIXnQAEuydFDFvAu6/QaHURV6iC5kFOyG/fXn410P/us40gpdfO2CXRyAg8ejX
 k7tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796412004; x=1797016804;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=soQY68oP0iqLmlgktk2jzYBLmwPoJh01l3fzGOCFIR0=;
 b=uG9MoR7y+eU6T7fLSEJrTBr+y1BtPt5f0CxMjy+JVKL4mejPGYrO8V6S8b4uQWQKmz
 bnOb0rMyhI1Ga16StwrrSgVOhwJgHGC1eC8qdyulO+hMjHK5S3tlUj/nHexna7/1oJmG
 RHHOgQWhjczNU8zP1XP9RouK8GNbKJu9cwR5sR911RkFPnjRL6PC3q+7pQ5xO2iyG/Pc
 0ky10Ib6lm57cmmMMEIIF7jPtaKP0f506V85ExLdwXcShsglFsciAzZi37l9Xf34uziI
 +c8f/2Q5ON4iGbbob4nYXxqN2WBVUqOxTtsXosKCxDfxRrVnn1agCvSOUdvUCNS+LbYW
 TcMw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBWC7qKgwYrTOPKdEtYjKXRS8pSNNm60gOuxGqmfhTGszlnLJX30xVdRSO47JjPI+63++c/vrBNw==@nongnu.org
X-Gm-Message-State: APuU4Z/PeWj5AayV/ir+vCbUb7t6vboTv7PQhiu1/d++1vS63zTAdadh
 OIWzxt+x2lKiy73POqWiCmp6ygfRCTLqOnJXJOaTVmVz/sax1F9SCUV6qclqVnW82veIcpIKEM/
 dwhd5+V1jDcJGg5aMbdnmANvDNUVBPUI=
X-Gm-Gg: AZFdTZdShrU7zdU+mDS3FTDJT3YFFqDofjwvFveAP3Hg7nlXOIMi9pehRaUNobF6Li/
 hX1Hz/F/M6vIYsU9MCqBT0wX+Q+7ocAZSzebhFPy7PdoXZk+w1QSUrGD88wmzEB0Km6YUX6aghX
 /VBO0fkaRFXmw50+RMxiP+yEGaUUSFWI24DpKW/aTCnlRVB7fldpMLD9NDI2OSHhjPp7DGN8RIJ
 So8qi2eGnfj4zFFa679DY2zV+vaoBCTJ9TAp+aWVxGDB0VuIwPzTys1Z2A5m0H0QH6GK/z9h4BN
 6FKc/+Buox/VUZqRaSKEvvhyC2SyS3yYtX9RGbG83M6t3zXLo634STSdgSzU/7S2nLlmr1PX6aP
 VmquJeVfhw0mdhfHxXCs9q4E668QM3Hjva8gLhKkpPk+Xo23Z77ttHoOAxboBHwmm/BkVcSayYX
 pumpKGmUPvD/vVchCEtL19pQ==
X-Received: by 2002:a05:6808:3503:b0:557:308a:9e9a with SMTP id
 5614622812f47-57f2074e149mr3060059b6e.21.1796412004248; Fri, 04 Dec 2026
 11:20:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
From: Niek Linnenbank <nieklinnenbank@gmail.com>
Date: Fri, 4 Dec 2026 20:19:51 +0100
X-Gm-Features: Aa3M54rvL4VZ8sORkSC7xLRWT3D_siOUr4p23hdbI-92xpRRRROt3u8ImYqriQ8
Message-ID: <CAPan3WrDLm1YdkP5zMyHC1=k928t3S-hZwK8w64otR_hmj=Mtg@mail.gmail.com>
Subject: Re: [PATCH 0/8] hw/misc: Convert Allwinner devices to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000006234530661d3c350"
Received-SPF: pass client-ip=2607:f8b0:4864:20::236;
 envelope-from=nieklinnenbank@gmail.com; helo=mail-oi1-x236.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006234530661d3c350
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Oscar,

I don't know the details of the new three-phase Resettable interface, but I
tried out your change on latest master
using an older OrangePi PC image and the system was able to boot with a
working network interface:

./build/qemu-system-arm -M orangepi-pc -sd
~/Downloads/qemu-images/Orangepipc_2.0.8_debian_buster_server_linux5.4.65.i=
mg
-global allwinner-rtc.base-year=3D2000 -nographic
WARNING: Image format was not specified for
'/home/fox/Downloads/qemu-images/Orangepipc_2.0.8_debian_buster_server_linu=
x5.4.65.img'
and probing guessed raw.
         Automatically detecting the format is dangerous for raw images,
write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.

U-Boot SPL 2020.04-orangepi (Oct 26 2020 - 16:27:23 +0800)
DRAM: 1024 MiB
Failed to set core voltage! Can't set CPU frequency
Trying to boot from MMC1


U-Boot 2020.04-orangepi (Oct 26 2020 - 16:27:23 +0800) Allwinner Technology

CPU:   Allwinner H3 (SUN8I 0000)
Model: Xunlong Orange Pi PC
...
Orange Pi 2.0.8 Buster ttyS0

orangepipc login: root
Password:
  ___  ____  _   ____   ____
 / _ \|  _ \(_) |  _ \ / ___|
| | | | |_) | | | |_) | |
| |_| |  __/| | |  __/| |___
 \___/|_|   |_| |_|    \____|

Welcome to Orange Pi Orange Pi 2.0.8 Buster with Linux 5.4.65-sunxi

System load:   5.79 4.91 3.34   Up time:       16 min
Memory usage:  6 % of 999MB   IP:            10.0.2.15
Usage of /:    6% of 20G


New to Orange Pi? Support: http://www.orangepi.org

root@orangepipc:~#

So looks good to me:

Reviewed-by: Niek Linnenbank <nieklinnenbank@gmail.com>

Regards
Niek

On Fri, Dec 4, 2026 at 6:19=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero =
<
aleszlucero@gmail.com> wrote:

> Convert Allwinner SoC peripheral devices in hw/misc/ from the deprecated
> device_class_set_legacy_reset() API to the three-phase Resettable
> interface by implementing the hold phase.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
> Oscar Alejandro S=C3=A1nchez Lucero (8):
>       hw/misc/allwinner-cpucfg: Convert to Resettable interface
>       hw/misc/allwinner-h3-ccu: Convert to Resettable interface
>       hw/misc/allwinner-h3-dramc: Convert to Resettable interface
>       hw/misc/allwinner-h3-sysctrl: Convert to Resettable interface
>       hw/misc/allwinner-r40-ccu: Convert to Resettable interface
>       hw/misc/allwinner-r40-dramc: Convert to Resettable interface
>       hw/misc/allwinner-sid: Convert to Resettable interface
>       hw/misc/allwinner-sramc: Convert to Resettable interface
>
>  hw/misc/allwinner-cpucfg.c     | 7 ++++---
>  hw/misc/allwinner-h3-ccu.c     | 7 ++++---
>  hw/misc/allwinner-h3-dramc.c   | 7 ++++---
>  hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
>  hw/misc/allwinner-r40-ccu.c    | 7 ++++---
>  hw/misc/allwinner-r40-dramc.c  | 7 ++++---
>  hw/misc/allwinner-sid.c        | 7 ++++---
>  hw/misc/allwinner-sramc.c      | 7 ++++---
>  8 files changed, 32 insertions(+), 24 deletions(-)
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-misc-resettable-allwinner-0fbfec7a6e20
>
> Best regards,
> --
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>
>

--=20
Niek Linnenbank

--0000000000006234530661d3c350
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello Oscar,</div><div><br></div><div>I don&#39;t kno=
w the details of the new three-phase Resettable interface, but I tried out =
your change on latest master</div><div>using an older OrangePi PC image and=
 the system was able to boot with a working network interface:</div><div><b=
r></div><div>./build/qemu-system-arm -M orangepi-pc -sd ~/Downloads/qemu-im=
ages/Orangepipc_2.0.8_debian_buster_server_linux5.4.65.img -global allwinne=
r-rtc.base-year=3D2000 -nographic<br>WARNING: Image format was not specifie=
d for &#39;/home/fox/Downloads/qemu-images/Orangepipc_2.0.8_debian_buster_s=
erver_linux5.4.65.img&#39; and probing guessed raw.<br>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0Automatically detecting the format is dangerous for raw image=
s, write operations on block 0 will be restricted.<br>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0Specify the &#39;raw&#39; format explicitly to remove the rest=
rictions.<br><br>U-Boot SPL 2020.04-orangepi (Oct 26 2020 - 16:27:23 +0800)=
<br>DRAM: 1024 MiB<br>Failed to set core voltage! Can&#39;t set CPU frequen=
cy<br>Trying to boot from MMC1<br><br><br>U-Boot 2020.04-orangepi (Oct 26 2=
020 - 16:27:23 +0800) Allwinner Technology<br><br>CPU: =C2=A0 Allwinner H3 =
(SUN8I 0000)<br>Model: Xunlong Orange Pi PC<br>...</div><div>Orange Pi 2.0.=
8 Buster ttyS0 <br><br>orangepipc login: root<br>Password: <br>=C2=A0 ___ =
=C2=A0____ =C2=A0_ =C2=A0 ____ =C2=A0 ____ <br>=C2=A0/ _ \| =C2=A0_ \(_) | =
=C2=A0_ \ / ___|<br>| | | | |_) | | | |_) | | =C2=A0 =C2=A0<br>| |_| | =C2=
=A0__/| | | =C2=A0__/| |___ <br>=C2=A0\___/|_| =C2=A0 |_| |_| =C2=A0 =C2=A0=
\____|<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0<br>Welcome to Orange Pi Orange Pi=
 2.0.8 Buster with Linux 5.4.65-sunxi<br><br>System load: =C2=A0 5.79 4.91 =
3.34 =C2=A0	Up time: =C2=A0 =C2=A0 =C2=A0 16 min		<br>Memory usage: =C2=A06=
 % of 999MB =C2=A0	IP: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A010.0.2.15<b=
r>Usage of /: =C2=A0 =C2=A06% of 20G =C2=A0 =C2=A0	<br><br><br>New to Orang=
e Pi? Support: <a href=3D"http://www.orangepi.org">http://www.orangepi.org<=
/a><br><br>root@orangepipc:~#</div><div><br></div><div>So looks good to me:=
</div><div><br></div><div>Reviewed-by: Niek Linnenbank &lt;<a href=3D"mailt=
o:nieklinnenbank@gmail.com">nieklinnenbank@gmail.com</a>&gt;</div><div><br>=
</div><div>Regards</div><div>Niek</div><br><div class=3D"gmail_quote gmail_=
quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 4, 2026 =
at 6:19=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero &lt;<a href=3D"mailt=
o:aleszlucero@gmail.com">aleszlucero@gmail.com</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">Convert Allwinner SoC periphe=
ral devices in hw/misc/ from the deprecated<br>
device_class_set_legacy_reset() API to the three-phase Resettable<br>
interface by implementing the hold phase.<br>
<br>
Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero &lt;<a href=3D"mailto:al=
eszlucero@gmail.com" target=3D"_blank">aleszlucero@gmail.com</a>&gt;<br>
---<br>
Oscar Alejandro S=C3=A1nchez Lucero (8):<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-cpucfg: Convert to Resettable interf=
ace<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-h3-ccu: Convert to Resettable interf=
ace<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-h3-dramc: Convert to Resettable inte=
rface<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-h3-sysctrl: Convert to Resettable in=
terface<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-r40-ccu: Convert to Resettable inter=
face<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-r40-dramc: Convert to Resettable int=
erface<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-sid: Convert to Resettable interface=
<br>
=C2=A0 =C2=A0 =C2=A0 hw/misc/allwinner-sramc: Convert to Resettable interfa=
ce<br>
<br>
=C2=A0hw/misc/allwinner-cpucfg.c=C2=A0 =C2=A0 =C2=A0| 7 ++++---<br>
=C2=A0hw/misc/allwinner-h3-ccu.c=C2=A0 =C2=A0 =C2=A0| 7 ++++---<br>
=C2=A0hw/misc/allwinner-h3-dramc.c=C2=A0 =C2=A0| 7 ++++---<br>
=C2=A0hw/misc/allwinner-h3-sysctrl.c | 7 ++++---<br>
=C2=A0hw/misc/allwinner-r40-ccu.c=C2=A0 =C2=A0 | 7 ++++---<br>
=C2=A0hw/misc/allwinner-r40-dramc.c=C2=A0 | 7 ++++---<br>
=C2=A0hw/misc/allwinner-sid.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 7 ++++---<br>
=C2=A0hw/misc/allwinner-sramc.c=C2=A0 =C2=A0 =C2=A0 | 7 ++++---<br>
=C2=A08 files changed, 32 insertions(+), 24 deletions(-)<br>
---<br>
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011<br>
change-id: 20261204-misc-resettable-allwinner-0fbfec7a6e20<br>
<br>
Best regards,<br>
--=C2=A0 <br>
Oscar Alejandro S=C3=A1nchez Lucero &lt;<a href=3D"mailto:aleszlucero@gmail=
.com" target=3D"_blank">aleszlucero@gmail.com</a>&gt;<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><br><span class=3D"gmail_si=
gnature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature"><d=
iv dir=3D"ltr"><div>Niek Linnenbank<br><br></div></div></div></div>

--0000000000006234530661d3c350--

