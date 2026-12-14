Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234567;
	b=kTJlRTHID5gc7Cxss4qS4uCgmQLr11PQdN5cIedEC72NMfHp2096KQF+xk4bimK2AOGA
	 4meXrstpgQV0DsfVXxVdSQXTqUrVNeviQvlR4sbCPuywIXWltwUtmwQK+2NXCYqGCc1k0
	 8ANL5YJpaxrPVUJsoRpn6hV9HkRZwG2rRL1M8DbEscEjSoe3o+ADNjMALd+mh1GAQlyRS
	 h5At0Mf7PAqQ9cgprBnBhIHFN8jKywdUkL+7WA9bZh62Ssu+bswB5FXJ+EcK7xomlCvaf
	 nI+wqTT8RXGpjv1WlsEKXBtCjitvKxVuQx2ZoB7VPrtjqMxXufuSWjGUgMCX8AaHGrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
	b=UPMV6K5XtCd4oHJRLYw2tlnp8Mzlv4zuReFkFVQ2xLC0I60UICXqXeX+bTTVSsBpKZXF
	 m+gwyphTCFg6RA3Tf9AH7IBRobNlfrWGadNQ/lLnKxzoPU0g8JLmj3SWrlR4sYofX6FUd
	 rPOxvIj3PsG+e4R3X7ijQ2U5FqoaQ9+Q2+kixlkzeERnytoxXp50gzOUxhpMY1UOd/0S7
	 3aP0VLKccrgZDImny8t/YI6wkmGVAhl4k8PStPzDglv4SRRGiHLFP5BKKYi8n8FWBLPt2
	 oirobM6sgbpcqF8G4bZEqhsbgukAkns3mXwUB9hkLPMHzbLkI87IzdIobjrfqXOUSsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+L0g7Un;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD68E606A331
	for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 07:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD68E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+L0g7Un
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5198302d38so434472766b.0
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 23:49:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234565; cv=none;
        d=google.com; s=arc-20260327;
        b=YLI+yINLCx1xkCU2SQkQ3kMxF+NM2V/U6W+4eSsMfkGRTa0D1lq0PrlrQZpjUwlOvj
         a2GobK93K6C4XyUfJdq1JNBfXSMlHMHhACbAKi3jqL2J9WNvtdWZsbqMrqHptEQMQ0wb
         LlzTx/8xiz9EPIwHXK/HQKCBl3riJDZkTAKWPcpRbUi0zJv9SWxwTZhhsxxE31ZRGXnI
         9BGXnCY1wG2n3fM/scC3liQhVrhp9wEbWJGMA7nsVP2iN40rRLtFjj4zk2FA3saD5saE
         HzWfkc81qHXISddwjk2jFaFqjb+q4VesT/Rl9TH/UoNIBI9ywMm14HFnLth/0GrIZpFl
         6msw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        fh=+6/zHYG7Udzv8l8CmlrdD+/f69O0f8wYgyJhPj/l0mA=;
        b=a2lNAul/AyThVc+a+c4VbxGqXT7PhWyysBsF/lpkQ4GMu3UKpRR4Ws/bOhDP8zihx/
         8wf6BPiErhFDbd/rd2B/ACwxcIsmrVx4EFirp6zSaHEQ1mSvAmJbOVpqMgm9sKzQOHte
         TL4Hpyf8E0y2ZGhkPuwkf76EIfbenSfN28XU7bvV2U5TDwNQG+COt5dPB4c9TQ7Af19K
         FZYQyTqnJtK5X05KmrGYr5Z3NcryctHUdSHDRzSOYKhPVZKvJXxn0oKjVL20wxlss3sj
         7bS8XfzDqVXcFCStx4fUy7H8pymyPm0drs/kLzKGXys+nRdvZcgFkKXQmwuwFdsVSw71
         9gzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234565; x=1797839365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        b=s+L0g7UnpzTi4z7c1q6WtSMSoFFOe65Cp6f9k6ZmN7bxWsumnKUGaFf1fZhEkVtshV
         ggbFmHd9Y75aDvO3/zmbQmJs3niQYbpf8QAqyPu9JXsX8hjTQoe/mZAM4L34GI6Ad+/5
         3+xLqzh28k3gaEX4LL3F7kPT62qWs6M9odWJOpJR5gEBMkenainaI2ApEB+rt0f55iy3
         EYciGATfsAAQiB9oVEs0qaGWk1JwwF95bUOQ+vyfZn9MnXVORGigj/PwFrNVUhV5JiYf
         frtDrlEedqbs6XjaeR8CRaAskFqZTgz+QygrGnCnSIqWXyzdVQkWNdL7nusei/Uxsm6F
         tSOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234565; x=1797839365;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        b=gzotA531UC2qOP8Lt9OXPmsjby9Hu6hgPKn0T5axlbfBnMbLHlvHSt3E8Q6mAFDY3U
         l6E4G5FPJmsE+idjDCD7ZlmRx/JZHZRBCas7aI9n/0e2ZvMzSX+BIL1udBLONFs4mjxX
         BxheSa7R60YwnLVwtCuMxFvhHiPKEg+Dz/3WZ6ICruqFcg2EqEAlCwBpQMFV6f/y6qc3
         h0aRhVgAAPuEifUljR3oTO6OexcvWUO/vAoYHF2wvopDXrIOAiHJlQ5dtN72s9LTeJ9t
         8BZwC7BwU8hQ90W3qwWLk3eCYNTPw1pAuEXMmuOB6JHcL+Sho8w09+wXO9ufnjLCxqiJ
         awOQ==
