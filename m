Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696095;
	b=Z/V/4tiFTxkWUr83Er6fldDGF40PcwdxsTUEWGYeejo/ktwjk6rQzOvAJ94CzP8muqVi
	 9B5gS5y5yHPbrpQTJVhMhJP9paDMagwSnrqj5glZE3lV60NsUNIKK8PSZwQBfhFL5LVR7
	 bSWZHIeuR8xgYu4mDKqy++YjwbGyUzq/pNbUqPAqw8BBAa0U5R5P5aXIZThNPsFcxbzfY
	 BeN5NIT8HaeOUWgtOUTeAYJkKe8YGJlUo35qb5jdxafxM7TWhRtBF5GIyJ/Vrk3ZjmQQV
	 yLaA7khziYORzm7UWv1ewPCJkUf/LRzgw9AxDBGYl0+LDEu9h16aVZM9/wG7SMbJJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=rUPtxLdpe54FoOYRXP8KRt8YHCNNmpTa8tF0OxNdk+Y=;
	b=0gR1NErtGKL0W1ws1quARhZVhmi07+aw3GcLs0SFT63XDDMYoYW0TWAQOE62NKSU0stH
	 xCBhDNJBUZ/OjPSgor5xev7inUlQHQC6cwPPuzN6LnIEsnLbeP36g62wSKgdUoL3KelzI
	 i7JMv4rg1vXbG9J4Kgo1YXQC0/HM8gemNfMy522Rs4NU5t5+isfU4XH5/hvxDM+tXp6Nr
	 LqI5pFLDxSbwQebLMhtT6Lnxp7HziXYF+hoUMo+4lpreUIy0SelGTcHHR10vZHtKg+j8J
	 HIRO8N4piDH/oNGqED90DfXTFKgbrAozh/sLNTS0vQdYE5/o15Okh6Bj52sDDS3rlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vroK1VDY;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8D7606A31D
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 02:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vroK1VDY
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4e2ec4b42so21477457b3.0
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 18:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696094; x=1797300894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUPtxLdpe54FoOYRXP8KRt8YHCNNmpTa8tF0OxNdk+Y=;
        b=vroK1VDY0Wyl6wLqvKDYv2LKgW2pXDTtPzYTyOXvzsO/1DtvVDCS+3uIrGDX21Hsf7
         EipxbP9ploHZhf6vClMqlBKpcp8zfZ1vbGDcxg268g1mHCgdrshOB/kwXeE4mPaLiVeS
         IXs5hwqxTJWdVBrYxyVBF24kJnGiTfG5HCoeErXnHwPm/lQxOuM/8mQKPbtSdR3QR0Iv
         zzv2o2twywaUxABD6VJk69HihwvFM249jFjmAV+8TEAqbh5hCkizesdrvoDvGdWSSaIm
         t0NznXECfQ+W53cjPLou+MYHZYQx8ZyZrjWE1fojAvvu+LSdFnF4DzJ5+m7hN+eAgvh5
         GeXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696094; x=1797300894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUPtxLdpe54FoOYRXP8KRt8YHCNNmpTa8tF0OxNdk+Y=;
        b=GLHL/PN6Pe5LDk+qnRoB0HA+4Qjz7b21LdJToFNgvhcC1oCRpSiie2fpjdJ/bG3H1E
         nolOpELeAdcNKGCpC6D+Y9DidyTmLDa8KzNReWASJ4abD4IdRHnUR+Zx5V5b30lyUYZH
         TfKZQH+7sPBcNDgPS159YgwByh/215w1acvDzefdDJOdXaQnhD/k1LD4zrsuED153yor
         g/bQkP2PVXjoTSVk0IPcFk/tRmngwujnPeoPo0lPFkzjWcaoWZ9IN3+lxxScDTBOG1xv
         xSRKQ89dW6fzDmAKiooMmDKXqdSHcYakL0BETX1eD3NbG9jcksFM7yResMbvi83VN498
         nKjg==
