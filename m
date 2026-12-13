Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200900;
	b=BbuE5azCvfKeHj/zz0mKM+hiF0VCGOxEcihieB0VC3nEQiAnvy5JAli/epBj0QgyWzof
	 EFPQBAcPNbbLWND6PYg/A9MLGn0S/sxdVWwca7sH1zQddD+STdjppGGYnTUgxcDixHk/B
	 WGLIJNh0s6BRAmOukLnTuOt5ZgbvQ/E7SNIDZOwSALR0ARgiOttxeO5+ysopXGU4HL69a
	 7Xb1j6cenLlxoruVXylijlaD/naLdTioYdkd7zKHFIF2YG5Hb1R3WB7fleaIq0xYNM1vq
	 VjbWxX6gjuSMwqb4/dNVYmS6ata3h0Q5dSxtM/icExS55J8va4aL/3YoKPzx83IZOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
	b=gRQWSJ1fqE1pmB+AdIjAZjCiBaM88qm0DwaJyKmfjg7LnLldntN1wJxKaD9ce/fzLKsW
	 ZzRBXNv+db15O29AinlXv2e6polcCI3LOAs+nXUzucxM8s5W8IjVVBN/Ohn/aWi4NmqpP
	 Jcl8IQtX0J2/JcTJxS9f06T1M8F6gy1kzC0BdsRzMASc71XlUrq7XaRDcRH4N7Tut6NoC
	 z6ZhU7kLKhMtY7TYcZzxgCQ7OMjkMLSj62mFK1oZz2mkjBTJDCWA3EyyWeAupe5UoX1vQ
	 /6DVaBweeFp7wvuOG2Iex+ozIG62XdJHvn2TKfPU01wx63pErpOOYoDs/MBSeTkMJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX3AhNMW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C0C606A329
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C0C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX3AhNMW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDGeGNN3229094
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=; b=AyailCx8kpsvlMlb
	TkAIFO50emn2JETPKzhvEqngFllWua8SvK82fkgVI8j+GrYNg0Toc5fHFuugEH6V
	WbvFo44bcqA2/fNKC0SNBalWZxJL8LN4pj5Sr4Owf4oCoqNa8E5r5jh2mBzhIvKB
	w7vhfZSFCLBb7j+DedeFT0yNn+4WmSDMTBix4XgLvLvo9KpR0xt3KY/kKNupF/C4
	MMfXMR3ZpHbPCqevu5cgH0lI9XBBECcZBECEciyLO2URUZUabpqzwZOKykI71okm
	dyK3OyDa5np95nDtjIRvZ2BACebukCg7KBgIr5h/MDv6C+1eM9PVtS1lHf7RIkRU
	PuKyAA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqumj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602169ed7bso6254981cf.0
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 14:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797200898; x=1797805698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=kX3AhNMWUOQgFBkKQ5Sni+0AlkMxj0rM7uwQgTpgVflp/LHXLKtpRaZfqeOWe/sGgp
         g/u6ScOgpBqfwB670Pp1ko964Vm54/1rfr5Bu6FOUYKDef+iqMUdfftzDDWK9+BAm0vM
         IMF91ATtiXVTsYdDBzObeIbcc+mRkNOwT8a/PHAZq8XrOh3zOn2PV7q8w1i7ye+Ay9l/
         oD03FPobUPbNptevr99M4Oo0XAJgEYTKIyVmQtfJoxpLWDpYxSSanxOhYJuwVpshVh07
         3SW02OYBr2aDXp2QTDuHQ0LR+p/miiuYxFGeEOhPW/m6/ZA6dEMUdj7JZ4GPmkk4Dut0
         Rf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200898; x=1797805698;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=lUHLG+5AYjjm3Vob1ot+KgZTflQvB4Y+e45FoE+rAV1uiAs/4iMgGYENbL/FpyL00o
         C251QZ3wwLpfIK8AR9HejTaRojJsWosJRzLyGV/f8qI6huHjWxLDkMeYWznUv5dtTOC8
         dJXGX/3GanDKMND0MTgXe1a1X/pE/76d94eV+++hBczRCtiiuYZBkVLUXBilTMJjXU2L
         6wejXEW3qo9aYOmp/1PL8WNq9008jln9llAQ7kzzSVnMuy0bvuAJSaXby9SSEz0eGC8V
         +8b8fUn/WWlGn9f5OMGumIpy9ls0dDYVVttws0kjJJB1Zj5MeaVkn2n/aO4BrfKlibP5
         yF/g==
X-Forwarded-Encrypted: i=1; AL+hErGzFztE+K9Qnwc0jI24Gno2t0CHya+pX1VBFxL9ZUqJKQARYekQDSdrv5aKgkJtHyELjlVCnmfMbfNHVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/XKy2lhvmn/RZdPalZ0TyfsU2bhR6R56gIC1WcvcsGX6uLc2jP
	f1T1vhpsZZX6SS0bLvmJpDCbd8JbYEEdmSGb5Rw8Ppdt5yvaovyfPg3fRQ4nysd3UrEY7prx4uQ
	lbXeI4GpfulzprVyeRXMtALIpaU6ArdnT1Z9fy+GJvxowREovljEuRMgvgyWaBELtZQ==
