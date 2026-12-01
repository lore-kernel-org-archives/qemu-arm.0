Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA4C606A336
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZ1VzlgR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOGU-0002CK-2o; Tue, 01 Dec 2026 08:51:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOGC-00024W-BT
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:51:09 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOGA-0001Tk-I0
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:51:08 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67db35e7953so11765110d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133065; cv=none;
 d=google.com; s=arc-20260327;
 b=aaQjM4/8sRcT7FnIQDf6eU5BN7ArSdkWFlJeNF5b/b0yDfS6dmP+xg/1YjFaWJkEca
 1USqMVcAJNzPEwlNcnx2jlf+img2MA77tpiALuCFNneE8Z+Tviy1gdIRQCm3lacoplYx
 Yqj4eyjaF0/K0oS1ddTn0nxotyZ63hxtxYCD2Ix0H1b5A5S5fruBxTOwqwCrgohX6SnF
 0kIeFCgtIfneKSdGHUSGhieZRSyn6Sciu9Pz5zZisLdb2B8/nBMV5Dxp1Vx6bj+Bx0qD
 Z4JHRXpzicEHg2Mp0EJdepd7OYFQ0zRE1Jbewvv4PIFTQGVjr3k6Y5abLVVFukFi6dRw
 ix5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5ina6Batu6iAcvNBe8fx0rvJzBfquqkPcgdq/O0f/XY=;
 fh=GkxZVCF1gvPNlGtFEoqOrirhOYippBgJtnXSWYzX8Jw=;
 b=seVePjIg7Ap0luWYPYkCh49iPcY9PCn44+uBmONGjriVZ+Em9JvIyzmZkLGAilI+H5
 GMHQRaKSm5rc6RPDksRS23Ec3lpTk2VS1DVD0xniJBjwHIFg5AawD/EKlzd0G5YwJFz6
 AvGGFaJ+mKMieQLcEY+fhvF57XOWg+eKGefxynm7uPz7iHdkheFEwBtP179hN3g9GgqM
 LM1YfxtbqezK3m2/6dL3rUeMYm1OTLrft6mqNRXDPg6SQLItop+0QFehpXe6D4qXtS9S
 6St64oRYOgOxcfFmjUfaewW4c9ygZ91a5up7iYzNyqHC/YxSI5tqF0a3zZDMbIOgzdjt
 AUVg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133065; x=1796737865; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5ina6Batu6iAcvNBe8fx0rvJzBfquqkPcgdq/O0f/XY=;
 b=VZ1VzlgRx1uFJzP9dZ1KTHvkLxVqRQuyDvg/xqnK3WNRVqi4eMUpUsz+uqh66wVWPQ
 xOsQO63H57isYRcSd9ijQS/ZljVBmhzYqPJ4sKLVq54ESkQC6nyZb9TdyCZ0lFFHS25R
 d61pSZOz+yrEaQywndNIdHByAbrg/4grLRLi9kpXCD1ZXZotUE9Ijwrmdy8S/xVz3bpA
 xN9vynTo3IdKXowFj8KONah9V5ptAEb9HFto3MhfEVlarO3CHsH2us6zqu3Zh8/1vnTL
 1uMsgRjku6CNStDFInDcDpJBSnbxmpzJWI93aDOC1k6HQSACQYyh2wee++7OmFlmwh4J
 gVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133065; x=1796737865;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5ina6Batu6iAcvNBe8fx0rvJzBfquqkPcgdq/O0f/XY=;
 b=adJ88SYfM5SmsnJ6Cvbc4HVYTOC8NU0K6j5uEfUm3zm6euYlkkkru9UfGC7/BCW/2C
 kz+jJiyuZUQtyPBISkeepsCnm5A3qzYdyFUA2DyNRnFQXB2Of2XxfIhzpQReZBewWSX/
 RWGweKF8WLMNw9teV3yV2YEItEGSv6eC7C1RFAf15LDxOUImqi4SW/3HKpuiWpIcn6sk
 0iTRkd+MrQU1Lti9GHBbu5EIRCPNYaQkTPryliU2Bpd5AXVI3Fd3/SyvzxoRRoAkPpMr
 YLjZsYIfcQXbeBR8B99oa7DiXzZsHpD+6zmdqBPusbL61AOh+4ZStCNZo5vlUcNfmxEX
 Xciw==
X-Forwarded-Encrypted: i=1;
 AL+hErH4OAQIUFO1oHY/laTZXW0peEBYeMFxxjIkTPZKtym7+5+Ej/Vl5dkhgWXQjI/HzIxOSh1UgS4pDA==@nongnu.org
X-Gm-Message-State: APuU4Z9xsNTjYWFZ49ckKXSurr7b+GMGCGEdV2fvUPju1FAhi5y0ODnm
 /OUEw5sOt+PH8XszVk30545u5ladGv5f91i7zFKSBK3mNc5IkRafmuxeeF/sKH3aErekdk3jenz
 Fgi68bS5kC2J9t1EaWvFW/CIM+/1W2ew=
X-Gm-Gg: AZFdTZe/1EIk6K5TPbgO+9S5i93qSyFSlJLbegCDCH3rB/0Zxeg50LFjBC7kwtZINHe
 rrUWXHGafygjYVoBONSl080na7RMRbLgAZfepyvpus312xed9V32CVZAh9Vz4XX4XtiMySxH0SG
 WCW4NvMLHYN9jdciJD3FmK0XWYT7HLqRwwo0ePZpzo0tNBMeXGjTnKHq3g2Crg97p2IJzRH9qPE
 LINcZigUaUtHlLVEE2F50k7UN+nNWSqjl1PqDpfbKqaN2TZbY7tCPfILLUhNoFqzDpVuhKyRPxX
 wDUMl/38DXObnNnvjN6jpx7C+LIlwRsZMw2iu8fTDs3BinPYTQz5+au+Wmox8OJsNQ+moZIg3o3
 rOqN+mqvwnNJX5Kr42oebDN+qql5l0UEb/ujdxo3DXRi5GwbEr55phErVGmjcPbTW75o=
X-Received: by 2002:a53:ac90:0:b0:679:a4a5:10c1 with SMTP id
 956f58d0204a3-67df44234a8mr12229608d50.22.1796133065539; Tue, 01 Dec 2026
 05:51:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:50:54 +0800
X-Gm-Features: Aa3M54okC5XigN4qActh97sCCljb2YVkqztmKqIVvmjX7kNpLNienEUW98Lzouk
Message-ID: <CAEUhbmW_ndhUY-RdN=Hu5_vZtzsTk25gXkZ1DUNzYFnvkP=Oyw@mail.gmail.com>
Subject: Re: [PATCH 11/11] hw/usb/pc87560-ohci: Convert to Resettable interface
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

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ohci_reset_pci_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/pc87560-ohci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

