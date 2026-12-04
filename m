Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE61606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 06:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAGO4IrV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZMpN-0001Nc-Lg; Fri, 04 Dec 2026 01:31:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZMpL-0001Ms-HZ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 01:31:27 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZMpJ-00036j-Ud
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 01:31:27 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so332281b3a.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 22:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796365884; x=1796970684; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HFpZ29w32vAkxJDOPTKke0oQHwTFDrPUkj4w4GNzLYM=;
 b=pAGO4IrV4+v6fjhBfizQpl6YGEnGOPnuQzzJlczbPB7z3VmSKm+9UpukIb3FuhMEjy
 4rGPFoRGJh3394c/YjxVGB+M+qROSrj76T8KqW6ThW8cF9QpLm+aJaBOfbwlVY68JxWB
 RCj9jw6wfZbJPnmdde2av1/I6dBYtow+ipkkA1iXMcjfYKx9uSmWomy1+Vpx63vl7N6S
 9pCcVq6QbnP82YVlO9wzQobR4H7M7K/K8V+Y3w0F1cAvtj3AFOc8MW8RmtyZZlUE+zjm
 bA6I9bHNjbtcn9hK/HRWJz6e3hSF86sSFiQKbpUjWSTsFbRPV6ViKmq6itkBm+frJb3S
 OmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796365884; x=1796970684;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HFpZ29w32vAkxJDOPTKke0oQHwTFDrPUkj4w4GNzLYM=;
 b=2yjcoCM5bUoC6+/2w2GAlo9TkNOoT+pW4hGedvQNZw+Hph1AlJ3ZW61H5wh8nQhZML
 RWaZBicITRLe/HP9+fj+s7YxhFaA5qLmlXvQUs5jAZR+V1G1k0wZZFU83mi8dkv9oDQA
 CGEiP8GKefSl1btZ55ybsSwT+V5l2YYaGVqWmJPYlcDpMzhsKQgCSdkHywpFVfMXBlsd
 nLgFHeI/KqikG8XLzHAZ1jueQ80U8ipbpHaY8dhuPMlOA+4uev5kGWU8+n3j9YVdRlcf
 hgejpweU7X1u01IJNfHNk0ZqbtALdkj1QH0Rnbe2/WYKyHGeQ6L/UjL4AYeRwykh6/aZ
 rV7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHrWizG1w20o7ITJFnIqomOTGaGjK1atdjowIl3+0Wu+gz6OM5W5TJYhHZpJf8Td1qg3L5VYt/pwQ==@nongnu.org
X-Gm-Message-State: APuU4Z9kUMHbyjRvizNda8wDnyKk3Z3PgAOJZwS7GRkJvDHYci2kUiVL
 yJPx446W2o6GeINmjo1OLLk6xyMQs8LbqCSN2K6+Yj54YvaA9PbgAbfV
X-Gm-Gg: AZFdTZcir/viX2LeWnhZYrSxaVng1OBEeILG6U/Y+GNxqriBWPW04G2xbNC7D+qVBox
 Lps8WWUJrbPBa7Zrf57f/bDm2r90zK+ulkeaDOK7UEBbxS/to/HaT5xK6RvPFmDPEuVdRr+TLH+
 RG+aofS8Y5iYrJ9HzvOxWgd+3zOh9eahGEfFU2m+83UXR2ORqAehSQAaBo3cRIMu/M/0Tu9h3WP
 VQHhsTO8t1S0IXTSZ299zdEQawjIABVCN/8SAYKwZM6aSyLz0r4NGbhH3VRH+WAbk5qukZ3m52h
 lb+RLbfGsE22DNT/1cQyEXlU9Br2X91JASf/ssGdWLJgs5P0EIQawmt5hUjl0AqTtGL4hU17H8w
 cxABOCHOxU/e0EhyYwty0fihBbCMUiEXUN7SkZRtPN1sZZ7J+IvbcrLc78oYxlYXCTSuFrxKx62
 ngyZ6IP6eZDrEYX/jmUbsrze/b5w1nvQqJNBO0hP4XslnBdo2RjNSpAqDwPIiDyKnLYnwQcOxDk
 sPRuj8xFIU8ENo2gYL88tttuKlPeAEvQZMrtqX3XbpKHtwoI9TlhJ4O03eyh46k58lFLC0m9SCk
 V2j/dx7tjUGOs7SviNTOCHqvioLbbAz/vqG8DlvbFLrNeF7zQGzSziXoblfhgny3eo/cgPHPB7N
 PLBSiCALq8UgqbZeoI+kmUQ3NDgldPJg=
X-Received: by 2002:a17:90b:3c04:b0:3b0:9fbf:894c with SMTP id
 98e67ed59e1d1-3b5e05d62d1mr919238a91.17.1796365884263; 
 Thu, 03 Dec 2026 22:31:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc732b1sm2217741a91.16.2026.12.03.22.31.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:31:23 -0800 (PST)
From: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>, qemu-devel@nongnu.org,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Herv=C3=A9=20Poussineau?= <hpoussin@reactos.org>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Jean-Christophe Dubois <jcd@tribudubois.net>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [PATCH 00/15] hw/display: Convert display devices to Resettable
 interface
Date: Fri,  4 Dec 2026 06:31:11 +0000
Message-ID: <20261204063119.2172363-1-aleszlucero@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3bbd869e-fd82-5b44-a210-0e58f23ed81e@eik.bme.hu>
References: <20261202203759.2226387-1-aleszlucero@gmail.com>
 <20261203171446.2853781-1-aleszlucero@gmail.com>
 <3bbd869e-fd82-5b44-a210-0e58f23ed81e@eik.bme.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zoltan,

Apologies for the timing :(. I didn't see this reply in my inbox until after I had already sent out the remaining hw/misc/ series (Gmail seems to be dropping or delaying some list replies on my threads, so I only caught it while checking lore).

I'll hold off on sending any further conversions for the remaining 12 files in hw/ until Peter, Philippe, or other maintainers weigh in on the approach.

Thanks,
Oscar

