Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942982;
	b=wS4oLBfBttyPQUZg7mXyKBLqCkcFVPn7nM92fSDbv3yUWiOvNMoIHL4JPZwd9ASSrkYW
	 Jbtsjp3eLG3zPsjLv2JEphrH3aR8hmQ4HyEls2bz8AxEArM/jdldBZSlEhBwclV83PQfO
	 DYoEK2p1hHu6rF/GiHzvskKrkpic9zeaUDLUvIjANh2X65Z5PeDU5UvtRuJqcBbr2qyEj
	 iHeh7LpKM3Pqjg+hHNQlqtBS7m0kcELdskCAwcBzlo3vN/33C2xcvWYofAMYoEB4qiX8G
	 qPAbmV+7qpljimEKoTJuncUwyLklw0hEkTrfKW6isOXmew0nn/Y5fto290Q4hrLivyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
	b=lafdfUne1UbBxXfasm90zqOovX1gNf7YSijoeVDprrzEsh4x4Hpd/WBsXYK2zAQ/L0L5
	 QzDKrbB8JEn6EQE7EkIMVWDj5wo9AmVf5Dh/OzwgkwUniISt8YuKf91pivVMUKRybJHQx
	 HWsdCDmWJoANdnG5K99OhTBVblOPOlSL+77WA9X+awIvRX0QRouAkQvQdxKLNKezVF8Bq
	 JNTrszCMhsHlfY2D07zyvkn8aZahnSuS+eIapUoWHl0f7qvQ3aJQVJA8LUWFfp3Z1z46b
	 Cy/AhNjiFkxPAwKVRVgh3yj04uieJfKx06WAGgyoqIdvbp0texdLs7hrW6islK4mjYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8ApKH2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E014B606A31A
	for <linux-alpha@vger.kernel.org>; Thu, 10 Dec 2026 22:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E014B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8ApKH2y
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5235be7be9so15778366b.2
        for <linux-alpha@vger.kernel.org>; Thu, 10 Dec 2026 14:49:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942980; cv=none;
        d=google.com; s=arc-20260327;
        b=PkPW65Xtog4SHctXVnsSB6UecM6wioXOFQBwRSMujqyjVyiEGq9Po1oXWqRcU5CU7B
         qm5feoo4CTJZavwaXatvNMgm1GJXbDT288/gMT0sQSZlKAmOXOapd9bLtteJa1DJorck
         V3FAWq3OXv28zQW8oZaSHgoMEilNL/moOR2QUoYGwIIQ3iBe1/OfekQzPfo9b+6qkY/Q
         PLTPg07Lu3iR1YXo7OutLM0fWfCQ9TgrI8Oiadco3uX+k8uN3Oa+jQ+k7iEDa+KsUlNj
         fgm1sMb1pro1QRWx6v813jtzZNFA+AySpIsJL8U0z8tshhTqnPCbkXTKZpAUdEVx8SVn
         05hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        fh=1pgqsLtktIG7Sf/aIXDXC3clP6U0inOwYBHsdL39lgU=;
        b=Obk37YQA+5k3r+KXg2EaKKO5cqIqA/fobGw26aOhfHhvgZQ6GwEE8wzR1l6RHQbaSB
         YkKBIw8m31XpQHGn87ffOFyLx0IMwqIHkxlzvNit4XvT5HIH5YKItH9OZQ2PO6WBmLMt
         gvqN+/vbHeafH7OoffBwEfMei8VkN+S+YfSZFZYZYeCH+W0cFLWd1SPbkuTOmbdohT8C
         w8CDR2a9sV3tzXDpluNzBXoKzTKGtL/D6OSTBS4sStYtenPl4LaWanoa6jS7LYbV7UxY
         zd83LmFf/WcY2gfh6rFFuer2zgX7XrK2G+oVMpbTib1TY3z1E+OpUxcli4FD74IdKaHk
         li2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942980; x=1797547780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=l8ApKH2ys2BmlbjAZtey/TGmfFS1wrKAGe1w6JrgdIvWr2vhmc5TwDk/AjtvabwSgp
         +vk+NBjBW15uSv0EZlkbGmx4HP6ABOPUD9dj609PrHikkJJ7cVN9FwUZLleh05wR9+FY
         R2zInqPiWfNdOA/H8txr/Dp2fi7gx+8gJeizoIP1XZSrFrgGW8DKH5r3GIQ22aAaxffI
         jZQ7wX4Oe/B3j8K1iL4jUIXGSNaP+4wyFn/sHroFNQnRXGeNSMToZr0NtEvwud4yQlDC
         lsF+mKniNupoLCIeD4nilzzHfCAwXilLS/obQY3deN2bxCsLCtIMBL5arCTsS/L0qDdO
         YIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942980; x=1797547780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=FYIWuzXJ1/C2PxGMCCtzaOziz+aPiJgnK54aaLSZG8JfCMZJVLYzCB40PtMq7Ie/NX
         H+Q6+aDEHkcJN3+d6JgS2+yx3B6SeATwAncv1SyaOMCRgn42StESG7sfeINMczbI/ZnE
         QDez4QdsVnuNWtsE1SH0G3d2yacJFuXYRX2vycyJv0UOFoGi3KCd2YAboxcTufirNgX4
         Iseh7kOyMplFH4fuWS9RYzhT6JymhGPH8w7qodUNwDtT6hpOA9g9EVtfhBgTbZO4XAKH
         QYf7JF2e0TK2pe3rKv/Y8UT14BAAr95Oicd0GWq7+U1+pCtSrvRefEqurh6PYIKa0RDs
         at5w==
