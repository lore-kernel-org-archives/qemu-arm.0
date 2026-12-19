Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF3C606A32D
	for <qemu-arm@archiver.kernel.org>; Sat, 19 Dec 2026 03:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYKNi0rJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xelHg-0001FH-Is; Fri, 18 Dec 2026 22:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHe-0001EM-W6
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:38:59 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHd-0002Ha-Jd
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:38:58 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38a4e434818so1173754eec.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 19:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651536; x=1798256336; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=UYKNi0rJmZ1XlPUgfl3IhIz/CX4zaGbuKqDA3smcRirBhCakYX0Pb5gyLV6iWEaAbf
 Pzgt9tHtvGacW1zP4YMTsZDfP3X5/kU/w1nv3jlS9NMI4J8QE8i1sp3nDwV8A34wClRg
 I53ciLZZuuW0gqeghEEqHx/lkjfG/1n3ZOAYz5rY//gN3oj+00jiPlVq7f/oD/sBCMVe
 1UD5LZW/oYFzIUAAGxWlOYKYbmgWNLe9+WdOP3Cg6Nl9/PdE4xOycm2puR+h6k026TMI
 zYuqkSwHEo0Xrym6L4bFOxgRhafk3tSaL4EP+Lv/gpGEveiFbgoEmv8Iu6zT8M8LGhOv
 97gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651536; x=1798256336;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=U4G1RPLuP1XMVenKRqHIcb8ENMUSn70GiayhtpdCNgPxUz95S+2A3i9yGtvX9D1+At
 +MNqTVO7GMrTd+JyqgERD/RP2FW8sTi6J1son1JMmE4SORE33ZcW5CJqaaqOeqxKM3FG
 b07rar9lS0dhPVA77suGx0QvZZoKNaR10JMlJGy4TDmYYFiWv2F2sEo4HrItnk8DST/J
 BJhoU9VPdFS6JYV3iKmW+MhXgbezurWuUaHpVhyTfb58qHP7TlEqXvQOr/Tsf+boo169
 McMD39D3eHjBnil5fOzddlcIISjoUOFgUymjDNaN8a4nlbvAXRb0sLY6aWqGzzk8CnAD
 oVYg==
X-Gm-Message-State: AB4q+uEqjnVK2n8G4HG9XLL49foDutSRopleqMVq8t8XhT3KDUr/jjHN
 pVGNjRCnC29/whxAat85UZWD3s2T173WDFRHbcKRlh0Z8KqvE5nIk1GOxpg13XenMVw=
X-Gm-Gg: AZFdTZdz6PJE6qlW9DIGr3sW/Qk2a5SxbZjNd0DJvsvi2JjZXagOlH05seLS2RDzuyM
 08bfbO7xz6URUZxfXZ2Cvol3gFyB1LAEMP5lfl3kXgmZzvT060IX5LW3LSFSFUPwev8eUOEJVpU
 SwB9+XOjkaSyfV/ZQCpOzV9cFXLR/8t9pSPsIbMOOCHEyHootazc8sCVadMtH1qQWEbfQCqpbsK
 wq77FaTd+B+KFLua4MWNPIPRjVWTuM69QPIUl0a65HZ9uXHtH2Sou0yhnRymoFhKfMV9S/NxpUC
 jrhBv3SATsoAApHkWI7N/5s5hoIjyY7nF9Iqo53PwvO3eg5SoKsPab0s0U9bgBhW6iRO8uXXbiv
 9qAYGJXzjeCJx7HimpScUaWfsUHd6cAd6xmrKZI1qAHxNpCentSS/pT1+fkk6dpyrludeJzjbAn
 bIKf9s4XMQ5pLIYUzypSgjkR4JeIsnWHhCGNj4PSP5KxxwC+K2IkUuXUAb3c75jm2I03BQw7J27
 TjTrCvKV0V5NPCWXt4R+f0aAkVTIkx/d6OcFdMglXHEdrYjK1m8NznMBGdHhh5QD7gPU57NygUb
 5g0LMWpM3aLnw0ISW65VXjoJZ+5UUgUjXPyuzI6q12q9tU2CdCf9PvsEt+CPA3kwoODwVmduVG5
 tYnWKUHTdl/Gs+Q==
X-Received: by 2002:a05:7300:2215:b0:38a:71e2:8bed with SMTP id
 5a478bee46e88-38a9a0dc38cmr1056370eec.9.1797651536064; 
 Fri, 18 Dec 2026 19:38:56 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394418sm1651036eec.27.2026.12.18.19.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:55 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH RESEND] target/arm: Cancel PMU timer and deassert
 pmu_interrupt on CPU reset
Date: Sat, 19 Dec 2026 11:38:52 +0800
Message-ID: <20261219033852.3162606-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094728.5123-1-q1969730106@gmail.com>
References: <20261210094728.5123-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132b.google.com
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping whenever you have a moment to take a look -- no rush with
the holidays coming up, and happy to rebase or adjust if needed.

Thanks,
Wei

