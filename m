Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7477A606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 21 Dec 2026 16:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/lWaDUr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfgJ5-0007b8-2m; Mon, 21 Dec 2026 11:32:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dovankhai97@gmail.com>)
 id 1xfgIp-0007Ub-Qj
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 11:32:02 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dovankhai97@gmail.com>)
 id 1xfgIn-00032L-Jd
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 11:31:59 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8f242854902so1858113b3a.1
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 08:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797870714; x=1798475514; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rTRqC31dCWrbyE4HmoE3catg8DcsN8usPHjNbFbpMiQ=;
 b=M/lWaDUr2SJcmZd0X7Bks5bSawluzq8BwaCN/KHyih5vt5ydpgJLRCIwGbpLV3+uga
 Vo5J0ONE4tvdWq6zGNXvtpuyqDBkWBLiytpGnGTafq1V2YnovIWKq3xA3SWDaHIO3Bru
 o5MvPh169UFN+j5trN3m0wNtuxz6e4FvTNy9Q9/RSM+lW2VocPCX2HNJvAn//wP2hFev
 hrbij7b8uJmqYzCVEl2XqHhPkjkla3bDMxCK32v/Fskcu/OKuK5dJXnNIzfRyjl5cUSJ
 UPG1JtCMGXLnCouO3c5X9EZqO8m5djk4FL9LU24A3Ea5vSb2lrPzUHUdO9yGZym1iP1M
 qOpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870714; x=1798475514;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rTRqC31dCWrbyE4HmoE3catg8DcsN8usPHjNbFbpMiQ=;
 b=ACqzBI8k8B7hEszQ8H6POMa3pTt1wP16a8zjsaLQDC3itAp78fNlUIzSHBSkRn0UM2
 AOXpzFsfI5aGSz7+WbPpRb0UfvW7Abw000PwMyy28YClwo0bMb27VaSNbqFaAGjyFFoz
 MPkJ/W88uWEOJRh3Z3VKMHD7q7vDe0Q0l8A0obkJbHZFUTyTM7SOIcjqWrBQD2gaVhGd
 H8vZ6sM84k8X/YrotIPp5omw1VqlxQSJnHcdVClwGZ7fNqQYwd9mMJ/Gz0WJfbNt4bS2
 wrqAzSG3R8Z9MDnBwhZVMFofqqPOSWO4lg+GiZu/KWzAYvoA+3eO68OkWLRms9Rfq0zi
 ni7A==
X-Forwarded-Encrypted: i=1;
 AL+hErHiLzsqmWCuC8bgMbBmH08dQNKXaobj6KRepvUm5UxAkV/iNyqUAxl5QYjnYx5Dz3/T/Y0d8MqtWQ==@nongnu.org
X-Gm-Message-State: AB4q+uGu3TqY+hSpRA6/XbP308OPQwNSMn9POIdfQThmgCPShX+WGnoh
 FSS2gxsf6jEFRawEWBbR6qRgMGVrfXQR/Nbz0SGmu0MzG8su61FDywFw
X-Gm-Gg: AZFdTZfcNF/b813uF/O2xQ9T0Ar5NKhPHEpQ1sdwqJSrkbUkwoPItlD57INFKU2WMln
 icyhKIokSPZtQ49p+mak7ztFaaSUT5JrBSBuU3hqI6qQoeW7idQT6eYVe/XGV5piIqsZmSeEDhn
 f+GQCHpqBIfVmg1+o2vxBigD7lRvuWvsGJlN/fvYMnyWq3DWh94TtOdf/1RLcmPPNPY9zFmckyB
 nILHa8xwaYMF5eoaMwq+w6kaS8LIYY4b1SsadGfDL0ei2d3REkI56UW/HxTywxOHROPWqP2VJvi
 egrrD4vlAPeehtrfmiZVy9z2yGkmJs08Wjl/vwZi49AaiL7w24tgXNuo8TuEUOSB7FSjIAco0J2
 LvN+IW3jyI1XeHruc3niT8hFQlRj6U1cvPAJDdmMbug7vnTd0qM5jxDDjF0Gp9gPs3og9TeYYjS
 rSBBignz0HWQio1mYKbshkRO9sgYdeMGt9FlStKVyvvo9i22d0wA2kZhVHQONviKMMPUe9y8BD6
 KojuUFFlBp6eNkRue8HRPZud7UvGDlWgOxJ1gFVpSOA/aTJp1Q3UkgNvKAIoIxkkxkvl4+xmk1T
 7fAG59Ujm0BylT3Rn5iO4Fs8X5vN63f2ooF2MGKZbhROJ1ijUiseUiButZnhh0uzw6mDfA==
X-Received: by 2002:a05:6a00:22cc:b0:8c9:4ad:abec with SMTP id
 d2e1a72fcca58-8f246da3384mr5631671b3a.29.1797870713840; 
 Mon, 21 Dec 2026 08:31:53 -0800 (PST)
Received: from ubuntu.tailb4b152.ts.net
 ([2405:4802:3f:6240:39f0:d9a8:7c25:35e2])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626bad5sm6047067b3a.33.2026.12.21.08.31.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:31:53 -0800 (PST)
From: Khai Do <dovankhai97@gmail.com>
To: qemu-devel@nongnu.org
Cc: peter.maydell@linaro.org, pbonzini@redhat.com,
 strahinja.p.jankovic@gmail.com, qemu-arm@nongnu.org,
 Khai Do <dovankhai97@gmail.com>
Subject: Re: [PATCH v2 0/8] hw/arm: Add Allwinner H618 SoC and Orange Pi Zero
 2W machine
Date: Mon, 21 Dec 2026 23:31:34 +0700
Message-ID: <20261221163139.2521315-1-dovankhai97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109113545.18561-1-dovankhai97@gmail.com>
References: <20261109113545.18561-1-dovankhai97@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=dovankhai97@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping?

Could someone please take a look at this series when you have a chance?

Patchwork: https://patchwork.ozlabs.org/project/qemu-devel/list/?series=532668

Thanks,
Khai Do

