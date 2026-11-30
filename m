Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A4A606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SoNSiEDS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKoFXEwr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1cI-0006vi-OU; Mon, 30 Nov 2026 08:40:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1cD-0006uM-E6
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 08:40:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1cB-0004fO-5x
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 08:40:21 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD8TbL2348839
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 13:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rjKUR0KGeNS5KdSFNuOoJJhkKcgwf0MhWYaic/PfhzA=; b=SoNSiEDSaj+CU/pd
 FYitqUObMo/oxgGlFkK3ZIMUU9zh5bFnqN65pNYXGO0Ip63foNiKzLIxG9HLS9fe
 ql7kENQRKU0wU2V/BvhyKuScQgxghq1EsEnSxL/poJcenVUVXoo6Xd24/MMO913m
 NvK5kMZST1KQKZYGkJRCIiCQyx10+bb2Ab22d5uYVwEdASC9glFfncNzJJelqsFu
 bgX5CX4I9fWlv5k2i/BPotLn/yqFc7en9WRYL134ZJso4TcbyGL5346cwVWUR9mM
 PtYSZgNG9lgcW8dWyLOCEf1dB0hXPUSoX1UGrQqZAuKNx4JZi7LUJlhuQAG3haAq
 LhBlWQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gs29-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 13:40:15 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b59be340dbso1693245c88.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 05:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796046015; x=1796650815; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rjKUR0KGeNS5KdSFNuOoJJhkKcgwf0MhWYaic/PfhzA=;
 b=JKoFXEwr0Pu2x9uQCSkXCklmC44Y48O1dk81gb5uH+LPephY+PvUdeYSKJe8e0a45L
 YiwrEWDXBHfYJyy8sxDF4xhA4ImN8+wKc4GBkLj3+OHrFbZpp3VEvn+rBmUUPoe5/QyD
 hJm6ke+7FxyVFZxWNUKX+d5LjXXxwtuxFfiWmoaIwg0fBEYrbuioUELa3AjFrmJs7Ueq
 nxMbTZ6UXyLjKvBwXfPkw7qJ/SS9/J+oJCo4UBDjRAQHEWcBaGi2Q/EpPpsF2jZdGXIi
 RXBhixRfd9q6yHnISwrTgjWl3RuVS/CjeR6UABQ685wDP7QN/Z8IsyMT/MoMEpDdBHm4
 vmWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046015; x=1796650815;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rjKUR0KGeNS5KdSFNuOoJJhkKcgwf0MhWYaic/PfhzA=;
 b=t0q1A9KsMksvDlqD4hQ2kUA1utzDxTVBqbzwehwFszjLy2gPhFfYJfY4Tz52idK7m+
 4vb1o4HMabNYrwWh/UByPiP7o4wG/QbCGCGDWdIPP6cF8XA4gjMbF5AdrWNAMEKilaju
 RElLedv70Vk88P0xeUwFTf3FRwHa4/33nXOjOTpHC4wyWHcJHqKsuW1ApEKMHSfjkpC8
 op3lUHHjXvhnRQKplJGXe0PmHldbaHc1wmVVcUn6sqic+1Z6WR12qsOkDqn0NkEKSBWJ
 2XpQo9HsZTka4hQ7c0pYImNGkoaVeu6nBSbcd/YGpboAWtZ7GthDIzeRLWALOtz601op
 8xuw==
X-Forwarded-Encrypted: i=1;
 AL+hErF8ePO29TIoOHODRUQkDk0Va2xXLAd3fg+5FUgjvNXm0mCs+YPPM1u4pYbi1Cs5EXZUe+UmvglDxA==@nongnu.org
X-Gm-Message-State: APuU4Z8mIZN2zZBWTvH11a1MAUw0qI+wC6WOmlenVCZSQ2MgEp9xWV86
 mQBbsh/xWtDIZ3JZcNXW+jG9TnWvNdff0xt7IFxq+bJQfmvffrEDP9iUSfbtsyI8ZH6KMW1hXB+
 lVVkJUF6j7d7kC/IQGA5i23LwPsy6S/dBC6dNPP2/0gFn3/iVezoGzL4=
X-Gm-Gg: AZFdTZdzQfd4CpL0u1vX4dmcpVmikU9Z7zk53s4hk1+W3J1yT+DP78RZpsSDleC+SdD
 pEXyzLl/rbX7LspTT5qqRp9hkPTsuTegbi92ooNiQI0HymQoJHTuvvOU4cDf3ke7SwtfyvBY3Ti
 WZFvkeM9opHQMPI7OzS6vIorjuwjI81OFTV0GAbYzaJWcny45yNHz/cxW08vMhYt1HWNyoiAHhX
 INTOQZlhZHTkzPg1zUxcGkPvRRsId2f/R4CycnS986fH4YiWkz3ApSvSizqUOLj+g7FxX55yBVK
 XLjx3RspzTbvZfph8QVF7aZXz5aKV2Uicewied35jzqtbOsVSMkj91hNLoltNNbyvKPKTR6AtB1
 dEZbQlh4mnZhK49RbLrFwHPtzt9NdCGyi6VeAXsrlz1iaEVwwHL/uN2PIoAk6o5MDlnHRi7PQsw
 Jll9WQuowmmNhjGfD2STcLF5T+enoCd49vdCvpX+a/L3c=
X-Received: by 2002:a05:701b:2815:b0:1b5:2746:8cee with SMTP id
 a92af1059eb24-1b5568c342dmr30766027c88.18.1796046014342; 
 Mon, 30 Nov 2026 05:40:14 -0800 (PST)
X-Received: by 2002:a05:701b:2815:b0:1b5:2746:8cee with SMTP id
 a92af1059eb24-1b5568c342dmr30765992c88.18.1796046013468; 
 Mon, 30 Nov 2026 05:40:13 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55681301asm78489845c88.8.2026.11.30.05.40.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 05:40:12 -0800 (PST)
