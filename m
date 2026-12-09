Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF35606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=f2kK/L5y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=QSwj6iPhx6J/ewXPsnlBiOTEQt1rb7dXj4kMxO6bd1U=; b=f2kK/L5yVhgcMyxT7hTB79
	tzp/yWw7EXFVOO+FZvabyK9AAf1NaYBThBBNpG9YIXCTfZltSvnFapNwMSgVgq/3OtBJxhKVI7pfV
	cxEYFfyEQOmKL/LUGD4HFI+AjosPy841yfy2RbzDH/Cs5/Qxyah6PiesNmewUvEVF/aU+LkrkuOkn
	xbNF2uoEK3/ycEwm/JWJrE7iGIewTMNg9V/ybj8Zlf8JQD6yUTBgTXhLzbAHt8jkaWM/Y2LE1L6b8
	dluNQqFukG9m92/TTfNa/ZHJOfOKqrZZsjYRS5mWHi5b5EZa+/knkWX3RWSN0IuNp4hn7kaLmt/pK
	mN4faeqYPzFA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMI3-0003mZ-0Q; Wed, 09 Dec 2026 13:21:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHy-0003i5-G8
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:14 -0500
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHw-0003nS-Rn
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:14 -0500
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so7714545e9.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840471; x=1797445271;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QSwj6iPhx6J/ewXPsnlBiOTEQt1rb7dXj4kMxO6bd1U=;
 b=OjJ4+fVQoOna1eEA9tw84RjTEMWQd/2dtBB7EVnK7as4OTbyoqaOcJjctblOlvEtQE
 Tw+rouDG1CGfxxpCWJL6DkuWC/z6JBtA/ZDaYLJBGtQJDvqj0q+222ywy1ISMp4tRTYE
 cEiYBLSUuBRY0GsKUgPRCdzeGb/LF1zcZpgn/JVm5+lyUBk0ZHXga7F2BPDjkZcMErAK
 mSYl0kQs6nePoolTcM0bWHZkzT6bVwOpdvuL4742UJL/FXsVT8jnAw6Ps9AeyNPxyuhz
 GBfFodtZDvjtxQGkkJvg41wXbpP/hX8XPA0/bKUuiA7JD5svefq+nke8mHhoqwmgubNN
 +YDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHZXSarbdtOrDyIDk33+mttM8OGoBq/qk11R10w8bZuISO61ZjcJGmIEzPucd6CHQUdUQ5LwsIBTQ==@nongnu.org
X-Gm-Message-State: APuU4Z85z5PcLQraDsqKZBustLclZX+dwjtBQKr3+JF89NK9i0VTWiIb
 mvUdPtvZ0nWfSpw790ydErf4xcoowuxjNjvEo13KMisw2MNhp94YcD3E
X-Gm-Gg: AZFdTZcgKOOE75hpEh7dq3cfmijz96+MSRaHJV4DWNj7wP1Q5V9CFLm0vm/CxEA7+H0
 wModxq9FwP4uZc37BljMqcH16Fv+wmc8X/TCfvHKlUmqPyHkGgVdNSvlcJxSs9JUVKNUrDwWpCA
 a/4u3Zi7bIoeEbqD471gjnr5IqmiDvCAdW69ZBRPW5VSPZzrzKrPL3vMvFT13rhyHnd5v+YNOxR
 zR+Xok7gys5goaNAyoRVn2E0DyCvYZMfH8tqaqGY7ltJC6S03Q7I8yT1SVK7N2LrJwndC0LvwL1
 pqiVq8WOIgplj8VNNH//aOFQUc/5eBUn/obc6GIvhJZU7g25Y9lRBwtCV7TJnhX9twFcV0kYdVJ
 rsJVYYACWc+vvE+jPqix4sP/dk25Z6PcoHHT/OLuB8Ond4VliLBqZkZQGk4DODTJHwddz58VzSo
 yFYnvRs3xBpOSilvFidyp/0lv9irMVNuqFkOhkh27mJZ5hcmBHbIafKOxL1bg1qALzJtkx5CExN
 dc+fc/5jxsyySKlmCGweXye5IvKtmkmDdY/v+lndFckQNKieEkX12otjqRfPhhFHkVetBi5KUCm
 Inu5yvrk1wY9xXeb1k/w8X58wk4RPRHCnaCOoL9OucM9I+o6MeRY02uhh9shigE=
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bc0ed3e106mr77511565e9.35.1796840471053; 
 Wed, 09 Dec 2026 10:21:11 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm7818082f8f.40.2026.12.09.10.21.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:10 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 12/27] hw/gpio/pca9552.c: remove has_led_support from
 PCA95xxClass
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534846000.40792.22@free.fr>
In-Reply-To: <20261208170322.2021845-13-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-13-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.51; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f51.google.com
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:09 +0000, Mark Cave-Ayland wrote:
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

nit: maybe add to the commit message body that has_led_support has been
replaced and is no longer used?

Emmanuel.

