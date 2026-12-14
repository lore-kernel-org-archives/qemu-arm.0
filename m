Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9568606A31F
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 19:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juZkIFRP;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOPpPxfl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdC6d-0006lq-E2; Mon, 14 Dec 2026 14:53:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xdC6b-0006iR-7h
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 14:53:05 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xdC6Y-0002OU-7W
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 14:53:04 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEJGLjr2168039
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 19:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pY82gOq7AZ38XnBEOktFpa2etgqjRhDI+wvK01wMGBE=; b=juZkIFRP27JIM0d3
 YqGftNIFJNyVOc4Zkj+t89g+XjUEufnLPsHXxnOfZpUN10hUUl1TVA8Vi4tHQgtp
 CzrmfPBUHPFr9g7sRRNP+1DQzmz6I2HJmTSxQRjsgB04ukICZcpye8h6eenKR9J1
 7dhtggnCd30OnODHJZkB5C5wTZWyTZZ1OXzmCkgogb0pMlMK411htMwu+3plfBVa
 7KdeXBdf+IzBUwwpl+AEqFxPX/xpICaQPfifIred4d4hJ+AB0M3UWcJRXPx9LV8M
 yr0p6kCwraset/iXC3IcJPyilId5NJQWvRp06ZhclKjJZIdj6qzEtOymFg+vyhiY
 mRb4sg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gt43y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 19:52:58 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-8615cc92488so4485013a34.2
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 11:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797277978; x=1797882778; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pY82gOq7AZ38XnBEOktFpa2etgqjRhDI+wvK01wMGBE=;
 b=FOPpPxflSqLSFcoNmEAWIfHGf9RqmbAbJNZJt80z3nUqr7+654GHpIusffA4RcQA3x
 OBfEGc3xDffoNWndSGCc1RRT5XCASy+Mb53EThf0rhdTFW6iPYd+BYJeIsPbw8/ucrhm
 4//qMpqnBSvlI6n0sBZ4+UJXM0lE62eox2kmBWtbhE4I66GiJCZde+TyxTcxQjGLkPo1
 Vb2DrddnXiOKEwtfk1MqBdN0Sie7hcHoFFZKRO9ZmOZmpoAG2AHiDczpkClG3hkvVMGi
 K3x4MGRo5oMlULQyzSFvr8hZxC9NQHdw4PWH1Lo2BX/APR6qUnhhq8OkAvNToorh2ma7
 lrsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277978; x=1797882778;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pY82gOq7AZ38XnBEOktFpa2etgqjRhDI+wvK01wMGBE=;
 b=pL1/lCKZlrMmqpV+p2hOXQA8pmggy2PMhdD14aPwM7ndIbxv/6HByvEWUYmWfAR8W8
 UuVB8W+vHjQky7T153x93JIQQlNuHxnAAy5I8yjgXt6qpGSTunVNDdPmZmuUYeuq8ZKT
 6+Ug6oC7ANRImGsB6w2izKjWS3d41ldDiklaWbF/ZyBTWTE5MCQgMhKAXLV9zKJW8JKU
 4Y29WSDHEffQ36r4gch3fxWmbiRCPAjG8MWt6srTffsxOd9qpbRCP0DcRezfUSwmGyBr
 uDnRrIMkDMxdlCdliaoEaAbuc2KPUebZACZJYkVv8zlkixkuV9pAgItU6nQv2ezYxS/i
 +gnA==
X-Forwarded-Encrypted: i=1;
 AL+hErGdKU7K2+rSbY8dv5CqsL34ZpTuTt7mNKFkj1FVrnTqLTQ9fNZEZHg1wiNbHBhIe0M/xLZcFXHSLg==@nongnu.org
X-Gm-Message-State: APuU4Z8erPPPsMG1nLV8GtU51/JdubMdIvMREGY6WWmSrb45a0zRraC6
 LnWywZ5afLlZ/J41oYqqm4VY2U89smNC18fiDr/sdscQhBIRqavq5RFssPt8b6p3rbZ78Vv38HJ
 TJp901KRihjP9gQ/KrQjrzpIc69zdESgjPD86jJDWkWev4Yn+1DjHcwk=
X-Gm-Gg: AZFdTZeaBjO/Zbph2G7XvFsN7p+UGqVAcLyHcUyeo87abT//XpLTgdVC4okXGhzMVGG
 se1rWaute87cYbZDQ9Uzc+OlcZCz8LF6WMM6cxKDRjT0Im9eLT/wwMAa6Sfa49DL59f2yWAgm1D
 D1Y3NO0BZBHMvCx5POtGnJEHe4km/9FcT+ap0YWDJufRHWvnrAyMApgL97IYRdjndJWxuxLC82o
 uB0zjLS0hSgAJFYukTwdZHXf0Zr9wACnn7qTY71MXI3zRy1mVeIdVGVxedHLI5ZD9xos+Hf94Yx
 dRK1C2Phb9865MDL2JyYn5mUx0U5z+7MCPLeXBkW0M1xu5usfWpCuw/G8tAlRJ7lklx6nEuCKKZ
 TvjiKNQgVbtFe+Y1ilsSkM3SZZgpr9SB3121cjfWSeqVI7G9VvcT08iXWZ7pDQQLRisO3y5H74w
 ==
X-Received: by 2002:a05:6820:4dc7:b0:71a:f082:3c7c with SMTP id
 006d021491bc7-71c5fb51716mr7451758eaf.26.1797277977576; 
 Mon, 14 Dec 2026 11:52:57 -0800 (PST)
