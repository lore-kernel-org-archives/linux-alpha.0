Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715657;
	b=U+XKuL39AGoWWslSnbyYLk7X3RQ4ocjEVYadi0gTrs239i4TpvAL49vaYmu9MBLO2S2C
	 bJMPe0TicZwLDgKevQsupRTkAyQcvY0oZwKpFWAwcUjWSgcnV4IUUXALrUvVl/ZOIRvUm
	 xs+XFabBe1Iqe/y8hpYyrNxWRYpZbRMdLM2ouTVHDGWlH5LVsDfEclQ1EPLte40Q+9XQQ
	 gvLA8lnqZjNnCQ+NL6H6RDKraQU1TBbPFc8g3rK4TkX5NMsv2HDZoT+ZjHcaIuQmlrP+q
	 7N2uSOApdj6w5bcn+dkU2+UbNNue90jqxeFKcJq5OOB+VoVZkNYFwGN+1dyfFQKp2FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
	b=CNNy7fncCe1fwu5q2IbrOhnYWpswHqBKfG2nfPX+A4ph7xkbuM6xqxVOyLKClT6/zXXO
	 Fo8Grv2k6JpGDrZHXJKubQ/OX4a2ed8T0bqYz8tlbh2d6OiZs3TeBANtXMCcbdw8s0Q+N
	 vbHXdsBK2B7nAjnHIryU5Yk1ssUKBg7BeKx6kNUHHAg0+zdNoyVI75D6dq7Mxr6iWzVxS
	 2vS4pr/Uex13cRvflaegvC/D0yYh4OOjtwoUIDx38DhP0XCXwpR/TcHKJtacJ3/Vt2XTg
	 SL5i7Tyb6elFye9cGstOD28DsGQ+BaRpsEd2y6n5SUYxVEHWNK2OJU7/Ntm6SxD2aXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeHWJknJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8610A606A31D
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 07:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8610A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeHWJknJ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c54f99933e8so390255166b.0
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 23:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715655; cv=none;
        d=google.com; s=arc-20260327;
        b=I/V0I2ZxsZ6LXHyWX2c4H9UbH7+IPJYBgOX6PWepjwJqn1TAB9KEVLaApCD2ae43lW
         sjgrvC3lH5Amejd4iSWxQuvkrbz6EBl/4x+fmkO5PPeX2lS1+3Ye/p7q5b3pNhkCG7Bq
         FSdIOD9JbDNB+726FCBnuPrYF9FjCKx1V0FuiubpKsboRrRaNE2zbS95ytWP2+3BkYDD
         Y9LmtWLDIf2y7ITbDdVUTItbtCfTwwxrsbZ9xC5ilmjgY3sv2UI6/qoZu8MJZKa6u4A5
         g8zdXrHvBsFGWmyB8oalo23ZBrwLY2QYjfsK5hMr7PoZCFF4fLEuFmRpNv43Oybpj/01
         cAzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
        fh=f/5+bJPdeZVFGZ6yA4KukhGfjZ0MvTkXJQTemlzBfNw=;
        b=a7Bx7t2NLXuZIeHIEcXhf5VMNTs7n26YB9YvBgLvb0meXmYqjtIM8EPUQbJjZZFovU
         XvWnPCdZiIzGmg1VETey3aVFILPiW10jnnKidB13izCseqx4ce2oCZoKKhMwAoKruJq/
         Pa6wc0bw6xyaLZlKILfqmCkjn3RwaBafe5IJ/n8wv1YdTszzATrkZI1TLlZ20MYNhHxo
         ZB+jw/5rsU4SmVg7STzT9DIDKkdqrKqFsojQvJBZMVFqAs8zWz9hVLE22rav+3JiU1oq
         iccxl/H9Rpzvb9xHcPBCNWYM3t1EPMXL5ebPljnUo1iEU+544YSTbyr2qXLz/Gc47XWb
         csFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715655; x=1797320455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
        b=ZeHWJknJY6Frf1FYTERqNSvf1NN9kyRcdmB6077dbaj+JpLrCsOU4+7c/MudCLf2g5
         xq3M1057tjQsWuXcG0dB6j8qZDrVoMt3WR1l0JNaYHeg7Kmo8g4bB94oq5rhEHOy7K8A
         MpTU3/kebKtjWH9WHyVLQIv2g0Q4ZKIxDVMnlMG15QMbNx0+Yj5jlM+No6ZgKEvTiWGY
         0iijmHBsqJdilkw2FLXJYT5wNcAo9OZ+0GodDvg/VRlj1V0LCe/E5VwMwIEUVDqzEXBZ
         zpoMHI8Br0NnS71dDWrZDkCaJ5hkOBd0lw4RyyrgeiiWnAdRtfrmYS1uhCqwt7wLufP4
         eXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715655; x=1797320455;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
        b=P9cCmEdhZhOg4YeN8LukHZmb9BSb0PtE0e+t/Ty9cxXF6BSaLznJDGbEI86CB5dh7T
         KgHKkkz9SKltboPQ9QkHX79RfsC0at97nzS0OfxHS8Yc+JoHWot9hSRSlLTMEYJ7364K
         9MVVmcGm1B9iPYwkZMbwcfFj8Remty++RrrkqMJ4Rsonz54FUZVgSgf/qaOczFfqwBba
         7pFojy/qSOFPrEoFiuP4iYdyiyKsSKEmNet+dBOTP6WTfcAXLVPCQaF7VuhVgqfFDjFI
         nwtUtV5LUz+DAXxVQEnUZHqgIot3xMaW4kpwBserx0TqPbb4ZX7QMY3X5BqSb+m40k9F
         ANpQ==