X-Forwarded-Encrypted: i=1; AL+hErED36XVNjSi2GcMUW8KS32yyk6Vg/WIsDCArjASuCT7FyIEg5O4C4P9IUf+sgWu78tAJFfglXaIkfW68A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHk/3dvw9n7oDD36cf8tUXLNsUpoesvDeaUtsfwgOwySHshvnkn
	unStlBgI4qVmDKI3KiQwbZFJoEboGG4PzgHldx8MVlAf6xUY5TppD27nhkS360EsyHmLNIjndP4
	xnzA+pkC864GD10CqPvlx1VSew5WBO1U=
X-Gm-Gg: AZFdTZeoiobbIOVGx/2U+7NUvczI2BT9xCkQtbVPjrFMVHuDTspOSv7xfB/9GwuTcG1
	3olzHrvGheT9SBzhW3OEFGi46b7fbBOW+acYIzOX2XSUt+hfRmfpQS3ClEw1yR6LXVC0QH2pXC8
	PC4tYgX0kYOqCIKobmEBVzVYuEJxKNChc2mnN1bTTvQNmBCeUitbivv55vMFFeIQmiUYISHb0zS
	VUbb+7izN+BrfW81iU+rsrKpjG5Opyhm0XmQa61gU25Hfg/bvlSGQ4lvD6ZDHJwfAN6/JW3EST7
	/oooopyEy4Vr2v1QVTgayOWXnks9KvrazHbFwNB6zvGN3H9iocFdvEIMAtU176caioHLGRy4gBK
	LWHVABWbb9prhAxD92oaVJu9HYJ5F7b3VhE24vEtRd8MSlagk0xKZ9q//2vzq6KHfI0RJCw==
X-Received: by 2002:a17:907:c23:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c55edb27b94mr415367166b.26.1797234564677; Sun, 13 Dec 2026
 23:49:24 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com> <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 08:49:14 +0100
