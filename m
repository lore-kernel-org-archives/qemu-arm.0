Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3485D606A68D
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7G9pQOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KxBfL+Wu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY84z-0001FM-GE; Mon, 30 Nov 2026 15:34:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY84w-0001EE-VT
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:34:27 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY84t-0005Sh-0Z
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:34:26 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQRX33745181
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:34:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 q24Phj0GWHpSZjUhO6iKVcXLmoRgiIVRx4j9lCa5JvQ=; b=C7G9pQOdd7ZUIUoS
 5Z04BsnUZC8r4htGidU+sEMJuDluxHmedMDEI+FoyyVQ46zXAr1F8iUN3Ue+sDD6
 uvmBTF60amhSq7CNN1zZQ8/Ckf2dq2dUk5K831J5NehsGYKDLFI6WPlHkYNCvPCY
 K3Nc/cXg1vR9MwBpn6PwdCy1wJJj9S6nZRd/kpy14xIVSBrjxdIy11RVbFD7FwYy
 jj755VxO71EMZLj4Nu5WqRXhgrKhSWTj2eAvUMKUGH2WCzb0Cj2R6JB04BiASrQK
 TRBnNQFg1MenjN5CTuymgPONNVoVuzCoKbHyUxcAJX6BDa/12w1dNnrIk0W75HhM
 iIIcgg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndtxju-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:34:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a0f79047so12040152eec.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070860; x=1796675660; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q24Phj0GWHpSZjUhO6iKVcXLmoRgiIVRx4j9lCa5JvQ=;
 b=KxBfL+WuEGiTdPfvE4U1vLm1d5epxlDLNjGDLgHdOhnwTZOWOo+p5aKg+j0HJ1sTs8
 MG81mQXB9OJ2olE39U969+7Uyh38dZAFIbVDOWIae0i3VGgHyV0CFlqzdg9aj9ecLbrD
 SRCfMxNT2WxsTX/+7biP0JJqbUxmJaV+vtB91QKURUMdFgcvCN4yA2ye89934qWj3GAx
 A0UucFXcglcJR4iXLIxGbZ+E8rCnK9p+UK/QokveAH25J0CmeXskrXGOtDAM3NjFWaID
 MzaT8FC6eqqa5zEU7OxdQ1BsgOftU1uMhv3LJoX/G0dy3J2UjOcH8Wa8TrJMBdSFt1zv
 dFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070860; x=1796675660;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q24Phj0GWHpSZjUhO6iKVcXLmoRgiIVRx4j9lCa5JvQ=;
 b=XFh00BJj97K1qG19boSfe5/cFBnQwT1vQTVsI+UCPwTP9HMEBkjsMfI6LFgC1ELn3U
 urA7mrX1bLlqWBqKpyT3E15f4E8h4YH0o5bh1HwGEXvPmPDg/eJZS6SYt3YVev4PdJ9P
 D/TSDMH5QdmNC0SetzFes+KTwIixgngJXxnw8zAcyMSN2heza4aVmUgu1koYdMDk8PAX
 K9/+xJ9epFXztdsFXCYsJhWBbJ/cElRS6hqUM0SPuFj4DVkl2M5N8RBKjHv8tHRKLkAd
 DpP7SL4XzM2lA3bEvIo7hxXrihwA6np8DabGOdfoPLhitxbK6dehzcsS/CesMpsJfM0a
 /DBA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhJ5EhsYb6GDlODeY5pYb1q8S9p/Tr/nzYZE4no3hjyCdHvBI+pt76seEwyDQxF3XtMelkFmEA3A==@nongnu.org
X-Gm-Message-State: APuU4Z86ksoLt5RXE+AplQmarBabCXhIeLP8kumgJGZMHp1970txtojr
 nG/x87l7V7Zh3mfXh3o9LWfMW4zkgiixesLSBfeEw01ljJhxNQMCQ4N9u3RVz2X61+jjLYzd92N
 r8Wx8EGc6P8WsWgqgrvDgEMhXGLOVkb1HwZUU93iMs4YPzeQ9qm2oxqU=
