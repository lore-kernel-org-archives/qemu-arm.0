Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64807606A31D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 02:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPLygbDg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeOAD-0003l0-VA; Thu, 17 Dec 2026 21:57:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeOAC-0003jn-Pj
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 21:57:44 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeOA9-0005TA-JI
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 21:57:44 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so14262565e9.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 18:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797562659; x=1798167459; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w+3uceMQurNNzg39T2wSAoBtsZWNGNFQTdRpIgQgY1k=;
 b=CPLygbDgeUimrSpf3n0MPimDCZGLeecBd0EKpCAvgHex8s+Es6tDAvSJOreJdfco/8
 8Z7ly7fYwN02EA0ZFpfYlGgkQHuCpuw5XYCQFgHUxH7wZXIVK/VGJn9WzZcU9g1k2oe6
 vHPHqIpVQXPU5+Lgl1f1xQXGk5E39X9BptPW5V7Dok32GS1V9WVKRgRYe3Sdam4VsCr3
 nuk3avmW4Wajyof+C7vGncw43jRMyU9cLQ/CoA65uT0N1FP9uVbsE98p5ou93vmq5P0X
 erNKYinDvkNvMb5EwHnEFAbQHuQj5NZ1kP730+itzj07wYFx5wOwcji/RuEWgftXStsv
 EYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797562659; x=1798167459;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w+3uceMQurNNzg39T2wSAoBtsZWNGNFQTdRpIgQgY1k=;
 b=b31ejrddRlh/jvnbycpLj4I+uci2w/PjPV7jXYUI72lBSFctnbJ8dxU7//Zh54xn4L
 CaBcT2RmHSgomJ4AitTjmHs16SYDM9HqSO+1VX6Eyc6gE4UqrXYize9EXMp7r0LhJa56
 Hrm5A3PGpNvTfcM3bBPQcBO11PXWI1yoXwbHfgiIFVtjDF4cMV1Jeh3JF816nxi2YNim
 0Wijl1ojA78LkpiytAqI6UBN6skL5YvTiEMOUw370O0YPKzzZazhD2p0a2PzDzT6uKLe
 7unylzHW/O8GQa5adru4kQ9Wdza9KsGV+8KGH+rRCeheiutUIQkN1PZMjCEcFVa+hI6O
 8fjg==
X-Forwarded-Encrypted: i=1;
 AL+hErENZt7LvL6AWqE1/LXx4fMWeYGrSEd80LjXBobyH8EVtOmB+kiAK3DqgHp2f4griyPt5RzJHv9Cfg==@nongnu.org
X-Gm-Message-State: AB4q+uECz4alIEH4JQwDbHD5ode8uuBxWbhD9l4BKPw+fy0Y+QUuZzOt
 F5Eg89J/MJQ809KJwx9+Zj7EQkHXWXGFecmQrMo7oJxvTqJnMD6mpg5Y
X-Gm-Gg: AZFdTZc+ALtixLXP49JxNrN8YYuV2NCyUFt/pvmh+DDyudctrBTI1oOya1PSB62b858
 F3iqNLuX4vcNOOEMNjfwL+AA24hgHWfnwx4ea0ph+ecCYd8a3i7H/Ef/al28n/C3Fjz42WWDXLg
 bdspoQ3WnE6hHxxyBnwB/Gy52goAgrMKUDPH9/BTr12lLb6iz5LkRdYIh1KLzawt8qEdjuYN0WW
 oviILBuUTDokTZa0JL6rJUxYIWlpmZNU+3Yyqvi2xuAlT+Nvn/+RZvTDMvmech9uS7jXXh/qQcP
 ssX53sNBokm9Tp2VWl4sC3q/zHjuYhMv7iGupKYP8w3uNQ99PBoyK0WNzzIbfUizRvI3rq1qEGp
 jKondR8S4PpN+oWC3gk4FbmYJ056O5+1bATtBuwsEBt6MC10HkYzjD4UhWeV69FJej3o+ImVnfF
 W8KQtP+6jfrrbmIG97et2ZF4FWROdNSGYVNKjGozSmPUn5DSCV9KtaKTnv8fNzMiCV6LqAHfV9E
 NTlT5b52bQmpJF2YHPUfXWpQJh6h/gWNO2TzsqRCD9IsVIdwRlLjDlDXvBC4DSV/SWwsNRv2QEo
 5I0MNRJruQ5Khaloug70GXiUoP3BcZ2e0kkw86xItbAFgWhgc5MJkiKrSXWzYcI/EXmRPQaMQ3j
 SHu+6P7tcec5Gbmsa2la8Beg4hJoPiK3z+5KdEzQt358nqcRYVGNiAcqcGOabNr04VGowSfYEDz
 8MNo9VdMNsHYKJEIlXHBupMn2F9xl24W7xxiPXjmhWi7GQGn7fOHvP9QENfrU=
