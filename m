Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698347;
	b=v+9XPHhcM7EBSnv1ACHsB3QoTUDgJKRZwgsepn0mMetSwqtMakUV4hL2qj83KizFzjD2
	 qo0ssZKcwXnBultf3DrwL7cSlNLHOPyBUxluoBATI0ojrSZrcmfxJq3sB9/1Ld70xBFP4
	 2Do/62auMN3scqWMyEamwGQ0+m8WqnBUwDLRYvmaPecJENVUq+81cTx+U5TgiWYzuJ8cu
	 IjSiClzKqnSnoCec/aobqAZfeOyWmy5JB6wZt5waDUfBrRsvSov2wSXph4IO8ZYbW6Xf5
	 mRAorHRmdC5yDKENVm8rWFPecuXOV53AlSw0JQTgMuNw9Y57+IBhgZPlb6nsTmnjcLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
	b=tRexwSZKaOcnkiLvxtWXbaHoppvrk/PVlSUJuj6x2/goGMbkf7NR8xOX0txpweShN/sD
	 kXvFwjAGDx2wXuJqY4AsGgisNXtC2pH1VFEfn2CycWq8rjrx3SCYyrYDVjUiF62RiZvr9
	 MLBTCjkLtkI52DR2eqWE6tAePAahrjOxpQta1SE0PVGzd84xOPhgiLxV3UyS7af+YzFI2
	 zo2jpBqVwb8919iGGkOalwQoAEz7X4WTlwElYY9P+oirjfCAOGqCZDkCUt5xt3yMAiRFB
	 jm5HCAIG0TNSl2xrcUCseIDhdOseq4tvKcotyfhhuFJCuGTdZjbKffMJxTjyDNu66tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8STr12L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99565606A32D
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 02:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99565606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8STr12L
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso645892e87.1
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 18:52:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698346; cv=none;
        d=google.com; s=arc-20260327;
        b=qFdZl4LGggKzxQyclD9nSFSTWT4p9EimEcSHNVKaOFx34EIHoZdhkwmNn6MGs46qE+
         lp+2pj+s9m8GSYXF3HFgLG4jKAC89UooHR7/J0zuJgixT+AfTJJQUCMCoOeBPNimEhAQ
         b3I8WzUZymDjnWNQOrBlhMi5rnc+WkQC8hpdlcSactgYlS/DFMJEEg889jco0JA/oFPG
         Ci2Q2NXGbLALx5ym3ptRmYWG9ARCt+Rqd4Flfx3S3yskYnXfTZGcXs2KAs5KDToqWhr+
         SF7qpwS7Ul56stHEiWOZcWXp5Xh/6XgXLK3SnqKFnpQubs4aKIrLJj/RLtxKLeaHwlPx
         nOpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
        fh=dY5ff9TKYdRnHdL+DAwuSwg5kZT51Sk9UxuOf9+vuks=;
        b=biGusCsr+okEgDmyMzqhmzbnLYdyh0IvbZFifb1WFuN60rvdhukDvxg79STnxfl/Mj
         XFSwwG6QvxTGAZciuD6iPCn+V9zQop14eOJgtVoVAJmOzxusT6BBM2ffunkhQJ+DgmOl
         CanCswP1T+rmVf3FNy7kyVvpOnmYNCAcHNbBfUDA3YzrqGvjktw9K6zMoDBdo3JwTv/O
         S7xTFsN+QjClRiAdlWPu9NQzpX4UGkP/AVC7Bi8o2ZB9+XFDP7Pwu9CqWRwRGu+H49zl
         G4aS9XfrJch2+t5O7c0BhbtOJ/zABWkCwGxqDl+c1gZ4idpfl1B28xOTpa+GLmus5wdV
         1ZRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698346; x=1797303146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
        b=i8STr12LtUv3TNRsPp8ohNzWFAVQ8P9pXVLeUK7DZertgl9JE5C8NoaOL8KAq9KPKn
         bUx7/ZPKKiOBtIaB9Mnu7cjYe1nhvBA5Jj/OXAjZ/ges4RiXq0zoiJ7Qh9+ov9INR64/
         TCtLBFLD9sUXnQJh6wrsycZARK6T3TztqkZMUfLlc2182Z8yXRZgFXR2RlRlnQl+eaom
         qU0rcRXSmXkM3sVLHvZGJeJAEYC2S/+QJOF1iUC/1smtY+DlEu/6hE98slQ+DCos90kr
         EGNy3ZfiiZX8ezrBc25/dCEKO4j0yzIZlImXYOCnmfgEd6tIhIRtUpXS5/4eLTIcxCVm
         zEOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698346; x=1797303146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
        b=NA+Z4x2twpJRMWlxrcxyVZ8CdVCdkftEbY0UTLj1o2jNkqwdNon7EJ6PeZ6j9auW5r
         ugIrbqgWiuHOy4UPMEcdpN1WzGb2wb1NaySyeLnf9EUwuwtRIeAaS1nyFBz0TOaPD54F
         q0bMqNZUbYUQ5Tia2BQyDeWvD/AfLGINHDiuKs+VzKlyzdR9gbU6Pp1Y8pHvZCqRPEET
         4vpsFGCcvNa2czxLGsldNvFN0Ln1aX7i5ddiexiOV90rK2KqZsw/F2Jrnh3XWCNMVbG9
         v6pyNE9XuXQ+IKPbp6e2GDoAt6EA2i+jGC7D1dAJ9P4WiDKxo0JsNrIQbC912zr795KS
         +b8g==
