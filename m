Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=grrtiZcK3L2Z1RgdsQSqYsnrA4BDILUhPX+u523E4U4Uml3Wfm2TeNXefPYjPlWg8Exi
	 tvz0ICJO5zP/Sav6cqOZcq50s+/GVbMhGTpUHJBpDo7Scdogvisr1R7mN2PrlvW6yyyDp
	 uBbu+qEWkyvZ65FhePeibSqQFfF98NDJBkasfqhMrF2rbXAN5LFT5wkDqnIM0MXPJmeG6
	 OZB8sKzYcfYTniqN7vKgpXaLil6owLwJSXFTNq3X+Fqq7ejGeORd6+Li+nwmrpgYKH3yK
	 W0jYINUis2LPUJtAFaaAo3VHYEeicRv1queQzJ4GMK7T6+uLYigIMW5kFSrOXptAUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=pNXwHdxAMlUR5g+cNzVa9EcvlZnZ/owoMSVf4F/2Wb+M+FnGjfsn8kD/LZvpCJ+QV3Xa
	 g2FEMwvR5EYnKXD6Ho3DY67THTSNaliEnHwppE5JKqXwOO04FHz5pyYJctyzAn8v0cewN
	 qjV7EujPXN6PNzaHya9odd9r4eOaAvToJJ1pWXf2JYPKl5nZ5Q82/mkgAM2yyIv0U+/a9
	 U8uOjL8iDDGzTcy9aKQkXXO1Ge9wxqadVE3dEAe2AtE9oWSRr8VspUL1IOTIdpt+XE/pH
	 bsBVW8HF6EAGbO3jQYdA0S2TUmLMYhOBZAwlswW1onrmzddifqMBy1YDKijOhRDBhDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C36606A334
	for <linux-alpha@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C36606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2892723c88.0
        for <linux-alpha@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=gvE7qsgwxR/QL/h9goys7SAHmfM2OrUzBVCylvZmvNI92R9znBjkFH8WL5e1yxcctz
         o3EkkeRibjJMh0en+PnuLaXU7xLvNbZofNXD0LwVNOKeHOv7iYd5bA4jjg/eW+CvXADH
         /E01yuco7H9gZ0iewLodKpq79bRuKgUaSo5PI54L/tj6Nj9KwumhalfXZGFfC8K0LGdl
         wEysCwT1QX+Y6ugn5DjSPofqDMbNUpXEv8sg2Tib8kY8uy80yLsLt40BvWE9yK5Oi7aZ
         TQMCn8HuqKKCdgnlhnWcD2VnYTlnS8PoFKVdhIKpS4WrsXWLeQkmeWys5jz6j7Dg9vmL
         hdjQ==
X-Forwarded-Encrypted: i=1; AL+hErH2JsXGQHUaUIb5c7XnPAEL/nmSoHOgH6RlM1OztfGRmxA//rojAP5u0YBy7fDScOhr5sSl1fr1P9VqOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEA6SbVkngn95E5dAVj/EzInedz2SYklNs9cmvBURzjdZziRMBv
	b/ApKOPCcb8/vWPYgy3Zu8y+mz4CWHsIkxP4zwsg01mfewGRDeI96aM8vt3XlER7CQ==
X-Gm-Gg: AZFdTZcyOMyl5qgdoqdJp+mDeRfQdXVWbJtRQEt3ug+xm3KJTzDMjwTGMEmrZdt/k87
	Kn9rdmtOVUBGjOhNs4uJebltn77k0DDgb5q0Ed2qx5gmF3qNkUAOr8l1ImJiJQHxFc62aUz5myP
	2E+Zd3Y+s0BN0aGFilhRoWea8eiDdBAV8zAFXwZR32J7sAnsggWvG11K7PS8xJp9Wwx++DzW26J
	AVm10jAXmfa2ij6i0rpRK+aavD7wJ84m4i+kqq/Wl9esP2H7lQVL1et3GZul3ckUaMfED+9CGqi
	sy07Rv2aVIWk4w3FU2yx7+wH4xLOYKjrBAq7kIbzren6GRSQE04gG13PrnMMXePmTiDnv63GGVz
	5Jti8Ejm1RBkWJ6Us4JgT/RxoHVo3D9um9HIHGEJaGUU6j3zBuTuaDMILOQyqRchTnQSRsihXGk
	fmN8hSrFv9fm949Bm6x2Q15PrOIC8Yd17f/90SxnS5p5lYN5uwmg9VQV8bAdJgl0E/H8Vz2avpl
	352B0xcP74EY50JV15sVU2JJt4NCjx6HyKd8MMdNBB/X98v9gmEc9SlDbT0asqSqYMaVoohqRcc
	1DAwutgmmbh7hpZw3ykBPLFlldM5OHMe9uRj8waq1tUL8Zos6z+jeE197xtwFDUWLgQ0xS0wqYy
	MysnqppiOBaBuLw==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
