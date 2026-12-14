Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211721;
	b=lrzrmP2kbizl2ld/vzzV3NzQ4kDMzzg8b9dntVkmifWp1D4XCdGohjAlyKamh6umbmHy
	 h1B9ZdE6KJ+7BlA0Bm0/sj0Kp3sxLTkZhBteceiAshluxFvZDPDDF7C87JAs7YlFpkaX8
	 bv3PawmyCuYxmKt1ucX+9JWAGnBNo8TYOJYIaCIVz8tPJzeBPPI/cDYRswwuIlVrB7T9w
	 +5g9vsBU6Qe2ZkGIrqFJssCuWWv/r2ETuuzL2MmR3fTRN2+pA7TcWlJp9DnQt94Y44Z+6
	 YkNTUvMWhAdPkOTV2MfpLFFL4BtvepPCYOkWHny9zpFOjVl4ORj1sL+yNCGMksti9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VArd1wCDOjuqFmd6x9cXWz0xUL3T3GYHmnUsrB+58+g=;
	b=oHKQBwg8PFNRI/Esvr5BEpG9KsqMX2TLK82UYGQX6zQ4G0mU8n7hKmMJpQQkoO0ZUmM0
	 ZOuHHZAQsNbUb0+tpTN8OeEog2fhLYF0IDURlJShx7cF6MLEU7biRZovLFc3PfWaJhNLD
	 X2rZ8CRlOU+NPucrX0JmCa87hFzzc9o8Qexz1VZTL0D8gW9nYlg0iPxkSjKkmzE3XMJiG
	 dkEia/kFESvQflp92x9/xXn9xN3gb47L9omHoF5ERCC5NKhFh2k5LRUV7Y/IjQBsT2ldU
	 GmMXiksM7S3gsxfviIMfz7eIi4/JDFrjhvifmNAc6aDLIcc/vqTEZ4/F9MB4xTnisIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8KrmfnB;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD16606A331
	for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 01:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD16606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8KrmfnB
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e2ec4b42so13952267b3.0
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 17:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211720; x=1797816520; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VArd1wCDOjuqFmd6x9cXWz0xUL3T3GYHmnUsrB+58+g=;
        b=g8KrmfnBHsPZjz9QQH8uOOOJMo5odVHgEvo/fNqiLgNXXp6v5pUDytEnxbMcp8YTpE
         EQlb3XmNXbCORtT+tPsV92+J751OBK56xIhgeRc4Bhi60l85dBxR90Px3QuVgUEwru2S
         PCiNUAYHhDlClE869bJfOKW9VhYVqUz6ODdT86l301KGM4d+QXfBDrIAETl6SdXFeSMC
         TO+7bXfEc9FkmMu0JYfH+UeiGA9AA/XxkP16yRMvfbB0w/iLcVuUdNeN57iyLmzCMcpR
         EokYiTA14Zp8PwFqwP73r5V+ERhbvgUl6/PBuy8eog3UhV2dGgeNUbvnkp7F10TCBT4c
         fHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211720; x=1797816520;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VArd1wCDOjuqFmd6x9cXWz0xUL3T3GYHmnUsrB+58+g=;
        b=GoPAqQJ6vmuc8luWuW0ikIvAa0TVSWjyOEPZXSDgMleg4eAx56E2s3wFVhkhd9aLRY
         eaoyX228pBOSqw/r//9JgpyL93CWTKN0m9pIeWKPXVHlXocBzkxO/JJ7nbXIuDLP5xHg
         F2R2yyf6chL2KiFqf/tJBuyvlsqsCacOZuVhahAcvsIQPQeHRThQgIGi4FvD2FvFvRVF
         uIDpR0ARXePbxNgP4Xs66bResdeuPY69MYNPMfqAWrlmJyMq+2mDi83rR3cu3R4ZeecU
         J9JPJWPD+hKRKcGuX1XhTDXI4aYahe5U4ZJA4z8m0OLztqpfe0LPIBuWl/WGPkmTNoyE
         YZBQ==
X-Gm-Message-State: AB4q+uEIL4oI8kKUp+lU48GtZRGSrjB4SNOLDUKGN1UXSIkI6sLsLKk8
	hZJjCtl5x1q1prHAmaCSdSiaSuy9NId9A/wzlHOpE9xD2SjiqBnwwS4G1fPEgz7t
X-Gm-Gg: AZFdTZf28g90szoVFaGochj1XlfudQ7dHnnmRAuef5+M2Z/dQqxO5A/iSt1bZEyb93g
	2iI/5xd8YWVhFsvAhPFZ4Kuft2IjImULhAXiMjBl4jLSRpbPiVMpxZbv25Btgp0Vt7v30WLxe0n
	8cv9dzwyhMHcB44sRgUFf6f9yj7Md2Tqd5DXqtNNtqZ1C43dKg8PoJwP/mEyh9HNOEX+4DjLqvB
	mmTVs47YTwebN3tCEHcZwCyfHeOrYtDQn5bzFvLPaLQMx7KEG+Gv1JVt0aZwFd6RvOlTxE7fa5i
	rrYc8/TpPc19f09V/Z7eHhuseil2/7Gu/Oqo7ciQpkbEovQuhGWPmJj8DK2KYxi3AAcLeL3fJWk
	zt8aEU9s2UkT5IhEmRfDym9mQsqKsikKt5OcNgX9LgQ3hYgQkPMaJ9y19nhTtREUDWDYKsAW6Gw
	pY4ukS4V7O9FPhzsPd36UMH42vZrOobIkJ8tnKHMZYqjxYb03zUlTqm3zsiMDg8zsUkzUIXzkxt
	scFiw/4wMeAmJI4HFdciYybvT80bBkBUhjh6yX3r2yp29ED0ywKPiRetEdZN+itpmtMj0U3qis2
	LeL6cxLkSHrg/KaOiapq74Il5OsBFkerF5R3GquGBGYC+9YRR9d99JcbkRStPQu+rb/43JOdVG5
	rk+9XUO1gZX+5o4ihLyizOhRJWGqsV5zd6gTkIPab4A==
