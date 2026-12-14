Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236810;
	b=BLvRe9CfXxFWhj4pxUFG/kzxu2lP7/R/rImv5SUBXgHUZMSvim6MXAMPkaUg9ddYufx0
	 i4FTVxCYTRPASC+5tnFHYf/Uec7LX64GE4pkEjGzuHhuYuqxEez25941HC7+Dikj93+4L
	 rEJb7Q/VnSPssn+u+GMYGneEKcfr52pDso0wcIM33dPzdWg059LQfOFLppuKTr9I+UGkz
	 XRdlBfEFSsBQ6iXH2SM8eSCSuItxZeFQUod1dsjolQfgurcEED3BCfBKtAM95PlQlj91x
	 KYm+ZtoLZQ/WxuljIWJ2UmJBY3Y3NH54gq1uhDwYwGvGN2cNYjAifac5xwcnMsnMw6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S8Rovs4S0BdwSSKpBzJscDn9JSY1Gd8IgN0QVgehwJo=;
	b=NJ1RsqComyZwGAG/+3MSZMnY+Ypx4Oc7Ls4727X7dza8W8iyobUIZbP6MVghOJwXxAoU
	 g/3q//NfB9fGT5Z6kdvcLyQIH4psbX3X+YtdmRgscdkOvcKGE1sLm3IzAd6wT0a96zXKB
	 vZdVcDkNnz9wIBbdFYCTfBpBLZOiYuvuBI1wahicuq+hZmdL9nOKx6lu4vEQARWfOfGaf
	 2EIBgkXX6jqkwu9cadoTHHSAZ5muKttUo2BwIaAjn/m38Prud6KZU/7id+1pHr4ADKHOG
	 bzylCVvs5ZZKAjz6Q93HKXmsFcMG5jSjaFJrA6ump3VcLC/5XYhg9G6BXXkS5YUH+Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxobi0g5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A942C606A327
	for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 08:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A942C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxobi0g5
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50aaad19fbso298590366b.0
        for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 00:26:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236808; cv=none;
        d=google.com; s=arc-20260327;
        b=G3nSJ93xtxtopyl3lum8v5r1E4qDY3jCnH8i8YzAuG8atT8RqX55N3N2Wrh/lh2qX6
         rcIilInoIjTQD+HzVlDUHjXNQ9jfLy6vfLQ1j2Am959n3ZaEY+HrSIgokKMZx06f8E7T
         kg4Azd/x2BcqYPC3Crq6/EF7IduLdVESS03g+I6RQEFgF9YD2wd6BCOf2E0Mw8CJGnUI
         lvkD8f7WwnO0k+meQVYL6CK5N8kodyahWKuzKpZGmd6DD0Y1xzNA24eoVjF8AKczPlla
         Rngg2UscLtGxF1vfRSCc8lmPpcuwtC27+gCQvf1Pa5StscbVjq4LVODcUFqyWFM4JZt5
         4Z2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S8Rovs4S0BdwSSKpBzJscDn9JSY1Gd8IgN0QVgehwJo=;
        fh=xPS8zDEVfLA4cB/8mXfzxQu5SGWhQIEJnpEjT02duks=;
        b=UpcpvzmJX6/aFC21VCo0BllMpzvdgPPoiZzx2M0CTQWVltj9rNd75z7ExOaLGm2uCs
         DIJYE1tdB5QAuzB/k4hWGxGb1GtvxxCXDDS59CxvBrykwVsVPOqH1EJtHP/wz93kwp7V
         1jIGODZdzRofkaK+kv+7dSuZtHqp3KZ1Hy3qDTBCvMrqx5rc3zJKSxvblnCToYjJ52dF
         /d4oTf+zygVpnspUCnshriwOEDJPJ+OqEIsn1kjJhLOW/xWJm55odX6MtxLzezrHH8vh
         g3AHdQVjNvtCpzbW+Iv8Yrtmvs+JOU+uSwPzLW9h8GnZ0sldPZKRLzhTJCN1dYkTQAYq
         4D/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236808; x=1797841608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S8Rovs4S0BdwSSKpBzJscDn9JSY1Gd8IgN0QVgehwJo=;
        b=bxobi0g5/llyHqUf8+CqemrzQL3So+0eGIsyE0TMeEURQnBLQ/Fq/k3TgHDsj8kuCs
         uUU9q7sZsZUrADTLUcfY8DpCZBH02zeCCBa47HdVmQwT99cXNfSNnc1765tDB7qGnwoP
         H2G4E/pqCHFRi2WoZzoOspwTpOymNOzw7+dSJuSAJdIsnMf6NI6jS7m77und6VzfWvW3
         jUAalPDaLeV0kL5xd3/iGSAlYW+FXfX+fX7gxdKvtZ1HMO8HiFuZUhGeLKCegbFKzuGW
         ux6kkLXadwui94JWoxmy0hPXZzxXgxMemIOiQQshnFuaIJ2SR2h+T/lYnUla+AODx0ee
         CO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236808; x=1797841608;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8Rovs4S0BdwSSKpBzJscDn9JSY1Gd8IgN0QVgehwJo=;
        b=m4Wm6IyfBcIb9fqOwL2U2E/yY5bVkct8cvsARIfY91pX04tcLKRsSU+HnOr08SSNXy
         6AErNsY+7XxO9fHSmTbEDNRaZfobL4HwI3zS4dY02NCQwv6GTSBAf+ZkaesMgKhtV4cv
         JStI087XpOgE2mOeKDUAApeBtG8n4OALHamJSjyDDAOo4OQCHP9Om1nC+YSIL3GpHDmV
         zdkeexwk2XJqMPRjMC/UK/C6/FmeGs1x+uDRoauDLSHDv0FZr8ST9f1Jyz8LE6E7Qnk+
         hsZJiPV0LH01+daZjgOAAMGi0XSlmL19MEBBe7NyKi92W9ZEGAd1oHK0OF/ABljcx3cy
         5y1w==
