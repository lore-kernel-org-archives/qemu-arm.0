Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6DF606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ygI8HpaQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYmSu-0000ON-VQ; Wed, 02 Dec 2026 10:41:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYmSr-0000Nb-C3
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 10:41:49 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYmSp-0003L0-8v
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 10:41:48 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so70583165e9.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 07:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796226105; x=1796830905; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Yj6BktGPow1YqOUN09OuuRoee8z+9KdVmwoCT72AsuY=;
 b=ygI8HpaQfo7R696MBVy+rAEM03GT1/2VL00csQhM6h2QBSQvo6tE5app200SlH7/zB
 Y2i32l6diIYvThqigmSwvYO8BgkcTePLxChh0CA+Uxf/OsZWsX7adTLNbwBOjYq9r+PI
 9/BGR4V3mwppHzHaTgcmEVpja34JWpPFS6dq6hIsaLa6h0hodVdX38Ss8/MPKhaKFf1u
 ZOV3zAY91VgO0CW6BctZq3MeQlZWdjcsO7tLispneVBqY4zkzbNl+2cgT5+LyI5ya3si
 OKxdyMdICtiGvLFaNADHfuyxtk5IwC9ebAl1iZ6cQCZ7Z3m5epk/QmrBQ/jQFmkz3OvV
 ceNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796226105; x=1796830905;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yj6BktGPow1YqOUN09OuuRoee8z+9KdVmwoCT72AsuY=;
 b=Rqb9iZQYK4RTdxOv8sTgZuktBYYDGSTX/OjW/kjsYZyMZ5Uy4VLS/WzxnN8D4MA701
 w7b9mIoUePQF/TWvkbaMo3FZjdrEdPdPnE6xQKTTIkdMRvNWw5oNM/nCNn8syVE6hkPO
 96xE8FweqQJ0EcEc2cfAly+op7vwCuXrbrVVWKIR91yh/7qLFptx48+ZpxM5A++n1oq+
 GEPW6RXxuhOTuCfLQeCasFLEkA1bAhFIZgQaVrjQgRU+stjY67x3SseXLsFs/OIwJ+qy
 vt0Y9OAgPhMNYU+qeSSyrwV3LNz+UQt2J/3mW4mE239/qlNxs2HHpJcHawT394SNnq01
 hOow==
X-Forwarded-Encrypted: i=1;
 AL+hErHRGkHnsr1vAbICGL48gm1F3n++bwTyaUeVeX0fMdndGLXx7I1Kxem1wdNn9bi/Su8CNoZo7fZplQ==@nongnu.org
X-Gm-Message-State: APuU4Z948eSMb7v2wOxPZUBGtzOiFgAFvJGqojUbG7XpNj12+L3VssR7
 2FNEkcCaULfManJlsnVh3WkfPh2sXOiTn4AllfoMZlfu+iZv1Qg2PE9DtcL7lOjB0W0=
X-Gm-Gg: AZFdTZdyzvoy0y0cvEJKtgftsJh+Jm/vV4U8ln6rYrKUZ62ViNf2JdLc83dnBiR5J/1
 0s4xwmz9ax0ESvSEiQ6jfIdFP6cq4oW7AP7fVqruqe/72lnQsVE1lqRx/0b23ZJgw4anhe0YWSb
 aIO5eRkIqS6H+4kKAeuKAPT0nDho6viSfk/4FCVoPG3KDWcxhG7YCTZXDHzRvESaoSIpa80kLfA
 9QIJICw/nFagMbKpgGi9BfKOSpEi5rvx+ueITiFh4a4DhPHUGne1opQgJVrZoINq4dMBMtK3R40
 ZQnXTD3cL0dwgC+dkWCEdxj/tFiHYWkUiXb4jRoYhmpOR+6039IiEivvtdvZ+d1crnh3U832XWm
 lc+bZjYtlaT6u/dNRMpqikg3Nbv0t2O6X2w41HDbRR76MwTVqrPiq0/B/3Z2zCEgbwEydnbTV6u
 k6rZn9zOn8A4tMuBiyC+wXa721f+wlVV0C7wKPUQNKLXQaNzszxlheAQpYeneMUbhgVLnZREnJY
 +hVMNPvHj6pPkPq7orslwjcGgIQz/dOUstsH68zHeILoKKgGIWnuTXRTISb30Z8yLYYberJ7Tp7
 0Iar/J8avzdtBX1mdJ7GArF8dzM0LQ==
X-Received: by 2002:a05:600c:4e0b:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bb8881ae90mr831539835e9.32.1796226105422; 
 Wed, 02 Dec 2026 07:41:45 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm89707514f8f.24.2026.12.02.07.41.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:41:43 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 1ED395F9CE;
 Wed, 02 Dec 2026 15:41:42 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  Niek Linnenbank
 <nieklinnenbank@gmail.com>,  Peter Maydell <peter.maydell@linaro.org>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,  Brian
 Cain <brian.cain@oss.qualcomm.com>,  Strahinja Jankovic
 <strahinja.p.jankovic@gmail.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>
Subject: Re: [PATCH for 11.2] tests/functional: update to newer sunxi
 kernels again
In-Reply-To: <20261201120644.2591936-1-berrange@redhat.com> ("Daniel P.
 =?utf-8?Q?Berrang=C3=A9=22's?= message of "Tue, 1 Dec 2026 12:06:44 +0000")
References: <20261201120644.2591936-1-berrange@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Wed, 02 Dec 2026 15:41:42 +0000
Message-ID: <87tskv1yh5.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> The recent update to 6.6.44 kernels did not survive long, before
> armbian purged that version from their download site.
>
> Update to the newer 6.18.65 version that is the newest version
> published which has 'linux-image-current' kernels for sunxi.
>
> The newer kernels do not detect a gmac device, possibly due to
> the driver being disabled.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
Tested-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