X-Forwarded-Encrypted: i=1; AL+hErFzLGe2JJke9z/1mUoAvVJQygrWZKEQu55niV4DzfTOa5BsadTOchAP7P94FeiA5/zLAAPwS3+hDwoKGA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ouStRvD9qaQjzB+Wp7zwI6VI6asMlGQam93F6SliFImAa48ZD
	oyzNFLhF8Bo7MTXzGuFFVjDKw8J/9vL/DgiOAziyTisPuNwFi08EHUltmdZVdg/k7lNLGAFSYHZ
	voAYvm/tzeBKim/p1p8qzwS3g3XfCpLM=
X-Gm-Gg: AZFdTZfWGZWO6CrGCFaQtTKUusKGUMFDb/HcASfpPj57beNH5trKcmwi3lFhoaPEmfJ
	XJdCr1di7yxb1AJ+7mz2S26nUboy9zOybJZE1ycr9T6RMbEGYCWbCfbnR/k9FhHe67jBetuE0xF
	6Vv5qFmda4ADjDS96FR4Wav3X1eb3x9WQXXsHjksNk0+OH/AJPqkA1QCKIIscw8/G6Le9Wcsjqe
	BYI3a9Ll9zHLOVxWB7u+pamdOsarHY17bWHEQ8ENk7eSdG4dA1fbE7u0DDDiwkx1lqBgYiEI5Rz
	424qv8lveIWdgzZbYmojcSqzcSquKo8B9KAqbw1KluXeJInrNV0x8+gw7MuFm+wCHkDqgcW8MxN
	d9v83ablTGpbBJ2BTHV2/+g0rSkZz8nBb7Dmh4SuGVJ0MRkeH71qHR+DRoGUid3w9kT4sTxYD6i
	v7X69WfGklzJHQWESUmsNw2/U=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id
 a640c23a62f3a-c5276ec9e81mr756955966b.34.1796715654609; Mon, 07 Dec 2026
 23:40:54 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com> <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 8 Dec 2026 08:40:42 +0100
