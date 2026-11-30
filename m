Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E28606A337
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 11:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcH4ItUV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xXzPS-0004KJ-27; Mon, 30 Nov 2026 06:19:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzPP-0004JJ-NT
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 06:18:59 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzPN-0001B5-So
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 06:18:59 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso68670687b3.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 03:18:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037536; cv=none;
 d=google.com; s=arc-20260327;
 b=C/yZPDZFR96fSIkCPccknFWYNGdDV51B7l8bbikO/DiITlEHqyINjbCq/onyq1Vr9a
 gLz2Ay7OWUs1571kR253+HO6Y67RcaOgNqcw73ch/IL+bI65k9owcUmyVXA2HwWOk2UZ
 qug9BeCpBbvr9ZmV6RIGIkBO6jKvb9nucrn1YaRxNAB7IKIRtw70EeB/q/puzMrJ8R8g
 uKCTzVFbjjGrcN3kcjWvzKLzeIOQuNuQKFQCa3RNUHGGS5f0TnBMX/zfGV2DzETrUHwj
 1ry3DKvR6iJJInHBtO2IePsIGPjqfRhtAUOd8tLIMy4cUIrzHbu0RkxqHn9jH5ZoQe+/
 DoLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
 fh=+1TSqEwLZ7nwfCYV/KJNQ7b7ThEcuNyIzgmyZdrkKUM=;
 b=Jr6kAn7I+Rk1/TejVMP2EbnDiQj9a3cskhKOO8RbAvpXUu0xAZ3NfExPrhVOOHZV1R
 lqKJMnWykln1GCbqbRY5qzvJhkgkrihtJQHIGB5tei6U/5Tx8K6V3i0CX0NcauGBzqu4
 sxuKlyo2DIU4HmzaPYaJcpyae6lMVjGlMe7itK4yQ7b6tlSq5nGz8rZG7SRpq/jt5Hgg
 76859VZML3RXZm5UKsmrYk8VKzRnqubYYGo61DuOshCgDfTXGldjC3eQjsgKrE+v7dvn
 jdHnr9pe9NWwJQqm9SS/UyIC6RDWVkMwSLjNj1JvFPzqfamLdGeFuZW4ZboSw4DMaH7I
 Kfmg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037536; x=1796642336; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
 b=gcH4ItUVWrWwfH+4zrgUNmA1ILi57IdyvyVGQSdesGiV23kRgrfRvpRC5im+n5AhtQ
 wu+EQyGPEYuRKdi9pKQyyn/nbvS8gNJCqRJfnmwLQblXgzWKpBCBmNy0IshuKcf1A59X
 zjjIpyPHua5BevFmv47ZrEOFOzbEBUD0kAOXIzYi1UwIvZ6Gt/eGY+ikiL+nsO8aH2Sm
 7TmumXvX+hzzEwgzX+2h2nLTDCeEc6JdrOJmIISGxM7142+DbdgNmkXeeTdQcUi7ABp2
 +hd0G6TNxoEaR7NshJE5qI/bD2p1ZEOqskrjXTzdBrq3y82ChU1iZfhFPt8voICaYHek
 6+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037536; x=1796642336;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
 b=BdzG1GEmfSWc95TXqGhLHxHVIsWyCNLOLMf5DZdf59gFVUeCHWU+v/lECT8egx1G0V
 RNSvs9Awy1yAtkP6Zfxni7kgtA2nk0cTX3v51hzNdO5SaejPw7q8VRlvbMDmPha2Oi5k
 Inntv3WH05LYsIg+CQ7dpjaHVo8VeK71O7oE3jBRAxsBxI5jYRSsaEFfGS48kBBdybcE
 hmljgIJQBcvuP4OcbFJ06m7pwLIe3I0zWgBJNx6V1VsM9phYyGGCMsxmMBZvZzERjEof
 GzAkDui5sj0ax2pb2w/0TXP7TRRwZfrFSsFbOv/y5q/Y25vWJ47TrUjkTFOvYHgf+/Pk
 GcrA==
X-Forwarded-Encrypted: i=1;
 AL+hErFnBDaLhWeRu1sZMfMtSOP/0XwHtBPrYiVN/ii/xBROYTYmhMio5yVasAj/9QxEcqLX2ZIR4rjxjg==@nongnu.org
X-Gm-Message-State: APuU4Z/jPhSXrkikJjcuaDuZoO6x+KSgKG9NcdmGSkvRvOkkNvsWBS1z
 yQPASY4AVy08eL0lxeWNb/cYU4k9lAfD/d/0QmWnztZJU1+cRZPeQsNMzJXoprmxLqmKX7GyOEI
 f0ny2WAUNCHGk9CS9eYYRACq5gZsIL90=
