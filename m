Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796517184;
	b=Ou7arBrHOaowph0BB2iZRDFgGzZn0aqewi4tM2Edk8kINaZVTYqnWMIqMvM+q+JrKzmC
	 eff7dq2lVO9viZqR0U8E5GNSbbWtvZRByQlMfDYTUDYKmx4Oila+t8JSNH7MZM9Oh1mn/
	 kIjV0ihsY3xkNFsUn0/63vflVpsUB38rTnHjgVZSmzlK0yauz7pvzZLyqN6LeTw410O/L
	 5it70Ys/LiQSxg1/d4qNL4Mc5nfc6PVXe1MMYaj6UVshf9oJUknsFgbmvCXO7ZI6Y8Lq2
	 J4TsHw3DlEyn/2mh13LQGvlT4bjBx2CD7oueuUPc0IaTcr2OvHYJjyNI5fTtLayfHdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
	b=WBg9QKHIVzcM728AQfy+y4B+8YgrsXTMmNAEYPWMd3x8kiWmomKFCM29QUzA4sxRNde4
	 M/QuZBt8FOA7i+zR5IFIX0qsv7orfoxmLYwN1TUJZj6hzPbjiTXImNmhUNGRI1aG8YidH
	 g/TmSkj79lqqMWs/HgVsSomNqB7h64q3AcYrwqyFM+c4RRMm54HKu4LCbdCPQovseqel9
	 38XcUImadcMIp788yyCf71WSdPe7THJSXgzxXcSkceUfmPTLXJ2fN9bqefy9tBIJtBi6K
	 wb3xWbhHo0h/es3TyMfz8DhzWDC5W+hlCwXhRfq9qb+M98tkziiXDKSi/B/bjt4Z6OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ro3+L+na;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C59606A322
	for <linux-alpha@vger.kernel.org>; Sun,  6 Dec 2026 00:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ro3+L+na
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a192844so299837066b.1
        for <linux-alpha@vger.kernel.org>; Sat, 05 Dec 2026 16:33:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796517182; cv=none;
        d=google.com; s=arc-20260327;
        b=JFmY+SGkxCWT9Y9V0AR+7/XJD7Skp0XYxSA4mwXfoRZ1PTKXZ83hX6PzsGBdo/5qVS
         IPl0qKze5GdfDhcvOQvIN7YkFbZFskSzaP5+RJa8iqMTGxLGz2lP4ZaBVNbO5dLR9dqQ
         6WbyzBG47t0KML56SWHrg+0+ZzCpGOBhGL5sT+Z4T2GSOz8m/jM2TAM1XsXoKpH9enLk
         OpGrGA8YH3oL0EUUM4Q/BkrRkemlq6TzWc49N4sDdkWzNclVFqQfGPM3kuQ99uCfR1/K
         jAf8MNu+lKg67ZGcgdb+7ITrvN2ExK9IMKX0krPG5xA9aKT4/5aikXwAUrZKvdeG8+Eh
         40Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
        fh=QY15pMY+zRmcZSsaobLK50VE7pRUkbRToXvFmjtKNzg=;
        b=qZ643TlDVg+pCLbvLDKl7Y93mkYtoNgFolFzP7W+wDxiMO48ti8Dj0P8iwwC7Kz8Y0
         oeePrBU4mST2jvacqNRvL/CyhR6FOnDV5EEcFHD1w859hFC3C0os9C/MlUDmH8dTnahw
         vp4/evk+Do98m4t4FgMegOp0xKXaDlIZZ3Jcf0LZQf1E88LU0KJkTIVNDGzwyOcWyHif
         NYEFIC+VzTipZVpNdN6GZ+2YxIPw5D3LQzfDkU4p0BWhxTCyjiBGNoSDPWHjnuPAZ++d
         1pv4q7RevvD2ZI/BqifXqJdJn5GNLZLy0ti66CmGrlybw5pM8OcbamNxjZlqALOaEqlk
         jm4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517182; x=1797121982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
        b=Ro3+L+na7PrYu2NhfJ6jpGS+2Anu4f9E80M1ZNoMStC8ZfVY89dqmzkwePLk3CPjVG
         bhMiEurK4hrGLV2mu38clppFo7Pi520gkpHRDr9HG28OUVCT9HYU6Nnq237AE4+ycxad
         26NxutRBMo9FvoFmms6PoItV9g03YJZIXE+QtKnyxlq3QI06wPx5r4qPdfOOhT6H99jP
         3ln2ItLmMpR5gyKzRGqyyWNJMMHKF1L9BM5TMTaUptijyhxy+ucIvxFUoqtnXZPSuc22
         aJbdk1Sq2qvezmHwpj1NCR6aRZGQ9Jj7DlWdKzTd+Ba5qf87W1sDxzK6P3+ih4sFm4QO
         +nyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517182; x=1797121982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
        b=M8ca19Ca9CUeVirGhAyrJyUxB8tpzEspbWjYcmWZZgj3Ztge74/E5Qq7k+LFIS94+g
         Kcci1dtOvu03ctBZrimnb4r8utFl/v66o0UQ4kTqzPeFL3VdaK5VbEGHraTceLMSpWut
         8qyOiUVY/C3/y76ruXd/mbcViurxwaz09ykTihLsO4z1cfssLIent7P0J4zCk9xuiztd
         s8k3mSDJgQ/owNC+QsZBw4Udx8ma+CBNbFvmNcJuGvGLLz9sHMfAbN4/BZHjuH/C+7Nw
         5Qg7VTxDr7Qu5xpR28PUuz/f3dLKsDFLkR1WKmmu/NUjnCaqDxFVWmlTP4wrzv68BUjM
         ZIWw==
