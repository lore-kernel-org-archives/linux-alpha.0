Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236424;
	b=OxA9gJDp1142SxlE3VU2+gRsIkGFey5dhsE0VV8eIHC003vT8yp8Eiz+/aYDkwmeCblL
	 4ckDwfZigcUDI22UZbpAawAuHiS6704qqC1MOgWbweSh+Ux8lXskNrUwx+cDa7pektMJA
	 pwksR1MlHPTvxKKpgA9v+DcNkkcR5s1fzQfTWrxVMIcdcjUoZdQG0VuYuSRkXaQcnZTC6
	 wXxVLkdwVVuUPJayYEUsKXSf0xdg5fYFakyD0DSJWJi5x3K31CZaq+uDgQDeK+uQP7vMN
	 wdae4QwI/XWlnjLAEJ91CxUMs8X8tS5lPflT4W3GkJtv5wK6D5Iv7GqsnFaDELw+mPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
	b=YYWvgk0jLCzda640Ngo+xrIFm9LCeBEDYF5xtFyNv8zjt6SPdXn++/QxhKi3cXsdtAIC
	 ahwd7GAPuycpyeMuN2Dbf2+jUG4fcHqW5Nh2UDyMWMBGNlt22KmXgx9rJ8x3a7+8Y609C
	 s9/FvsBOpj8TDaUdbxXhpqcuLUb/uw/KIwUGouJolztPvp/vcSSOfhsAsfPCbwX8NDWa2
	 PSpEwQrubcgTlJwwjeljICJPw0DkzKNK4J47DVKogJEGrsmiIhIBu5u7FKSirttys480u
	 Q/4dLQaY6u4g7Y2CyMq6M+/nZw/wY48FVmJlX1yn3rCkPtaojLSdtc4ya6U5L73WWTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qys94Bpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86401606A32D
	for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 08:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86401606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qys94Bpp
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55725f83eeso426442766b.0
        for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 00:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236422; cv=none;
        d=google.com; s=arc-20260327;
        b=KHwdF+z3uwociZtCFgroC1zmsZkwVa2f3SKsj8JPDcEVVv6GhWsCnLzCb2JOoJeSEv
         2MXlMDlBePqcw6Kh+xHfXFXznKSCMhPDNXI3o7HdkNrYmvf+qNMKKV/Jqok3BS4EXcd5
         vHBwfstcwYr+wHaQFgZn22a+6oBSjCWgVENm6mbpqav+xHm7SWS/aQYG726YY0YqTCYE
         oBVKAHJX9sK8/dqWCXSbx1NZM9qj9L0hw19po7rTWJwHYTBk/3hFeILIyBbjgo69Wz7Z
         PG9ZQSKQXwGjDEH0ltwMi6c8sIAWlblScMeRw/KtJl10G3ATGA1RQiwLVKCYraX2Nk9l
         upDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        fh=uwgmF6csIOL+/iWD59ARmwnVC4ePINBU7FTH7NKFiAg=;
        b=aoYZe5NmF7LbnOpmEsbF1KV9YhzcomVCO8hCBj6cCA3cIOG7/pa7m8Rnzj/wTZk0nI
         qp7q7VsszNU5YC1lR1N/mqRmIwcYY5uLFF1D43aEhdfyPUGauHaLlQZl+7ciFqJvrkTi
         KEQ918owdnIYwg4iaoXBSkB4D1NJi4fY3TBPncoy/X3DRzSddzlA3d9gCHkGXRdVCde2
         8fkfFzKwl9FECmDuMdmrau0dhE7r7GGmiRw1gZf7zfjAWf1M+SwZgWNF45UxOzuLYN+K
         W5KL2HmofDzJ3P9SalK6/J7pBZWKIKVEufCzii1dpmwezAvSx2cDg9jzKgfjeHCu8zfD
         ebfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236422; x=1797841222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        b=Qys94BppGEMmP87CgjjSM28ulGw1j/j7X5eQmbNmhemFNm4XdAXfcMvg6NYa2ZFHBJ
         DLHV/1lb3zE2GFaHxbnowZHS3Zg0f6NeP98WOJCrxpRjp9HrXMIOTplAeCbgjUihYXoC
         cYjheiJRYiDDsaFkn7oTEtlV99x0hODOxT0Tqcg7ENPTooIiKxP9rf8fMwdjk7gshKEy
         ezBiq+xnUmpC7L1b5i2slnlscx+nxy2eSEaHZDVSsyXvVGZkTZFueLDYDY+vYdMpatua
         e1RQ+RGVgpxEo3TMUMMGxGSFiU8NsQw3z9k4I4j6JhnCf3BF2LbvheXP0l6JmRIAwFh3
         amfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236422; x=1797841222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        b=Wj6DaQC8wQ8wyMI6j1ZxoD/sr7n9QXEEA7+xSpai4/jy9qlAjRLIqyIS6KH2MQQM1Q
         S4Cj4G/YWrwBuPfL/Nbmhnrztz6/w4PTPQ0YZmGlQJFXrPV1fpPNQYIH61vbQfx9JP0G
         uDTDbhZ+dXvgdRG9YYAj9hce2wccidkC9QQnOJ9FgHxITJdCaDKaMIyt2Z9wa6jraJm0
         z815aFy2jQIPP897DyP9HaN5q0BJqvYAaOVXrtAC5skrEZJJ0hX3NSO47Oa6nGQ+ab2t
         smsztNwrboXXfLIUTv6sQAIsigtB/dEfvpw1YiGemsftt2nMNk4OhE/epG970sBzUbUg
         GeBQ==
