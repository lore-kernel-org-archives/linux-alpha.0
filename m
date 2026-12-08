Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715772;
	b=QHunp+WwqeuALSabC6J+OCLjIMUjL/TJB+FcOCrWRnn8vytP9NFQgYNa8LHj0yE2Xs2P
	 JbvAwYJ3UCzlLRHydhJEwBrEuUV764P+9Ax1SOI4GEgstYw1wVc9OCXT9uVkbspQULfK4
	 2QAochBW8HswlPix05f5IrGG0SFrR4Uda4KrsWuI0auuC56kloXMg78eRWdYs5KyFT73D
	 jy5+MN/r9YnIu1INuLKYhJEkYFqJJgMjJnqOLvlREoaxmLTYJ8AMxQ4+eT3t6JtMwc19B
	 7xPbuiE7f274F4x5YlFJvZjwJCBjqokLZf9oqowlRSRr1PwwCCH6/2zBrSFH2hzJA/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
	b=hsjmp+ajkE9QcT6ZvBXehJoNpNrudPha5HYpXVY6qjNYnZjr0CaE4Mt79BV5hHKFWZ1r
	 CcAploH7U4aQGfTYotC7tpi5gxZBCn8FbIDHM53S8uYrPJqWEh6qY/WFy19IWCl1FoPla
	 DvQEfFL0ygqFC/xAgOJq2PRraJPAmEDuWaL/dcHTl2/Tu8P1sg4Z94zlvbzdFQGTJcHpG
	 RRa+xSz5MOILJSOhjC6tgYlWzi310AQ5DuokFTSQNr0t23s103B2BMK2inT94u+XJoca5
	 yDGYzYpmxo3MEDVJtLUQtujaQoUh2jsYGv8O+q57mRCPMMvHqOBAyBCBCWuIGRMyAkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chLYq+jg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27636606A31D
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 07:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27636606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chLYq+jg
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so97617466b.1
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 23:42:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715770; cv=none;
        d=google.com; s=arc-20260327;
        b=EA5QoCGzCtn0FLWtWc/zUkYNi32W33+5ijE5DhY7B1lAkkIfbGuQKyMa6oaSWdw57s
         Q514KlDzg4wUjKaWllcxXBxch6oHENgN5P3JR8q4SIVs9ZMrlPSD6ztcfzCHPGU7VITj
         /9l0L0UqWb+9xVfXBh16+d1V9sN9mCEAZ18XMEPuuBw78FeQSxM8VE0vwBbOxFxeZcTj
         07YIaaHbNJVgVoIyamEJRmtknPRk6/Varly5hIzR6Fz59Hz0ALwMcwtdPtH5w3wwh0Qb
         YoYLD1CNb6e0bXup3lh5a5SFi2PR3KRd86qf6ge5O/38ca8tUyfBM7DlqU8g2HBQLWQ7
         WXqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
        fh=mey2j4aaZDjz/orOJKAVLK/UL730/3LvV5bBwz+QIKs=;
        b=msCroIdSYDo+wcLrwu29IGJYjsJMQxtnp94NA92WDP3nqi+MZt1w88rXZkWFo9lhcd
         5O7hYEcVtAGD1fqZv0phdQoLXg5P/ydbhMJgHT6GsnuhKbIzs6YlzM/ohvzusn6OmMGa
         9lkd5IblsrHCtkZ6cLZBIxKoqThBgEnAIQHm7dmJM95O2nJ61gMCO8g+gOI7Hypua0Rx
         TcRTViP4jm9F3RJn2eMNhZcmA4cyvZGhIrC+xVa14ryomCDhabevsBjFMmee1c8Iy6oQ
         +fjjvLgtwax7wlXgXZ8LXHehLREVoaIqcfFdKf+igv7jxsfJMfLDu7jdg6xM+DNemLjZ
         nS/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715770; x=1797320570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
        b=chLYq+jgtcwnRWg0B5rdmH2A9Q7UHJuw8f6bhI1TwSZtFKN03XTKikkWfR5K/qmNPr
         qL8JAkD5iO8vPgdvxUS3YzFWJUWmLA8J2x5R/jBsSry0xjK/z/A7q6H1b6apLak83Jwy
         PHuYZDoy/ZaOtvrfZxPBFRUpIyZ4s3cC6xtpzRv2+G7kHkf13oPH+YiZVC/3fCXeEEUu
         pJZq7jsQxL5IM00jPekOiGXRQRXbUiRCxgD/rxMyOKP425pwUCPIsltiEZTlE2JsATYI
         S3thUtl/cngDIyG4DXpa54x5O0+B39t7QH5ZKyIU920JMj0JNB1m9QJzEPHyujzgukIE
         0duQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715770; x=1797320570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
        b=vLkqn7TyY94i4Kd3uUUgl98Zgt+Pq0cSIeHfQ0d2QYX0cNPQ+yZ6dbAmdOGhWJNTVd
         h45rpPuNtsrVPbnGYvmFlELkl5TJvX3FadaSPI0azABhJURxfGuo48OJ8eS7p1lwYRSu
         EfR3dKdqAh7goSQbdFCmy3WsPNG7bCQrzkFa4oYvPXho1T1hEyrQ0SWH3sNodbVQ/dAp
         6gVEDRJL8/DCxAf3Q5k1xUPKnaOzkFJqH4WuEQEwz/G+tWkSEqy8/QJFQN8mMUMhQFLL
         lnoreZ1W8N9qZvHBZCc/vWN+cZZ3dKh14LZTnLgNm+6moyJ4WzcOzLLkxio7tvNB97wX
         X0cw==