X-Gm-Gg: AZFdTZctxD+RPjP1tCLvC68tePNckWYnwK1P8QSL7EF5aY6lHvhkWwaXyfxwRJo57nL
 DKXkGb6By53fTwi0HVmvkzGbPHtAKdpy8yLpqQ5bU89p0xmf4VsXMORZ5Bu1H3DXK2RvqPKuKdJ
 YBPmMbZI1pDpW0JTJzP6NehMaAFWVKg+Da5/ZrX58N0+HgNfTz/tWiQxD2XIIxrf99IKjJ4q84I
 8UWs0tVk1dirl6auFu+iNgwJ3ByagPVo2hURw4yKEvbf/pkZXREDd4TncAAlxALD+AfTY2yT37K
 vpZTNex00zaAVwrR7qV7frfyrcNVGVQRcoFtd0i80YEttdMvj03r40xKLdQ1zyCjBheClkFBeY4
 cEenZnQHqLjmCGa4ALAe1Yf6q6rl+AP00PzpmKT+Z8s+UXqksL9HFGZN1UShm/ifUDrxc7FraHQ
 IIXkP/InhlVg2HyP53ouOKkHIdQKqyrPqDpSkvLtJ1KAc=
X-Received: by 2002:a05:7300:ac82:b0:385:4b9:18f2 with SMTP id
 5a478bee46e88-3857093f077mr49602501eec.21.1796070859887; 
 Mon, 30 Nov 2026 12:34:19 -0800 (PST)
X-Received: by 2002:a05:7300:ac82:b0:385:4b9:18f2 with SMTP id
 5a478bee46e88-3857093f077mr49602455eec.21.1796070859188; 
 Mon, 30 Nov 2026 12:34:19 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm114596751eec.26.2026.11.30.12.34.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:18 -0800 (PST)
Message-ID: <6dc1341f-5c1b-4e81-8ec4-a3c522f76980@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] scripts/tests: add regen-reference.sh
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-3-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-3-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dddcd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=KmATSGYdu4qzK8C9ON8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: NwxD8GuTIxqb8_MzMdy6LiUPzfnnUGKu
X-Proofpoint-ORIG-GUID: NwxD8GuTIxqb8_MzMdy6LiUPzfnnUGKu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX3bu9Itmt84XB
 sYRuCluFC3oSP/r67525zERO63WGSgzEa5/kKOQe5nacrdFliOaxtAd6Ev2Nd8wxiKevEzGJAKW
 nV2Nd2QQXB2IKpujFhiKqADPxdiN42I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX80k2TPNn9yf0
 vDKg75RkvBsYrFh5JmdHnbWqBxHah1NYPB0GGB9oOR+ylIs1kRG50ezKDmI6QXM7QMctRDbZijg
 dlBJAieuliGglnjzCpXEocqvGnBa1aHcoPbSicBrWfzN06hFES/NJSLda9aqO6Cl4uhUq7KPUvE
 f2ZTD29LacJo2AuzYD6T2NQDTNMPK7/A2q/a8c/j3OHAXpgnXjYwEkxpysFLYYzNyWWvGPm20Jw
 6l6ToWFlMhDgFwFwa5KMqqymH76hv62qkxOllyeS09O2oAYGE260D7C7mUIIZmnMKVTe3l+FQs8
 AUkQW3OllT5jjP5Rbmno1wjlE9jD0NlOLTe9Y3vesDf0uvXxAfdoaaW2yYcl1t3GZGykY9n7KEH
 ArUoIchTgaJm8g2MbxrwU6ginoZjeiK6M4YhAFi8mNsYXEEbx6XynKG1iShtNo+JpVsxySXzfqI
 feItPFNVxaJo2AHZcuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300081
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> While we should verify references with real hardware we don't have
> hardware for all cases. Since the meson conversion we've made
> reference files mandatory so lets include a helper script to make
> things a bit easier to update.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  scripts/tests/regen-reference.sh   | 87 ++++++++++++++++++++++++++++++
>  tests/tcg/mips64/float_madds.ref   | 64 ++++++++++++++++++++++
>  tests/tcg/mips64el/float_madds.ref | 64 ++++++++++++++++++++++
>  tests/tcg/mipsel/float_madds.ref   | 64 ++++++++++++++++++++++
>  tests/tcg/or1k/float_madds.ref     | 16 ++++++
>  tests/tcg/ppc64/float_madds.ref    | 64 ++++++++++++++++++++++
>  tests/tcg/riscv64/float_madds.ref  | 64 ++++++++++++++++++++++