X-Forwarded-Encrypted: i=1; AL+hErF1apmwbh/vAdrC96qmEDA3r5+CJTdwtSH7ubjOJVOyvu0ZbKJMJeLRNWN1AUfzrsZUUe/a6bTYVKHC7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WYNtEPkShnTZsV4xtoIQIn4VN1Eu5hKZp5py6htRGBwi4AHgV
	UjKFENtFPhwVPc3J/k3PZPxpNMcKFpHWI90XknSTXCecy5z5IfD0JIC3NfW/YpqBcuDTPofeZZv
	+qmMQMiyMRkdXAkKeWJChlSOoUUlrXbI=
X-Gm-Gg: AZFdTZcXbJA3zlhunTuAVc/o7mG2RqoL8HOKMjLJYZqx2/OGZ1FO1wpSKYZLNZPJyaH
	uNKP9sWzdoEtM3/n67uTx27MUnni743EYpvZvJglFRmictSUtZLiI4uoFymqUwMe6cFSiTljDd6
	yoMp3MQLDaJ7yeAezErbMiQgldo2a6l7jtG4KFWMyj9deLRgPwXk1ZT7MQehbP+C76XybfI2d4p
	VEWgZm48bn8wpqCWomKkCV1PkK1Bxh37RfezP8H4kmsuMVx2kHaY91pLcg6qA0c9a3XP0BhEuEa
	U9ammQQqwyC5LWwXOuS8fFbi8xy0peDzHGV33DX5wSaDgIt+t+Dd0GS2CjXxjzsrAHez01pdmhS
	Vth6wQUSkSqQ7agx7Rn+YBaYtvKTbMPEwCx34PEeBxXu0ipP9kOEWGGF1PlHiVL/Xw3yw/A==
X-Received: by 2002:a17:907:2d29:b0:c51:5f6:cf70 with SMTP id
 a640c23a62f3a-c55ed8d892bmr406931966b.1.1797236421798; Mon, 14 Dec 2026
 00:20:21 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com> <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 09:20:10 +0100
X-Gm-Features: Aa3M54pmFdceLBPclCUg_6wMn_uOg4DxcKz9xzfx2rXMYEhmTYLhI25bBt1F_sM
Message-ID: <CA+=Fv5SUVjsUo2BSbJOGzW05kwgzwT__wEgSCE9xzF=H1GFtsA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] alpha: marvel: clear the console CPU rendezvous flag
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,