X-Forwarded-Encrypted: i=1; AL+hErFzloxM142aWVAVbkLYcf31vFAuh4KN/RhIuaCJGIJM09Gyn+KJZ1HoDgdrpecZCkp+Cw648hbS+rkvYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z84riCap2QBBZKIYI5XC74gBIa0+sxQX3hEiohlusbGwARDBf3r
	oeLl8z6f7wLiFM0k3JYDmKyYo/37MMpJJPLfNgBMYk0iXXVmHydHkUtOQzImtHMsa9mHGJtUZmX
	L5mHfTTDBehOdFNSybWP6TxVRJj+DHs9P23D+N5g=
X-Gm-Gg: AZFdTZcUNVB/jTT0t9jwSh9z6X68zLrYHQEINicOUuIGn94x8J8NNQojPvFGGISErrs
	YElXpPBy3uHY9N4zCeyqL49l1KZhASOMc4oV8SxAOiZQrsYYxsJEKYiBXNdswyVtlrq4KJz0n3m
	KPTBXbMjFCrlQs0UzKbCPi11R2bz7Grvqe1TpsXOwlAFIsZTp95ZZpuDdpWAmfk3JNJ8zAx+ll/
	Wo71+z1lE4CLgoQJ3JfP5FFcH86qZ9oZKiOA2NOTug699bCARHvvova+dYfu58uoxcxLRADxn/p
	rL/NLZd3QkKYBG/RdDIcFpztTWiuVE0T55bxoxlKjM/mUpP/cM866RQUDuvfLa6PfBODk4HGCp2
	AfsPBu8e/SHGIBxnejkv3C8FvX4WyrtTE7+27Yl2YCaKM1fB9xfuF2PZ7cVX7RZO2Wjia4ZzAR5
	UCUpXRVSihHgVOSPFmZf0mJsEA
X-Received: by 2002:a17:907:60c9:b0:c51:c6e1:3cf4 with SMTP id
 a640c23a62f3a-c5261ecb436mr817248066b.6.1796715770451; Mon, 07 Dec 2026
 23:42:50 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com> <20261207-alpha-rpcc-smp-v2-2-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-2-12c3c524cf34@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 8 Dec 2026 08:42:38 +0100