X-Gm-Gg: AZFdTZdAOoMWuGnV/nzIL9HLpge2mqVOvDQj2sF8SD76y1tfbNyGdxatLG7dglhlAOc
 NEigyd4GixagwKCPQgRftqbrH235vf5g/lTFufEmzj//1s8b4ouG0RmzwnMq9noRAiPlK6dWc3N
 JlhPr6IwaCBEjXXne+N/RC9cYWbIksaTnSmIjbfBrySFrgBCan6OkjYE32f6rfO25JJcwiSHwO6
 +dyM1w2o8dTfB4XN6hnvFgyvPqLOtJAqjkI4jCYYHC9RaMUNTSza7BmsvuJbPd+hCwLATxzlx5L
 CKCTSzoAmPVAHlBZ265LLX8Ze3ZcT1y8focYbjJNytDiMDv8UPiuLqKueKubkPbPbh5dtkh1ArY
 s3bkW/qAn6NKaVgEhoyEY0xFoBnTZ1dD+yl5zdlyFlxtI48bYJiJZAKrQ1i1m5UGbuZM=
X-Received: by 2002:a05:690c:370a:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b52032cae7mr111479037b3.1.1796037536318; Mon, 30 Nov 2026
 03:18:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <e5b4867a457e5e2adaf17ea82781b13fce5d3489.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <e5b4867a457e5e2adaf17ea82781b13fce5d3489.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 19:18:45 +0800
X-Gm-Features: Aa3M54pU-JzQMRZWqJnaB-3T8QgG8m3jqibEdYowcdJQZsGUmTUxdxhHJpQBIMo
Message-ID: <CAEUhbmWfearOFhrBp5EG6bkccmx-tqXoTgjZ5GLJGB7opw_nUA@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] hw/char/dw8250: implement the UART status
 register
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
 kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112d.google.com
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> The Rock 5B machine runs a vendor U-Boot and Linux that read the UART
> status register to check the transmitter and FIFO state. Implement the
> register.

Worth mentioning the reason why moving some macros from serial.c to serial.=
h

