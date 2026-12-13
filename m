Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797200211;
	b=URg/FxBXS6IWsLekHSXeG0TOaPt/yiW1TUVmpn6PUY5VMCYotzrF06tBEUnqfdWD/E8t
	 f2isfZrlIOu/B8UnS8UGhsXnBdyJu3CoE6hOPqgTGZTvQmcXScYLp0lbnYpCUa8Llkbs8
	 22bhOFNlr7ZYNCoEG/h96CrP89E+7uFz1lyVu41RUCTD5amHfN6lRgy72t01stPKvQTl0
	 m8tZzwZuORsWPcTS8e9zYFKpKDzzOu5dd4nzuz2ewn0+v48iYgSXY4uhcjnVWYFCs33wq
	 pabxv8bgRteQf5Hr2uX8DVwjS4k3dxSjuTLCx/AxMAtIY9rCJHZeRRzgVo4Lm1qsdFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
	b=lRBqG02ifzjGw5ymRmA/vVEZDmsqlDAXkYjPVZnalog0e/j7ElFB6mI86O2fmWwD5Q4r
	 CWCctgtvfV4BAIGUJobyRlFaJEnnCTsy1ywKiC+JRY3vbX2IqpZdKQRBfEYjZ9QmryoCP
	 EI4QWcxvP7irp7aBgzpyvegH8XKZr/bvv3U37BvFEiZawf6vtrwLqDU+W7yCONBJAP4Cz
	 ITii4llrDKzK62DBo6FAaj1fI0oY7MvQM/FtJm/Ljcvdms3aAO4fqhAR0nOkr3FBQJ2sD
	 MYiSbAYnOjgcABkt14Si04G4jWYYtZXBoqpxXN41hyUfyyay3k/sxWK93XIJDwiSQQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlLAbw9S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BD6606A31D
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 22:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlLAbw9S
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559e9bf774so398718766b.2
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 14:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797200209; cv=none;
        d=google.com; s=arc-20260327;
        b=dA2YrW8Wh+WDQcIqF2v9YqCXykrHsC5SgYm93+fbr8oBIm8kmLFlCRuycuV4r9YRbW
         t/OXuxytXY9fvRx2AN3Jj5RfpLoNu4oq81kpVQ6svbQyl4iiu+5JBTvlvM9mO4WRLpwX
         v8BQCrCFDf1dEMMkJdhjNBm2n51Fo4Up+ia1s83d+k6UW3OiWXKZheJXjsXeGXGW6SSS
         E6215is2uCKFB9G63N7eF8QFJSvHikh+bPpWrCwucJR/ByL3XyQXQZ6t7qtB1BjXfJgJ
         Isco0A0I4tuCKdK0PrffgPL/yeYJwniU8+qSFN639m+6aOV1I3+Qr7knpsEGUuWAJBRI
         b2/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
        fh=35AXA0tw8YBJbJy5ZoUt5647ykMF89fgVgOGERsYRTg=;
        b=huuPu1iIedux6ZLJjyvxtnQjZxCSN6YruIfMysLN56nTpPKzhcWPRn0sHAG4OS+eNF
         xLijc4hy8IsoCrNJNfHHdV0Wx9xFvyq5sVWVRf0F/7dJCeZhh4rhJ8w0VOAJnF+mk8OF
         Qy10mHKmuCVYcgWrEftIuHvm16VE+1LLMlJWnJ0fVBvKDbQPOsJgGBpvY6OkcxrVVVib
         +qXmVaY+oOtBslfpGAlTAZVuC06U61EOcIFJ6nIyWsCTzYirmNozK8l8zJlAOZ8h4I52
         8f+1fBn4C/Q0M8M9UKv/UGF+hiWlfSDUXT7/5ma9DKmyuA/0y7yDX2VLEn7WH6I8wqdl
         ix+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200209; x=1797805009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
        b=zlLAbw9SONAuHy+ejHYl0rR/VHLKaLyPLrP5QTCIJCJdrvvFojLWDlTjYycmeuASFk
         yxyYkmt9kst0IyDrf1DWiyz0UB7Z4dFnQ23BxHIQC+ALa/n2BgITfQ+YridKKhV6QLBA
         jb7BcMlAH8M+/mGjfBKf2MwI7edj8wLCrFy3l7182BAncYfZnSMtgx4q9LILmFPoN8oC
         T6+t8Mw0C8CdmJMpRYpvhJdS7WWBhxXJOnwrxgkXNfNT4ZueSG23nYSRdgXo62HH59UR
         HQXOdH3E3Pbx3EQP81qY1Nm+j/wYrXDFoviV73erPQM788UfZkWhpL7tmkQaiE5LAyGi
         XP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200209; x=1797805009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t86egMSNtGxkyGRwTW4oMnTRwZl2WgCVIIdvGWC1Ty4=;
        b=yg2zR+LhR6IgleWAU0usLOdSekGat0WAwwfrH+WLRxKTSX8IWHv3FMVmLB8Xg9q9sW
         VRtoOuF98CR3xN4HrRURzt2SsKJtV6Viph7B05QgZuHEIJRknrfSjOqCRKXuA6pMlt4N
         1TBVkMhCgfscYlKV90aCCeB14FdUkh3Q/IUFeceOGk47tpAOqy/OdGAoqUgcFqWh1dGD
         01AbWaM8QNVkHcUO0PfF6kKbQ6fG0s/oq0RQc22peR6xHAYvpTWZ4grjGNzGSRvPaJob
         DmvHmCwCuyPkX85AgNnTSpCz0NonU6spskBZusrDj5DtG9qqHjIjiDBoc7v5l6Q7cJVK
         jlWw==