X-Received: by 2002:a05:690c:6893:b0:8b3:2b8:856 with SMTP id 00721157ae682-8b777982cacmr19445427b3.68.1797211719856;
        Sun, 13 Dec 2026 17:28:39 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b844537sm18350717b3.31.2026.12.13.17.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:28:39 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 13 Dec 2026 20:28:34 -0500
Subject: [PATCH v2 1/2] alpha: marvel: clear the console CPU rendezvous
 flag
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
Message-Id: <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>, linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4140; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ODjYii0WZ2gSJ7/3IL+yehsEDfbMFr0zw8ZKHk0w6kg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLl3Zx+PfK786TUaXLreu/fy7ZFh6VGBV3Q9fdX5pr9x
 Wum/vN9HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHNNdyrD//AV73TW/3
 +UEJDy/8hc+cv/9oXPCJvu+cGiLGKO9jfDdckM/2scTml/sdC5tyrfJa7sYNaiaRtybaeyurfMO
 mCy0FLZnh0A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The SRM console leaves a CPU rendezvous flag set in its shared area at
physical 0x140 when it boots the OS. While it is set, the UNIX PALcode's
interval timer handler checks it every 128 ticks: the primary CPU (the
one named at physical 0x100) sends RBOX_INT<23> to the other CPUs in the
console's bitmap, and every other CPU acknowledges RBOX_INT<23> and then
spins in PALcode until RBOX_INT<22> (HALT) or <23> is set again.

So a secondary CPU stops at an arbitrary instruction on its own 128th
tick, until the primary's 128th tick releases it. On an ES47 the two
ticks are about 1 ms apart, once every 129 ms. If the primary is
meanwhile spinning with interrupts disabled on something the parked CPU
holds, it never takes that tick and both CPUs hang for good. The parked
CPU ignores the CMM's HALT, no machine check is logged, and the CMM
eventually reports "EV7 n ... needs to be reset". A parent reaping
CLONE_VM children with wait4() on both CPUs of an ES47 reliably gets
there: one CPU parks inside wait4's tasklist_lock read section while the
other spins in write_lock_irq(&tasklist_lock) from release_task(),
exit_notify() or copy_process().

The console's show_version() sets the flag during power-on
initialization to

	!!(vg_controllers || mc_controllers || datafire_found)

that is, when it found a graphics controller, a Memory Channel adapter
or a Digi DataFire SYNC 2000 card (PCI IDs 114f:0021 and 114f:0022).
There is no test of the OS type, and machines without one of those
devices never have the flag set. The ES47 used here has a Radeon 7500 on
AGP (1002:5157, subsystem 1002:013a), which the console's probe table
counts in vg_controllers.

Clear the flag from marvel_init_arch(), before the interval timer
starts. No CPU can be parked yet, so there is nothing to release. Only
SMP kernels need it.

The console computes the flag only during power-on initialization, so
once it has been cleared, halting to SRM and booting again starts both
CPUs with it still clear.

With the flag cleared this way, an ES47 ran the workload above for 30
minutes on both CPUs. Without it, the same machine hangs within about
30 seconds, and writing 1 back to 0x140 on a running machine wedges it
again.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/kernel/core_marvel.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_marvel.c
index d2e1e45cdf1e..f534de843bb6 100644
--- a/arch/alpha/kernel/core_marvel.c
+++ b/arch/alpha/kernel/core_marvel.c
@@ -444,11 +444,46 @@ marvel_specify_io7(char *str)
 }
 __setup("io7=", marvel_specify_io7);
 
+/*
+ * The console leaves a CPU rendezvous flag at offset 0x140 in its shared
+ * area. While it is set, the PALcode parks every secondary CPU at an
+ * arbitrary instruction on its 128th interval-timer tick, until the primary's
+ * own 128th tick. Clear it before the timer starts, when no CPU can be parked
+ * yet.
+ *
+ * The PALcode finds the area through a base address at offset 0x1a8 of its
+ * per-CPU scratch area, which Linux cannot read. The UNIX PALcode never
+ * writes that slot, so the console sets it. Console V7.3 on an ES47 sets it
+ * to 0, so the area starts at physical 0, and the other fields read there
+ * (the primary CPU ID at 0x100, the CPU bitmap offset at 0x130) agree.
+ */
+#define MARVEL_CONSOLE_RENDEZVOUS	0x140UL
+
+static void __init
+marvel_clear_console_rendezvous(void)
+{
+	unsigned long *flag = phys_to_virt(MARVEL_CONSOLE_RENDEZVOUS);
+	unsigned long old;
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return;
+
+	old = READ_ONCE(*flag);
+	if (!old)
+		return;
+
+	pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", old);
+	WRITE_ONCE(*flag, 0);
+	mb();	/* the store reaches memory before the timer starts */
+}
+
 void __init
 marvel_init_arch(void)
 {
 	struct io7 *io7;
 
+	marvel_clear_console_rendezvous();
+
 	/* With multiple PCI busses, we play with I/O as physical addrs.  */
 	ioport_resource.end = ~0UL;
 

-- 
2.56.1

