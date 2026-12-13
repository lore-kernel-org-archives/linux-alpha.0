Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797200710;
	b=V86AMdFgU+G+0XlvFRHiSmRYGWWAeV/xU8EoZFl4kJ4hRXyR3VOPPTrpDT4WTgvlqcOw
	 gBtmLgsGkkQygn9oxikCQqoPg/tfhz59RmXp5ncjkCS+QCqtvawezDCHwujAwQbm3iBSo
	 qZ+7gggcikVBpWPzWzXo7+LmOWjrZEjJ1M5oz6VdmrIm95CV05kKmEc2ltQa76+mp8vZn
	 RRmabcvQ+mtZN12HtgrlKzCJZd62Xcn8880evcoUCoqNCk3v3cXYNETbpWJWUZFITFI9w
	 iYqJohWimJyHq+uBCQ2E25cWpO2azw03PSEbIlY147AGQlNizpdPNS5fDmYvBeEIWbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
	b=B5ElIMy3TzitTLvfKMSq+nEhkTumjmeJwEUrInoPgthOZ6hsBdeIkWk9U2FNY65XDUOb
	 jblrbu67PCS9oT+RUntxVQBhPpVxpOoz/jyqUaYRTzdiImczM7AjZ0vY82M3jiILWSmC1
	 c7sHDagH26L8XrRzn5+PPjJjDXz5ZuZtRjbgpstWOdsVhYbfJ1HtaJzn+Het+gPtW1kKE
	 +/98+EYGt+Oax7P/qT4pNE+JyJCH4CaklrigEuW9pkHzSITjvoWLMo624oQ0dxE+SML8A
	 CHE8V8xFGH1WiSRt8uNr7fqMNc8aSpJBBO+/Z8E8MD9xtyu0VvX+k7tYRMJnixACPEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2elhFl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF3D606A327
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 22:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF3D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2elhFl6
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so2764030a12.0
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 14:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797200708; cv=none;
        d=google.com; s=arc-20260327;
        b=CvG+ZOhP3kTaZVqaWFvwrnns0yAwG+nbT9h4Vz+31Cwkf7BFE+KXJYUHKWaJaFp+lZ
         6WXlFQyiFYsHSrOYdkOtE35xo6+1Qi5yHRSWmoi82dcpIYlVDYLIrjNk4yypCBO9nWo9
         zZOQx5Dq8EuKWu6Q+iQdtWA1H/1r5Cy0ILDs+p3vZzx1dCZ9CxFC68fbXPwZlp0uyzyY
         53MNfWISJbhUG5svDjPM2wBaOqxVugBf2D4RJ+7xZB3A1H24+p6SXODy23+kw3qGmxdH
         ipmworkizaECMAR2RF3FDFxVbWznV3t9954HGeJLwXNknPvaHobfpUzHbLiw1G9H/HgD
         lFOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
        fh=xQ1VQDpnY6l4NWpW/JlXTggyD1WKRI+9hR4ABYAMXyU=;
        b=nIT1o7EInDvlYZzrurioMrbphV+FGAPvA8cCs/0u6Ot4fipugvyTwxCwFd/O8xBqXS
         PBu5mM39mWHBmiP+9U6wcZ67aDhpH4q3T6D+qGRsBpflIcgu4rcG29YCUoWcy4VGe2r4
         hF1WSFmlh8Xq/Hyu5vz29kM0ZirhUGYW+yZcW3PH6kB0bCWZYpn+s7OISOE7Zw/7Jbg6
         UBuOjr1f8fUoqvnEzaZuTYi7vYQuIYQGC+fcCx/HJddxnn777ezq9Xw5zRywAgf4jIyu
         p2FJlixjmGS1ZfCxzZk9/rgpm6HtpkAdOcF+Fa2D/oB+tnv+UIbKeVhEJXLcnUhN0CkZ
         /iAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200708; x=1797805508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
        b=t2elhFl6awagc5FZsng6myQtrxl+drMv0vjkK/UZ+zp4IpOH6Fd8rMA98Vlc6e6UpY
         YXPuCxY8cD3UXKqCGIje1XGwd76hnfpAqrhXq9TT/RkAI7kwoypsX5A/Espu6mjyi/eL
         FDgjZ2/KkqgHTYaMDc99wYicITQVXbWTxgrb8MuVT/64+ScdUfPyVpfAcnv4B9hdTcGK
         E8X+gDwMEkXHRrOaI0cTw7gX1S9jqsPWP1q+LuhwDBSGtdvAg8ewWA5xK0AsEmJhkybm
         FhM/Bl863V0fg5d3m+/GRV2soQBRuv/CC1N6HHk5lnLOvS2mXk2Du1htiLZIdRNnLaCn
         CmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200708; x=1797805508;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udBzxqPWmXrwtGfFrSCtDxerU1NT7UlEPpMMnAieCkg=;
        b=dZMbyrxWfhsG7zFg8BULB4+E3Ua5O/iYRd/ZaofP7N1vCvhKFcejXYsKDge7/pcuih
         VZQDcHeQEWIEviQ91tRs5vKzm5083B2CXMuGN7v20sBfMwcCl2vsIfRxc2wGdsXi5KiD
         5l8LbBTjjj0HKJp23l2b/EuF4JNYjzPEudTL2S1bYgrIu65zBVeTJdjGgeBg4tHZkDV3
         d8VqQhOj1fSMOtECa39yy21bPP7/G/jk8NY0xoO9jdZ8Q4fzLvq5ltrLNRhg/jBPAQcu
         PZO4FDomXcUjaisaGhHK0tfN0apMArXDZz76+RyYwtXDYUJVFjaOv4nV4IfRJMEcXT2R
         IpyQ==