Message-ID: <08ad6120-3191-4de0-8420-ab076f6921a6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 05:40:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: retry ignored ELF load hints for PIE
 executables
To: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, qemu-arm@nongnu.org
References: <20261128223749.347734-1-ralerrdirsardx@gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261128223749.347734-1-ralerrdirsardx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX5XsAqafwtayV
 yAc1nnpihDK9/I1J00xBiNrYCtULbk8r3s4Tw3YJFoqSIMRahC8qbLpff3VtnzwJmMLSeTX9/sV
 n4Suy+Myx24rl6pJk3u4sfVbTwPs3DE=
X-Proofpoint-ORIG-GUID: x2L_Md4gbwowH-ChL4zcLNpo0-3PWFr9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX3QC1MIP5Vw2e
 U+4keZavGuXiOMfTaWEZ3/4WSpkNOZ166DaE06W8tGSlNXZ5cAP5UYmTkC/KUewlgVDByYK1bi2
 0MCK+Hg5MGPV/ncuIPjaQWjNldE1ldrDMnKOGhyZupsNX/ngU/HlAqITVhPbRFQdIbmpGFcE68w
 i2+FB1mcvZGbPWZKFl+/X0KgUFxRm6l2OEUFy0u6gvYyjTL67tVABf/tp1Z619sE2/gXq1O/hCw
 luTmoHtT3g5v+mT48OgOEgdcQ4TMgPmIEDWk6NxCpWni+U4uLxJgOCRJJ1ojlWJFEaiyVavpW/A
 kKIDNCXK2eLK1kqPu3hPEf3rQjG0zfAQ7uF7YeXTatYzGrSWvE1UFbY0dVHWcJsawm2R1kBomqO
 Wr9Mw6DWUmu9ik+ZCVq7Ht5gJnbQfFZyprzGr400Dx/citMIIIMGGoxEXhfllI2GsehJfp3wYLB
 S6IrE5p4Lof7lsxWAIA==
X-Proofpoint-GUID: x2L_Md4gbwowH-ChL4zcLNpo0-3PWFr9
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d7cbf cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=OAS-gd208rXrTCMd6NoA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300054
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Artemii,

On 11/28/2026 2:37 PM, Artemii Mashanov wrote:
> On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
> mmap() may place the main image near qemu's host mappings, causing
> subsequent brk growth to fail.
> 
> Retry with lower page-aligned hints for main ET_DYN images without
> reserved guest address space. Add an AArch64 static pie regression
> for heap growth, memory access and restoration of the original break.
> Allow individual TCG tests to select static PIE linking.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
> Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
> ---
>  linux-user/elfload.c                | 24 +++++++++++++++++-------
>  tests/tcg/aarch64/meson.build       |  1 +
>  tests/tcg/meson.build               |  6 ++++--
>  tests/tcg/multiarch/linux/brk-pie.c | 28 ++++++++++++++++++++++++++++
>  4 files changed, 50 insertions(+), 9 deletions(-)
>  create mode 100644 tests/tcg/multiarch/linux/brk-pie.c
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
> diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
> index 2033356..14e9d78 100644
> --- a/tests/tcg/aarch64/meson.build
> +++ b/tests/tcg/aarch64/meson.build
> @@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>  # Base architecture tests
>  tests += {
>    '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
> +  '../multiarch/linux/brk-pie.c': {'static_pie': true},
>    'pcalign-a64.c': {},
>    'lse2-fault.c': {},
>    'test-2248.c': {},
> diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
> index 01c0aaf..9c9698e 100644
> --- a/tests/tcg/meson.build
> +++ b/tests/tcg/meson.build
> @@ -35,6 +35,7 @@ tcg_tests = {}
>  #           'exe_name': ['provide an alternative binary name'],
>  #           'test_name': ['provide an alternative test name'],
>  #           'cflags': ['additional cflags to compile test', ...],
> +#           'static_pie': false,

Please add a comment explaining the semantic.
Also, just name it pie (as tests are always built statically anyway).

```
pie: bool # compile executable as PIE, default to false
```

>  #           'depends': [meson_dependency, ...],
>  #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
>  #           'qemu_args': ['qemu command line flags', ...],
> @@ -325,7 +326,7 @@ foreach target, plan: tcg_tests
>        foreach key, _ : setup
>          allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
>                     'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
> -                   'qemu_args', 'test_name', 'wrapper']
> +                   'qemu_args', 'static_pie', 'test_name', 'wrapper']
>          if key not in allowed
>            error('unknown tcg setup entry \'' + key + '\' for test ' + src +
>                  ' (possible: [' + ', '.join(allowed) + '])')
> @@ -438,10 +439,11 @@ foreach target, plan: tcg_tests
>  
>        # build executable if needed
>        if exe_name not in built_tests
> +        link_flag = setup.get('static_pie', false) ? '-static-pie' : '-static'

Name it static_flag instead of link_flag.

>          exe = custom_target(exe_name + '.test',
>                              input: file,
>                              command: [cc, '@INPUT@',
> -                                      '-o', '@OUTPUT@', '-static',
> +                                      '-o', '@OUTPUT@', link_flag,
>                                        '-MMD', '-MF', '@DEPFILE@',
>                                        '-Wall', '-Werror',
>                                        '-O0', '-g', '-fno-strict-aliasing',
> diff --git a/tests/tcg/multiarch/linux/brk-pie.c b/tests/tcg/multiarch/linux/brk-pie.c
> new file mode 100644
> index 0000000..a3736ad
> --- /dev/null
> +++ b/tests/tcg/multiarch/linux/brk-pie.c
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

Regards,
Pierrick

