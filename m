Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4077606A33C
	for <qemu-arm@archiver.kernel.org>; Mon, 21 Dec 2026 18:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOSmDanr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tzk43sZQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfiXZ-0002zm-Fs; Mon, 21 Dec 2026 13:55:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfiXV-0002sl-Q4
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 13:55:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfiXT-0005kp-54
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 13:55:16 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQx3Y1569698
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 18:55:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Sh0PdnNVZvGrHuC2GDqMfSqtwyULdgA6h8+JgqM+tP0=; b=cOSmDanrMeMGBwuS
 mWIuq1AD6ITNxqa4GkGmf5woF6ZXXb0x6ODPmCFYFGcToQtRAlN4iDFKVtNBYE2e
 aKAhg3qgp84jcQNXVFppkwrn2e8TjGtCWmlvrskrZyHKxk4qbRfTyP/D+qF4IXam
 lRMM0FZu/EEp8ySUPb1imY2qjj09my1P3/LxdWhOFjzllnbCKGdrxwbly1gVRpU4
 GEMaQYihy40750f40bzeNYf8+m66YGw6Nx/JjhZX16bqL/YxR6a78H5XgiSWkpyL
 QYMjgGel1IecAzGUEzqNk62CzeD6FElHUdLWsiLnTe0KevChYFKER3s+i7Dv7Qvx
 /AkYkA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rjjk9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 18:55:12 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso4533032c88.1
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 10:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797879312; x=1798484112; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Sh0PdnNVZvGrHuC2GDqMfSqtwyULdgA6h8+JgqM+tP0=;
 b=Tzk43sZQCLEGPkYftV6mlDl3h78/R94MPoaNZs7qUrXgYUE7rKUIlX2npdypJQOZZU
 n1ks2xdKlnVkpvg6rdvqqvOWenHZ+pjy6B+hB0bzXDbCSr1UepnDDO7Se/XNNqqokb8J
 BSw0C7vhZO8XJoVBfAmUEsu/bPFRHDWjcw/EXQdP2E+3S2tgdxCuC/h7l4wyqaKDMnvG
 Ub1UAT8881QfOUUbS92+hKlbz2T7ySWcPDgg3HkkvdbmIBDj0s7Y5fbQwH9maVsP0PCM
 HUY7pMnq+N/xT6fGxajP3JLgddX2zXiacw3ZbJNQ5OEhlH//b92Fk7CkUcDAyvjWuQNy
 JsXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797879312; x=1798484112;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sh0PdnNVZvGrHuC2GDqMfSqtwyULdgA6h8+JgqM+tP0=;
 b=t/PYtq+ojVWwFjU7AgCP1TevaxdK4S8BdoWF2D8+vclgJ8sgxJKhRD80HVRK8IL4m5
 B7II9tXI3mPeLztF88QfJby4aNS5kfJ/ShRxzTzHr10vvAqzP5h5zFCmHwViB/TKrHrH
 iZEeFy5gERs3LM8uIeBkXn83eBcr5+dfKYGxcCi8jfHMhZbQOrszPGMeF+VPztr7FjF2
 UzwRsvSZAbIrjlCkZKJCPcmOYWiDZURguW7RHDN/+YeoMVhXW+9Cwgihq09J3sqbs8cv
 snIe4O5wRUhb5DcHJdQyPTXONZJSvhX0OijFi9fQ0G5izcGHm/ILur28zrnyYtjn0AX7
 rnIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFBb2+yu/KXeIRKIDC1iwNiVyBIXLO0Qis4gp51M7L6fsUOUKyV39fPC1uz0r5rI+CtsgmwphwqRA==@nongnu.org
X-Gm-Message-State: AB4q+uH/nO6f6nSXHFvRDa1x0Y5JPaL/UZESCMSnabUpUu27hmwyaF9Z
 PGGCPZsdPiHN8a/kc0aPr8UKY3TUtYob3sfgq4mA7K9b7AhhQlfj/hZoo3H8ZT+1vM1ba80Orhz
 m50CAAmI/chzQPdsViNjcDOH1CeFhM67++H2gXlmyjiYf3wfo645N+7U=
