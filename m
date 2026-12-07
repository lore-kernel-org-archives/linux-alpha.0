Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612292;
	b=OPokFdPhjBzo+TwNyc7k8dOLLp00Uwt9OPKdpCx2s+e2a3MyFAhFEVTbi9Ta2vkK4HGl
	 msBzPs3+fazo3+Z58VZms189z6FL1iBVn1HMZUhMmOENT50YBCDo9H41/15rYZBRPOwAM
	 /6OqKOK7S3WMYNWjBUqkZLUqmti4QaqwrWoAbyN3mvgEo5E/4WNDWHJIx0gn4ybZ4UnIB
	 cKbQ1v1GFS1pNaCMuYs6wZmVIbKllgXKm1WGg2EoHIZhciUTn0oTFZv0eZL5S7mbJT4yH
	 XWajhpGyDGCRsQTQIjxuxAWHO749M5G9H+1fldG/Sd928dGg/LMeVaO9680GSLgLgZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	b=Xj1oDcD8VpfeAezJItRxEDPjdDCpqvBCYspS5OwHENUOFND5oMoB8FkA0fzMVv1r8oJG
	 9wRQMxy7mXrSeKw6HuK2Jmhk7OMRwRtKHO+0DC+fRO3n8PjIjO+3FrEtwaUPCi0qOFjRK
	 XUJH3AFXvWuR19UmW3yo1FWDwNJ2J84V4BR2G3l/5LsSbtA/D5hBxCFF7wd5nLwHLvl0N
	 PvY5UoId+dyreFmiy5lBPWCugGGjwn0iQks2ExAvdfez0gDgbd/BvYcMQ309Ezz2/Jyvv
	 G3gN4ESV9D9e/KQL2pZNVXB3gm5GCDJ9vgNAlpZS2eWvAPq9H5YR4GEhTFN/ooY4jFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6F4606A337
	for <linux-alpha@vger.kernel.org>; Mon,  7 Dec 2026 02:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6F4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so7100055c88.0
        for <linux-alpha@vger.kernel.org>; Sun, 06 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=JlQiSnFg47loE7XOhEBTjf0AjYb/s5/57FgJcBigIy1WBoaFgls6T8iszOqZWG0gpi
         kT8EWDhV5b+ktNDKEZb3xquLOI5nqRzlFretf4Qs1670cd1LAQByhZhB0ok7J37UAyn0
         zwv5SSDuRv4QJqypI27ODlOIJNETevWX+Khh8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=R+S7p/c7wblU/RnXLx0Nwe0j3DIKCCWttvwE038ICC3v8xxCEMF33l3myeNsDO3my0
         9ml2aUdyFAuEnkCEGD0orhMeYDJLo5aME/dZ1hPUGxKb2Odq3qrgN5zTfkUmCmjKGN8D
         eUwGo7zM2tjzC/7/rfTnXzggZ0xzN7oeFqi9CCi25Xu5MPR5J+r3A3jv5SBQLLMEkQAE
         rgIGKM5HFH6NZNpXZzNrwwnaRIRoPaJEErqGWVN6ny51gqs9BR7ikrd3HiumZD5Svx7A
         RKPQR7DIfF4NYPcyzoMhXcy19OZYCZZhD/FeJLuaSqCE0WPIANRl9xfBkXQgCIQZRE8Q
         vFkw==
X-Forwarded-Encrypted: i=1; AL+hErEV6jNqEwyEjISNQCo+Tc7CXmMoM5RKPmtXz3G/+x8hx3VLdQJkP68ZDYWwn2891vygTQLptpWjOEESsQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8q9URKpPTTDKBGPN6KfRo6j2NCD4rGdG59hbmrzcSJq4WgHhhy
	o+pfaeq5vo/wzi5WSETp+wHpfAkUhTaofoYGCtCNBKQnG/9Q+LcA129Tn8x5nVC/mw==
X-Gm-Gg: AZFdTZcLEDcylFXqAz4RPxbgMLcdtqy5sJgo3tEa+1jp9b8fm4l85VPAnNmBhGOC0Pz
	2MkMewGZ4VlgxCjJ2Z4DFmjlw7U0c6o/cLhy+yjlYD96l2rA9IA6zCJvGUVvuqe3Z9d3lfgW/TK
	q67ZF9R1Yp5/vyug3vB/7FH30ygSi/G0+LfM1XqO4gt8MZOVCZuevb3otzKVN2oNnrv2nIgo6jb
	U/2f5k70PbJmxjtOfYLq5dmNegPD3KxBmX5PsXl3vGZs07yY3muHT7A99c0sTa59ZX0E5Vjqyc5
	Rs7gPisQHjJw2QJEB4BWN7lmH1PfVOmExXFEsfO+81bDV+2um+HcZ2WNiGfPcYhvaiesB3H6VNw
	5nYp+iMaORBvvHl3QATRMYnEMKvXshEVc+T3OPEUwNp3TmkylRLgVxfv2yRxhgzGMGb9gx4l/Aq
	+OuREPYl0iUkdLJRidveayFkLqWJyxFmn0Fc1Vr69rlseU/CMg64kgBzZtOgmzSBUdgCGKcmwmV
	5cycZ7yAt4+JZVu/uIo6ZNGNy+zSePN1aDu90dcyC84eS52eyj1Wt8oI4/OWTVWDMEAMXthOXl9
	Krfes3em8O0BGEMIxA7OvATwRQoAk3mhdxVwHEE61ymlf6UpsPxO7hRBF6dWjqvhLma+
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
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
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?
