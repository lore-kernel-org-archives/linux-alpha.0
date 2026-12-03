Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265679;
	b=ZBdP7apFZsF3qg1gRb4+xYbwgDbgi0xiJa9JLfNB4j9XARBUFEMlkhNN+BZIpg9TuZEr
	 OKa7LXfhD/pjj91tMPK00m4vdztxOZWIgTEBqbxogXZmSUYpEk9yQpAU/LypFsm6gf+39
	 TfMWzw4M19LU62dVuZZtdD4De4ctYLqZvLxA65G+n81BbGGCzXqLEjQ8vp5mgdGaPkYNq
	 OzAqYw0tqdDVyMkEA0UQs9mPSfFHpNDNWNMruDAWq8/vtwLh/6SqaENlnO+0yuYCSJJYf
	 9pazmaUhPu7bf2dFcH9+B5ZDKGJzZrelZm3adIX40xKWp2Mv3hde6+qyOXxxW0iyX/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=0guuN29Co4gagHPwN1LofLXPsGb7MB9mDtnYAPLlAKMtbEC4cxM0v9HAWbFvottI3Mwg
	 UaVnYh3DJEMCz3fDiiu9DGJAEhkxKQAWytUoPukvI+saRYmo5mwV/maZUaRND2oxy+zGm
	 jXb+dUvKrS8XPFPkKTzkhjl6v1DA8vNOaOVx4FSEfqTUcUNO+JNOthz/2Q/Al3/9ZDjVG
	 rDF7xHb24uPdrkZNVYkjGrCkMnIGvQ3UNCkc3WBSn3/cRY+Y5GfK+mcnmihtYyvXYUgDX
	 z/F/CtOkJrMHm0J7rC42x3jNL2+CPu4fHYEbr29D6DDLQUhWZAgteLtzF2g2ThBZ17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA40C606A334
	for <linux-alpha@vger.kernel.org>; Thu,  3 Dec 2026 02:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA40C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so18783517eec.1
        for <linux-alpha@vger.kernel.org>; Wed, 02 Dec 2026 18:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=CheIBSiYEzGHXgAklL1J2Lh1hd9EwOZ3lKXDO7xlBVfQu3r4e79EzTkPAfLc1Jywpx
         wPQKbsd1l3bY6l9OMxNdq+Pcqzya5155KYmeuhqxYkcE7/hx+QsgO+vu67vEJ6xH/2ET
         imjdxp/ZPktaXMwp6j2bd6CBYLKE3hTG4IWQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=ckNka1W3dr7sL3Wz1hGo5hHwYVE6jIMvaE0Rs1tA3U7rH7uexChgV6wf0wwn4ck5iU
         AiEdv6pG+nSUGb1BvXIRj7ADo7hsYjeOhwOAGMmkaP7sjfiFYqWHRl+Gd5DkjZlPZwQB
         0uEnlYZyJ1EQZUXmMd2v1Z8qKGimo5nkTWkK3SdqMCmjnIWksRf3MIgsW7t4iA1cIoAX
         eF2dZRTYlzs+FhMd+pZCmiRX6eK1f0V35X4/OdmBPHZrW1EqvlBaOlzRcTfrMvBLyyww
         nJEt1pLtqfexufmLAv4SLeIoLawyXlSl0CI82c8jzk66FDLHewkcS2VgU9jLA8bOtC4+
         qg4w==
X-Forwarded-Encrypted: i=1; AL+hErHNMXqgklA6KX8sy45h/vIwgWGjVB1PgG92gBokLPO4A+G+01u3tFhxxV/YXE6QrWUbhM0jncEc10h5+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tanzwBRZY7eqOqt94rlqbKbelFRmneHX6sAUfzdKEt86lSpz1
	9ZxfZbV+8aqyyM7a8ATjqIyNYbSNZkPxOi+vFa4LkTgzXmFEEuBCKUKI/evbkhsl1A==
X-Gm-Gg: AZFdTZfofBKcSzuNnCh7MZSObNkG0lRYcqEErIeeuX4STbUIbTjRNGTnc6zZ2JGfcdW
	2f+3UQTEp2XRTTx23u7Auq6uZzT3uixoYtZPxOahcDrZdyNCLNK6gNb71W/+cD2r7tF4z3EtyWj
	yFpSh/61c4cCGajD3SAN4EgWinHKmYdjXJHvBFpj+wN96k7YqxgPnnvOnRNCv9Z1EAyYF7zVUVZ
	D72+WPZROfjzMeVOXgP9kd/Ctgaild9wD1E2bx2gCmdJY3eN7gNpz+RJd4GgeqReI0Fi40IfLVG
	8HgEku03ZgfMQPTr8H4l0EhIm/lHTD1LT32sSzFquOtxDBtacfsQwDfqo2Lym7yNB8a/SPcofu5
	7KFVl6IKtn/pJHohTDG/vHmELdW0ymVR3yfP9RoJQMavJtPwdfUgM8Uo9tlS6291FqmZBLJayK3
	FhDmOCh9x65RY21quJGzBF7Hv2o8bX3aWLxJ1kPvv6OV9i7weAqSjDt5uya1btf/qBJQPlCv1z5
	NkAo3sSMbnTxRF8zdN5Z2gh/IuC4q79YiYuNEhOPIJJTIafcLrzqc5shC91xT7jSwHjdFafL0uD
	Ec6msXPcuGK1Qp0/aLHbJcBwDRlzlN18bGU0NMdjNjDtYlPv9sQoVZgVpkCNwOqYNvmJxLYuCL2
	tsEoe/Wc1jHN7DA==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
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
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