X-Forwarded-Encrypted: i=1; AL+hErHzNflHVnP0bsReT2cgpOyVjxS23Ab0a58LZzM1XjoEukrsSU9Hxvq/T+MrSSrwTzy8ywa0o0kf0wqgwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4L1TMkYWyiJTjlcXB8j9HnwUWNG9WaKEMATuSX2DFMZ34KVio
	iwzRpIP2udsDSZqOWfRxngDeP61eXG36j/31Yu+s0awTHvsaSItwEqNnmJOr7Vcm80OtyUlDLp+
	ryXDKxPDZO1Za6dcfDSgDe1jTrQErhq8=
X-Gm-Gg: AZFdTZeiUR309f/t9K2xdM+f9ehTQNaMB99hJqp3uYjk0OvXxxkxFpaTzeR5ID4rzFq
	KeZHexNkhQsl2IqtytCc4GY1C9M6TEzOfkUYe699qRvzW/v/Bv6uKUJPqauxFJJvM2xHK7PD4dh
	INaWo2P+inE+ybpIczTF2/QsBxWrsEtsEQggEV9rxx6RegmxnQ4IcKJpHCXK6CfKvqudfXUWBEE
	+tpJyLK5oVcQi1WqEjZn0Q60yf32piLMwVVOIs8Ax5uaqUxvVWKn1BxwQXJqL7H1L3D3fe++Pek
	oHlGOPfYFy+IlOX4lp5CNFs7ePC34XDMYe6NKUAqDRnJU+zRA62RtOpzT51JnjcMBQg9DFdRIg/
	qWNLdmNF/cYDYT38LGFMZig5a36PFAE0F2BmtEwduGZuaSkSal7t5O6zmxfNG7f36x9MjwQ==
X-Received: by 2002:a17:907:d310:b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55edd72146mr307795266b.26.1797236807738; Mon, 14 Dec 2026
 00:26:47 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 09:26:36 +0100
