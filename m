Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC84606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 21:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ia7aIxoi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdDQ1-00023N-QG; Mon, 14 Dec 2026 16:17:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdDPq-0001yQ-Ve
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 16:17:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdDPp-0003sY-1z
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 16:17:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797283019;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FiNPyEpsKOYb5pRu5Ob3cDKgF1wSeOrWMvzEnTbb7GI=;
 b=Ia7aIxoiu7AiIh5IiGAJw+GnqR2P0yhEwo4BwQ+R981HnpvIGrOef/uyaRNVSyyA22KtRr
 pr89TEZoazf/9kkXi50B2oe7ZLNKbBa8c1yJ7APvx0ahfkJ8AlFXhnd/jNsHZ66zsidvk/
 b1mxtWuGBzmOHFkPZopCwe3N3FJobxY=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-G2rHGi7fNxGAIL2XEpF87g-1; Mon, 14 Dec 2026 21:16:58 +0000
X-MC-Unique: G2rHGi7fNxGAIL2XEpF87g-1
X-Mimecast-MFC-AGG-ID: G2rHGi7fNxGAIL2XEpF87g_1797283017
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso54941c88.1
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 13:16:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797283017; x=1797887817;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FiNPyEpsKOYb5pRu5Ob3cDKgF1wSeOrWMvzEnTbb7GI=;
 b=s35mVCo7fIkvw8Ucbi/Z/y5NTQiD+H7rqXGJ98OCLjf4gcxSB0a5hnK9vspUTKXAaI
 mHN4ARwq+4GQAZjLHqpRs8AMWQPBA3CPPAlxvRZ71fDcGeuDU2inrmrUW8URz8q/y8lw
 R+d/gb48HXigbU9WWPFyhMuGb8u9GIm2Juu7BB4j4iQ4b0+PAYA/bqfhIol3PyBndnv/
 dZIm37A6b+FQJtcgI2bFw4rxm1aTxMwtWYipX+FVDU4msV2w0o3/lTIjfGBDKfb7pxuY
 csyJgsHKNtuRDNTP3PScy2N2kmzYNHl39c2awDADX1nfssJKpodDCJm8k2GwuKXITzfi
 ZVaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFGqbGHkPuYH2ZffNT5xmIJAt3IemoAEpFgbyvLRTar1PjoS6eBz7QUKtbcz4VhitdQcMjyWEkI8g==@nongnu.org
X-Gm-Message-State: APuU4Z/0kNnWiWVJbNUGr6cxsOvZEq38pwj1kxNnntw7uM35DTZSz6X0
 hUjlwP89ovjWqgcH2o26zBkdseU4TrEiukJNlAqb2K2WpZ2qBJgwBAiZC/iBSlczoBuENA6OU3R
 SNqHM0UhiFb5QAxVubUgxGjO4PXxICTfozYx28SqJEvKn0K5B2tWTjQ==
X-Gm-Gg: AZFdTZcsKcfxIpeLmDF4+e/Ctv1sfZHy0JePDlgVpz/cZKLkKanisqX2mdDYEDrNe7R
 mzXoAs0JRBipgpIpN1BO2f7k/2CpLhhzLq2lpiaL7s0K75kLzJurneKMH5fjqf1O1wyK1AGbsj0
 evvYCgz/YU+iSsYZDIFi8PGIdAGAAFaQAcJjhjboMksjjlBlIu8Z+cpakCG+/4SlT21zp0hg3M+
 TDGZUCr+wX/iO9Gbv/onQsyYx2CNzzHP4zfm5WBven9NunQkQegX5oGCb951S3knlwljOQwQnjX
 pQ2Ll6Ix5h6b9RDFaJj+L7UZmyWu+CDsY+XyjczdQ5HE/8d11f19WHn1/rDCa97wwyZUHz+quYp
 qle3BUz8+djrBkCYNFfCvanWikxxhWKkBKomZLkJxFtdW
X-Received: by 2002:a05:7022:286:10b0:1b5:4401:9d69 with SMTP id
 a92af1059eb24-1b6252bb8famr5028156c88.25.1797283016646; 
 Mon, 14 Dec 2026 13:16:56 -0800 (PST)
X-Received: by 2002:a05:7022:286:10b0:1b5:4401:9d69 with SMTP id
 a92af1059eb24-1b6252bb8famr5028136c88.25.1797283016121; 
 Mon, 14 Dec 2026 13:16:56 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6221374e9sm26603866c88.8.2026.12.14.13.16.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:16:55 -0800 (PST)
Date: Mon, 14 Dec 2026 16:16:53 -0500
From: Peter Xu <peterx@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,
 qemu-ppc@nongnu.org, qemu-arm@nongnu.org, Fabiano Rosas <farosas@suse.de>
Subject: Re: [PATCH] migration: Ensure VMStateField compound literals are const
Message-ID: <ayBcxXxBxrZv2mF2@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261120172902.63398-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261120172902.63398-1-philmd@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TQZFnAZKTjXFqyX-kpRvRTXit04g81dWMfuM7lhAiKA_1797283017
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 06:29:02PM +0100, Philippe Mathieu-Daudé wrote:
> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index e7514a4a9f51..d7503357c861 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.pl
> @@ -3409,6 +3409,12 @@ sub process {
>  				$herecurr);
>  		}

Just noticed this doesn't apply anymore, needs a repost.

>  
> +# check for non-const VMStateField[] compound literals in .fields initializers
> +		if ($line =~ /\bfields\s*=\s*\((?!const\b)VMStateField\[\]\)/) {

                                               ^
                                               could add \s*?

> +			ERROR("VMStateField[] compound literal should be const\n" .
> +				$herecurr);
> +		}
> +
>  # format strings checks
>  		my $string;
>  		while ($line =~ /(?:^|")([X\t]*)(?:"|$)/g) {
> -- 
> 2.55.0
> 

-- 
Peter Xu

