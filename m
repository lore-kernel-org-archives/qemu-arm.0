Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7517606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 16:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr+HmTKr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdVYf-0006pO-Om; Tue, 15 Dec 2026 11:39:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYa-0006nn-3e
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:16 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYY-0007x4-Nh
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:15 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38a456f1491so2211682eec.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 08:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352753; x=1797957553; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=Vr+HmTKroAeuJA3aX2Wl1f7YKBC95+02Cchmh3uG7KvuhGP0tFC/8kvk5FAHhF4hVt
 O6YN1J5OYYEb4ObSOtnrmLCIqJ/TuR3ENt8tZNsOq3Yc1uIBlLQDgZhb8kWH8ob99Aoe
 VCv3KLQVshHtEr0c7gQ679uwcD1rmkvBYPlTIsP4Fy009UlzA3KnKU9eQ7l7vw/qXoD8
 DCDP4xj3a9pEprzg8yWvQp6wGsulAysZpnMjoWMJUhRNmueZxewvsBoJTF32qdR1vigj
 WvSDh/V6rd1eZXjCU8yXgyKC5AYWUanjQkuDguqemBOD2naOODghrnYTNS4/anmpuzad
 gcpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352753; x=1797957553;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=D/hXMjubclAjCuqrQTZIYxuSMVogPNa5Gye/wZ9h7vvAX09T55EEsgorxluLXH5sBr
 XDtu6oAbAP1zG/ZmCUODw/86Mieg/7SKZHRMTHiyzl1gSATzICV3weOcwMjMYz1YBtMl
 bupnzOu8J3MtAzCsRyrDcpqxOjmCVZyrhWu8SCoe2QNvo8DZSB/2m+57DuxPzpce8FGw
 YCUtGrmopYQOdQSPE05kys/9aJ3xLOrF7WR/jAR2a2lAOHcqnYGdFZxuaAIwbGw8y1zh
 goXo5fOkWUDjJ5F3IiQ+R3KzWaXBoosaIWW2ptgls3bELZQxlFegRUk2PruGWxlP6UjV
 WUbg==
X-Gm-Message-State: AB4q+uEEn7cZvcLe0yuHnSvDN620S7JVKbtV/69CVrop4nUKIkuq3YSk
 Dye1CTQscPxC6Xx039GLHsHWjoKn4wCte21drfYYoq7J6jZViJ9tSAKu
X-Gm-Gg: AZFdTZdsFJPgpqa+LgjHG9tQkLm/87RC2+jbxgZxjynDwLQbMpjOTkY3hqprHMID86Z
 hotESU8orbWKlDkwCr0kCwvJGXIqeYRI5/LTA1XndGgKyOh8u2gjJPnTyimNFKRQrLIWvbDTGF7
 jb4Dd3NEfoWoMhlZkazjEZ8c28f7gNSoeX3R8CTxZo07B0dQPpi1xeu4xE7mp20WXCc6TcgHkmW
 Wi6XyFQbRMJSd/k1o8QYUelpcR/DssZt0ZzdLLq4KqfrzHZrnftE9klHWvF+YRyXPkkfFpdcreU
 ai7H33fpv31ojaOBtE0T+h+hiYpqZ378g5IuxDViPwqcqwDGIe+gen7Fvj2+YlyRfkuoR4c3WMR
 kpCFVbrUIOVyLpg12lLui6z+sQ/Qj76AZyFDuOt+hWRQIVXCtr3z6vv2oiibpaIEcq2THvRXlJQ
 PNGs5nIdRitDUy34Jj+DwSN7FS/5f1QGDF6s1EE2Hql5eQuf2DcfcdROGRqX7Zc65NdTTg1s6PV
 /gf6HLQijMM0GIZzRovoWf1tvTyHSNypfzrAfKykvEOXGJ6vEGt+jUDmRDmqtb3etipC4sZufNz
 TV78JOvPriEqX6nBLf68P1oNIL8KM/7alihY39qiqZjQ0Q==
X-Received: by 2002:a05:7300:7481:b0:386:8d2:929b with SMTP id
 5a478bee46e88-38a40b08baemr3753594eec.23.1797352752948; 
 Tue, 15 Dec 2026 08:39:12 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:12 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
Date: Wed, 16 Dec 2026 00:39:11 +0800
Message-ID: <179735275187.3405724.13949000095677554883@gmail.com>
In-Reply-To: <20261203174507.165714-1-boxzxd@gmail.com>
References: <20261203174507.165714-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132e.google.com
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