X-Forwarded-Encrypted: i=1; AL+hErH/M59PSUbeycA6labFCKU4FVb4LWs7Lsn3y6BY6NL+V8ZYTqDRmHWiipE1nNnyCWo+rW7HfD5WKboFwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBBRHrHx/WWNx4D1TWECjUObPphbpXVGAgRlLHUsOzXIjsChe4
	O/UXnDj4pTzKs4y55DkKHn4BFW/vYLP83uSRrtm6Q30Nxfd3Gq+y+hLmgV3AVqpqgBBaP3MieUp
	PAffcOatBSLShc17oUI/VzRgHEpv0YnZrX21y5ViaPQ==
X-Gm-Gg: AZFdTZepS0gcjcnwdH50hbHwIqtKswX34CzdNwqPxJCh/5pJ/5I2/TZkmfsYVHYb9aq
	LQcmvJBfg5PIe9B9Bi9Traq19M/FCcTeyGquqXtlKpVPBpGXUGCdjqyfGvakeJEGBg1iNHsR1Fa
	g1rIE8J2TkOk/EXGeiL6FFhDbHinqTBROYBPk1F2BxadL9subhmzuzlnYryxTQvaEDXA3U9rwPN
	iYMCzT7FuzuBe3Ez+tn1GUO7E2aUepl5gyl2H5mWEML3gt1kwtgO4a79BEBHs8Q3sKZegC6ePAv
	CYgioap6Gp1R1BJWByH0Urf94QuScR2m3dowPZI7Uchrku+DpDPkCAyNsaeZjWNIhusEO7V1Pc5
	GVuZnCp9xge5/2ROi7/xpZtCZsKQzyOj0E6v3I3wzEx427htjAmoTgZlltOu3WufXMJuW3615rp
	6j9F1nfWVKmp+Rw0FFOC/ijXg=
X-Received: by 2002:a17:907:1c82:b0:c55:46b8:c9d1 with SMTP id
 a640c23a62f3a-c55d10f85bemr47532066b.10.1796942980061; Thu, 10 Dec 2026
 14:49:40 -0800 (PST)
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
 <axaaB18hgF0mUc7t@kernel.org> <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com> <axfcBLWiTMcctQod@kernel.org>
In-Reply-To: <axfcBLWiTMcctQod@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 10 Dec 2026 23:49:28 +0100
X-Gm-Features: Aa3M54o1TzYEUGlOVPHsqRQDM4rBSetWt9oeCU_J9o6G3PpKS4ArjIGHfdrs-mI
Message-ID: <CA+=Fv5RwQ-F4DH5p=f+tKvoRoXGCZhGXkzxQ3ONbqaNAqzEyQQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd,

On Tue, Dec 8, 2026 at 11:29=E2=80=AFAM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:
>
> > Could we keep the constants out of asm-generic/serial.h though?
>
> The constants can be used in many other places, I just left them out for
> now to keep the series manageable:
>
>   arch/arm/mach-footbridge/isa.c
>   arch/mips/loongson2ef/common/uart_base.c
>   arch/mips/mti-malta/malta-init.c
>   arch/mips/mti-malta/malta-platform.c
>   arch/mips/sni/a20r.c
>   arch/mips/sni/pcimt.c
>   arch/mips/sni/pcit.c
>   arch/sh/include/asm/smc37c93x.h
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>   drivers/tty/serial/8250/8250_aspeed_vuart.c
>   drivers/tty/serial/8250/8250_pnp.c
>   drivers/tty/serial/8250/serial_cs.c
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>
> Best,
> Thorsten

I think my last reply to this thread misfired, it never made it to the list=
s,
sorry about that, here it is again:

I see your point about other platforms using the same port addresses.
For Alpha, the two Super I/O files already call them COM1_BASE and
COM2_BASE. They also share the IRQ assignments and parallel port base,
so I think Arnd's suggestion of a local header fits those two users.

If Arnd moves the table into the 8250 driver, that takes care of 2/5.
My preference would be to leave both Alpha patches out of this series.
I'd be happy to take the Super I/O cleanup separately through the
Alpha tree. That also leaves the rest of the series independent of
my for-next.

Regards,
Magnus