Seems like refs update belong to next commit.

>  7 files changed, 423 insertions(+)
>  create mode 100755 scripts/tests/regen-reference.sh
> 
> diff --git a/scripts/tests/regen-reference.sh b/scripts/tests/regen-reference.sh
> new file mode 100755
> index 00000000000..0600b56bef8
> --- /dev/null
> +++ b/scripts/tests/regen-reference.sh
> @@ -0,0 +1,87 @@
> +#!/bin/sh
> +#
> +# Regenerate TCG test reference files.
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +set -eu
> +
> +usage() {
> +    cat <<EOF
> +Usage: ./run $(basename "$0") [-n] <test-name-or-stub>
> +
> +Regenerate TCG reference (.ref) files for tests matching <test-name-or-stub>.
> +This script must be executed from inside a QEMU build directory using the './run' wrapper.
> +
> +Options:
> +  -n         Dry run (print commands without executing or overwriting files)
> +  -h         Show this help message
> +EOF
> +    exit "${1:-1}"
> +}
> +
> +DRY_RUN=0
> +
> +while getopts "nh" opt; do
> +    case "$opt" in
> +        n) DRY_RUN=1 ;;
> +        h) usage 0 ;;
> +        *) usage 1 ;;
> +    esac
> +done
> +shift $((OPTIND - 1))
> +
> +if [ $# -lt 1 ]; then
> +    usage 1
> +fi
> +
> +TEST_PATTERN="$1"
> +
> +# Must be run using the ./run wrapper which provides MESON_SOURCE_ROOT and MESON_BUILD_ROOT
> +if [ -z "${MESON_SOURCE_ROOT:-}" ] || [ -z "${MESON_BUILD_ROOT:-}" ]; then
> +    echo "Error: MESON_SOURCE_ROOT or MESON_BUILD_ROOT is not set." >&2
> +    echo "This script must be executed from inside a build directory using the './run' wrapper, e.g.:" >&2
> +    echo "  cd <build-dir> && ./run \$PWD/../scripts/tests/regen-reference.sh ${TEST_PATTERN}" >&2
> +    exit 1
> +fi
> +
> +SRC_ROOT="$MESON_SOURCE_ROOT"
> +BUILD_DIR="$MESON_BUILD_ROOT"
> +
> +# Ensure we are inside the build directory
> +if [ ! -f "build.ninja" ] || [ "$(pwd -P)" != "$(cd "$BUILD_DIR" && pwd -P)" ]; then
> +    echo "Error: This script must be executed from inside the build directory." >&2
> +    echo "Please cd into your build directory and run via './run'." >&2
> +    exit 1
> +fi
> +
> +echo "!!! Warning: about to regenerate with TCG !!!"
> +echo "You should verify the real hardware generates the same reference files where you can"
> +
> +# Query meson test list
> +TEST_LIST=$(meson test --suite tcg --list "*${TEST_PATTERN}*" | grep -v "plugin")
> +
> +while IFS= read -r line; do
> +    case "$line" in
> +        *" / "*)
> +            test_name="${line##* / }"
> +            case "$test_name" in
> +                *-linux-user-*)
> +                    arch="${test_name%%-linux-user-*}"
> +                    test_base="${test_name#*-linux-user-}"
> +
> +                    qemu_bin="./qemu-${arch}"
> +                    test_bin="tests/tcg/${test_name}.test"
> +                    ref_file="${SRC_ROOT}/tests/tcg/${arch}/${test_base}.ref"
> +
> +                    echo "${qemu_bin} ${test_bin} > ${ref_file}"
> +                    if [ "$DRY_RUN" -eq 0 ]; then
> +                        "${qemu_bin}" "${test_bin}" > "${ref_file}"
> +                    fi
> +                    ;;
> +            esac
> +            ;;
> +    esac
> +done <<EOF
> +$TEST_LIST
> +EOF
Good idea.

Let's make it simpler:
- rename it regen-float-references.sh
- no arguments (always cover all the tests available)
- always rebuild by default (ninja tcg-tests) to make sure everything is
up to date

This way it's bulletproof and impossible to miss anything.

Regards,
Pierrick