X-Gm-Features: Aa3M54pYSz8bF6yWIbMspU-FuHha4ogbf2fbYqEmr7fw-uU9arO5sXKxOOfaCAM
Message-ID: <CA+=Fv5TGCtwV27+6tXgNj7wvOp=e=-x_NpvAaOVBPFKBECUeew@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] alpha: Use rpcc when WTINT is configured but not implemented
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> With CONFIG_ALPHA_WTINT, which most SMP configurations enable, the
> rpcc clocksource is compiled out: CALL_PAL WTINT may slow or stop the
> cycle counter while the CPU waits for an interrupt. But not every PALcode
> implements WTINT. Where it does not, the call raises an OPCDEC fault
> and handle_entIF() patches it into a no-op, so the counter keeps running
> and the kernel is left on the jiffies clocksource for no reason.
>
> The Tru64 PALcode in the Marvel (ES47, GS1280) firmware is one of
> these: its WTINT entry is the same stub as its unassigned CALL_PAL
> functions, and on an ES47 the call traps.
>
> Always build the rpcc clocksource and record in handle_entIF() that WTINT
> had to be emulated. Register the clocksource from a device_initcall()
> instead of time_init(), which runs with interrupts disabled, and before
> that call WTINT once with interrupts enabled: where it is implemented
> it returns at the next interrupt, and where it is not, the emulation
> says so.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/proto.h |  1 +
>  arch/alpha/kernel/time.c  | 40 ++++++++++++++++++++++++++++++++--------
>  arch/alpha/kernel/traps.c |  4 ++++
>  3 files changed, 37 insertions(+), 8 deletions(-)
>
> diff --git a/arch/alpha/kernel/proto.h b/arch/alpha/kernel/proto.h
> index dc4ae0e0ed05..28150670bb83 100644
> --- a/arch/alpha/kernel/proto.h
> +++ b/arch/alpha/kernel/proto.h
> @@ -189,6 +189,7 @@ extern void do_entDbg(struct pt_regs *);
>  struct allregs;
>  extern void do_entUna(void *, unsigned long, unsigned long, struct allre=
gs *);
>  extern void do_entUnaUser(void __user *, unsigned long, unsigned long, s=
truct pt_regs *);
> +extern bool alpha_wtint_missing;
>
>  /* irq_alpha.c */
>  extern void notrace lockdep_on_restore(unsigned long ps, unsigned long i=
p);
> diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
> index 4d01c392ab14..7a5aa0ce5ac5 100644
> --- a/arch/alpha/kernel/time.c
> +++ b/arch/alpha/kernel/time.c
> @@ -246,7 +246,6 @@ common_init_rtc(void)
>  }
>
>
> -#ifndef CONFIG_ALPHA_WTINT
>  /*
>   * The RPCC as a clocksource primitive.
>   *
> @@ -258,7 +257,7 @@ common_init_rtc(void)
>   *
>   * When using the WTINT PALcall, the RPCC may shift to a lower frequency=
,
>   * or stop altogether, while waiting for the interrupt.  Therefore we ca=
nnot
> - * use this method when WTINT is in use.
> + * use this method when the PALcode implements WTINT.
>   */
>
>  static u64 read_rpcc(struct clocksource *cs)
> @@ -273,7 +272,8 @@ static struct clocksource clocksource_rpcc =3D {
>         .mask                   =3D CLOCKSOURCE_MASK(32),
>         .flags                  =3D CLOCK_SOURCE_IS_CONTINUOUS
>  };
> -#endif /* ALPHA_WTINT */
> +
> +static unsigned long rpcc_freq __initdata;
>
>
>  /* Validate a computed cycle counter result against the known bounds for
> @@ -434,17 +434,41 @@ time_init(void)
>                        "and unable to estimate a proper value!\n");
>         }
>
> -       /* See above for restrictions on using clocksource_rpcc.  */
> -#ifndef CONFIG_ALPHA_WTINT
> -       if (hwrpb->nr_processors =3D=3D 1)
> -               clocksource_register_hz(&clocksource_rpcc, cycle_freq);
> -#endif
> +       /* Registered by init_rpcc_clocksource().  */
> +       rpcc_freq =3D cycle_freq;
>
>         /* Startup the timer source. */
>         alpha_mv.init_rtc();
>         init_rtc_clockevent();
>  }
>
> +/*
> + * Registered from an initcall rather than time_init(), which runs with
> + * interrupts disabled, too early to probe for WTINT.
> + */
> +static int __init init_rpcc_clocksource(void)
> +{
> +       /* QEMU uses qemu_cs; time_init() leaves rpcc_freq unset.  */
> +       if (alpha_using_qemu)
> +               return 0;
> +
> +       /* See above for restrictions on using clocksource_rpcc.  */
> +       if (hwrpb->nr_processors !=3D 1)
> +               return 0;
> +
> +       if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
> +               /* Returns at the next interrupt, or traps if unimplement=
ed. */
> +               wtint(0);
> +               if (!alpha_wtint_missing)
> +                       return 0;
> +       }
> +
> +       clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
> +
> +       return 0;
> +}
> +device_initcall(init_rpcc_clocksource);
> +
>  /* Initialize the clock_event_device for secondary cpus.  */
>  #ifdef CONFIG_SMP
>  void __init
> diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
> index e2d37585cf1d..fbf2784b680d 100644
> --- a/arch/alpha/kernel/traps.c
> +++ b/arch/alpha/kernel/traps.c
> @@ -218,6 +218,9 @@ do_entArith(unsigned long summary, unsigned long writ=
e_mask,
>  /* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. =
*/
>  #define WTINT_EMULATED 0x47e01400      /* mov 0,$0 */
>
> +/* Set once handle_entIF() has had to emulate CALL_PAL WTINT. */
> +bool alpha_wtint_missing;
> +
>  static void
>  handle_entIF(unsigned long type, struct pt_regs *regs)
>  {
> @@ -250,6 +253,7 @@ handle_entIF(unsigned long type, struct pt_regs *regs=
)
>                                         WRITE_ONCE(*pinsn, WTINT_EMULATED=
);
>                                 imb();
>                                 regs->r0 =3D 0;
> +                               alpha_wtint_missing =3D true;
>                                 return;
>                         }
>                 }
>
> --
> 2.56.1
>

With CONFIG_ALPHA_WTINT=3Dy on my three-CPU ES40, I confirmed that
alpha_wtint_missing was set and the WTINT call in arch_cpu_idle()
had been patched to 0x47e01400. With the full series applied, the
kernel switched from jiffies to rpcc at boot.

One question: Is it worth using WRITE_ONCE() and READ_ONCE() for
alpha_wtint_missing? An idle CPU can set it while the initcall is
checking it.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>