X-Forwarded-Encrypted: i=1; AL+hErFyUwTFc15XeiT+ZtWnboPoIy59eRv+0zQX/hBgExghriXaj8TKV07aanOZ5dTwK/mVyisZrKDbvPglOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GRU/7Xy962ceFmDd/niXGSmHhKUZKkqtlSV77Pk3oSvNso7kH
	u+PHon2M1WtMyvmeOfSyfstxf/NOJw72qrpxr76TiiW6YrXqR4KS1GKrg4F0P4XaDNj6L7/qBM4
	C3ICN0NQWZ/bG2M9aN+dbckHKp0Bkjis=
X-Gm-Gg: AZFdTZfKSv2mQFBqBcKEQJD6hJSjV7ZqoEPQBNYVzToks7Xv8PbdwjLBpGCcDmE7Fq3
	ed/EoRdhne2241c8NmdvAyFMDe0lBGNpnrYRbobMX2Xw0SRQ88CKb5LIQoQjsENqpKjtPKuWyhT
	Vu16G2Jsj0IGXLW67XtQf9L3JWExFBpkhuKuyu7Cw40YCPcatdsSmn0sEtBoTY7aYockqcnC9Bk
	9uD5UkrE/1nanrD3qYLE/yANPvSLR8AUJhr2DC/pNE3C2SQfNfDUuKnUbE2nCxlTbYc0yHSJOm7
	/6e//AhLh9Srhllyh5+UqCFgaYaimwDqCnyFoiCGHJCsvMMSr2LJo/MTWLEbmftXj1/hoKsm6am
	Ydq+f9JnyUcDHhkGwJsEeSlCnjCdk/hHukeZGh4YBxcWFT40uukg76C1OBqsDHqtKAjjeG3QY+t
	rPMihVve/+Mj7WbzPmpSKeTQ==
X-Received: by 2002:a17:907:3d93:b0:c52:7613:9b3e with SMTP id
 a640c23a62f3a-c55f384aec4mr262827866b.18.1797200707763; Sun, 13 Dec 2026
 14:25:07 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com> <20261213-marvel-pal-rendezvous-fix-v1-2-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-2-7e27a2c183f5@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 13 Dec 2026 23:24:55 +0100
X-Gm-Features: Aa3M54p8Q0FiH5BQ3BGm5IAzjAeLlySUPG6ZQve-_tkevfzPDzAw5M1d0cYMEMI
Message-ID: <CA+=Fv5SAN1HAeMP72x=bpSZQG9bWTQwxUkKsxOJnh-zqjhx8wQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] alpha: marvel: keep the console's periodic IO7 reads
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sun, Dec 13, 2026 at 8:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> wr=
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
> ticks at HZ=3D1024. Start it only when Linux cleared the flag, which is
> when the PALcode stopped doing the reads.
>
> marvel_io7_poke=3D0 on the command line leaves the reads off. Writing 0 t=
o
> /sys/module/kernel/parameters/marvel_io7_poke at run time stops them
> without removing the timer.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  9 ++++
>  arch/alpha/kernel/core_marvel.c                 | 67 +++++++++++++++++++=
++++++
>  2 files changed, 76 insertions(+)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..7c2d21ed1f66 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3773,6 +3773,15 @@ Kernel parameters
>                         different yeeloong laptops.
>                         Example: machtype=3Dlemote-yeeloong-2f-7inch
>
> +       marvel_io7_poke=3D
> +                       [ALPHA,SMP] On Marvel, repeat the console's perio=
dic
> +                       POx_SCRATCH reads of each IO7 from a timer on the
> +                       console's primary CPU, after clearing the console=
's CPU
> +                       rendezvous flag. The PALcode did these reads only=
 while
> +                       the flag was set. Default is 1; 0 disables the ti=
mer.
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
> index 809e12704bf2..e7240d29e31a 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -452,6 +452,8 @@ __setup("io7=3D", marvel_specify_io7);
>   */
>  #define MARVEL_CONSOLE_RENDEZVOUS      0x140UL
>
> +static bool marvel_rendezvous_cleared __initdata;
> +
>  static void __init
>  marvel_clear_console_rendezvous(void)
>  {
> @@ -468,6 +470,7 @@ marvel_clear_console_rendezvous(void)
>         pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", o=
ld);
>         WRITE_ONCE(*flag, 0);
>         mb();   /* the store reaches memory before the timer starts */
> +       marvel_rendezvous_cleared =3D true;
>  }
>
>  void __init
> @@ -1181,3 +1184,67 @@ static int __init marvel_env_init(void)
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
> +       if (marvel_rendezvous_cleared)
> +               marvel_start_io7_poke();
> +       return 0;
> +}

I think this misses the warm boot you describe in the cover letter.

After shutdown -h and a boot from SRM without a power cycle, the flag is
already clear. marvel_clear_console_rendezvous() returns early, so
marvel_rendezvous_cleared stays false and this initcall never arms the
timer. Neither PALcode nor Linux will do the reads, even with
marvel_io7_poke=3D1.

I reproduced that control flow with a dummy timer on the host. I don't
have EV7 hardware. Did you see the "doing the console's periodic IO7
reads" message on the second boot with this version of the series?

> +late_initcall(marvel_io7_poke_init);
> +#endif
>
> --
> 2.56.1
>

Magnus
