Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C76606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SryR31Tg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNfN-00023Y-R9; Tue, 01 Dec 2026 08:13:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfG-0001VU-WC
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:12:59 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfE-0005Uh-GT
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:12:58 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso13267217d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:12:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130774; cv=none;
 d=google.com; s=arc-20260327;
 b=UwXESHW+ardxUdoDcOvwmx1C40GMmVVexYD9nCWgU2x5ONRQoS9A8nqJHROubmfaSf
 BSVpHjmqQy58CKAUxrxNtZPkRXPytEj4M8YiEUthe8d5YaLQnMnmYxcxC3bWMamj+0nz
 p4pJq8Wy+IOERsNTzByS1LZV0WHRihE3awAKZU/MMuDGh09BtLmFbnG4MDCxYC/QVWE3
 vXiM4ryccB4PCk9rJrnBZtDdFKIjO/l5kV5ZhnTfEyMZZMcSdxVXxzRFR89BPoKQdK9x
 JrUAEOJGkEyUMyw1oaZmj17Mh4Q1H7ICSNINdOtGm7av+9Bnu+QVHu7XmfX7ByJrkTI9
 QGVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hIcHuQlkX85awqwCFRv0H+9zeBISgq4jdiXyMhotfQA=;
 fh=VJFzLlNHvff2djQk1eLleZF+7+c43djSH0J9edzZN+k=;
 b=EaWAJe+UZlYzD4g7QjzlMXvC0XgNlfrgi7XD+HT4xUfvbENuli/3kX1DvOyS2oT2b9
 Da/vgoAMriSpMWLOBq+eHWZMC43eUX6UikaPil4yX0bM/xqej19Npky4fVNjKNJchm2v
 QoKvnugDNgfo/SsIbPiK09pmnSL5AHNpwS/hDpU8nUlAWfpFiumaR8WfaxSQgCttLHbJ
 sHAZlm22iMBEhATGESHGovsyj7RNhIGDT72hRfl3A72q2ZEJuG0iouGqcTHSYj5Tumme
 MlqcLmI2eSraM5QEHcdbNYFWLAN7FBdpn6jSdAT6P/AzzChIgnDSvpf/v02GTNj1oBon
 FWVw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130774; x=1796735574; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hIcHuQlkX85awqwCFRv0H+9zeBISgq4jdiXyMhotfQA=;
 b=SryR31Tgbe28lSKCqs0NRHqXQmJvW2v5FUVc2B/6BLtLK2n1IepP4yYCHgr4g4j5vF
 pyKnblM/tzMEj9xsW/XKPBXP3UGtU8zue5rS6JNeSuRwsRQTSNKB+NGtqDwQIyTjEPEk
 5Ps3tbPUXxjnKGPTUjOes9NCe/xcvSXTgyNTM6shF3IECxQG8mUfF2mUYKQe7lmkUVQr
 grJ9slfnBl4dyOwD9XH2WWe2nzWKbS3dfQdIG9mNEsGcScWI+0RgY4hF7x7Mem5vfIdO
 /DzU4cNXX//5kQiStwSgaht+r878wMvUSjCrODCrgmBbFlLpRFMW0GPj51UvNPOBET5l
 /Hog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130774; x=1796735574;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hIcHuQlkX85awqwCFRv0H+9zeBISgq4jdiXyMhotfQA=;
 b=wt+KD8D18XDDsICTQe9R1k5atuRkwd+Hi79Ky79VC1yBQ1WCHATceKftMNxjIMRTWc
 CoMdkYDifd/a8jq3XQZCWqmOIQdbTA+uXYvliXNeVNdC/k9R1Sgvsz5GuXVhcKFzAkqM
 Q5Sg66jIYzUwTg3EiJVMcsaR+dVXLmFL2vaXA97/K+X50oneytJn0kVDt/yGqjzQCSTg
 AGeC+lcAKWT7SZ4E0C1QJz4tZrvgfIENk2tLxAwHMRgKqWRRgTbb9cz0LY+N5IzSqadW
 QV6w9iGk9IvaKEz/EHw4gK6W5opSA8HWTWgPxqWOUNUyYHWarGL/G/0zBJfK6/zk+q/t
 tVUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHvcqMuf3fXjGA8YBQI7htOdDjw4g/4SQ8tE7iTLP1Q/3gZuK64lFdp0Xk4w5UIzlxagIcq8D2dSQ==@nongnu.org
X-Gm-Message-State: APuU4Z9N1g2c0FcVsn2n5aCU8dmpQ1mej49gQGX/9DtW0ZJPLkzUAIyk
 mdwEifJlVEFDLwlRtoJBpOsopnJsMx5b9KpH4MwQMZCoqut0OLrQn+xXJPmME/NO+YQVYMA4BuO
 vAFRW12tdaMuPa83oX1ubyyDUeacOLOU=
X-Gm-Gg: AZFdTZcufIbNsAdNwJqAW9VeML4X6JK/JVJsz0N1m7O1uRqGTSrTQVeOn1dtnfhb2A8
 TmWVQXMW/PJp7Ggb//W3hF5nxIOq4BEvokkY9RksqAy1IwZFalas79PF9aMrkL02GUNPfaPoxar
 XuRJcHcA44dcSai5r+cWynTV0o+p9XBFN/vNHsB46uB3UQVnLwtmfPbJy/0ROVgOdkFfhQyoIr8
 wxN3mzrbZU4cpWAIhJBQxA9AQd9IgpIlrZ+1UUlt5WgNNyAo3ZoHacVj7SfYu+nYouGwddVEz7m
 BCjZDfzpku8jNV/vVb2ARk/j1JWyrUur1c71wuTV7TLDMqgsoYJ5C/gn2cAnx79o244TR809OKQ
 lZ+r7lhNv2oQSv0pbYJQC4L6kfqbxJLchc68BSuj0+R420cxoWI3Ntl7L51J9qhM00PgKsiUIuu
 YoKk411Rk3ID44
X-Received: by 2002:a05:690e:1486:b0:67d:c1b2:3e2a with SMTP id
 956f58d0204a3-67dec4f0c8emr16833745d50.49.1796130773994; Tue, 01 Dec 2026
 05:12:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-5-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-5-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:12:43 +0800
X-Gm-Features: Aa3M54pxqACrns_-gkmK3-QHO-nA6mSG5VKHIUObwW7jOs6u4_6tGxYue1wSo9w
Message-ID: <CAEUhbmUA2rmPLv2dpuxjstkzxGf+SWX8_fqm7PbaGDYyq_KFDQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] hw/i2c/mpc_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> mpc_i2c_reset_hold().
>
> Move the reset logic into mpc_i2c_do_reset() so mpc_i2c_soft_reset()
> does not invoke the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/mpc_i2c.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