X-Gm-Gg: AZFdTZeu4e+qx6QsrSROg4oTMdoZ3dMXStSDfCp6i8ScwoxHDIaxZKqcmdoMB3LYHVJ
 RwQnHhym5Y1nDM3aLiQxLzlbP74K6Bih0MqGykrnM5pr1UVFuVuS/UsUkxojyFdEWgo7AZNO5jl
 c1/R/7Ltd408wzo+EXit09Ij2YF3Oy9c9/u9VBn2IUVa0bKJ7fV8hyJhz27v5nC3tSQPKmr69b+
 yXMcNlvtSHoQpPyX5h4itGb8L6hLjjdWL1odooMLNUOlMga17yIWjpWP6axuZbfBuPwo4xYmU67
 azkYL+0yaMIa5yl2IdaCldy4KHa8DAai9/8TfUZdEWX2VkRJX9mBvkzxlI9Dk9qEogo/7Imxa0+
 ZfSyvFjOiMFSAkjcSfCrGLiQLv/omYYY9lcn+h8+U0iuk9tUUxl6Y0aQWU/43MODy6Q2km4IA7c
 pKR2Ye821dqg0=
X-Received: by 2002:a05:7023:c9d9:20b0:1b7:7753:28a5 with SMTP id
 a92af1059eb24-1c14ee9ebc3mr7417294c88.7.1797879311823; 
 Mon, 21 Dec 2026 10:55:11 -0800 (PST)
X-Received: by 2002:a05:7023:c9d9:20b0:1b7:7753:28a5 with SMTP id
 a92af1059eb24-1c14ee9ebc3mr7417276c88.7.1797879311295; 
 Mon, 21 Dec 2026 10:55:11 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c49572fea9sm15637134c88.4.2026.12.21.10.55.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:55:11 -0800 (PST)
Date: Mon, 21 Dec 2026 10:55:00 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>
Subject: Re: [PATCH v3 24/31] tests/qtest: Add MPAM ACPI table test
Message-ID: <20261221105500.0000759c@oss.qualcomm.com>
In-Reply-To: <20261216072917.1129052-25-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-25-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX/Gi33HJy4Pit
 R4vXOdjhdFWlaD0UXpYVlYhHODSuWs+ASmajjQ2AGzn7tfyXMRwmith3NBC3kMr6yWI2FS/HsoP
 49Y00DBaIeng34pOPz8bs8IL+A4TDXNWqaAbzJODI6oYY+7J9KvNSxotr28jIUBmsGAhLVtN4P7
 +kzOdLuKhETR1d4X1oE4y6NgtG43am03iXDqDwIQQhCFJCbg1WBJDTnae4tc9/MEJ8v9GcmZ5HD
 7vaFei7LFnpOILALZSDcFe18EhU/LfRKa9L0fDBCdhkGdtDOMPkPwI2Q0YBPcsv+gjxDO0Kvbe9
 FXPAn/s3sWDAjjYARA3qvd9OvhKPN+IXmY7A32z6E/gIsCl08CtJ6SqitODzJ0Jj+BgH57VFkbG
 3usNZrB8aSpC8HmrjCU4HYhNmZqZpCbAdzzPZgOgnMHAnHnDAZ3XSAcV7MYfOHYDDfE73zf+9S5
 dMroQojHH1a4/mxjxHA==
X-Proofpoint-GUID: iaUwxf0Fny376FZfxJ84v8ONYIy-RDO5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX0gNsEQ+CObBi
 gut8cmyOToI8FPNdMAM5Ib9Xi4/rBmFaCmTikVoPoy+PhoKkQ+IIJvaiUFBXRU5b07qQSy4q1iD
 1bLVFU+wlzImgTI7NTI84p+faSJRalw=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b297610 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=geCKoaTOPBd-ktEqTicA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: iaUwxf0Fny376FZfxJ84v8ONYIy-RDO5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:29:10 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add an aarch64 virt machine case with mpam=on to bios-tables-test.
> The MPAM table covers the memory-side MSC and the L2/L3 cache MSCs
> using the default MPAM cache topology.
> 
> Use -cpu max, as the MPAM default cache topology requires an L3 at
> socket level, which the cortex-a57 CPU model does not provide.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