X-Forwarded-Encrypted: i=1; AL+hErFI+DF8/CrvXxNxi/88Q/bVsywrKbM4K6Z+fAcVfN42WPPElHZc+1i09XYpdXwCDhUe9JYv++IFxFvx8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+DVC8UuZb3mJSDpFwt+ft8Ez7AKvy4Hy2ARN2i3+zitvADZ8mU
	ZceXDESz8rE6NkOQN9Xe2hC+Sy5BxFwFsR/QCL7OF3ETaeIdaN7YreHUEWsmzUHnwmAgkr8fUWl
	0H627mxgBvIuuQG5YB185h1eg/upZNrrB3u1e
X-Gm-Gg: AZFdTZcNbWM6G8tv3RXxOpn3So7BIWLw2VlK146WsRLykN6kDMtRr1LFq33HWXZ2TIh
	xc6rlnQEiVZ/go6FLkqPhIQ5j5OGSYfHbUotm1sMN+ISu6KFwMKYZWWT9OlRI4yYWueqAH0F9Y0
	C8HXe7IO+OXPT7YGM0zEHMxr8vDCMO8CfeJedIqa/KcehckE/dy4ANEzY/6N8MC8N3d/oBxwhXV
	k7E1SHCRBQtAE3nMv5lgqTPOg2ebDKGWcfHH9OzJlk2lvTwLiMaUKGQc+8IoTs5khDftRpT3mKL
	BqcYYmQ7YcNSLvp7mRpxGAyhPgLeWtkEgpST5ck5oFwztzYBQmSiWEDkZswrL03ofbPbjnHIwKH
	v4KCQjRpq/Iv89Lrl8Mv5AYX44Hksx9AovggkdamjFDeg9U/h1SZzq4uy2VpFaoOAPV04KAgq3p
	m3KgrJihJCRG/5HQgyo0MXAkKmkkFUauIh8DgVYwTLNYhF
X-Received: by 2002:a17:907:3f96:b0:c49:df95:f0dc with SMTP id
 a640c23a62f3a-c52624b518emr420625566b.19.1796517182544; Sat, 05 Dec 2026
 16:33:02 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
In-Reply-To: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 6 Dec 2026 01:32:50 +0100
X-Gm-Features: Aa3M54qeG3Ysj56CMAaXSQH7S3jzz3Pf0WgGBKIgnMn4Gtn6lpankSg9HwN1e6o
Message-ID: <CA+=Fv5SoCT7L-YMwQ9KBUKGUT-7W_XAgwU9wTZZ3FsNMYMrBYQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] alpha: Use rpcc as the clocksource on SMP and without WTINT
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sat, Dec 5, 2026 at 6:33=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> Alpha registers the rpcc clocksource only on uniprocessor machines and
> only without CONFIG_ALPHA_WTINT, which most SMP configurations enable.
> Every SMP machine other than QEMU therefore runs on the jiffies
> clocksource.
>
> Patch 1 makes the WTINT restriction a runtime decision. Not all PALcode
> implements WTINT; where it does not, do_entIF() already turns the call
> into a no-op, so the counter never stops and rpcc is safe to use. The
> Marvel firmware's Tru64 PALcode is one of these.
>
> Patch 2 lifts the uniprocessor restriction by measuring a per-CPU offset
> between the CPUs' cycle counters, as proposed for parisc's cr16 [1].
> Firmware zeroes each counter separately when the CPU starts and only
> PALcode can write it, so the counters cannot be aligned directly.
>
> Tested on an ES47 (Marvel) with two 1.3 GHz EV7s, CONFIG_ALPHA_WTINT=3Dy:
>
>   rpcc: CPU1 offset 607373602 cycles (reference CPU0, round trip 963 cycl=
es)
>   clocksource: Switched to clocksource rpcc
>
> Two threads pinned to different CPUs, passing CLOCK_MONOTONIC readings
> back and forth, saw no backward step in 3 million round trips, both
> right after boot and after 21 minutes.
>
> A draft that remeasured the offsets every minute saw them move by at
> most 275 cycles over 20 minutes, with no trend, so the series measures
> only once, at boot.
>
> If the parisc patch lands too, the measurement could move into common
> code; I'm happy to do that as a follow-up.
>
> [1] https://patch.msgid.link/20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@g=
mail.com
>
> ---
> Matt Turner (2):
>       alpha: Use rpcc when WTINT is configured but not implemented
>       alpha: Synchronize rpcc across CPUs on SMP
>
>  arch/alpha/include/asm/hwrpb.h |   1 +
>  arch/alpha/kernel/proto.h      |   1 +
>  arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++++=
+++---
>  arch/alpha/kernel/traps.c      |   4 +
>  4 files changed, 227 insertions(+), 14 deletions(-)
> ---
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> change-id: 20261204-alpha-rpcc-smp-5929dd41d2a7
>
> Best regards,
> --
> Matt Turner <mattst88@gmail.com>
>

When you spin v2, could you base it on my for-next? The generic-entry
changes there moved the WTINT handling into handle_entIF(), so 1/2
needs a small context fix in traps.c. With that resolved, 2/2 applies
cleanly.

Thanks,
Magnus
