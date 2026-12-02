Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD85F606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjrkU75Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHlnqfEZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYrNr-0004vH-4Y; Wed, 02 Dec 2026 15:56:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrNo-0004um-31
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:56:56 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrNl-0006lW-NQ
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:56:55 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2Iu6JZ1910262
 for <qemu-arm@nongnu.org>; Wed, 2 Dec 2026 20:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4kLobuzdoNOeHMCbbYFSLYI3LotT9xPAUa63YZqK3ak=; b=HjrkU75QHWseV1Wk
 huwRcv1MszsDAsf/kvXKNIpjdQ8TG7FX1082rwwLECif8AsILeBgH3OrSrKrTGlW
 6OfR+NZznMllhPPmUSoV1PLAV3HbcEl85OGEhzUgG9AFn3Y7FaDycSqcLA9hPZma
 lqWsCB1gMPkIDfMvUJKkJ/loLbyCC/Q96071ynkNsJckwlqVUiRp4VYcCVT/GhCk
 MgGNF3Ume9VCmUAqbjZk40P2fZi1iijMQs3k6kg/5FiehjWdGDh1U+7TLhI4Ogej
 W4cAkvHdq5yWgwr5Hq6eLwmyZCNsggNLpec1O5tzVEyA0j1ZYuJ0X98M+zu362Au
 JsvHdA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj432ap4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:56:50 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a65fca25so13436275eec.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796245010; x=1796849810; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4kLobuzdoNOeHMCbbYFSLYI3LotT9xPAUa63YZqK3ak=;
 b=KHlnqfEZuj58kJRAurpzGy7ty944GGlSFHJAv55C57ueeupzogJAvXtbDeHDYKYUhP
 tWmemjM5WuOVVLJx9KMW91FJYSxVlQzuaMC6h4qIFgnEZsKQXkVmarhNsQ9nYNYNxbTp
 IbiMc9hNxv/wF1R5lsohvsF5c6pNtEf0vO10kJ3TNlPqGem2nWOH66mljpZTXMW7PlOi
 Qxl51kd3rlwVMC/it3jbE/Or0MqZgTOBiCpWOg4pRoKYON1mCHTVY6BTuXmjP5LNQJL/
 /wTKEIAqWaLPSVHkCcKMxRfqsxq68fxNr/fBlIYRr6WxAN9oGchcdpxcsyP0CINmNO3n
 k9MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245010; x=1796849810;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4kLobuzdoNOeHMCbbYFSLYI3LotT9xPAUa63YZqK3ak=;
 b=VfDmYQwZWGfWerpoOu5dq+pK14Fy40Vl++niKNGzofzRL/YuGBeu3/CRyBDrkcsfwy
 vvxvLx7VC0NEHBUqg8RlHkqThrBilmZhMshHjMpQF2//D6yUiex4kURWRDzqM2Oixi9O
 C8HFmMhZqWEw5Fbc+YuDIbzy3QzDqncM7t9v71p7EJpPR9mfcFbKRKfSwOI8/A9nG5wS
 8TkYiDoN48q7x8dHkWkuuF9hPzuwXI6xi7Sn5oaXdr3nWUnLWZfi3rBWeuPk9Jf6nUwX
 PLaQTPNtlcae7mUpHQbuFJWj+TmHVAnSmBqznQ6Q/DC9oC8nCqcxXdUNRPtXijTSrV7p
 vqsA==
X-Gm-Message-State: APuU4Z8g7i35KSdrwOwXB38M9IVtLIMJUCjPAE0CEg3MbpWN/qKb9Haw
 HDB2V5YxIMQp1XSlCuIWTkb9wtsxr6aXpJE9dSF4M85IKTIkexiIynX1ZkiGyvwtfjZ5ShToHiN
 W3InESBL6+nzMjNieatDMe+93xYuRTyze0n3yID+KUcSPuiG91+mDVbc=