X-Forwarded-Encrypted: i=1; AL+hErGdEYurNq94hsBM7sRTmCYk/6blR09DVFL8YtkGH9wsSHvZ0MtQXX/6P0IBtbUGNShvAZJIQE54wZaGCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGW+BZ/HzGb1nxNj0oIWSAJdTdTzFmIrGhelqBRddkI3JDR4M2V
	VP/XEw48qhjhhG2do5DHJQjrY4qDq7sO7b03rfeK9B/hxnjRPBfVpd2WWAqCE7ZPZ/EiVv+O5RM
	Yo4qgRASh9zNVo59epRDDizpKq2qv22s=
X-Gm-Gg: AZFdTZeoa6yMWVMxkKJaakHv11bGXKnbwijA46WDxSlJcaiP6WW7UkcrWMhuDkGGPvO
	w7F1heXF+OCUa0zBYkhyzezBWQTbZ0CXWN8cHPX10lOmscZcVzOcByB0W1sBSQFVEqk1BXPJGMR
	/rPAXcRYEknZTKb26DR7y47i9TJS+tMUpM2FM7ZwDhy5oJ+pMftYsbC5WFHS4nedUqLMkhbU8fw
	KBZDsgmZYWlLyc450X4V810YTrLpjSq/9Re686/Zbik8RYjfUvzvdb6Jo28pKD8008jkdCLaF1b
	qOzmr8ZAQCFYXld5BPBehIjoQGqLGV/lloN+IRh9D2MCrLgnYy1A8d+MYojW0FtKBYbbc+3SJUw
	XQySafj+t6UiZ1vUOkZ0CU++YUu3yzny3yZGI390nDU/KOijKuXBZuG8OSfq5LuBF/THa/EmcD1
	HXZsgzZcFWlN1Y7RueqhFPMWQ=
X-Received: by 2002:a17:907:cf88:b0:c55:71c3:b7a5 with SMTP id
 a640c23a62f3a-c55f39a6387mr250118566b.32.1797200208871; Sun, 13 Dec 2026
 14:16:48 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com> <20261213-marvel-pal-rendezvous-fix-v1-1-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-1-7e27a2c183f5@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 13 Dec 2026 23:16:38 +0100
X-Gm-Features: Aa3M54orJWqSYAxKYnFaIagU_L0M0bXTTv0KUtTUep-o38w2xILRPwlEN3pqEps
Message-ID: <CA+=Fv5Qn9_1+kgbrR7t-Cd6hcJfYdnsRV3iG5L42hevEAGOrkg@mail.gmail.com>
Subject: Re: [PATCH 1/2] alpha: marvel: clear the console CPU rendezvous flag
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sun, Dec 13, 2026 at 8:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> wr=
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
>  arch/alpha/kernel/core_marvel.c | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index d2e1e45cdf1e..809e12704bf2 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -444,11 +444,39 @@ marvel_specify_io7(char *str)
>  }
>  __setup("io7=3D", marvel_specify_io7);
>
> +/*
> + * The console leaves a CPU rendezvous flag in its shared area. While it=
 is
> + * set, the PALcode parks every secondary CPU at an arbitrary instructio=
n on
> + * its 128th interval-timer tick, until the primary's own 128th tick. Cl=
ear it
> + * before the timer starts, when no CPU can be parked yet.
> + */
> +#define MARVEL_CONSOLE_RENDEZVOUS      0x140UL

Could you mention in the comment that 0x140 is an offset from the SRM
console base, and why it's OK to assume a base of zero here?

In the V7.3 image I checked, UNIX PALcode loads the console base from
[r21 + 0x1a8] at 0x69f4 and reads the flag at base + 0x140 at 0x69f8.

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

Thanks,
Magnus