X-Gm-Features: Aa3M54pHf6t1-gMl1wyY4wxPZtpneBfJqQq6Qxnm_fWAUo4eANY5XkTijR9zz1w
Message-ID: <CA+=Fv5Sy3n4V5efb9sO32gWvsgRr36rAQP6tiyfeQUH4pEtjVg@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] alpha: Synchronize rpcc across CPUs on SMP
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> The rpcc clocksource is registered only when the HWRPB lists a single
> processor, because the CPUs' cycle counters are not synchronized. SMP
> machines therefore fall back to the jiffies clocksource, with a
> resolution of one tick.
>
> The counters cannot be synchronized directly. Firmware zeroes each CPU's
> counter separately, in PALcode reset initialization when that CPU starts,
> and only PALcode can write CC_CTL. The Marvel firmware's Tru64 PALcode
> never writes it and offers no CSERVE function that does; Tru64 itself
> never corrects the counters, because it does not use them to keep time.
> On an ES47 with two 1.3 GHz EV7s the counters differ by about half a
> second.
>
> Instead, keep a per-CPU offset that the clocksource read adds to the
> counter, the way the parisc cr16 patch under review does, and measure
> each CPU's offset against a reference CPU before the clocksource is
> registered. The measurement is a ping-pong over a shared cache line with
> interrupts disabled on both CPUs: the target CPU reads its counter, asks
> the reference CPU for a timestamp, and reads its counter again when the
> reply arrives. The reply is assumed to have been taken halfway through
> the round trip, and the round with the shortest round trip out of 64
> wins. The counters are 32 bits wide, so all of this is modulo 2^32.
>
> A counter read that must follow a flag passes the flag as RPCC's Rb
> operand: RPCC waits for that operand and nothing else, so a memory
> barrier would not keep it from running ahead of the load.
>
> Measure once, at boot. On the ES47, measurements repeated every minute
> for 20 minutes differed by at most 275 cycles with no trend, so the
> counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
> measuring later.
>
> An offset cannot correct counters that run at different rates. From
> revision 13 of the HWRPB, each CPU's slot can give its own cycle counter
> frequency (Tru64 reads it there), or zero to defer to the frequency in
> the HWRPB header; keep the jiffies clocksource if any two CPUs' effective
> frequencies differ.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/include/asm/hwrpb.h |   1 +
>  arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++++=
++++--
>  2 files changed, 226 insertions(+), 10 deletions(-)
>
> diff --git a/arch/alpha/include/asm/hwrpb.h b/arch/alpha/include/asm/hwrp=
b.h
> index db831cf8de10..5469c97b9733 100644
> --- a/arch/alpha/include/asm/hwrpb.h
> +++ b/arch/alpha/include/asm/hwrpb.h
> @@ -114,6 +114,7 @@ struct percpu_struct {
>         unsigned long console_data_log_pa;
>         unsigned long console_data_log_length;
>         unsigned long bcache_info;
> +       unsigned long cycle_freq;       /* HWRPB revision > 12 */
>  };
>
>  struct procdesc_struct {
> diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
> index 7a5aa0ce5ac5..f0f1e632efad 100644
> --- a/arch/alpha/kernel/time.c
> +++ b/arch/alpha/kernel/time.c
> @@ -44,6 +44,8 @@
>  #include <linux/timex.h>
>  #include <linux/clocksource.h>
>  #include <linux/clockchips.h>
> +#include <linux/percpu.h>
> +#include <linux/smp.h>
>
>  #include "proto.h"
>  #include "irq_impl.h"
> @@ -249,20 +251,232 @@ common_init_rtc(void)
>  /*
>   * The RPCC as a clocksource primitive.
>   *
> - * While we have free-running timecounters running on all CPUs, and we m=
ake
> - * a half-hearted attempt in init_rtc_rpcc_info to sync the timecounter
> - * with the wall clock, that initialization isn't kept up-to-date across
> - * different time counters in SMP mode.  Therefore we can only use this
> - * method when there's only one CPU enabled.
> + * Firmware zeroes each CPU's cycle counter separately, when the CPU sta=
rts,
> + * and only PALcode can write it, so on SMP the counters of different CP=
Us
> + * disagree. Keep a per-CPU offset that aligns each CPU's counter with a
> + * reference CPU's, measured once before the clocksource is registered.
> + * Only the clocksource applies it.
>   *
>   * When using the WTINT PALcall, the RPCC may shift to a lower frequency=
,
>   * or stop altogether, while waiting for the interrupt.  Therefore we ca=
nnot
>   * use this method when the PALcode implements WTINT.
>   */
>
> +#ifdef CONFIG_SMP
> +static DEFINE_PER_CPU(u32, rpcc_offset);
> +
> +static inline u32 rpcc_this_cpu_offset(void)
> +{
> +       return __this_cpu_read(rpcc_offset);
> +}
> +
> +#define RPCC_SYNC_ROUNDS       64
> +
> +/*
> + * Read the counter no earlier than @dep is available. RPCC waits only f=
or
> + * its Rb operand (Alpha Architecture Reference Manual, section 4.11.8);
> + * MB orders memory accesses and does not hold it back.
> + */
> +static inline u32 rpcc_after(unsigned long dep)
> +{
> +       unsigned long ret;
> +
> +       __asm__ __volatile__("rpcc %0,%1" : "=3Dr"(ret) : "r"(dep));

One question about EV5. Appendix E.1.4 of the Alpha Architecture
Reference Manual says the 21164 family waits for the instruction
producing Rb to issue, but its result can still be pending. Both
polling loops test the loaded flag before RPCC. Is that test enough
to give us the ordering we need on those CPUs?

> +       return ret;
> +}
> +
> +/*
> + * The target CPU asks for a timestamp by setting @go, and the reference=
 CPU
> + * replies with its adjusted counter in @ref_time (never 0). The target =
takes
> + * the reply as having been read halfway through its round trip and keep=
s the
> + * round with the shortest round trip.
> + *
> + * Each flag is set with a release store and polled with an acquire load=
, so
> + * that a CPU clearing @go or @ref_time for the next round, or writing i=
ts
> + * new offset before @done, is seen to do so before the flag it then set=
s.
> + * A counter read that must follow a flag takes the flag as its operand.
> + *
> + * The counters are 32 bits wide; all arithmetic on them is modulo 2^32.
> + */
> +static struct {
> +       unsigned long go;
> +       unsigned long ref_time;
> +       unsigned long done;
> +       unsigned long rtt;
> +} rpcc_sync ____cacheline_aligned_in_smp;
> +
> +static void __init rpcc_sync_target(void *unused)
> +{
> +       u32 t0, t1, tm, rtt;
> +       u32 best_rtt =3D U32_MAX, best_mid =3D 0, best_tm =3D 0;
> +       int i;
> +
> +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> +               t0 =3D rpcc();
> +               /* Orders the clearing of @ref_time before the request. *=
/
> +               smp_store_release(&rpcc_sync.go, 1);
> +               /* Pairs with the release of @ref_time in rpcc_sync_cpu()=
. */
> +               while (!(tm =3D smp_load_acquire(&rpcc_sync.ref_time)))
> +                       cpu_relax();
> +               t1 =3D rpcc_after(tm);
> +               WRITE_ONCE(rpcc_sync.ref_time, 0);
> +
> +               rtt =3D t1 - t0;
> +               if (rtt < best_rtt) {
> +                       best_rtt =3D rtt;
> +                       best_mid =3D t0 + rtt / 2;
> +                       best_tm =3D tm;
> +               }
> +       }
> +
> +       rpcc_sync.rtt =3D best_rtt;
> +       __this_cpu_write(rpcc_offset, best_tm - best_mid);
> +
> +       /* Publishes the results above; pairs with rpcc_sync_cpu(). */
> +       smp_store_release(&rpcc_sync.done, 1);
> +}
> +
> +static unsigned long __init rpcc_sync_wait(unsigned long *flag)
> +{
> +       unsigned long val;
> +
> +       /* Pairs with the release of @flag in rpcc_sync_target(). */
> +       while (!(val =3D smp_load_acquire(flag)))
> +               cpu_relax();
> +
> +       return val;
> +}
> +
> +/*
> + * Align @cpu's counter with this CPU's. Called with migration disabled.
> + * Returns false if @cpu could not be measured.
> + */
> +static bool __init rpcc_sync_cpu(unsigned int cpu)
> +{
> +       unsigned long flags, go;
> +       u32 tm;
> +       int i;
> +
> +       rpcc_sync.go =3D 0;
> +       rpcc_sync.ref_time =3D 0;
> +       rpcc_sync.done =3D 0;
> +
> +       preempt_disable();
> +       if (smp_call_function_single(cpu, rpcc_sync_target, NULL, 0)) {
> +               preempt_enable();
> +               return false;
> +       }
> +
> +       /*
> +        * Wait for the first request with interrupts enabled: the target=
 CPU
> +        * may be waiting for this one to answer an IPI before it can run
> +        * rpcc_sync_target(). That only lengthens the first round trip.
> +        */
> +       go =3D rpcc_sync_wait(&rpcc_sync.go);
> +       local_irq_save(flags);
> +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> +               if (i)
> +                       go =3D rpcc_sync_wait(&rpcc_sync.go);
> +               WRITE_ONCE(rpcc_sync.go, 0);
> +               tm =3D rpcc_after(go) + rpcc_this_cpu_offset();
> +               /* Orders the clearing of @go before the reply. */
> +               smp_store_release(&rpcc_sync.ref_time, tm ?: 1);
> +       }
> +       local_irq_restore(flags);
> +
> +       rpcc_sync_wait(&rpcc_sync.done);
> +       preempt_enable();
> +
> +       pr_info("rpcc: CPU%u offset %d cycles (reference CPU%u, round tri=
p %lu cycles)\n",

