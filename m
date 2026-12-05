Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503136;
	b=rkEEJsrqWxfL2dnTtNfISVqGtirI5XO0IMxgEYLroGfda7cqpIGXtYZcPoyqWForrymz
	 Xh3PhsV3MsPeQ+vmsEstEJR5s3p7Lix/3vqSknb7kxQp0Cy/PKf7trurGmcavLOYy+Rto
	 zBa6FIatskTGWBljeEHCnhdVqkG9OkTie3TWZ596p2wb6xkUBVAQrO4+uvK4JloRHR4x+
	 EwzBJJCHgEbzXyOsoyAa2E1Vdhn0LDy42KqB/gJBB1aLytWk46Yws0otHDLhzby73EgIa
	 RchAPV4unoT0dNSRHX19pgaU2u+xEyz9qsfEYD6w1WMGlLugHu6ALwHjakO7mj+uRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=IszBxnOrJt+3HmlvwonT8oQnEfGq7/Vlt74+J6ct8IM=;
	b=p3i3lZE9IKKNz0oqV84DLmIGV2itAgbK9mmeM5JZJyFLh02Nt+mZuVYoLiqWAS3KyYsA
	 HVKDe8sHRm1YBXmAHLYdAva85DlpjiTnpa3yWAl0XjIv5uvgKDBmj2nviyqEfLDkJub7v
	 qFWqsQRcXhnMGVKkqAxuy3H1ayOnvu3PdkvoxKIYcgM0tBEkRkSfwhQlbWTkPlYRMKFwo
	 3arCKyjRzozFB80PDU51hmozDx/PG5MoCCUDOLcAHjYr6wn1xotbQXpe/9Utub/oDxLFo
	 dOTT5b05WxQCuLgbk9kRcFySS4qjoriGw4r51t359r5Or0SD0SIe3EIJXODiXNoF/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjQzlNO6;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CCD606A337
	for <linux-alpha@vger.kernel.org>; Sat,  5 Dec 2026 20:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CCD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjQzlNO6
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67c24619b19so1773683d50.2
        for <linux-alpha@vger.kernel.org>; Sat, 05 Dec 2026 12:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503135; x=1797107935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IszBxnOrJt+3HmlvwonT8oQnEfGq7/Vlt74+J6ct8IM=;
        b=ZjQzlNO6IkPOLpdlidU5TnsBOf7hVsqnrRPvbuJyEN8Vb+TczO6xTug2OFAj6Q0WSQ
         mk6p8VBGbRPiOLcPY/iUqaRdY67mjhaA6TDckA3WW5zQWWhRcvwkLjfqAa1BiB4f5oMo
         t1vuuakt3wVria1nILqZc5rgFC673X2mcTA5NBqIMcA1DGl3JDcxlzHuNcPjj+aBdVdd
         UaXRDvV4JvKCnURgCuxO9lEeDHLzTD+nBe/gpqCceHlviQ0u8qP2bSRR9Zn+ZhKYmV8X
         OqnvFHcY40kquyes+n021AZYM3yvyD4vVTRNj9RYzmj6f1lo6ZLX8TyeNkOptfmY6OgA
         gHpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503135; x=1797107935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IszBxnOrJt+3HmlvwonT8oQnEfGq7/Vlt74+J6ct8IM=;
        b=EDFuKSvV3mdS+yghimRI9VGjU06rQo65Eg67I+74Nf9l/OE29xDMnIlrXhEoutCVT1
         MicUDV/mv1KlwxoG0K0M1241ei56ZnuPNsJ+ikDJEoRKOCBRYHTwhhNC3TYHoj2OQLPn
         jeg9vOKZWtQLgLd7hcbBBZUNwRvdsSvkFmoOsq2vVAEWNq326D1Z3x16jX69EXNm6Cvh
         twb9WMEjQm4VLUIATM+muSWf/XUR5PLgg3GB2sqOexHa1MYx13MhbpCR2F9ht9izwOUl
         0nHErdEXCmjRwBL5eEE259eOpzeBx24C3ylUFqGXGskEfnbDM6xxwL1+9ZmnhxDd7ntu
         n+mA==