X-Gm-Gg: AZFdTZfSthl/6sshfewOh8/+NdAdSucXglSxbSofHTwHp21J5Nooij6EQdu06O5Vc8O
 I6+evIezurLQGiX9PpiXjSIqtxCePd9ilrVSlo58M2i/s4tS+5lUdlKKBE+SXVMJuukYsJv24xR
 wd9Yg0e3g5+kG8kz6HsL8IXfUlB3SCp1RG/BYzQyEt3WPzFPNpwixbAuXlrYIR3zuFEJzbDJM8/
 Jc7wnpzn+e9uLauIAeNzHeUtWHj8cat0Kz2olENREQPgJhjYr/etNqBs/6yONDibw1djGusf/r4
 Q37haec4w96KQq2lDmbkugUQwya2LRbDbVaoYZuzvAjzYYEoNHT3V2zERrC6ZsZYeuyDUayCQe5
 67ibxzwQZeM8yezhtI+Reqq8EnrcqL86k7+e0sLj/9pLL/SQagX0l9zCXmxUyH4WK3fFgF0MlNx
 CEZD7xvLmRDDWi10gE6T0u2TbRXP1WRJfvsRdz8IvC0g==
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-386fbc1a083mr14202801eec.33.1796245010210; 
 Wed, 02 Dec 2026 12:56:50 -0800 (PST)
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-386fbc1a083mr14202770eec.33.1796245009469; 
 Wed, 02 Dec 2026 12:56:49 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm103761949eec.1.2026.12.02.12.56.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:56:48 -0800 (PST)
Message-ID: <a32405f0-d878-42ac-b328-d70b0b1a69fa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:56:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: retry ignored ELF load hints for PIE
 executables
To: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 peter.maydell@linaro.org, alex.bennee@linaro.org
References: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
 <20261202135444.34994-1-ralerrdirsardx@gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202135444.34994-1-ralerrdirsardx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4MyBTYWx0ZWRfX647yY2J6DInV
 nawaZtsF5ZvQPsksJX99H4PJltSYt7LeFtz2PkbH8i3N3y5jWDprYVTMVVe99QskVNtUBHGsptY
 cH5c2IxcJJ2zPsnj3zp6kYV6tOxwQFkxpKFxMawNG2h91wvtrHzXYJZTc+HCRssjYumNb0g0B+W
 YLW2Zjc7MA5LyMDEqOxCj+eabpnALey8yku6O6WRsUT5JENgHrG7pcl1PdgDKyeXvs1td3kSZWb
 SrW7akHsUG8NpqklYwdzBvrmC5kHXqr4TRhIzg7tgOSX7vpc0O5D2TjUSh6SDElUjArymoSdPzI
 vwOgOdGfjs4zZg/Gum3CXzlLs7Dlxr6BOSXENwOgRLxv4Az0IsXOS9xHsdOJC5ReahMu7VEv2nK
 jdiPMDdrGpYBUb7GUer5tCmaWoCrR+gYU51IiXx5I722AOnXVrqeiCwdH9am88YX+Lw4R7jpJut
 sPFSGIbqd+uUiGuV4ug==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b108612 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=oKFzJACDaJ2mjCjG1_UA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4MyBTYWx0ZWRfXzgWH67VV7o8H
 6W783EoGXJFlOlE1qZp9TPUS1gp/POVvAkbipPIqIMV+boO5n1dMbJRIGj7eAFlnjYqCYirQKUA
 5A/4QmMJQvWcGNfx4I5mpUJzmxSQP0g=