On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> The SRM console leaves a CPU rendezvous flag set in its shared area at
> physical 0x140 when it boots the OS. While it is set, the UNIX PALcode's
> interval timer handler checks it every 128 ticks: the primary CPU (the
> one named at physical 0x100) sends RBOX_INT<23> to the other CPUs in the
> console's bitmap, and every other CPU acknowledges RBOX_INT<23> and then
> spins in PALcode until RBOX_INT<22> (HALT) or <23> is set again.
>
> So a secondary CPU stops at an arbitrary instruction on its own 128th
> tick, until the primary's 128th tick releases it. On an ES47 the two
> ticks are about 1 ms apart, once every 129 ms. If the primary is
> meanwhile spinning with interrupts disabled on something the parked CPU
> holds, it never takes that tick and both CPUs hang for good. The parked
> CPU ignores the CMM's HALT, no machine check is logged, and the CMM
> eventually reports "EV7 n ... needs to be reset". A parent reaping
> CLONE_VM children with wait4() on both CPUs of an ES47 reliably gets
> there: one CPU parks inside wait4's tasklist_lock read section while the
> other spins in write_lock_irq(&tasklist_lock) from release_task(),
> exit_notify() or copy_process().
>
> The console's show_version() sets the flag during power-on
> initialization to
>
>         !!(vg_controllers || mc_controllers || datafire_found)
>
> that is, when it found a graphics controller, a Memory Channel adapter
> or a Digi DataFire SYNC 2000 card (PCI IDs 114f:0021 and 114f:0022).
> There is no test of the OS type, and machines without one of those
> devices never have the flag set. The ES47 used here has a Radeon 7500 on
> AGP (1002:5157, subsystem 1002:013a), which the console's probe table
> counts in vg_controllers.
>
> Clear the flag from marvel_init_arch(), before the interval timer
> starts. No CPU can be parked yet, so there is nothing to release. Only
> SMP kernels need it.
>
> The console computes the flag only during power-on initialization, so
> once it has been cleared, halting to SRM and booting again starts both
> CPUs with it still clear.
>
> With the flag cleared this way, an ES47 ran the workload above for 30
> minutes on both CPUs. Without it, the same machine hangs within about
> 30 seconds, and writing 1 back to 0x140 on a running machine wedges it
> again.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/core_marvel.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
>
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index d2e1e45cdf1e..f534de843bb6 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -444,11 +444,46 @@ marvel_specify_io7(char *str)
>  }
>  __setup("io7=3D", marvel_specify_io7);
>
> +/*
> + * The console leaves a CPU rendezvous flag at offset 0x140 in its share=
d
> + * area. While it is set, the PALcode parks every secondary CPU at an
> + * arbitrary instruction on its 128th interval-timer tick, until the pri=
mary's
> + * own 128th tick. Clear it before the timer starts, when no CPU can be =
parked
> + * yet.
> + *
> + * The PALcode finds the area through a base address at offset 0x1a8 of =
its
> + * per-CPU scratch area, which Linux cannot read. The UNIX PALcode never
> + * writes that slot, so the console sets it. Console V7.3 on an ES47 set=
s it
> + * to 0, so the area starts at physical 0, and the other fields read the=
re
> + * (the primary CPU ID at 0x100, the CPU bitmap offset at 0x130) agree.
> + */
> +#define MARVEL_CONSOLE_RENDEZVOUS      0x140UL
> +
> +static void __init
> +marvel_clear_console_rendezvous(void)
> +{
> +       unsigned long *flag =3D phys_to_virt(MARVEL_CONSOLE_RENDEZVOUS);
> +       unsigned long old;
> +
> +       if (!IS_ENABLED(CONFIG_SMP))
> +               return;
> +
> +       old =3D READ_ONCE(*flag);
> +       if (!old)
> +               return;
> +
> +       pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", o=
ld);
> +       WRITE_ONCE(*flag, 0);
> +       mb();   /* the store reaches memory before the timer starts */
> +}
> +
>  void __init
>  marvel_init_arch(void)
>  {
>         struct io7 *io7;
>
> +       marvel_clear_console_rendezvous();
> +
>         /* With multiple PCI busses, we play with I/O as physical addrs. =
 */
>         ioport_resource.end =3D ~0UL;
>
>
> --
> 2.56.1
>

Thanks for the update, for this patch:

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