X-Gm-Features: Aa3M54oqTKsy1IrcC84rfSd_Jr93ISgfI6dwfqV_M0mFI6EiYKGbEigcSDGOvEw
Message-ID: <CA+=Fv5SvFURYNbnKD_F-0X23ofRgS=nTEp511sMhU-bfAiTX+Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] alpha: marvel: keep the console's periodic IO7 reads
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> With the console rendezvous flag at physical 0x140 set, the primary CPU's
> UNIX PALcode does more on each 128th interval-timer tick than release the
> parked CPUs. Before sending RBOX_IREQ<23>, it walks the console's
> galaxy_iop_mask (the EV7s with an IO7 attached), and for each one it
> executes mb and reads POx_SCRATCH on ports 0-3, discarding the values. A
> final mb follows. Clearing the flag to avoid the rendezvous deadlock stop=
s
> these reads as well.
>
> Nothing in the console, the PALcode or Tru64 says why it does them, and
> they change no IO7 state. Do the same reads from a timer pinned to the
> console's primary CPU (physical 0x100) every HZ / 8 jiffies, which is 128
> ticks at HZ=3D1024.
>
> Start the timer on every SMP Marvel boot, not only when Linux found the
> flag set and cleared it. The console does not set the flag again on a
> warm boot, so after shutdown -h and a boot from the SRM prompt the flag
> is already clear and the PALcode does no reads either. Linux cannot tell
> that case from a console that never set the flag, and the reads are
> harmless, so it does them in both.
>
> marvel_io7_poke=3D0 on the command line leaves the reads off. Writing 0 t=
o
> /sys/module/kernel/parameters/marvel_io7_poke at run time stops them
> without removing the timer.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  Documentation/admin-guide/kernel-parameters.txt | 10 ++++
>  arch/alpha/kernel/core_marvel.c                 | 69 +++++++++++++++++++=
++++++
>  2 files changed, 79 insertions(+)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..aab913e0e9dd 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3773,6 +3773,16 @@ Kernel parameters
>                         different yeeloong laptops.
>                         Example: machtype=3Dlemote-yeeloong-2f-7inch
>
> +       marvel_io7_poke=3D
> +                       [ALPHA,SMP] On Marvel, do the console's periodic
> +                       POx_SCRATCH reads of each IO7 from a timer on the
> +                       console's primary CPU. The PALcode does these rea=
ds
> +                       only while the console's CPU rendezvous flag is s=
et,
> +                       and Linux clears the flag at boot. Default is 1; =
0
> +                       disables the timer.
> +                       The parameter can also be changed at run time, bu=
t
> +                       setting it to 1 has no effect if it was 0 at boot=
.
> +
>         maxcpus=3D        [SMP,EARLY] Maximum number of processors that a=
n SMP kernel
>                         will bring up during bootup.  maxcpus=3Dn : n >=
=3D 0 limits
>                         the kernel to bring up 'n' processors. Surely aft=
er
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index f534de843bb6..33157324125a 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -1188,3 +1188,72 @@ static int __init marvel_env_init(void)
>                                                                -1, NULL, =
0));
>  }
>  device_initcall(marvel_env_init);
> +
> +#ifdef CONFIG_SMP
> +/*
> + * With the flag set, the primary's PALcode also reads POx_SCRATCH on ev=
ery
> + * IO7 port on each 128th tick. The reason is unknown. Clearing the flag
> + * stops the reads, so do them from a timer on the same CPU at the same
> + * rate, unless marvel_io7_poke=3D0.
> + *
> + * Start the timer whether or not this boot found the flag set. A warm b=
oot
> + * after Linux cleared it finds it clear, and the PALcode does no reads =
then
> + * either. Reading POx_SCRATCH changes no IO7 state, so doing the reads =
on a
> + * machine whose console never set the flag costs only the timer.
> + */
> +static bool marvel_io7_poke =3D true;
> +core_param(marvel_io7_poke, marvel_io7_poke, bool, 0644);
> +
> +#define MARVEL_CONSOLE_PRIMARY         0x100UL
> +#define MARVEL_IO7_POKE_INTERVAL       (HZ / 8)        /* 128 ticks at H=
Z=3D1024 */
> +
> +static struct timer_list marvel_io7_poke_timer;
> +
> +static void marvel_io7_poke_fn(struct timer_list *t)
> +{
> +       struct io7 *io7;
> +       int port;
> +
> +       if (READ_ONCE(marvel_io7_poke)) {
> +               /* Same sequence as the PALcode: mb, the port reads, mb. =
*/
> +               for (io7 =3D NULL; (io7 =3D marvel_next_io7(io7)) !=3D NU=
LL; ) {
> +                       mb();   /* order earlier stores before the reads =
*/
> +                       for (port =3D 0; port < IO7_NUM_PORTS; port++) {
> +                               io7_ioport_csrs *csrs =3D IO7_CSRS_KERN(i=
o7->pe, port);
> +
> +                               (void)csrs->POx_SCRATCH.csr;
> +                       }
> +               }
> +               mb();   /* complete the reads */
> +       }
> +       mod_timer(t, jiffies + MARVEL_IO7_POKE_INTERVAL);
> +}
> +
> +static void __init marvel_start_io7_poke(void)
> +{
> +       unsigned long primary;
> +
> +       if (!marvel_io7_poke) {
> +               pr_info("marvel: not doing the console's periodic IO7 rea=
ds\n");
> +               return;
> +       }
> +
> +       primary =3D READ_ONCE(*(unsigned long *)phys_to_virt(MARVEL_CONSO=
LE_PRIMARY));
> +       if (primary >=3D nr_cpu_ids || !cpu_online(primary))
> +               primary =3D smp_processor_id();
> +
> +       pr_info("marvel: doing the console's periodic IO7 reads on CPU %l=
u\n",
> +               primary);
> +       timer_setup(&marvel_io7_poke_timer, marvel_io7_poke_fn, TIMER_PIN=
NED);
> +       marvel_io7_poke_timer.expires =3D jiffies + MARVEL_IO7_POKE_INTER=
VAL;
> +       add_timer_on(&marvel_io7_poke_timer, primary);
> +}
> +
> +static int __init marvel_io7_poke_init(void)
> +{
> +       if (alpha_mv.init_arch =3D=3D marvel_init_arch)
> +               marvel_start_io7_poke();
> +       return 0;
> +}
> +late_initcall(marvel_io7_poke_init);
> +#endif
>
> --
> 2.56.1
>

The additional explanation of the console base addresses my concerns
from v1. The early initialization also avoids the race associated
with clearing the flag after the secondary CPUs have started.

Looks good to me.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
