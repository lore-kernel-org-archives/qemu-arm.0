Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD8E606A333
	for <qemu-arm@archiver.kernel.org>; Tue,  8 Dec 2026 16:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gOyh2k2P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xayTC-000477-EF; Tue, 08 Dec 2026 11:55:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xayT8-00045G-7d
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 11:55:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xayT6-0002VI-Jy
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 11:55:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796748907;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3QTQ1rZo8LcSzdahbBngKql91D7EPfDJLA3v9YYTmeo=;
 b=gOyh2k2P7AjLnt01uRRWjZPcYLco+2lrJrUvibOM8kdYWE0NRO5SXwQzSKpHxAdPitpC6+
 54aPcDOeE/v27yoWsHqBY3sEB1j1y+9HX7kNIzwsNlz/T9sucGVNfpF5VsD/uX3S0JacoP
 j4nS1T/i7ZpVOHxeu7m3HOwT8I27xjA=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-687-5oeHbeNSNJ2XuQrE3nKFHg-1; Tue, 8 Dec 2026 16:55:04 +0000
X-MC-Unique: 5oeHbeNSNJ2XuQrE3nKFHg-1
X-Mimecast-MFC-AGG-ID: 5oeHbeNSNJ2XuQrE3nKFHg_1796748903
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4cb2e59c263so29983f8f.1
 for <qemu-arm@nongnu.org>; Tue, 08 Dec 2026 08:55:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796748903; x=1797353703;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3QTQ1rZo8LcSzdahbBngKql91D7EPfDJLA3v9YYTmeo=;
 b=xLh/+HuUi26XuurlYyZJ/LMTPblRM0KbDw6UtKXcuYEYBNrlfRl/Ua5MFkltF6np0a
 0R1nHN9FUE1RXxbqhURJmRJbu8fD8M1wNXso1hZIDY3nfgC2Tf6JO/1+ixoPzE6C/ZM4
 DrWqLa4dKNXgP4FtQmN1nvEpW2Ropi5NhvrcqNjUaDgA24l3vFagVZ4wLoSvWrKQBIL0
 5c/leZQ+Vj8HpPeM+jdH3gzPrA3cJiWs9gWyNiw2le6/By7yfG5vdz89RIzHyKqFVzxJ
 f+jmd4glN6n88FiJf08Jd2dXvvIHcX/g34vzuAmOv1CTgEywIktBqdpp9j8Tam4vlx/Q
 73hQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEhHwksMoi7XpA+m7/odQThiUo9dB5KpHiy1k0nPH0jkPQDiYDdChuvS3MjoamXcV+x2nYBjmz7Pg==@nongnu.org
X-Gm-Message-State: APuU4Z8HIe12YcTiCOi/qmqJJwI3IyZKA2Wt/XEkoStc6pFDsLG7aJMt
 cBaxP6+0ffnVgsCb1jnR27baayK3bg5Y7Wo16SCWinlYkM1HlFJydGF7fmATaLU5jUmtSU7DShi
 pWjPXeWiQubk86oEQIa+ofG6FjxpvHbvny8ly93ZEi+viEGbE6nazHA==
X-Gm-Gg: AZFdTZecd8VvnM1D5NeBdS9jvRGJpyBLYXWLwztUfTjnde3yscHrg9MjP+nyaoPXwVm
 QhXsbleEaE7vy7a0OG7EWCvRugDbl0WS/pfk76IZwzSU1E9plEhBaT4wf/KBhfBAtM/zePs6hUZ
 sFH83Q3/0nNVBdbqyh8mM+WHhSLAi7P6p7I8aDpwy1Mmef4DVypcPWX3xQMZUwaQFzebG3RKhsx
 5yXB535ssCwcHwUuwW4jQ1MdskEXGTAPRZEbjb+blm8+XUnQjhj13DDFmOKdhD2tHyqH+eMCVqX
 PCZ/N+xn5oiZbGuJXKJeYASof4ldBtaDxr3mWS81ISa89+jZEiqvu3H6GCPW8dqeraOA05ISYAc
 hyKmrUofBajyLTryor8AKC4C0+foZdsXGUI70u/l01njyHqof1r8ttMqW48hVpo1MqdFmHcwUsM
 iuU+SuH3Gxuu3rTx4=
X-Received: by 2002:a05:600c:a55:b0:4bb:e5d9:d42 with SMTP id
 5b1f17b1804b1-4bbeb91f3e1mr299785345e9.35.1796748902773; 
 Tue, 08 Dec 2026 08:55:02 -0800 (PST)
X-Received: by 2002:a05:600c:a55:b0:4bb:e5d9:d42 with SMTP id
 5b1f17b1804b1-4bbeb91f3e1mr299785015e9.35.1796748902490; 
 Tue, 08 Dec 2026 08:55:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c4d1bcsm86803545e9.11.2026.12.08.08.55.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:55:02 -0800 (PST)
Message-ID: <5a2eae3a-5bb2-4783-97ea-52a9d4df5e6c@redhat.com>
Date: Tue, 8 Dec 2026 17:55:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 22/35] hw/arm/smmuv3: Ignore CR2 writes while the SMMU
 is enabled
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161927.3647758-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161927.3647758-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LAcuUif6Cim47hIPjiAbe1x0ftU_IcVeqKEjtCRGCJA_1796748903
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:19 PM, Tao Tang wrote:
> CR2 writes currently update the register even when the SMMU is enabled.
> Ignore these writes after SMMUEN has been updated to one.
you may mention this behavior is mandated SMMUv3.2 onwards> 
> The model acknowledges SMMUEN synchronously, so checking the selected
> bank's enable state is sufficient. Retain writes while it is disabled.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  hw/arm/smmuv3.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 144993243eb..bd680375b1b 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1797,7 +1797,10 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          bank->cr[1] = data;
>          break;
>      case A_CR2:
> -        bank->cr[2] = data;
> +        if (!smmu_enabled(s, reg_sec_sid)) {
> +            /* SMMUEN is acknowledged synchronously in this model. */
> +            bank->cr[2] = data;
> +        }
>          break;
>      case A_IRQ_CTRL:
>          bank->irq_ctrl = data;