X-Forwarded-Encrypted: i=1; AL+hErGxi1MWvowI2Lx/Fny59y59dlLPiE+lwEExW2bFz0okPRINH5denj0siLOT2OOv4cuwaUqaWkH9H/I96g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvmUxKHLWvcVOLR67sBH/O+oUarc2xPUEta7N5mlsWOTuZzMC4
	df2+sb8E5c0UFNmLSlkyDA5/1QLclbWpOUR7lOrIC0xqz95kxWzf9cuQd2Hz3R4KCHMPSqhMRo3
	nPS08Ajplhc2vv/YBK7vMRWk7HAwSjXwSpZ8x5+I=
X-Gm-Gg: AZFdTZc1+IYH68uKi86VmZbirbTeO9aB3VyYhnk1gW6X0x/bqU6wJ+hkWW2d9EwnWzk
	C/7uuxUErtvigdzN0HOHis6BSM7AYtfPIteFzPzWCxHKOa0fc8xLBUiiFY6wTZs8yYejSUrabcg
	hdXIIPjK2dOcW8LsLPbVpNfjD/d3OwgmSrRS1XqMYO0axfai78SwgQHlJslmjC2VKG8YcHOM1R8
	Kb1Eq0IpYX35L7GExP3o3f66S3QS11JjPbqIQ6V4oLxyBDPRDR4MAGtDn4Zs6xesctoGMpp8Ttl
	wGDJELBQUKA9YHalCyLrMXVUmnX9Y81fAaUlesmqZITKAOAjnWqlh78MvaE+m5vzrQ8sQt0aT+k
	4v452qbRwrKrTfOEyR7sRX5OxHG4G7eLN1rdZjb9daeXPQK5k7J+pv5vEyBy+Dja4FJMVABBwJW
	P4T066GD3ICBEcGdJeBarcTPovVyLku+Ry61/TXKiVXnp0WiTC5peL47ANWgqnpw14+PAsDivmL
	e8eq7UunNwu
X-Received: by 2002:a05:6512:3087:b0:5c3:abc3:305f with SMTP id
 2adb3069b0e04-5c3abc33373mr125392e87.9.1796698345522; Mon, 07 Dec 2026
 18:52:25 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127165626.1352471-1-linmag7@gmail.com>
In-Reply-To: <20261127165626.1352471-1-linmag7@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 7 Dec 2026 21:52:12 -0500
X-Gm-Features: Aa3M54p7TB60EZtvsMVjeMfGVew_WcZ-9ZNKEMMP_LoOm70BiuaJyy7rOpFbMTA
Message-ID: <CAEdQ38FmoG2iqqi0DK4Ci602WJutjgH+wU=SMDxeveAJscGiWQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] alpha: enable DMA CMA support
To: Magnus Lindholm <linmag7@gmail.com>
Cc: richard.henderson@linaro.org, linux-kernel@vger.kernel.org, 
	linux-alpha@vger.kernel.org, m.szyprowski@samsung.com, kuba@kernel.org, 
	u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:57=E2=80=AFAM Magnus Lindholm <linmag7@gmail.com=
> wrote:
> This series enables CMA for Alpha coherent DMA allocations and parses
> early parameters before reserving the CMA area.

Tested on an ES47 (Marvel, 2 CPUs, 8 GiB), both on the
dma_alloc_coherent_node_api tag and on for-next with CONFIG_JUMP_LABEL=3Dy.

The default area ends up at 0x3f000000, just below Marvel's 1 GiB
direct-map window. I hacked up a module that calls dma_alloc_coherent()
on the tg3 for sizes from 1 byte to 12 MiB, on each CPU. Everything
bigger than a page came out of CMA, zeroed, with a direct-map address,
and the alloc/release counters in /sys/kernel/mm/cma matched. cma=3D64M
and cma=3D0 did what you'd expect, and cma=3D16M@0x40000000 (above the
window) fell back to SG mappings.

On for-next, sysctl.vm.mem_profiling=3D1 enables its static keys from the
new parse_early_param() call without complaint.

Tested-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Matt Turner <mattst88@gmail.com>