X-Gm-Message-State: AB4q+uE5v1PmA/MaEgNrV+iwt4CUJpH8Hwo3rtC7I7QiuGlQO5FcKo+D
	Bdv5Kz1XKYIbsm+Yae/l1fnuLOrBfTID6ADbB2gXvzV4N2CvgbI4elJzGryGR1WL
X-Gm-Gg: AZFdTZeCiI/h4xA0Zi0JwHUJuQ+kws5ZDu9/nhw5ojr2tMhPHO49u1KKBy6LVFv1RM3
	UIeRaLfNSx6eZta6SH3i7kiTSUrN6UHq/ZWvIj/LTjQAwHb9u81yC/85XvWF3HMSfI+T4Dpmi1t
	AwIXPld5P9xWLIHhbbmNcZSXI+nxq1SBMn2F40vo02SazPuc6asITb6KIboQ973ycd6A904GC9y
	GQhC+swaMmUh8RO+F6WPEy1qF6L+Y7eZB8IJ+bp72I0GNofl355Hsa6Jz0gHXfR5kpoH7xsD+8c
	RZ9GpeaFH6B/BwzDwgoD7+GHjFA8FmL9r3/tKiR8LRw4CQgZm5ztAskuFTOHGZgffIDbHbi6nZw
	HoA3hVZEFyy1oFCxuDn/1MyEuUn8+N4eMBxfL7put7mxeSFqUYZqG1Tq4z+clT7nbsoZ8bl9liv
	wlP91JBk3Q5O+GEH9+cZtJ2Wse02GDcd/oFB7K6RAYeMDr0LYgwlc/3pNvFilMKXfP9O1c/yxui
	EK43uNyDmgM9CKmvGCpt+UgF/ojgrHhaKtGSLI/as+L/Roiv/WPitORhIIt+WPqv+eIPpflXXnE
	MJLYx0r84vGlRixAs5/gNW7uVA+0bWjWVRtquGgWR8dXdcj20JJhkbQCP1nttg7bFoVcd2q9Uga
	SDUg8ffhXBUZ+7AYwhsLPy8qI7dy/Gp4qvJTZT81SDIkkziK0e8szCVhZb0EvZVFs/S3crP5W0R
	hsfkQXqac3RMSKtllXXA==
X-Received: by 2002:a05:690e:440e:b0:67b:f621:8d4c with SMTP id 956f58d0204a3-67f7242d122mr2100542d50.25.1796503134680;
        Sat, 05 Dec 2026 12:38:54 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm2713606d50.8.2026.12.05.12.38.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:38:52 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>,
	Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] alpha: Synchronize rpcc across CPUs on SMP
Date: Sat,  5 Dec 2026 15:38:49 -0500
Message-ID: <20261205-alpha-rpcc-smp-v1-2-aae5b79e7bac@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
References: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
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
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9637; i=mattst88@gmail.com; h=from:subject:message-id; bh=lRshFhMvgmMWxD/S3EsaZb1h/BpRelhLpMcTSVhWpGo=; b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLJFyhwOZqtteHj2ZNadaXfEpps+aGONKuq3mit0qDrow lOff955HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHONjSkjwyGeqB9r7j 7tjpqie0Ij9ONJ3Vmix1+qam0T2sB5KXHeFhOG/3FPMmtnfGHbyqcuq1FVdzvp78+0sCer3xZLn jg0uaZDhgsA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp; fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Content-Transfer-Encoding: 8bit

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

Measure once, at boot. On the ES47, measurements repeated every minute
for 20 minutes differed by at most 275 cycles with no trend, so the
counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
measuring later.