X-Gm-Gg: AZFdTZf6t/RQ9F/B1evNf9Ox2/Ffz3U4o+Re1koh5bhekF9WhuOSjRABpp1bcjMgxEB
	FtQic4UpJqKmah6AzoZs+JsGvtWhPpuBDGZ4uqdBjVg1EWMmyLslhON/F6wUKyaVY320LHc08iV
	1lZAmuQwRWQjVC5Dv6/y0n9A4x3jgFkhWJEttd3iQ1zcuBPaEm7rYfDM8blKjgvO1jXT47M1XV3
	fr07igVbs5q1f9/vDyNCIdj5+YA2DSOx3ANQb0YC4bRFWcb6MHCKsb0rwnf3C4G93zeXpOAEkTg
	U69WOKsuDMs5WxMEYkGAS6PTxQ5Psk31EjHPxu2ZWT8gZedv0SIS0RrxY5cFmEFgCiiiwoHg/zI
	lurQRHkPPhlVXTdqfCmGlnHVR4c5TivUdypH0hOU8mm+2DsQhW2Pk48csdN+rp1ssBEPH4yTBMV
	4ffDmP50dmU9y2LZOdNQ==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250731cf.74.1797200898434;
        Sun, 13 Dec 2026 14:28:18 -0800 (PST)
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250241cf.74.1797200897977;
        Sun, 13 Dec 2026 14:28:17 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm6341703f8f.46.2026.12.13.14.28.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:28:16 -0800 (PST)
Message-ID: <94e10187-70b9-4aad-8732-80e3e6458a61@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:28:13 +0100
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
Content-Language: en-US
To: James Hilliard <james.hilliard1@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Helge Deller <deller@gmx.de>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yoshinori Sato <ysato@users.sourceforge.jp>,
        Rich Felker <dalias@libc.org>,
        John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
        "David S. Miller" <davem@davemloft.net>,
        Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>,
        Max Filippov <jcmvbkbc@gmail.com>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-api@vger.kernel.org, io-uring@vger.kernel.org,
        linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
        linux-fsdevel@vger.kernel.org
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wXwvZ7okh9Kqvmt522syDxjareRloWn2
X-Proofpoint-ORIG-GUID: wXwvZ7okh9Kqvmt522syDxjareRloWn2
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1f1c03 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=j-Tuh90M1zDYSXcz0NgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfXxNmOnCwtCL0T
 QrO1L+KkhTk05d0Q7ReKEvWmROH6jJxrxb6lOt5eWGkxgYts6kXG2OBue6GUhEQthZ1YUvPdoRF
 iq8VmdO9cc+RL64ZXJfLZiyraH+xzlA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX+RDu9Nkr+JHp
 Ty2GgPkAo+uLuiOCsamtjJwLK/yW7tPNui0joGs/zz5bK4wmhTnuj1P74dFY/IzlOJIrGefHw3B
 Sazmk4LPVy17uOdX8HNGrbr3GPnkjbRDEsM+3N+kZm8Yj8mcwFl4Odg6eRtBzFIb8w6uJGkcn/G
 2F/ZL7/UBBQBkh+0005h6plvJ2eMlaIHvmFEIpcouxjBUW5rFgGIRXKEGzealqNPaeIEn3giM7T
 0Lwi44TGQZ3SCm9Uz5e12bueu4YHdXYTQCUAqSv8l8uLJ6ou6gUg96AP/ANzcVxSHSA3kpYQ8Zs
 uTUqn7s/pQc+4zT3UVZ7vJV4dJ5JGLootBvfZ1CeIlvYeVtKENBI8QiRfiFtJwAS77kMsilkGaT
 g9c1AwDYRtqZ1BwQlQEdQcMwwnJNvplZVdQ7s4XAIQ3C6q0hW4tPyFQNwYWzq2fnllXFox172nf
 1crPqBea8WV4iIQ6Dww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130088

Hi James,

On 10/12/26 20:28, James Hilliard wrote:
> Ordinary TTY writes do not reserve a UART through physical transmitter
> completion. They cannot express a group of indivisible frames separated
> by wire-idle intervals.
> 
> Require a writable file for transmission. Copy and validate the bounded
> descriptor array and payload before taking the TTY writer lock so a
> user fault cannot hold off ordinary writers. Serialize the hardware
> operation with ordinary writes, termios changes and port removal.
> 
> Drain earlier output, reserve TX and let the driver release the line
> before the first guard. Reserve time using the driver's start reference:
> when the first byte cannot be timestamped, the minimum interval begins
> at transmitter-empty. Count a frame only after the transmitter is empty
> and the requested guard has elapsed. Defer priority characters until
> the message ends. If the hardware cannot reach a safe boundary, report
> I/O failure and retain TX ownership until shutdown rather than appending
> ordinary output to an incomplete frame.
> 
> Provide driver hooks to commit a complete frame and to bracket RS-485
> direction changes. Export the TTY write serialization helpers for
> modular serial core.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>   drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-

Too big to be reviewed (at least by a regular human).

Splitting suggestion (also helping bisectablity):

- export the tty writer lock helpers
- serial tX reservation (most important change)
- framed TX caps reported
- framed msg validation
- transmit framed msg
- RS-485 support for framed TX

>   drivers/tty/tty.h                |   3 -
>   drivers/tty/tty_io.c             |   8 +
>   include/linux/serial_core.h      |  68 +++++
>   include/linux/tty.h              |   3 +
>   5 files changed, 694 insertions(+), 17 deletions(-)