X-Gm-Message-State: AB4q+uFaqKxeFhnszlrtbfA6eup/O+T4kkVEaGTUefKcBWEOHoSghfLB
	4K1gOjTbegE3mzZzPq+7HpURPiOdItN27cYmZckXi3FTHxTZrdl/pFeCqAjrDG5K
X-Gm-Gg: AZFdTZepjEj6iD5Elkw6CF8E4MChHn6yQtDV//FbMoXHqfWZr2tI0vg4UXcrYNLJ5Ql
	dBAW+Z/RYj58In3APuZVQ8lZrPPpcrVOneKhDsmolg5nM/gkm5M79CbWPsGCoBMROc4OmzzFRet
	lTHIgcHIfXrb7zlAVUp1Z6genzDib21LwikbANfWeJmGZJ15R5Emo67ilPEOZFy1oAY5JVJbSU9
	fIvjnxIiLchub26lMGAU7YyfWMCfmiUpaWDUmXQE7kk1pPquVrtUbhg8oNfjoBLYjmjNBZG9+iz
	BhrCWsaG6XYAfYW2Wpcqr2LJaUnQIXq5RyCzS+hUCYxV2XqXCjdZJyOXos/6YUaN4GgHt2YUW2/
	d6UnYqTst7239aBlvga7xQ5rq5aEN5M/3y6huP7Vr5e/r9aHzHZM5yyDZjWserV4RTCb/6IzlbQ
	7NA4Dpb6SlrVtx0VDpsYWStI00u48oI5qztAXRT6vmeHSowovtI+XfdtF9QfT0s3XVTTlBxiPKS
	IQbBoeZ3sxh+mIEUCRyr7/HkeT4hUOnIH9CyOw0QS/+UrGUyhXwyECeELu8NeZIUEKM+nkY8juF
	GqcIpzXM9n+R0RhB6ONZykPZSLBOJzY89VEo9quS6O3ggOQ/zUXFolUaGRz5bpjlCIqVVbqCPMU
	qpJ+M6bqvYsY2XEoUgsEtxGtOvFe+Brvy/3LJQgdQ9ir1IH6LtdBasJZg9lxwel0=
X-Received: by 2002:a05:690c:692:b0:8b5:6a83:5e05 with SMTP id 00721157ae682-8b660ddb2a1mr60648557b3.62.1796696093728;
        Mon, 07 Dec 2026 18:14:53 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fbbasm54341687b3.3.2026.12.07.18.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:52 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 07 Dec 2026 21:14:45 -0500
Subject: [PATCH v2 3/3] alpha: Synchronize rpcc across CPUs on SMP
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com>
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10936; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=uJ+TOOhHbdIwYGFos4xbzNKJ+y5IPPSF0KwHahzNWPw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4T5mcsMrT6k/fYyeFKuYXFw+2K+juROs4v5cp9mK
 cb8LdjV8ZGFQYyLYaaYIkvcekWWWW07lvqclv4FM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RvEQOT0Gjczi4tLUIt20giKHvPySxJLM/LxivfyC1LyC9AK9tMy0koyM/KLiVKARenmpJaa
 ujm5GhgYmlo4WZk4WjqYmzs5Ohk5ujo7Ork5GluYmBs6WjiauluYMXJwCMNeYPmFk+H+qmXnz9H
 jGNNlZ0e3h66b7e4XFrNp+YALz1c93Qg9UfGT4n7yw0bF1xbmmbWu1hf8db2+aZ1dhwXV+ptsUh
 npl5yp3fgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The rpcc clocksource is registered only when the HWRPB lists a single
processor, because the CPUs' cycle counters are not synchronized. SMP
machines therefore fall back to the jiffies clocksource, with a
resolution of one tick.

The counters cannot be synchronized directly. Firmware zeroes each CPU's
counter separately, in PALcode reset initialization when that CPU starts,
and only PALcode can write CC_CTL. The Marvel firmware's Tru64 PALcode
never writes it and offers no CSERVE function that does; Tru64 itself
never corrects the counters, because it does not use them to keep time.
On an ES47 with two 1.3 GHz EV7s the counters differ by about half a
second.