An offset cannot correct counters that run at different rates. From
revision 13 of the HWRPB, each CPU's slot can give its own cycle counter
frequency (Tru64 reads it there); keep the jiffies clocksource if any two
differ.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/include/asm/hwrpb.h |   1 +
 arch/alpha/kernel/time.c       | 203 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 194 insertions(+), 10 deletions(-)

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
index 7a5aa0ce5ac5..fd797e42d243 100644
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
@@ -249,20 +251,200 @@ common_init_rtc(void)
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
+ * The target CPU asks for a timestamp by setting @go, and the reference CPU
+ * replies with its adjusted counter in @ref_time (never 0). The target takes
+ * the reply as having been read halfway through its round trip and keeps the
+ * round with the shortest round trip.
+ *
+ * Each flag is set with a release store and polled with an acquire load, so
+ * that a CPU clearing @go or @ref_time for the next round, or writing its
+ * new offset before @done, is seen to do so before the flag it then sets.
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
+		/* Do not let the read of the counter pass the load above. */
+		mb();
+		t1 = rpcc();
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
+static void __init rpcc_sync_wait(unsigned long *flag)
+{
+	/* Pairs with the release of @flag in rpcc_sync_target(). */
+	while (!smp_load_acquire(flag))
+		cpu_relax();
+}
+
+/* Align @cpu's counter with this CPU's. Called with migration disabled. */
+static void __init rpcc_sync_cpu(unsigned int cpu)
+{
+	unsigned long flags;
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
+		return;
+	}
+
+	/*
+	 * Wait for the first request with interrupts enabled: the target CPU
+	 * may be waiting for this one to answer an IPI before it can run
+	 * rpcc_sync_target(). That only lengthens the first round trip.
+	 */
+	rpcc_sync_wait(&rpcc_sync.go);
+	local_irq_save(flags);
+	for (i = 0; i < RPCC_SYNC_ROUNDS; i++) {
+		if (i)
+			rpcc_sync_wait(&rpcc_sync.go);
+		WRITE_ONCE(rpcc_sync.go, 0);
+		/* Do not let the read of the counter pass the load above. */
+		mb();
+		tm = rpcc() + rpcc_this_cpu_offset();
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
+}
+
+/*
+ * An offset corrects only counters that run at the same rate. From HWRPB
+ * revision 13 on, each CPU's slot may give its own cycle counter frequency.
+ */
+static bool __init rpcc_same_freq(void)
+{
+	unsigned long freq = 0;
+	unsigned int cpu;
+
+	if (hwrpb->revision <= 12)
+		return true;
+
+	for_each_online_cpu(cpu) {
+		struct percpu_struct *slot = (struct percpu_struct *)
+			((char *)hwrpb + hwrpb->processor_offset
+			 + cpu * hwrpb->processor_size);
+
+		if (!slot->cycle_freq)
+			continue;
+		if (freq && slot->cycle_freq != freq) {
+			pr_info("rpcc: CPU%u counts at %lu Hz, not %lu Hz\n",
+				cpu, slot->cycle_freq, freq);
+			return false;
+		}
+		freq = slot->cycle_freq;
+	}
+
+	return true;
+}
+
+static bool __init rpcc_sync_init(void)
+{
+	unsigned int cpu;
+
+	if (num_online_cpus() == 1)
+		return true;
+
+	if (!rpcc_same_freq())
+		return false;
+
+	migrate_disable();
+	for_each_online_cpu(cpu) {
+		if (cpu != smp_processor_id())
+			rpcc_sync_cpu(cpu);
+	}
+	migrate_enable();
+
+	return true;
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
@@ -444,7 +626,8 @@ time_init(void)
 
 /*
  * Registered from an initcall rather than time_init(), which runs with
- * interrupts disabled, too early to probe for WTINT.
+ * interrupts disabled, too early to probe for WTINT, and before the
+ * secondary CPUs are up to have their counters measured.
  */
 static int __init init_rpcc_clocksource(void)
 {
@@ -453,9 +636,6 @@ static int __init init_rpcc_clocksource(void)
 		return 0;
 
 	/* See above for restrictions on using clocksource_rpcc.  */
-	if (hwrpb->nr_processors != 1)
-		return 0;
-
 	if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
 		/* Returns at the next interrupt, or traps if unimplemented. */
 		wtint(0);
@@ -463,6 +643,9 @@ static int __init init_rpcc_clocksource(void)
 			return 0;
 	}
 
+	if (!rpcc_sync_init())
+		return 0;
+
 	clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
 
 	return 0;

-- 
2.56.1

