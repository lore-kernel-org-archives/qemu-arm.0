Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984A2606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=RDpfOZLL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=0Pw2b7BMOSbTiTjbRsecVQXSjCJ/Hc4l8VDF1Wtr5uk=; b=RDpfOZLLdkD/Jit70wdECS
	eDVNj92S5r9gyq9v9Yd0tk0mU9Kt8dpOJt6z8+sxjXiR/HMlSggWDy3TmkyYxWJvGWQ04YBKPmgHp
	+DcTOwOq5uNTq2rgkcUIQ2f7+T/ixTFk7FZGfowsnYSEpaFOHOFI33AgllEwWEAyFCEZDXIjjCJWv
	DPjU+hU7jfXG196gwEiOL8QNu2baUMjVxI9WjurIlLMVTWNOmPIMQoNc2bv/Rsnzq9vRaFxZq3xDC
	g4yV51ro/IExNj0gQLO3/lp1zNBhNtQcRMBOJxKNNRtZiNCfJ/PTAK3AHv7x9W1LrOiJAHlEihJvD
	5cFETHsQSg1Q==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMIQ-0003uQ-4y; Wed, 09 Dec 2026 13:21:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI3-0003mx-GC
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:19 -0500
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI1-00045V-4N
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:19 -0500
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1054317f8f.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840475; x=1797445275;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0Pw2b7BMOSbTiTjbRsecVQXSjCJ/Hc4l8VDF1Wtr5uk=;
 b=GyLm8xuElsCXC2DzQBUI/oO73GSM6HPthUXlo39zzuWmksVxpd6rGVAXEdX1C/zgaH
 TFOdFAVP0/47zR2paisACczEdqb3S2KI/DlKG+Srk5rvSiNj9ZdumI8503ytHj03Vbe6
 avvdtyBM+8+x8tte4dpQDcF/nA1DPo0au0orx5AANs1S7OVdp6yNJwcBGmH+uO0vP8Q3
 sTNfF4Fgcv9JLQn7W99/qC+MFDr4DL7U4W6Dwq6rVbqKXX4iaZekySU/7yJoF5GaH7+J
 2UB5biGfabUhRRh3Qayqgup4nh1Y1vt7Z+1wa0M9gYuHGYl1BUaF+07nFXWZuedkmssU
 LP7g==
X-Forwarded-Encrypted: i=1;
 AL+hErE5wb1NmVMyzF7KbaHsvI9CR0xkoh2JFDLr3kuqPm6sHf8IKytWuz/8+niIMTFIipN4T8QxQTP6Zw==@nongnu.org
X-Gm-Message-State: AB4q+uHGIQYWknITG5+y1x4v8Dmptt595z69wFQDrQuf4HgtFJIyREHY
 PBnv6xcU90zrEy87tlzJ6BJOvUZdeKrTWA9FnBD+RpX16RAq6cSSOSG7
X-Gm-Gg: AZFdTZf43zGvgw+XAMLKqXfD3QFB0BsOzUc+wNClVgfgI6v/UT+pPlDtVlghG2W3MWP
 GPq15q2UqgdHI/G8IE0AOhlejGPlLKB4H9NtecwifVWgETW5JAyvVSgrMG4kpnbToDn0KOnoSYK
 jpva1py2Uw1qhwUFlCYVHTGecIIqXADzirHaTC7Uz2iD8S6XBrfLO19E7gMSN84LlmJEKVfl28/
 RpU/IPJwK19evaBCsIzy79SOLDiqEBOeGmFUIVI2VC7JsGmUdgFJlHLAkB32B/XEwZrIE5NRCkb
 A2NmQ0yAHGVCdDar0Yl1fM1/J5M35MB8IEUyOoFYlR42nVYIPHdNYo8rG7zlIw/+ANrVAxj7B07
 52wQ422ff4xC1NGdxf0ZS6i60SIZYuO+pHCQPV4a7otixjhNUglCPB5TrIupMc5Lftli1gQ5jnM
 M1LzlJLNbR0ptrbwuUNpKU57KLTahqlTIsuiHEq2kENdi+yUoaicKUUYT8DzyHTi0R8oSFZWMBZ
 xyL5iKHbruPu0eCc9YI9/22phudq8OleFK8MqhoZWvXQ5FyPnPVwrVgsn3EV3HyYR88xRjIA4wG
 CzXG/zGJnOyORRob4JFZj92gFMnfK8Ur0mRbWhN9RD6szF1Oi5GHBcP0W5d9bms=
X-Received: by 2002:adf:e006:0:20b0:490:6fbc:9457 with SMTP id
 ffacd0b85a97d-4e0495f63eamr4788978f8f.41.1796840475108; 
 Wed, 09 Dec 2026 10:21:15 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f151fsm7915818f8f.39.2026.12.09.10.21.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:14 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 22/27] hw/gpio/pca9552.c: rename PCA9552_LED_ prefix
 constants to PCA95XX_LED_
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535552000.40792.26@free.fr>
In-Reply-To: <20261208170322.2021845-23-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-23-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.44; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f44.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via <qemu-arm@nongnu.org>
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:19 +0000, Mark Cave-Ayland wrote:
> This more accurately reflects that they can be used by other members of the
> PCA95XX family.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 378eff1a72..7a0de62734 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -64,10 +64,10 @@ struct PCA95xxClass {
>   * Note:  The LED_ON and LED_OFF configuration values for the PCA955X
>   *        chips are the reverse of the PCA953X family of chips.
>   */
> -#define PCA9552_LED_ON   0x0
> -#define PCA9552_LED_OFF  0x1
> -#define PCA9552_LED_PWM0 0x2
> -#define PCA9552_LED_PWM1 0x3
> +#define PCA95XX_LED_ON   0x0
> +#define PCA95XX_LED_OFF  0x1
> +#define PCA95XX_LED_PWM0 0x2
> +#define PCA95XX_LED_PWM1 0x3

Aren't LED & PWM support PCA9552-specific features? Do we really want to
rename them as generic constants?

Emmanuel.

