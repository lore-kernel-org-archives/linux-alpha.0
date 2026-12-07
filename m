Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636659;
	b=iudyqH2qYADXpZRIYNDIE3MTEHtCueuy6o84ZAz5er/TRxIAk+GDdVhKbsFnbjggLySN
	 7TajY+90RS9SMrg/+ntT25TIhpPs8yqeSitMT3eWmjmbT+b18n8hFYgxyq3Ch5ftwMjoi
	 yfSMPCxcRA7ax0okWZANfFX4LoDmrpMpnL/mMHWkh3HLIOQfw/Rw28lJTy4BxV9TVkpSD
	 UWr0rLkp0uCHvlb4azoNVuzgJ6h2c45I8WctkO5B6Xwy3u0cZl6+wjW047/PdFT5JOJVt
	 Qq7+sjJHhCIfs8jwsLonDVRLX/IUyh2OninCVdSPlZ189Ak0Gesk7qLhsrCunJ+/EEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
	b=5DMSLj0v3765e63GLnDVvd9t/XYfzIw3fePT3HYubJiVmkQSDfgHR9jvAOnu21DjYtOq
	 iEYDMz0DFFL1AAXbaCQSDyOE5x8rY6TqgLODF/st0SecpoOYvmjCD3GwMKDvgn69Uto0O
	 zhzlJAiQJKh5BwNOLMF9abQPKsJZuxM4yplGb6/qcbzKxld+yOBu8YTrXvIMHKA/ApoSW
	 8mUutD8tIUAxHJ15qgkBAgBt6rxtkE2PWG4kje8Yi7jaDxA7eCjZ6T8hjn/MZh2vIRjdo
	 w3P3YRAym5f7pKnwuSR78D8fJQLVXtFxwZfms/+7gaEQyrtYbeNL9CSOUz2bLV0YrQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jjb6PA/C";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D3F606A321
	for <linux-alpha@vger.kernel.org>; Mon,  7 Dec 2026 09:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D3F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjb6PA/C
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so508564666b.0
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 01:44:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796636658; cv=none;
        d=google.com; s=arc-20260327;
        b=ctdac4+s27LFgfZZqHP2k330mE+8/nSpS4wakIs2Qdipgz6rRASNf6daG7CpdRBiyv
         9PVcIkEOioHeAZfwrjnWAbzt5miM5LOn44HshH4hQ8ZeX7M8cSCozdufaEkuvswsgh0N
         r0ZXlLC8QvP8ZvCgl4uQnPyPKh5uKZI6Rtd3mRAzgYYWjgkul8rx7hMqpD3LFT4Nps6l
         YMPX9kkvLVxoaQJOunZ+Cs2cVnglegtC7Ii2YXAWorL/FvGCz1L8+HGlH/G+3QiPPHO3
         y493RKUv4f3UI4OwRb3cD75QDGzDcBlqmL5wxgAiItBoIS/2dQ02pdwMMxP8nXxGQGi3
         9Brg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        fh=UswFK+6jKg7U7BRZED/3cdnbwYV5iB8QDmgSk9bvBuo=;
        b=rDzBTH2hFq1G7IEpJPA8dSDoIIM3YkQIy8GnU+5iU8p+3KHKkcg0e6k1gJ+94mTyCF
         Pvn238AK8rhzjxFetSuTeUiJbAwiHkyme1Oxjj2LAcSKQ4jzBk1Lr6cniUIdCfRT70wl
         1RuuqnpMNWxg+28J+YWsJa13CP+Sr9dPeRfrS83tj9rE2juKcraxB0eHsG2xeruaNfIb
         gafsPW7/sqczr3XFg7ysdvH1YYxrCyteqY4axr4Kpg7/RTT93t4/meW6KOnehxWZG+H2
         Jkg9YlhGkuVG8230WH74Tli5eRbnpmShBpbcQKwo2DYvkT03VjpevrjT5VWrwAWke5vx
         uX4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636658; x=1797241458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=Jjb6PA/CIVvZCZApzHQNRWjoT1OVNaKp8Twu3PRrKw7Bz6GJeOtnlBBxOUg+F17Jri
         TZtIuKPw9CPNEvR8pUd+Pa8w63y3j9IJI7I5OqIUbbYBX0XlIXgKNAt1hlEKBMk9zAQl
         lWalWWzO7D3vFU/2YtyYwprgj14s1DQnUKS3OvCnlSOAyN7GXn9LSaNrJE87h9IIqlqA
         R7pRuHtvoWz/Pj14MRsv3hgnI0ZlYn+rNamGwGIVWKhSf6Ak3cYOLu6En67gvs6H/syh
         8mxaOJxZBsFxVUMFKYTI9P9eSFlY3BXbVHVk0IC38Gqx0LpJEkLPt3PhRurryUI0XTQd
         1fNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636658; x=1797241458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=YX3LmNTIaIsG0zTMF0SLNQjQ7oa1sDUxFXruC6bbR4ILTTBbWvkK56XqDp9DgIS/4z
         OkDtryF0vYCspWAnZADF1rjVeUodlbRRFC/O7lfhGt9xTM9UfBgLfu6Gdd76KraVAvRp
         CF90K/St6Ht1hwsdYcybnXoKeYurX6fTvkuxk/WR8p4O9dxgUKIBvRrgsQpDOe8E/CBZ
         yzn4QoAdmwUQgi/NUhJ9Om/HRC+f90o8qfA06r0Y0odKl+DnMWQp/MK1uepwxeyt7KWE
         41KDfT5HfynfjM4wYwy6JFRkoXGkjc/ZSRp5IdPc1sPbZ2r5T+GASkitd95Zbdddmaw2
         q1ug==