X-Received: by 2002:a05:6820:4dc7:b0:71a:f082:3c7c with SMTP id
 006d021491bc7-71c5fb51716mr7451740eaf.26.1797277977186; 
 Mon, 14 Dec 2026 11:52:57 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5daa4a2bsm8625778eaf.4.2026.12.14.11.52.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:52:56 -0800 (PST)
Date: Mon, 14 Dec 2026 11:52:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Drew Fustini <fustini@kernel.org>, <peter.maydell@linaro.org>,
 <pierrick.bouvier@oss.qualcomm.com>, <mst@redhat.com>,
 <imammedo@redhat.com>, <anisinha@redhat.com>, <pbonzini@redhat.com>,
 <armbru@redhat.com>, <michael.roth@amd.com>, <eblake@redhat.com>,
 <farosas@suse.de>, <lvivier@redhat.com>, <qemu-arm@nongnu.org>,
 <qemu-devel@nongnu.org>, <jic23@kernel.org>
Subject: Re: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for
 MPAM cross-references
Message-ID: <20261214115252.00003e2d@oss.qualcomm.com>
In-Reply-To: <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-6-ruanjinjie@huawei.com>
 <ax-qZpLZIm62GUNL@thelio>
 <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3OSBTYWx0ZWRfX6X3GQQAOeo8T
 rvvJoc+rVEVP20pP8fIB1OC8mY0N1/g55gR4SgtpmWu8Syy0Cq49F0eqxRMnU7231YiTg3fMVBg
 pSnqGGanXF1CiR61ge5ciKcxJqBLOA14WIoign4tkuSwpPF4IAoobfQvwJAiYevrIkYJr4VTfqN
 UZBP9LMv7Ud5pIjFpKkQgsrm175PqsG5fxaubRArLj9ZbxTrB/W0+jCsRYDBTcAErdJD1tAhpq/
 IhWOibJxn5ItlLZqqXqTJU3yzLp844Oyf5FLGq9Nm8EvBQP4T0iTA3lsJsZ06IH6LVAAeyTMhpT
 axmJqkj/JhuI6FrnWtpABDz4ELFsTA9/UVUIXUBGX3o+fxikPviiGcDvgOVHZvUNT3iwlPN2V6F
 7Gvi2X1Rnx8aqwx2QicWsKWilmVPHomeg0ev1JQKm/HzPtCPD/2+t65dbs47IBPhgaEs7pbx5CD
 RIL1SEij3uWR9/2GBlw==
X-Proofpoint-GUID: nk7jIoa8VMjXZbN6AV65soBdrgxofnoS
X-Proofpoint-ORIG-GUID: nk7jIoa8VMjXZbN6AV65soBdrgxofnoS
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b20491a cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=i0EeH86SAAAA:8 a=8-CHBYM8wsp8IzyBc18A:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3OSBTYWx0ZWRfXywD9aLoYGu/H
 F+6Nw4699K3bBMuK8V0c/R0+uFWQgsqV2/qZm7GOPeZcG8thyt3xbvwpECdVseTwirKkZrNhC6y
 qesMWB0jV35LeID6Y66plspg9259nL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140079
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 21:01:08 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Hi Drew,
>=20
> =E5=9C=A8 2026/12/14 16:35, Drew Fustini =E5=86=99=E9=81=93:
> > On Tue, Dec 08, 2026 at 11:57:49AM +0800, Jinjie Ruan wrote: =20
> >> The MPAM ACPI table points at cache MSCs via a cache_reference that
> >> is resolved against a PPTT cache node carrying a Cache ID (only
> >> present in PPTT revision 3, with the Cache ID valid flag).  Without
> >> it, cache MSCs cannot be associated with caches and are rejected.
> >>
> >> Bump the PPTT to revision 3 and give every cache node an ID. The
> >> encoding is implementation defined, build a 32-bit ID as below:
> >>
> >>   bits 31:24  cache type
> >>   bits 23:16  cache level
> >>   bits 15:0   index of the first CPU in the cache's topology container=
 =20
> >=20
> > I noticed while working on the RISC-V RQSC series [1] these cache IDs
> > result in odd looking resctrl schemata. Linux uses the cache ID as the
> > resctrl domain ID so a machine with two L2 caches and one L3 shows:
> >    =20
> >   L2:33685504=3Dfff;33685508=3Dfff
> >   L3:33751040=3Dffff
> >=20
> > This is not a big problem, but I am wondering if we could do something
> > more user friendly. Maybe it would be better to=20
> >  =20
> >   bits 31:4  index of the first CPU in the cache's topology container
> >   bits 3:1   cache level
> >   bit 0      set for an instruction cache
> >=20
> > The macro would then be:
> >=20
> > #define PPTT_CACHE_ID(type, level, cpu)                          \
> >     (((uint32_t)(cpu) << 4) | ((uint32_t)(level) << 1) |         \
> >      ((type) =3D=3D INSTRUCTION_CACHE))
> >=20
> > The schemata for my example would become:
> >=20
> >   L2:4=3Dfff;68=3Dfff
> >   L3:6=3Dffff =20
>=20
> I'm fine with both of the two encodings. What suggestions does everyone
> have?


Don't care.  Drew's version only smells better with relatively small
numbers of CPUs.  It'll get hideous again with a few hundred / thousands.

Hex would be nice for the resctl print but ah well.  Let us not over engine=
er
for that interface.   However I don't mind which secheme.

Jonathan



>=20
> Thanks,
> Jinjie
>=20
> >=20
> > Thanks,
> > Drew
> >  =20
> > [1] https://lore.kernel.org/qemu-devel/20261129-riscv-rqsc-v3-0-dc15db6=
e9915@kernel.org/ =20
>=20