One question about EV5. Appendix E.1.4 of the Alpha Architecture
Reference Manual says the 21164 family waits for the instruction
> +               cpu, (s32)per_cpu(rpcc_offset, cpu), smp_processor_id(),
> +               rpcc_sync.rtt);
> +
> +       return true;
> +}
> +
> +/*
> + * An offset corrects only counters that run at the same rate. From HWRP=
B
> + * revision 13 on, each CPU's slot may give its own cycle counter freque=
ncy;
> + * zero there means the frequency in the HWRPB header applies.
> + *
> + * The clocksource itself is registered at the header's frequency, or at
> + * the estimate time_init() made if the header is too far from it, so th=
e
> + * per-CPU values serve only to check that the CPUs agree.
> + */
> +static unsigned long __init rpcc_cpu_freq(unsigned int cpu)
> +{
> +       struct percpu_struct *slot =3D (struct percpu_struct *)
> +               ((char *)hwrpb + hwrpb->processor_offset
> +                + cpu * hwrpb->processor_size);
> +
> +       return slot->cycle_freq ?: hwrpb->cycle_freq;
> +}
> +
> +static bool __init rpcc_same_freq(void)
> +{
> +       unsigned int cpu, first =3D cpumask_first(cpu_online_mask);
> +       unsigned long freq;
> +
> +       if (hwrpb->revision <=3D 12)
> +               return true;
> +
> +       freq =3D rpcc_cpu_freq(first);
> +       for_each_online_cpu(cpu) {
> +               if (rpcc_cpu_freq(cpu) !=3D freq) {
> +                       pr_info("rpcc: CPU%u counts at %lu Hz, CPU%u at %=
lu Hz\n",
> +                               cpu, rpcc_cpu_freq(cpu), first, freq);
> +                       return false;
> +               }
> +       }
> +
> +       return true;
> +}
> +
> +static bool __init rpcc_sync_init(void)
> +{
> +       unsigned int cpu;
> +       bool ret =3D true;
> +
> +       if (num_online_cpus() =3D=3D 1)
> +               return true;
> +
> +       if (!rpcc_same_freq())
> +               return false;
> +
> +       migrate_disable();
> +       for_each_online_cpu(cpu) {
> +               if (cpu !=3D smp_processor_id() && !rpcc_sync_cpu(cpu)) {
> +                       pr_warn("rpcc: could not measure CPU%u, not using=
 rpcc\n",
> +                               cpu);
> +                       ret =3D false;
> +                       break;
> +               }
> +       }
> +       migrate_enable();
> +
> +       return ret;
> +}
> +#else
> +static inline u32 rpcc_this_cpu_offset(void)
> +{
> +       return 0;
> +}
> +
> +static inline bool rpcc_sync_init(void)
> +{
> +       return true;
> +}
> +#endif /* CONFIG_SMP */
> +
>  static u64 read_rpcc(struct clocksource *cs)
>  {
> -       return rpcc();
> +       u32 now;
> +
> +       preempt_disable_notrace();
> +       now =3D rpcc() + rpcc_this_cpu_offset();
> +       preempt_enable_notrace();
> +
> +       return now;
>  }
>
>  static struct clocksource clocksource_rpcc =3D {
> @@ -444,7 +658,8 @@ time_init(void)
>
>  /*
>   * Registered from an initcall rather than time_init(), which runs with
> - * interrupts disabled, too early to probe for WTINT.
> + * interrupts disabled, too early to probe for WTINT, and before the
> + * secondary CPUs are up to have their counters measured.
>   */
>  static int __init init_rpcc_clocksource(void)
>  {
> @@ -453,9 +668,6 @@ static int __init init_rpcc_clocksource(void)
>                 return 0;
>
>         /* See above for restrictions on using clocksource_rpcc.  */
> -       if (hwrpb->nr_processors !=3D 1)
> -               return 0;
> -
>         if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
>                 /* Returns at the next interrupt, or traps if unimplement=
ed. */
>                 wtint(0);
> @@ -463,6 +675,9 @@ static int __init init_rpcc_clocksource(void)
>                         return 0;
>         }
>
> +       if (!rpcc_sync_init())
> +               return 0;
> +
>         clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
>
>         return 0;
>
> --
> 2.56.1
>

I tested this on my three-CPU EV67 ES40. With rpcc selected, two
pinned threads passed CLOCK_MONOTONIC timestamps back and forth for
one million round trips on each CPU pair (0-1, 0-2 and 1-2). I saw
no backward steps on any pair.

Tested-by: Magnus Lindholm <linmag7@gmail.com>