X-Gm-Features: Aa3M54o7gqbOW2OoUwY8n8aMM3mva_womQTbidkR-LpY50oNgZ8lpg9t9H_tMUs
Message-ID: <CA+=Fv5RPkeSPoUQxkN1=1u022XfNr0tLr=qLPijKFs3PSbqZ=A@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] alpha: marvel: stop the console from parking
 secondary CPUs
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> My AlphaServer ES47 has never been stable under Linux. I bought it in
> 2010 and did not start using it until 2013. Under load it hangs with no
> oops, no panic and nothing on the console. I have just found out why,
> and this series fixes it.
>
> The SRM console leaves a CPU rendezvous flag set at physical address
> 0x140 when it boots the OS. While the flag is set, the UNIX PALcode
> parks every secondary CPU, at an arbitrary instruction, from its own
> 128th interval-timer tick until the primary's. On my ES47 that is about
> 1 ms out of every 129 ms. If the primary CPU is spinning with interrupts
> disabled on something the parked CPU holds, the primary never takes the
> tick that would release the secondary, and both CPUs are stuck for good.
>
> Patch 1 clears the flag early in boot, before the interval timer starts,
> when no CPU can be parked yet. Patch 2 keeps the one other thing the
> PALcode does only while the flag is set, a periodic read of POx_SCRATCH
> on each IO7. Nothing I found says why the PALcode does those reads, so
> patch 2 repeats them from a timer, with a parameter to turn them off.
> Patch 1 stands without patch 2, and if you would rather not carry a
> timer for an unexplained workaround, I will drop it.
>
> The history below is long. The result is under "Testing".
>
> How the hang looked
> -------------------
>
> The machine freezes silently. Serial console and netconsole go quiet and
> no kernel detector fires: no RCU stall, no softlockup, no hung-task
> report, even with all of them enabled. Alpha's sched_clock is
> jiffies-based, so a time-based detector cannot fire once the timer stops
> ticking.
>
> The management console (CMM) eventually notices, and prints for each CPU
>
>   ~CMM-E-(srom_poll) DUO 0, cab 0, drw 0, EV7 <n> in hp: 0 sp: 0 needs to=
 be reset
