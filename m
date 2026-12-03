Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264817;
	b=CtJryTfiCKuENyr5SJojgYdetg+m45iIl6FY24g6HTvMSp4kdwmPFyBYnpbzb0Lk1TdB
	 4lKt1NU1K+MyjRMJNANi36eBuYX/dvwa4YK8bSRtE8/5mv6p6SdIALFivCUPbknve2FAq
	 S9iOayGtdrTvAWqbZclG8ymQhdDBcrFHA1fG9DR3Jp/jibnkxXbKx4dw3M9Vp+0vjemrf
	 hkNWmsHfFxD5r9+C6pXn5MSFgRUQrxnRZ0LoJ8gAA6kHO2Vag0/DFWK7QlSt/vDh1Cmmx
	 G/nNSCHvVo3TW2KEnD6vaj9AGnq+YjwjhIYVR/V5QyrJ7qzYpuclmp77ALldT1IylYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=yRgiJwYRlmTsWZRqLmJYM9Q+iFs7X1nZrv0EeeOHmDOv5ujCUFDhjPcX40wgW0wbEjOH
	 qlUEdN0YOkMPqcr8Z34MHYliJ6OSshZu/ldtStil9rjjf5Ow7SHbgtc/Ix6XTAU4zbQgG
	 6hc2MaixcEUaoP2R+vazSoo4oXctH4eKrUWidjTd1592vr+yVbwzY0JQHKdqO846MyfkV
	 8/8eIwVjWl5+gB1CtxrPsrppaUaC6kwbS33ni/g+elGOdKBa6FWKlSz9rA+4swJRbn0GF
	 nN40bSFTFCuGSo8odiza8Kmmbe1+jawQpFlOGdZWCOR7ZZopMHXYBEQqlnSxstRpGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61102606A335
	for <linux-alpha@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61102606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a070781f63so6603395b3a.1
        for <linux-alpha@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=M5TwwB3DlK9lDNqPPwEddfUoPwbM0ZtsALHmtODjejA/7Ti4C8ieP0543UQRT+QU1N
         0NOarJubZPky+w6X6K8AWla/fqJ88+qMG41q8HMGWqJJbnHGaFzAp1zG4iu5YrguBLW5
         /Wfuj7lke6d02RHujwX7sb/CSxcorvPU46So9mhTC+axv92VliM9+8bLi5OacGx86XcX
         pFtg0VfOipKyoRqNwCzhfYbaADkE8SGhYM4+SqvcqwP3Dm1mYtXIEysaT+9AiOeOlxpF
         MjlbA/m/vJOwTyUUr6M6VZAyNZyEZFga9Z3Nf6E0fy7HLx7jwyIfUi4w44MaKMZ4GjhI
         ASyg==
X-Forwarded-Encrypted: i=1; AL+hErH03fCcdE6rWQuPpH4PbZB3i0H0ihhttnBSaHnqotRp5y6SaqusEJiUq6wH3qVJUZRJApO18kzP5H1mZw==@vger.kernel.org
X-Gm-Message-State: APuU4Z98QDexPnlDPbn5mIAf9VNox1Pv5QRgB40Kujp9VW8iwHqj8z0z
	n1fQu39tzIpXLPldeYA5vT9OQGvAMNWoV8ATtEZNmBb9p4AendNWRAOCFbv2cRD2Tw==
X-Gm-Gg: AZFdTZenO879sVtOfvihjxkPe7KUqefr+edqgsLYT4QD0iZt9wdKA+asibbDAhwz/U0
	WFAnXGCJHoCH0POWYydh9toQEMUQ+qrSFX8SQct0UnH2EpT8ynhUR4fd7//r0uy1L0ZhpcBq6aU
	PZDj4B5Fv4x/2qGAoGCzvl7DaH8rw/mGmtG9laWXxHfodTf4gq1K/AmLmQGH6ej3DAYlPVebNtz
	jXo5X2rTqajTtG5YgOI87An65/LzteB9m2Y1d0vrg/RgY2kYG/pkt/E56am1tk/1UuWhVuIhVnR
	FIBql4eMkZ/dMdum9AnoqNQmUnZ+9768cSptvtp+OyDi0Bxr1Lz5vdmIKXNWfdUFfT0nm3NJO04
	ERKKq983yrsVCuC/+s88oXy0DuSTIRnCXxEYDDaWwB4qv69cmH0P/XTXphFjfoKVEuDr9r1kIB1
	OMWgHguNFGvqcOMwnv66cS+r1pLgvh04xzaD+lhSYtUVlk4UeAnM/Ualxv+NhK9YCn92/NqQA2X
	0jv2S/rNP2sbYE5U9pOX577e/nnoXd+romowRhRsI1AUxwaYTFkY1q7NerHHTgx9sgu/1Ku8/qh
	nrxky/QqmAEr7qdUAipOP08Ci3t9JSd4eTLIv84D8FZ7gxzHJAEeMz78bwG6dZCMI83qpw==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