X-Forwarded-Encrypted: i=1; AL+hErHR7EEnopfDH7RgTDiuZuuiBUrm6OE/tBm2+QPedlkEq8Qf/o+MapdRBqmd0d+y69Zm97kEYoujab2g9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8eHs/vVswmdrtneEKfoOhJNEVCJgKo02FRA6lgRltMtAotcutN
	3OdKKxlwvmQgI/givBp8Nw4u2oYESZ/LlodA5oGTQdlt3iNYf90y6GM/WBA2WYI2GbxAZl/eOdT
	N4G6UbmOffigU9UCsQc1yrOCxr3SWrdg=
X-Gm-Gg: AZFdTZef+8BCrrPNDrsI9ZOCcTTiwtJ/d5pXTPYIQVedQfSuRDI68FBy/68UCoOI+Va
	6CzHS2zabyzKCjfrrP5npxO9y48dQNdq24b3YmMB7uzN5/Kt7aNi9tIO3501V0lV2vrpOItrdCX
	v+2nAi31AmLpSoqBJJRb6YUlQ8YRQbj5OTxZRAvPQF3rSPMdrytn/C87M4UvaATSRv+ZZQPQnnd
	zEbuuwD5NygIl6QyeJeYeJFcg0gzC0qDh+xbKX/NsNISpJfeNaaFWWs3+PmnAbX6DzA+Q/q9691
	QS/s5CmR/RXqaMwfWQzlwX56J+5wbLjzQ37FDulWE6CPgpU6PpfRU53tRHk+cwtSZMmulCAmKUK
	Z27POCD9JRQXc2fVHzybvgRSTLZwlSG+HyvxEx9GAWSD6NUmB8RkjWZyit0MEpReCjmHCwV5VFN
	aBUg/frI4Nvawh8Djm9JyvxX8XuJrEADTS6KiRvVVAETmh
X-Received: by 2002:a17:907:926:b0:c54:e214:d303 with SMTP id
 a640c23a62f3a-c54e214d470mr273494166b.31.1796636657770; Mon, 07 Dec 2026
 01:44:17 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com> <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
In-Reply-To: <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 10:44:05 +0100
X-Gm-Features: Aa3M54rBWqGu8SHir7yTTxWZvauPbmKsBo6eC9ey4cU2Yef1o83a9woKyHX91Xg
Message-ID: <CA+=Fv5RYvo-QYc5i=nhyiJ3j_6Hpa8SiyE7pz6AcZ4rzyOWcOQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Thorsten Blum <blum@kernel.org>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert, Arnd, Thorsten,

On Mon, Dec 7, 2026 at 10:36=E2=80=AFAM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Magnus,
>
> On Mon, Dec 7, 2026, at 00:27, Magnus Lindholm wrote:
> > I found two things to fix:
> >
> > - SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
> >   symbol is SERIAL_8250_ISA. After correcting that, I also built the
> >   full Alpha kernel and modules with IRQ autodetection enabled.
>
> Indeed.
>
> > - I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
> >   #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
> >   built-in jailhouse.o references serial8250_set_isa_configurator()
> >   even when the 8250 driver is modular or disabled.
>
> Indeed. I got SERIAL_8250_ISA=3Dy with SERIAL_8250=3Dn.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

From the Alpha side, I like moving the table into the 8250 driver.
My Alpha defconfig has SERIAL_8250_PNP=3Dy, and the compiled table for
ttyS0 through ttyS3 was byte-for-byte unchanged with Arnd's patch.
Thorsten's shared constants would fit in both the common table and
the Alpha Super I/O code. Would that combination work for you both?

Given the possible change from ttyS4 to ttyS1 on x86_64, I'd keep the
current probing default when moving the table. We could then consider
changing that default in a separate patch.

Regards,
Magnus