X-Received: by 2002:a05:600c:468d:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bd9e0df273mr62464955e9.33.1797562658564; 
 Thu, 17 Dec 2026 18:57:38 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a02-3100-a1e4-7f01-2809-be6d-6308-2bf4.310.pool.telefonica.de.
 [2a02:3100:a1e4:7f01:2809:be6d:6308:2bf4])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccbf3b0sm16701469f8f.58.2026.12.17.18.57.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 18:57:37 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 David Hildenbrand <david@kernel.org>, Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 Song Gao <17746591750@163.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
Date: Fri, 18 Dec 2026 03:56:50 +0100
Message-Id: <20261218025650.52198-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261217232203.679653-6-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=kmehltretter@gmail.com; helo=mail-wm1-x331.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 23:21, Alex Bennée <alex.bennee@linaro.org> wrote:
> + * Mark the scope of a helper which stores to guest memory, whether via
> + * cpu_st*, atomics, or through a host address from a probe for
> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
> + * locked against new translations until the guard goes out of scope,
> + * so a stale TB can't be generated before the stores have landed.

The guard in this patch can deadlock QEMU because the page lock and
the BQL can be taken in opposite orders:

- On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
  guard keeps the page lock from the RAM part, then do_st_mmio_leN()
  takes the BQL for the MMIO part.
- On a device: its I/O handler holds the BQL and does DMA into the
  same RAM page. tb_invalidate_phys_range() then waits for the page
  lock.

It needs both at once: one store from a RAM page that has TBs into
MMIO, and concurrent DMA into that page.

I tested this with an x86_64 system test on the pc machine (-smp 4):
- CPU 3 keeps running code at 0x9f000.
- CPU 1 stores 8 bytes at 0x9fffc: 4 into RAM, 4 into the VGA window
  at 0xa0000.
- CPU 2 loops fw_cfg DMA reads into 0x9f800.

Results:
- base: 20 of 20 runs pass, about 5 s each;
- patches 1-5 only: 5 of 5 hang;
- whole series: 20 of 20 hang.

Stacks of a hung run, trimmed (655356 = 0x9fffc, 655360 = 0xa0000):

  Thread 4 "CPU 1/TCG":
  #2  qemu_mutex_lock_impl (mutex=<bql>)
  #4  do_st_mmio_leN (addr=655360, size=4) at cputlb.c:2497
  #6  do_st8_mmu (addr=655356)
  Thread 3 "CPU 2/TCG":
  #0  qemu_spin_lock
  #1  page_lock
  #3  page_trylock_add (addr=651264)
  #5  tb_invalidate_phys_range (start=653312, last=653315)
  #15 fw_cfg_dma_transfer
  Thread 1 "qemu-system-x86":
  #2  qemu_mutex_lock_impl (mutex=<bql>)
  #3  os_host_main_loop_wait

When it hits, QEMU hangs with one host CPU spinning. SIGTERM doesn't
end it because the main loop is waiting for the BQL; only SIGKILL
does.

This was found during an LLM-assisted review with a TLA+ model of the
locking, which predicted the deadlock before the test showed it. The
model and reproducer are here:

https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h1/4669-store-guard

Thanks,
Karl