>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c         | 35 +++++++++++++++++++++++++++++++++++
>  hw/char/serial.c         | 21 ---------------------
>  include/hw/char/serial.h | 25 +++++++++++++++++++++++++
>  3 files changed, 60 insertions(+), 21 deletions(-)
>
> diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
> index 50baeae62c..80ace7f7a7 100644
> --- a/hw/char/dw8250.c
> +++ b/hw/char/dw8250.c
> @@ -6,6 +6,7 @@
>   */
>
>  #include "qemu/osdep.h"
> +#include "qemu/bitops.h"
>  #include "qemu/log.h"
>  #include "qapi/error.h"
>  #include "hw/char/dw8250.h"
> @@ -14,20 +15,54 @@
>
>  #define DW_UART_REGION_SIZE 0x100
>
> +#define DW_UART_USR   (0x7C >> 2) /* UART Status Register */
>  #define DW_UART_RE_EN (0xB4 >> 2) /* Receiver Output Enable Register */
>  #define DW_UART_DLF   (0xC0 >> 2) /* Divisor Latch Fraction Register */
>  #define DW_UART_CPR   (0xF4 >> 2) /* Component Parameter Register */
>  #define DW_UART_UCV   (0xF8 >> 2) /* UART Component Version */
>  #define DW_UART_CTR   (0xFC >> 2) /* Component Type Register */
>
> +/* UART Status Register bits */
> +#define DW_UART_USR_BUSY BIT(0) /* UART busy */
> +#define DW_UART_USR_TFNF BIT(1) /* Transmit FIFO not full */
> +#define DW_UART_USR_TFE  BIT(2) /* Transmit FIFO empty */
> +#define DW_UART_USR_RFNE BIT(3) /* Receive FIFO not empty */
> +#define DW_UART_USR_RFF  BIT(4) /* Receive FIFO full */
> +
>  #define DW_UART_UCV_VALUE 0x3332332A /* "323*" -> v3.23a */
>  #define DW_UART_CTR_VALUE 0x44570110 /* "DW" */
>
>  static uint64_t dw8250_ext_read(void *opaque, hwaddr addr, unsigned int =
size)
>  {
>      DW8250State *s =3D opaque;
> +    SerialState *serial =3D &s->serial_mm.serial;
>
>      switch (addr >> s->regshift) {
> +    case DW_UART_USR: {
> +        bool fifo_enabled =3D serial->fcr & UART_FCR_FE;
> +        bool thr_empty =3D serial->lsr & UART_LSR_THRE;
> +        bool tx_idle =3D serial->lsr & UART_LSR_TEMT;
> +        bool rx_ready =3D serial->lsr & UART_LSR_DR;
> +        bool tx_empty;
> +        bool tx_full;
> +        bool rx_full;
> +
> +        if (fifo_enabled) {
> +            tx_empty =3D fifo8_is_empty(&serial->xmit_fifo);
> +            tx_full =3D fifo8_is_full(&serial->xmit_fifo);
> +            rx_full =3D fifo8_is_full(&serial->recv_fifo);
> +        } else {
> +            tx_empty =3D thr_empty;
> +            tx_full =3D !thr_empty;
> +            rx_full =3D rx_ready;
> +        }
> +
> +        return (!tx_idle ? DW_UART_USR_BUSY : 0) |
> +               (!tx_full ? DW_UART_USR_TFNF : 0) |
> +               (tx_empty ? DW_UART_USR_TFE : 0) |
> +               (rx_ready ? DW_UART_USR_RFNE : 0) |
> +               (rx_full ? DW_UART_USR_RFF : 0);
> +    }
>      case DW_UART_UCV:
>          return DW_UART_UCV_VALUE;
>      case DW_UART_CPR:
> diff --git a/hw/char/serial.c b/hw/char/serial.c
> index fefd2cf9fc..0a9821945c 100644
> --- a/hw/char/serial.c
> +++ b/hw/char/serial.c
> @@ -84,27 +84,6 @@
>  #define UART_MSR_DCTS       0x01    /* Delta CTS */
>  #define UART_MSR_ANY_DELTA  0x0F    /* Any of the delta bits! */
>
> -#define UART_LSR_TEMT       0x40    /* Transmitter empty */
> -#define UART_LSR_THRE       0x20    /* Transmit-hold-register empty */
> -#define UART_LSR_BI         0x10    /* Break interrupt indicator */
> -#define UART_LSR_FE         0x08    /* Frame error indicator */
> -#define UART_LSR_PE         0x04    /* Parity error indicator */
> -#define UART_LSR_OE         0x02    /* Overrun error indicator */
> -#define UART_LSR_DR         0x01    /* Receiver data ready */
> -#define UART_LSR_INT_ANY    0x1E    /* Any of the lsr-interrupt-triggeri=
ng status bits */
> -
> -/* Interrupt trigger levels. The byte-counts are for 16550A - in newer U=
ARTs the byte-count for each ITL is higher. */
> -
> -#define UART_FCR_ITL_1      0x00 /* 1 byte ITL */
> -#define UART_FCR_ITL_2      0x40 /* 4 bytes ITL */
> -#define UART_FCR_ITL_3      0x80 /* 8 bytes ITL */
> -#define UART_FCR_ITL_4      0xC0 /* 14 bytes ITL */
> -
> -#define UART_FCR_DMS        0x08    /* DMA Mode Select */
> -#define UART_FCR_XFR        0x04    /* XMIT Fifo Reset */
> -#define UART_FCR_RFR        0x02    /* RCVR Fifo Reset */
> -#define UART_FCR_FE         0x01    /* FIFO Enable */
> -
>  #define MAX_XMIT_RETRY      4
>
>  static void serial_receive1(void *opaque, const uint8_t *buf, int size);
> diff --git a/include/hw/char/serial.h b/include/hw/char/serial.h
> index ea82ffac47..6bb6dad980 100644
> --- a/include/hw/char/serial.h
> +++ b/include/hw/char/serial.h
> @@ -34,6 +34,31 @@
>
>  #define UART_FIFO_LENGTH    16      /* 16550A Fifo Length */
>
> +#define UART_LSR_TEMT       0x40    /* Transmitter empty */
> +#define UART_LSR_THRE       0x20    /* Transmit-hold-register empty */
> +#define UART_LSR_BI         0x10    /* Break interrupt indicator */
> +#define UART_LSR_FE         0x08    /* Frame error indicator */
> +#define UART_LSR_PE         0x04    /* Parity error indicator */
> +#define UART_LSR_OE         0x02    /* Overrun error indicator */
> +#define UART_LSR_DR         0x01    /* Receiver data ready */
> +/* Any of the lsr-interrupt-triggering status bits */
> +#define UART_LSR_INT_ANY    0x1E
> +
> +/*
> + * Interrupt trigger levels. The byte-counts are for 16550A - in newer U=
ARTs
> + * the byte-count for each ITL is higher.
> + */
> +
> +#define UART_FCR_ITL_1      0x00 /* 1 byte ITL */
> +#define UART_FCR_ITL_2      0x40 /* 4 bytes ITL */
> +#define UART_FCR_ITL_3      0x80 /* 8 bytes ITL */
> +#define UART_FCR_ITL_4      0xC0 /* 14 bytes ITL */

nits: please make the /* */ block indentation aligned with other 2 blocks

> +
> +#define UART_FCR_DMS        0x08    /* DMA Mode Select */
> +#define UART_FCR_XFR        0x04    /* XMIT Fifo Reset */
> +#define UART_FCR_RFR        0x02    /* RCVR Fifo Reset */
> +#define UART_FCR_FE         0x01    /* FIFO Enable */
> +
>  struct SerialState {
>      DeviceState parent;
>
> --

With above fixed,
Reviewed-by: Bin Meng <bin.meng@processmission.com>