Instead, keep a per-CPU offset that the clocksource read adds to the
counter, the way the parisc cr16 patch under review does, and measure
each CPU's offset against a reference CPU before the clocksource is
registered. The measurement is a ping-pong over a shared cache line with
interrupts disabled on both CPUs: the target CPU reads its counter, asks
the reference CPU for a timestamp, and reads its counter again when the
reply arrives. The reply is assumed to have been taken halfway through
the round trip, and the round with the shortest round trip out of 64
wins. The counters are 32 bits wide, so all of this is modulo 2^32.

A counter read that must follow a flag passes the flag as RPCC's Rb
operand: RPCC waits for that operand and nothing else, so a memory
barrier would not keep it from running ahead of the load.

Measure once, at boot. On the ES47, measurements repeated every minute
for 20 minutes differed by at most 275 cycles with no trend, so the
counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
measuring later.

An offset cannot correct counters that run at different rates. From
revision 13 of the HWRPB, each CPU's slot can give its own cycle counter
frequency (Tru64 reads it there), or zero to defer to the frequency in
the HWRPB header; keep the jiffies clocksource if any two CPUs' effective
frequencies differ.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/include/asm/hwrpb.h |   1 +
 arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 226 insertions(+), 10 deletions(-)

diff --git a/arch/alpha/include/asm/hwrpb.h b/arch/alpha/include/asm/hwrpb.h
index db831cf8de10..5469c97b9733 100644
--- a/arch/alpha/include/asm/hwrpb.h
+++ b/arch/alpha/include/asm/hwrpb.h
@@ -114,6 +114,7 @@ struct percpu_struct {
 	unsigned long console_data_log_pa;
 	unsigned long console_data_log_length;
 	unsigned long bcache_info;
+	unsigned long cycle_freq;	/* HWRPB revision > 12 */
 };
 
 struct procdesc_struct {
diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
index 7a5aa0ce5ac5..f0f1e632efad 100644
--- a/arch/alpha/kernel/time.c
+++ b/arch/alpha/kernel/time.c
@@ -44,6 +44,8 @@
 #include <linux/timex.h>
 #include <linux/clocksource.h>
 #include <linux/clockchips.h>
+#include <linux/percpu.h>
+#include <linux/smp.h>
 
 #include "proto.h"
 #include "irq_impl.h"
@@ -249,20 +251,232 @@ common_init_rtc(void)
 /*
  * The RPCC as a clocksource primitive.
  *
- * While we have free-running timecounters running on all CPUs, and we make
- * a half-hearted attempt in init_rtc_rpcc_info to sync the timecounter
- * with the wall clock, that initialization isn't kept up-to-date across
- * different time counters in SMP mode.  Therefore we can only use this
- * method when there's only one CPU enabled.
+ * Firmware zeroes each CPU's cycle counter separately, when the CPU starts,
+ * and only PALcode can write it, so on SMP the counters of different CPUs
+ * disagree. Keep a per-CPU offset that aligns each CPU's counter with a
+ * reference CPU's, measured once before the clocksource is registered.
+ * Only the clocksource applies it.
  *
  * When using the WTINT PALcall, the RPCC may shift to a lower frequency,
  * or stop altogether, while waiting for the interrupt.  Therefore we cannot
  * use this method when the PALcode implements WTINT.
  */
 
+#ifdef CONFIG_SMP
+static DEFINE_PER_CPU(u32, rpcc_offset);
+
+static inline u32 rpcc_this_cpu_offset(void)
+{
+	return __this_cpu_read(rpcc_offset);
+}
+
+#define RPCC_SYNC_ROUNDS	64
+
+/*
+ * Read the counter no earlier than @dep is available. RPCC waits only for
+ * its Rb operand (Alpha Architecture Reference Manual, section 4.11.8);
+ * MB orders memory accesses and does not hold it back.
+ */
+static inline u32 rpcc_after(unsigned long dep)
+{
+	unsigned long ret;
+
+	__asm__ __volatile__("rpcc %0,%1" : "=r"(ret) : "r"(dep));
+	return ret;
+}
+
+/*
+ * The target CPU asks for a timestamp by setting @go, and the reference CPU
+ * replies with its adjusted counter in @ref_time (never 0). The target takes
+ * the reply as having been read halfway through its round trip and keeps the
+ * round with the shortest round trip.
+ *
+ * Each flag is set with a release store and polled with an acquire load, so
+ * that a CPU clearing @go or @ref_time for the next round, or writing its
+ * new offset before @done, is seen to do so before the flag it then sets.
+ * A counter read that must follow a flag takes the flag as its operand.
+ *
+ * The counters are 32 bits wide; all arithmetic on them is modulo 2^32.
+ */
+static struct {
+	unsigned long go;
+	unsigned long ref_time;
+	unsigned long done;
+	unsigned long rtt;
+} rpcc_sync ____cacheline_aligned_in_smp;
+
+static void __init rpcc_sync_target(void *unused)
+{
+	u32 t0, t1, tm, rtt;
+	u32 best_rtt = U32_MAX, best_mid = 0, best_tm = 0;
+	int i;
+
+	for (i = 0; i < RPCC_SYNC_ROUNDS; i++) {
+		t0 = rpcc();
+		/* Orders the clearing of @ref_time before the request. */
+		smp_store_release(&rpcc_sync.go, 1);
+		/* Pairs with the release of @ref_time in rpcc_sync_cpu(). */
+		while (!(tm = smp_load_acquire(&rpcc_sync.ref_time)))
+			cpu_relax();
+		t1 = rpcc_after(tm);
+		WRITE_ONCE(rpcc_sync.ref_time, 0);
+
+		rtt = t1 - t0;
+		if (rtt < best_rtt) {
+			best_rtt = rtt;
+			best_mid = t0 + rtt / 2;
+			best_tm = tm;
+		}
+	}
+
+	rpcc_sync.rtt = best_rtt;
+	__this_cpu_write(rpcc_offset, best_tm - best_mid);
+
+	/* Publishes the results above; pairs with rpcc_sync_cpu(). */
+	smp_store_release(&rpcc_sync.done, 1);
+}
+
+static unsigned long __init rpcc_sync_wait(unsigned long *flag)
+{
+	unsigned long val;
+
+	/* Pairs with the release of @flag in rpcc_sync_target(). */
+	while (!(val = smp_load_acquire(flag)))
+		cpu_relax();
+
+	return val;
+}
+
+/*
+ * Align @cpu's counter with this CPU's. Called with migration disabled.
+ * Returns false if @cpu could not be measured.
+ */
+static bool __init rpcc_sync_cpu(unsigned int cpu)
+{
+	unsigned long flags, go;
+	u32 tm;
+	int i;
+
+	rpcc_sync.go = 0;
+	rpcc_sync.ref_time = 0;
+	rpcc_sync.done = 0;
+
+	preempt_disable();
+	if (smp_call_function_single(cpu, rpcc_sync_target, NULL, 0)) {
+		preempt_enable();
+		return false;
+	}
+
+	/*
+	 * Wait for the first request with interrupts enabled: the target CPU
+	 * may be waiting for this one to answer an IPI before it can run
+	 * rpcc_sync_target(). That only lengthens the first round trip.
+	 */
+	go = rpcc_sync_wait(&rpcc_sync.go);
+	local_irq_save(flags);
+	for (i = 0; i < RPCC_SYNC_ROUNDS; i++) {
+		if (i)
+			go = rpcc_sync_wait(&rpcc_sync.go);
+		WRITE_ONCE(rpcc_sync.go, 0);
+		tm = rpcc_after(go) + rpcc_this_cpu_offset();
+		/* Orders the clearing of @go before the reply. */
+		smp_store_release(&rpcc_sync.ref_time, tm ?: 1);
+	}
+	local_irq_restore(flags);
+
+	rpcc_sync_wait(&rpcc_sync.done);
+	preempt_enable();
+
+	pr_info("rpcc: CPU%u offset %d cycles (reference CPU%u, round trip %lu cycles)\n",
+		cpu, (s32)per_cpu(rpcc_offset, cpu), smp_processor_id(),
+		rpcc_sync.rtt);
+
+	return true;
+}
+
+/*
+ * An offset corrects only counters that run at the same rate. From HWRPB
+ * revision 13 on, each CPU's slot may give its own cycle counter frequency;
+ * zero there means the frequency in the HWRPB header applies.
+ *
+ * The clocksource itself is registered at the header's frequency, or at
+ * the estimate time_init() made if the header is too far from it, so the
+ * per-CPU values serve only to check that the CPUs agree.
+ */
+static unsigned long __init rpcc_cpu_freq(unsigned int cpu)
+{
+	struct percpu_struct *slot = (struct percpu_struct *)
+		((char *)hwrpb + hwrpb->processor_offset
+		 + cpu * hwrpb->processor_size);
+
+	return slot->cycle_freq ?: hwrpb->cycle_freq;
+}
+
+static bool __init rpcc_same_freq(void)
+{
+	unsigned int cpu, first = cpumask_first(cpu_online_mask);
+	unsigned long freq;
+
+	if (hwrpb->revision <= 12)
+		return true;
+
+	freq = rpcc_cpu_freq(first);
+	for_each_online_cpu(cpu) {
+		if (rpcc_cpu_freq(cpu) != freq) {
+			pr_info("rpcc: CPU%u counts at %lu Hz, CPU%u at %lu Hz\n",
+				cpu, rpcc_cpu_freq(cpu), first, freq);
+			return false;
+		}
+	}
+
+	return true;
+}
+
+static bool __init rpcc_sync_init(void)
+{
+	unsigned int cpu;
+	bool ret = true;
+
+	if (num_online_cpus() == 1)
+		return true;
+
+	if (!rpcc_same_freq())
+		return false;
+
+	migrate_disable();
+	for_each_online_cpu(cpu) {
+		if (cpu != smp_processor_id() && !rpcc_sync_cpu(cpu)) {
+			pr_warn("rpcc: could not measure CPU%u, not using rpcc\n",
+				cpu);
+			ret = false;
+			break;
+		}
+	}
+	migrate_enable();
+
+	return ret;
+}
+#else
+static inline u32 rpcc_this_cpu_offset(void)
+{
+	return 0;
+}
+
+static inline bool rpcc_sync_init(void)
+{
+	return true;
+}
+#endif /* CONFIG_SMP */
+
 static u64 read_rpcc(struct clocksource *cs)
 {
-	return rpcc();
+	u32 now;
+
+	preempt_disable_notrace();
+	now = rpcc() + rpcc_this_cpu_offset();
+	preempt_enable_notrace();
+
+	return now;
 }
 
 static struct clocksource clocksource_rpcc = {
@@ -444,7 +658,8 @@ time_init(void)
 
 /*
  * Registered from an initcall rather than time_init(), which runs with
- * interrupts disabled, too early to probe for WTINT.
+ * interrupts disabled, too early to probe for WTINT, and before the
+ * secondary CPUs are up to have their counters measured.
  */
 static int __init init_rpcc_clocksource(void)
 {
@@ -453,9 +668,6 @@ static int __init init_rpcc_clocksource(void)
 		return 0;
 
 	/* See above for restrictions on using clocksource_rpcc.  */
-	if (hwrpb->nr_processors != 1)
-		return 0;
-
 	if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
 		/* Returns at the next interrupt, or traps if unimplemented. */
 		wtint(0);
@@ -463,6 +675,9 @@ static int __init init_rpcc_clocksource(void)
 			return 0;
 	}
 
+	if (!rpcc_sync_init())
+		return 0;
+
 	clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
 
 	return 0;

-- 
2.56.1