X-Proofpoint-GUID: SWUb91clzsmk04KAN47fwOFQfaUV5SCX
X-Proofpoint-ORIG-GUID: SWUb91clzsmk04KAN47fwOFQfaUV5SCX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020083
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 5:54 AM, Artemii Mashanov wrote:
> On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
> mmap() may place the main image near QEMU's host mappings, causing
> subsequent brk growth to fail.
> 
> Retry with lower page-aligned hints for main ET_DYN images without
> reserved guest address space. Add an AArch64 static PIE regression
> for heap growth, memory access and restoration of the original break.
> Allow individual TCG tests to select static PIE linking.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
> Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
> ---
>  linux-user/elfload.c          | 24 +++++++++++++++++-------
>  tests/tcg/aarch64/brk-pie.c   | 28 ++++++++++++++++++++++++++++
>  tests/tcg/aarch64/meson.build |  1 +
>  tests/tcg/meson.build         |  8 +++++---
>  4 files changed, 51 insertions(+), 10 deletions(-)
>  create mode 100644 tests/tcg/aarch64/brk-pie.c
> 
> diff --git a/linux-user/elfload.c b/linux-user/elfload.c
> index c188fa0..f45326a 100644
> --- a/linux-user/elfload.c
> +++ b/linux-user/elfload.c
> @@ -934,7 +934,7 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
>  {
>      g_autofree struct elf_phdr *phdr = NULL;
>      PGBRange range = { -1, 0 };
> -    abi_ulong load_addr, load_bias, error, align;
> +    abi_ulong load_addr, load_bias, error, align, mmap_hint;
>      size_t reserve_size, align_size;
>      int i, prot_exec;
>      Error *err = NULL;
> @@ -1073,12 +1073,22 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
>          align_size += align - 1;
>      }
>  
> -    load_addr = target_mmap(load_addr, align_size, PROT_NONE,
> -                            MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
> -                            (ehdr->e_type == ET_EXEC ? MAP_FIXED_NOREPLACE : 0),
> -                            -1, 0);
> -    if (load_addr == -1) {
> -        goto exit_mmap;
> +    mmap_hint = load_addr;
> +    for (;;) {
> +        load_addr = target_mmap(mmap_hint, align_size, PROT_NONE,
> +                                MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
> +                                (ehdr->e_type == ET_EXEC
> +                                 ? MAP_FIXED_NOREPLACE : 0),
> +                                -1, 0);
> +        if (load_addr == -1) {
> +            goto exit_mmap;
> +        }
> +        if (ehdr->e_type != ET_DYN || pinterp_name == NULL || reserved_va ||
> +            load_addr == mmap_hint || mmap_hint == 0) {
> +            break;
> +        }
> +        target_munmap(load_addr, align_size);
> +        mmap_hint = (mmap_hint / 2) & TARGET_PAGE_MASK;
>      }
>  
>      if (align_size != reserve_size) {
> diff --git a/tests/tcg/aarch64/brk-pie.c b/tests/tcg/aarch64/brk-pie.c
> new file mode 100644
> index 0000000..a3736ad
> --- /dev/null
> +++ b/tests/tcg/aarch64/brk-pie.c
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#define _DEFAULT_SOURCE
> +#include <assert.h>
> +#include <unistd.h>
> +
> +int main(void)
> +{
> +    enum { SIZE = 64 * 1024 };
> +    void *initial = sbrk(0);
> +    /* Keep heap accesses observable to the compiler. */
> +    volatile unsigned char *heap = initial;
> +
> +    assert(initial != (void *)-1);
> +    assert(sbrk(SIZE) == initial);
> +    assert(sbrk(0) == (char *)initial + SIZE);
> +
> +    for (unsigned int i = 0; i < SIZE; i++) {
> +        heap[i] = i;
> +    }
> +    for (unsigned int i = 0; i < SIZE; i++) {
> +        assert(heap[i] == (unsigned char)i);
> +    }
> +
> +    assert(sbrk(-SIZE) == (char *)initial + SIZE);
> +    assert(sbrk(0) == initial);
> +    return 0;
> +}
> diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
> index 2033356..a9a21c5 100644
> --- a/tests/tcg/aarch64/meson.build
> +++ b/tests/tcg/aarch64/meson.build
> @@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>  # Base architecture tests
>  tests += {
>    '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
> +  'brk-pie.c': {'pie': true},
>    'pcalign-a64.c': {},
>    'lse2-fault.c': {},
>    'test-2248.c': {},
> diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
> index 01c0aaf..32e09a1 100644
> --- a/tests/tcg/meson.build
> +++ b/tests/tcg/meson.build
> @@ -35,6 +35,7 @@ tcg_tests = {}
>  #           'exe_name': ['provide an alternative binary name'],
>  #           'test_name': ['provide an alternative test name'],
>  #           'cflags': ['additional cflags to compile test', ...],
> +#           'pie': bool,  # compile executable as PIE, default to false
>  #           'depends': [meson_dependency, ...],
>  #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
>  #           'qemu_args': ['qemu command line flags', ...],
> @@ -324,8 +325,8 @@ foreach target, plan: tcg_tests
>        # return a clear error if user misspell a setup entry
>        foreach key, _ : setup
>          allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
> -                   'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
> -                   'qemu_args', 'test_name', 'wrapper']
> +                   'depends', 'gdb_feat', 'gdb_test', 'pie', 'plugin_test',
> +                   'protocol', 'qemu_args', 'test_name', 'wrapper']
>          if key not in allowed
>            error('unknown tcg setup entry \'' + key + '\' for test ' + src +
>                  ' (possible: [' + ', '.join(allowed) + '])')
> @@ -438,10 +439,11 @@ foreach target, plan: tcg_tests
>  
>        # build executable if needed
>        if exe_name not in built_tests
> +        static_flag = setup.get('pie', false) ? '-static-pie' : '-static'
>          exe = custom_target(exe_name + '.test',
>                              input: file,
>                              command: [cc, '@INPUT@',
> -                                      '-o', '@OUTPUT@', '-static',
> +                                      '-o', '@OUTPUT@', static_flag,
>                                        '-MMD', '-MF', '@DEPFILE@',
>                                        '-Wall', '-Werror',
>                                        '-O0', '-g', '-fno-strict-aliasing',
>

It looks good to me.

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Tested the added test (with/without the code change), and also all our
CI is passing with it.

@Helge: does it sound good to you?

Regards,
Pierrick