>
> The order in which the CPUs are reported differed from hang to hang, but
> EV7 1 came first more often than not. The first message could take up to
> a few minutes to appear after the machine actually stopped, and there
> was sometimes another few minutes between the messages for the two CPUs.
> The CMM's HALT, which it pulses before giving up, does nothing to a hung
> CPU. No machine check logout frame is written for this class of hang.
>
> The most reliable trigger I found over the years was the git test suite.
> It could take anywhere from minutes to several hours.
>
> I replaced a lot of hardware looking for a fault: the CPUs, the DUO
> board, all the RAM, the VRMs and finally the management board. I ran on
> each power supply alone. None of it changed anything. A second ES47
> owner reproduced the hang with Linux 7.0, and Linux v2.6.32 from 2009
> wedges the same way, so it is not one bad machine and not a recent
> kernel regression.
>
> What is going on
> ----------------
>
> All offsets below are in the UNIX PALcode V2.08-19 shipped with SRM
> V7.3-11, which is the PALcode Linux runs on.
>
> The interval timer interrupt is handled in PALcode before Linux sees it.
> The handler acknowledges the interrupt, increments a per-CPU tick
> counter, and every 128th tick falls through to a rendezvous check. The
> check reads the doubleword at physical 0x140. If it is zero the handler
> returns normally. If it is not, the CPU whose ID matches the doubleword
> at 0x100 (the primary) sends RBOX_INT<23> to every other CPU named in
> the console's CPU mask, using RBOX_IREQ. Every other CPU acknowledges
> its own RBOX_INT<23> and then spins in PALcode, polling RBOX_INT for
> <22> (HALT) or <23> to be set again. That loop has no timeout and stores
> nothing, and the CPU is already in PALcode, so it takes no interrupts.
> The CMM's HALT does not set <22>, which is why it is ignored.
>
> The flag is written by the console's show_version(), at power-on
> initialization, as
>
>   !!(vg_controllers || mc_controllers || datafire_found)
>
> that is, it is set when the console found a graphics controller, a
> Memory Channel adapter or a Digi DataFire SYNC 2000 card. There is no
> test of the OS type, and a machine with none of those devices never has
> the flag set. My ES47 has a Radeon 7500 on AGP, which the console's
> probe table counts as a graphics controller. The console only computes
> the flag at power-on: once it has been cleared, halting to SRM and
> booting again starts both CPUs with it still clear.
>
> The deadlock then needs two things within the 1 ms between CPU1's 128th
> tick and CPU0's:
>
>   1. CPU1 takes its 128th tick and parks while it holds tasklist_lock
>      for reading, which wait4() does while it walks its children.
>   2. CPU0 enters write_lock_irq(&tasklist_lock) from release_task(),
>      exit_notify() or copy_process(), and spins at IPL 7 for that
>      reader.
>
> CPU0 now takes no interrupts, so its 128th tick never comes, so it never
> sends <23>, so CPU1 never leaves PALcode and never drops the read lock.
> Nothing machine checks, and the CMM's liveness poll times out.
>
> Anything that reaps children with wait4() on both CPUs at once gets
> there, and git's test suite does that constantly. Threads, context
> switches, page faults, waitn() and pgid() loops, and pure lock or wakeup
> traffic do not. A single CPU in the OS never wedges, because the only
> CPU is the primary and never parks. Time to hang ranged from about a
> second to hours because each reap is a chance event. The spinning CPU is
> Linux's, so backtraces always pointed at tasklist_lock, but the CPU
> holding it was not running Linux code.
>
> Debugging history
> -----------------
>
> Dates are 2026 unless noted. Most of this turned out to be wrong, and
> the wrong parts are still visible in my local branches.
>
> 2010 to May: the machine deadlocked "after random amounts of time"
> whenever it was loaded. The earliest CMM messages I have logged are from
> August and September 2025. From February I reverse engineered the CMM
> and SM protocol, which produced the tooling I used for everything below.
>
> May and June, IPI theory. I suspected a lost edge-triggered IPI leaving
> two CPUs stuck in csd_lock_wait(). I wrote patches to serialize
> synchronous IPIs, to poll for pending IPI bits in do_entInt(), and to
> defer the boot CPU's IRQ disable in common_shutdown_1(). Some of what I
> found on the way was real and went upstream (the Marvel IO7
> irq_set_status_flags and lock-ordering fixes, the RTC access through
> work_on_cpu(), lockdep support for Alpha), but none of it fixed the
> hang. In August I added a probe that sampled RBOX_INT<19> whenever a
> software IPI was pending: zero lost IPIs in 1.07 million. EV7 IPIs are
> level-held. The IPI theory was dead.
>
> June, the CMM. Reverse engineering the CMM firmware showed the "needs to
> be reset" message comes from a HALT watchdog (srom_poll) polling a
> hardware status bit for each CPU, and that this path writes no logout
> frame. That is why every capture I tried found nothing: for this hang
> there is nothing to find in the error logs. I found the MBM setting that
> keeps a wedged partition parked instead of resetting it, which every
> later live capture depended on.
>
> June, "maxcpus=3D1 reproduces it". A git loop hung after 73 minutes with
> maxcpus=3D1, which I took to kill the SMP theory. In September the same
> configuration ran 5 hours clean. I never explained the June result.
>
> June to October, WTINT. Runs with CONFIG_ALPHA_WTINT=3Dn and idle=3Dpoll
> survived, so I concluded that an idle CPU lost its wakeup. I analyzed a
> race in the WTINT path, built a 75-byte PAL patch for it and flashed it.
> In August I measured WTINT as a no-op: RPCC kept running at full rate
> while the CPU was supposedly idle. The analysis had been done on the VMS
> PALcode at the start of the firmware image, not the UNIX PALcode at
> 0x10000 that Linux runs. In October I found that in the UNIX PALcode
> call_pal 0x3e goes to OPCDEC, and Linux patches it to a nop on first
> use. The WTINT theory was wrong.
>
> June to August, hardware. With CPU1 removed from the partition in
> software I got 6 clean reboots and a 69-hour soak, and declared it a
> faulty EV7. The hang came back when I assigned it back, with EV7 0
> flagged first, and then came back on a new board. I armed the on-chip
> logic analyzers and captured scan dumps of both CPUs from five hangs.
> There is no bit-to-register map, so all I could say was that 95% of
> latches were identical from one hang to the next, which I read as a
> deterministic fault that Linux could not cause. The first half was
> right. I also ran a power supply A/B (5 runs each, not significant). A
> scandump of a running CPU crashed the machine.
>
> Over 4000 machine check frames drained from the MBM log showed
> RBOX_N_ERR set in every CPU1 frame and RBOX_S_ERR in every CPU0 frame. I
> spent a long time on that link, and it led nowhere. Many of those frames
> were taken while a CPU sat in the console, and the UNIX PALcode handler
> never decodes those registers anyway.
>
> September, the reproducer. A fork/exec storm wedged the machine in
> minutes. On September 28 I wrote a small program, churn, with a mode per
> syscall pattern, one pinned copy per CPU. Its clonenosig mode, in which
> each CPU's parent creates CLONE_VM children without an exit signal and
> reaps them with wait4(), wedged the machine in 3 to 40 seconds. Reaping
> children with wait4() on both CPUs wedges; threads, page faults and
> plain lock traffic survive for minutes. The same test is clean on
> x86_64. The program is public:
> https://github.com/alphalinux/alpha-reap-churn
>
> September to October, locks. A bounded lock-wait debug option panicked
> in _raw_write_lock_irq() on tasklist_lock from release_task() on its
> first try. That was the right place and I read it wrongly, as an LL/SC
> livelock. I tried ticket spinlocks, generic qrwlock, and a delay on
> every LL/SC retry loop: spinlocks, rwlocks, cmpxchg, xchg, atomics and
> bitops. All still wedged, one within a second. On September 29 I
> believed the June SMP patches fixed clonenosig, with a 300 second and a
> 3600 second run to show it. They did not: each patch alone wedges, and
> all four on a clean tree wedge. Separately, the crashes I blamed on the
> hang while running my tickwatch tool were the tool starving itself with
> SCHED_FIFO.
>
> October and November, wrong PALcode, more ruled out. After finding I had
> analyzed the VMS PALcode, I redid the static analysis on the UNIX one. I
> replaced the management board. I tried a kernel with no wh64
> instructions, SRM 7.2 against 7.3 (the PALcode region is byte-
> identical), a non-striped memory configuration, and every old kernel
> that would boot. Another owner's ES45 ran the test for 300 seconds
> clean.
>
> Tru64. I imported a Tru64 5.1B-4 kernel into Ghidra and enumerated every
> EV7 CSR write it makes. Two differences showed up: it writes RBOX_IMASK,
> and it sets RBOX_NSVC<20> (DWR) on every CPU. I replayed Tru64's exact
> per-CPU sequence under Linux. It was stable, and clonenosig still wedged
> in 5 seconds. A poller of every RBOX error and config register saw no
> change at all before a freeze. So it was not an EV7 configuration
> difference either.
>
> November 12. A kernel that bounded every lock slow path by cycles and
> reported straight to the SRM console showed CPU0 spinning on
> tasklist_lock with exactly one reader. Per-CPU lock trails showed the
> reader was CPU1, that it had taken the read lock and never released it,
> and that its event count had frozen. A stack scan of CPU1 from CPU0
> showed sys_wait4 -> do_wait -> wait_consider_task -> wait_task_zombie,
> no interrupt frames. A quiet probe, with CPU0 not touching shared memory
> for two seconds, still did not release it. A sweep that took every
> relevant cache line exclusive from CPU0 did not release it. So coherence
> and starvation were out. A snapshot of RBOX_INT on CPU1 at the wedge
> read 0x8000: the interval timer interrupt pending and never taken.
>
> I stopped CPU1's on-chip logic analyzer from CPU0 at the wedge and read
> its trace: five distinct instruction words, period six. Running a
> call_pal rduniq loop pinned to CPU1 produced the same five words. A user
> loop gave 1895 distinct words and a getpid loop 1967. CPU1 was looping
> inside PALcode.
>
> I then listed every backward polling loop that has no stores in the UNIX
> PALcode. One matched: 0x6aec, right beside the timer handler's 128-tick
> branch, which led to the flag at 0x140.
>
> To prove it I wrote zero to physical 0x140 through /dev/mem on a
> running machine. A 300 second clonenosig run finished for the first
> time since I got the machine, 1.9 million processes. I wrote one back
> on the same boot and it wedged about 30 seconds into the next run.
>
> The patch followed. My first version cleared the flag from a late
> initcall, and it stalled during boot: a secondary parked at the instant
> of the clear stayed parked, because the primary no longer sends the
> release. I added a release, sent through RBOX_IREQ three times, 1 ms
> apart, because a CPU that read the flag just before it was cleared
> acknowledges <23> before it starts polling. Then I cleared the flag from
> marvel_init_arch() instead, before the interval timer runs, and the
> release was no longer needed.
>
> What I do not know
> ------------------
>
> Why this is not a problem for every Marvel user under Tru64 or OpenVMS.
> I do not know whether Tru64 sets, clears or reads the flag. I found no
> access to physical 0x140 or 0x100 in its kernel image by constant
> address, and neither PALcode writes 0x140, but a search for constants
> cannot see an access through a base pointer plus a displacement, so I
> cannot say that Tru64 never touches it. The VMS PALcode contains the
> same rendezvous. Whether Tru64 runs with the flag set is therefore an
> inference, and I have not seen it run.
>
> My first guess was how their locks work, and the little I could check
> does not support it. Their source is closed, so all of this comes from
> the Tru64 kernel binary. Its simple_lock and read/write lock routines
> never change the IPL, so a waiter spins at whatever IPL its caller had.
> Its clock interrupt is at IPL 5 (SPLCLOCK in its headers). exit() takes
> its process locks at the caller's IPL and raises it only to 4, around
> the process group work. wait4() raises it not at all. I found no process
> or process group lock taken by hardclock or its direct callees, but I
> did not follow indirect calls, so I have not shown that Tru64 cannot hit
> this. The locks do have timeouts. simple_lock gives up after about 15
> seconds, and rws_write_lock panics with "rws_write_lock: wait timeout",
> so a long wait there ends in a panic and not in a silent hang. What I
> expected for OpenVMS, that taking a spinlock raises the CPU to the
> lock's IPL, I have not checked at all.
>
> Linux is different by design. tasklist_lock can be read from interrupt
> context, so its readers (wait4(), /proc walks) run with interrupts
> enabled, and its writers spin in write_lock_irq(), which on Alpha is IPL
> 7 and masks the clock. Linux's rules allow waiting with interrupts off
> for another CPU, on the assumption that the other CPU makes progress by
> itself. The console rendezvous breaks that assumption, because it makes
> the secondary's progress depend on the primary taking an interrupt. I
> think that is a fault of the platform code, not of the core locking,
> which is why the fix is here and not in kernel/fork.c.
>
> I also suspect the rendezvous exists to deal with a timing problem in
> large GS1280 systems, and is not needed on an ES47 with two CPUs. That
> is a guess. I do not know what the periodic POx_SCRATCH reads that patch
> 2 repeats are for either, and I could not find a note on them in the
> console, the PALcode or the Tru64 kernel.
>
> The Marvel code in the kernel refers to the "Marvel / EV7 System
> Programmer's Manual", and I have never found a copy. If anyone has one,
> I would be grateful for a copy; I doubt HP will mind. On November 16 I
> asked Jeff Wiedemeier, who wrote the original Marvel support, whether he
> remembered anything about this. Facebook was the only way I could find
> to reach him, and I have not heard back.
>
> My guess about why nobody found this earlier is that support for Linux
> on Alpha had ended at the vendors before Marvel support reached the
> kernel, so very few people ever ran Linux on a Marvel machine, and Tru64
> and OpenVMS users never saw it. Neither of those is something I can
> show.
>
> While I was chasing this, Magnus and I added a number of Kconfig options
> to Alpha that I hoped would catch it, LOCKDEP among them. They did not
> find the bug, but they ruled out a lot of other possibilities.
>
> Testing
> -------
>
> On a two-CPU ES47 (SRM V7.3-11, UNIX PALcode V2.08-19), with a cold
> power-on so that the console set the flag:
>
>   - The flag reads 1 at boot, marvel_init_arch() clears it, and both
>     CPUs come up. No warnings, no machine checks.
>   - 30 minutes of the wait4() workload on both CPUs, with the reads from
>     patch 2 enabled (the default), ran clean.
>   - A cold boot with maxcpus=3D1 comes up with one CPU and clears the
>     flag.
>   - Earlier versions of patch 1 cleared the flag from a late initcall
>     and sent the release by hand. With those, the workload ran clean for
>     an hour with the reads off, and for 3 hours from both a cold
>     power-on and a warm boot with the reads on.
>   - Before the series the same test wedged within 3 to 40 seconds.
>   - shutdown -h returns to a working SRM prompt, and booting again from
>     there without a power cycle starts both CPUs with the flag clear.
>     With v2 the timer starts on that boot too, and 10 minutes of the
>     workload ran clean, as did 10 minutes after a cold power-on.
>
> I have not tested a machine without a graphics controller, where the
> flag is never set and only the timer from patch 2 should run, or one
> with CPU1 deassigned in the management console.
>
> Based on lindholm/for-next at 799016fa1ad9.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> Changes in v2:
> - Patch 1: say in the comment that 0x140 is an offset from the console
>   base the PALcode reads from its per-CPU state, and why Linux takes
>   that base as 0 (Magnus).
> - Patch 2: start the timer on every SMP Marvel boot, not only when Linux
>   cleared the flag. After a warm boot the flag is already clear and
>   v1 did no reads at all (Magnus).
> - Link to v1: https://patch.msgid.link/20261213-marvel-pal-rendezvous-fix=
-v1-0-7e27a2c183f5@gmail.com
>
> To: Richard Henderson <richard.henderson@linaro.org>
> To: Matt Turner <mattst88@gmail.com>
> To: Magnus Lindholm <linmag7@gmail.com>
> Cc: linux-alpha@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-doc@vger.kernel.org
>
> ---
> Matt Turner (2):
>       alpha: marvel: clear the console CPU rendezvous flag
>       alpha: marvel: keep the console's periodic IO7 reads
>
>  Documentation/admin-guide/kernel-parameters.txt |  10 +++
>  arch/alpha/kernel/core_marvel.c                 | 104 ++++++++++++++++++=
++++++
>  2 files changed, 114 insertions(+)
> ---
> base-commit: 799016fa1ad960b24f438bc6716aa5ac204617d2
> change-id: 20261212-marvel-pal-rendezvous-fix-112feac94c46
>
> Best regards,
> --
> Matt Turner <mattst88@gmail.com>
>

Thanks for this series!

As a follow-up, could you try two cold boots of v2 on the ES47, one with th=
e
default and one with marvel_io7_poke=3D0? I'd be interested to see if runni=
ng
clonenosig alongside some PCI I/O turns up any difference. The hour you
reported with the reads off was with the earlier version that sent the rele=
ase
by hand. I wouldn't hold up the series for that test.

Best regards,
Magnus
