Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211724;
	b=uFgr/5cyV+DXXgNpb8y5tgUdjWaXjqyWuyI74CuyNxAgcgU3H5gJYp8CXl79SSccP+GD
	 mHayjR7hqVaw3SLVspiVSd+jf3vlo6pQVxhy+C26n9OCKCO6gtGUGLXAw9s5hjFMxnJ5z
	 3Ubfaxl7/YIydrdKAV1weQvMYc6iQdKkJOXk+Jh9lEWvgrx9di6kYVLFac6WbtDnwgkRQ
	 N5gjPLvzDt3TO2S+2JcikGC+zA/oo7iTaGcDtTw5FiTljdFvVqITOmV2E+Hh0H2HbsmPR
	 vct/4xKfCwadxELd2sikL6xFLpcbqn+HqrM3ViT7sBycmAwniTHV1/2ksEWr6mRHiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=xGiXFSYy4L4mbe5XXR8sY+u0reJ1uZDn8Hal3flWbM8=;
	b=ZgEXwu5hZr2EUiU91ywKOc21H5lkla2Vjk54/iYxNRU8dfrirOETwTCAXwxmv8XCfPpK
	 NC/TZkYkq4KzJIok9N3aIcxdyPB3cGfk7exT8wkYTS49thVRTE6rIFQ2dngCO7VPM+TV8
	 H4xBkS+6vL/DLUQHTzcjrzFWz6cAjKt+3EubC4y5fQsu517jWWNot4rpCUfk1ISyDfN2z
	 wjM6S7VZwl16tvWst6gm3lDonoipgH/8UpmXi+fGGAMCntdUtnSbt6PbsEgjOe+JukF1l
	 jBHeyeZzeDBfisqtR4syjLXxm7LPXRpcMhkoosH4T5ZhH2yjSwk1QY7Doami6zBfOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QeBQOX/D";
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79F1606A31D
	for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 01:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeBQOX/D
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da7d18f2fso2992289d50.0
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 17:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211723; x=1797816523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGiXFSYy4L4mbe5XXR8sY+u0reJ1uZDn8Hal3flWbM8=;
        b=QeBQOX/DNSwjhTpWu8ZjtJ+qAs/YfRv+z8VJuWAEJlb+YvsdWQKe7Tv/3yv4e3kJjp
         odYOEyWxRQKwJ+boSyf5dSRJDGGd/i5zQfvB7LWUvIR33sTS1yjNxj2dKJnkj6endEiD
         cY9rEp8g2kLRjjDx20rCgUfMQb0IcI8WscxcV5c+Wm+AxECilZuvmJiq3kDHfj6eU3mM
         +IPVdTTtcjAjnaRWFQLB2tfjlP64sr8xiLRhmdweZl3b3ilx2jbxvdm+kdOPCezogKr5
         3xEz+c5ZId8Sh5ytlwueEdyv3DFjcko9wjAXNdLegv94HGJwZxLMbUreTdLhxr0v3k2e
         zDCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211723; x=1797816523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGiXFSYy4L4mbe5XXR8sY+u0reJ1uZDn8Hal3flWbM8=;
        b=Z++AH/MB5BfoQa6vHzo5026T4WVX87y3DSnVAjIWBtFMVLsX6nSF5rHch/H+c5hLeX
         SP5Zaqvhy2OtpmXvl189Tw+Lt9oatlZZTA2faG8AUa58r1JkCngbwozJ/y/SLoucBmV4
         ssc3LQMELaFg2OXsCFJ5s3Bqzz7I8hhiWuJhoRGqDieyUM2dPsukurSl8ySmnyMLtvg4
         etGaFOxEbxrivrqBlwlhyBSdYRchmAO9TbvcdG/AfU7cFme1EYyH5L+JI/X7Got0TBBI
         aMzGpwWCOVR13fKA6ek164RbwM/vn6FWlKKwb7tEU4dDBmW4Mx2FqSDWCCUKsEM0I8u8
         EDgQ==
X-Gm-Message-State: AB4q+uHA0XxTT1V0MxBU/je0YVsFr40v8IM+OsgTOwInT6IdwQyedftB
	oxzJ6lVTc+H+2dNT4NWyqjVkiq9hZVx7jZJRG+xcU2eZua8JsNycxw8hShkjsmXW
X-Gm-Gg: AZFdTZdQkMpwbOgOscejurm81eqwg6uGPncLXzW7Ll5blVP0tfWdIGFKfvOn8pNvESk
	Tr9QwPjf7D1OiP5DZfikm2w1VJk9etQJeuKP2TbILrjoOsuLwYweTj/ObQCbNW3EkWHyTW8lBwY
	JtLzY149VdyI3/Z8ERDFq2kCuC6LO9BiJdgkcaG0+A7n1BAuwg1fasGMnYhEVc1fWjah7iJb+66
	reFxP1obPgXL9xHwOL9/OkOYmzLB3iMhT3ot+/EdWF+vZyyKhVmjLzMDoyMfBlKOs+tMyNTEb5X
	oI55yb5McbJJlTVmgygblshDGkwontLJttGdC+El3H/uwb20XJjEt822GjCr+eF/8cVBmyKgGgQ
	B2xUtGOMACJYpyRUwePHi+IOweBkIFWlHCCLP2rLZCn4CQX85VTInh9wtbGqchycrJuLIx4LfwN
	fF1ARWy9pFHbbKUzfBnU6Yfj3t5oMjhS3C31cts0ZlSaMTUkcnj3a+u8YtGhGFniQ+MRZirfg+u
	a51tRbataO5SBsZQEx2gzNgHRrvInMKPo1HVR59KhhPBKTfuyncWJ2Pi6nlhVDQ83D+2tP27NEd
	XV2RRz3r/vf600znbsoqJpKEqjYqxVBe0RG4GtmVtEPOiKWceDJjy4YCX+WbvUulhKvpVUrI6jH
	gaNZcvG7Prl/GxyO76NlukHGrrfxOevGbllvJGGJRyQ==
X-Received: by 2002:a05:690e:1248:b0:67d:e36c:6bff with SMTP id 956f58d0204a3-6805ed1f571mr2411043d50.15.1797211722912;
        Sun, 13 Dec 2026 17:28:42 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680696948d7sm2216326d50.19.2026.12.13.17.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:28:40 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 13 Dec 2026 20:28:35 -0500
Subject: [PATCH v2 2/2] alpha: marvel: keep the console's periodic IO7
 reads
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
Message-Id: <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>, linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5181; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Rn+fG1AkVMiH1RRGhw1Hu4BBkq2m0S7S/Dt3TP6NIFc=;
 b=kA0DAAoWrOspdAyaTpcByyZiAGsfRkKhIBF5HUQRE2Nc/LssBUpcYE8Jj6YljyTfHceJii6ed
 IjxBAAWCgCZFiEEXq8hBJqGuKVMyxv6rOspdAyaTpcFAmsfRkIbFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMiwyXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9wZW5wZ3AuZmlmdGhob3J
 zZW1hbi5uZXQ1RUFGMjEwNDlBODZCOEE1NENDQjFCRkFBQ0VCMjk3NDBDOUE0RTk3AAoJEKzrKX
 QMmk6X1yoBAMWwiABLnAnQmIhDUnQVUx8mWLqpOHhUWlXEG+Qqj72kAP9NzeFo5nc3kGAt0Brz3
 seQGYnui/YUncmTPpdBGcrlBg==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

With the console rendezvous flag at physical 0x140 set, the primary CPU's
UNIX PALcode does more on each 128th interval-timer tick than release the
parked CPUs. Before sending RBOX_IREQ<23>, it walks the console's
galaxy_iop_mask (the EV7s with an IO7 attached), and for each one it
executes mb and reads POx_SCRATCH on ports 0-3, discarding the values. A
final mb follows. Clearing the flag to avoid the rendezvous deadlock stops
these reads as well.

Nothing in the console, the PALcode or Tru64 says why it does them, and
they change no IO7 state. Do the same reads from a timer pinned to the
console's primary CPU (physical 0x100) every HZ / 8 jiffies, which is 128
ticks at HZ=1024.

Start the timer on every SMP Marvel boot, not only when Linux found the
flag set and cleared it. The console does not set the flag again on a
warm boot, so after shutdown -h and a boot from the SRM prompt the flag
is already clear and the PALcode does no reads either. Linux cannot tell
that case from a console that never set the flag, and the reads are
harmless, so it does them in both.

marvel_io7_poke=0 on the command line leaves the reads off. Writing 0 to
/sys/module/kernel/parameters/marvel_io7_poke at run time stops them
without removing the timer.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt | 10 ++++
 arch/alpha/kernel/core_marvel.c                 | 69 +++++++++++++++++++++++++
 2 files changed, 79 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..aab913e0e9dd 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3773,6 +3773,16 @@ Kernel parameters
 			different yeeloong laptops.
 			Example: machtype=lemote-yeeloong-2f-7inch
 
+	marvel_io7_poke=
+			[ALPHA,SMP] On Marvel, do the console's periodic
+			POx_SCRATCH reads of each IO7 from a timer on the
+			console's primary CPU. The PALcode does these reads
+			only while the console's CPU rendezvous flag is set,
+			and Linux clears the flag at boot. Default is 1; 0
+			disables the timer.
+			The parameter can also be changed at run time, but
+			setting it to 1 has no effect if it was 0 at boot.
+
 	maxcpus=	[SMP,EARLY] Maximum number of processors that an SMP kernel
 			will bring up during bootup.  maxcpus=n : n >= 0 limits
 			the kernel to bring up 'n' processors. Surely after
diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_marvel.c
index f534de843bb6..33157324125a 100644
--- a/arch/alpha/kernel/core_marvel.c
+++ b/arch/alpha/kernel/core_marvel.c
@@ -1188,3 +1188,72 @@ static int __init marvel_env_init(void)
 							       -1, NULL, 0));
 }
 device_initcall(marvel_env_init);
+
+#ifdef CONFIG_SMP
+/*
+ * With the flag set, the primary's PALcode also reads POx_SCRATCH on every
+ * IO7 port on each 128th tick. The reason is unknown. Clearing the flag
+ * stops the reads, so do them from a timer on the same CPU at the same
+ * rate, unless marvel_io7_poke=0.
+ *
+ * Start the timer whether or not this boot found the flag set. A warm boot
+ * after Linux cleared it finds it clear, and the PALcode does no reads then
+ * either. Reading POx_SCRATCH changes no IO7 state, so doing the reads on a
+ * machine whose console never set the flag costs only the timer.
+ */
+static bool marvel_io7_poke = true;
+core_param(marvel_io7_poke, marvel_io7_poke, bool, 0644);
+
+#define MARVEL_CONSOLE_PRIMARY		0x100UL
+#define MARVEL_IO7_POKE_INTERVAL	(HZ / 8)	/* 128 ticks at HZ=1024 */
+
+static struct timer_list marvel_io7_poke_timer;
+
+static void marvel_io7_poke_fn(struct timer_list *t)
+{
+	struct io7 *io7;
+	int port;
+
+	if (READ_ONCE(marvel_io7_poke)) {
+		/* Same sequence as the PALcode: mb, the port reads, mb. */
+		for (io7 = NULL; (io7 = marvel_next_io7(io7)) != NULL; ) {
+			mb();	/* order earlier stores before the reads */
+			for (port = 0; port < IO7_NUM_PORTS; port++) {
+				io7_ioport_csrs *csrs = IO7_CSRS_KERN(io7->pe, port);
+
+				(void)csrs->POx_SCRATCH.csr;
+			}
+		}
+		mb();	/* complete the reads */
+	}
+	mod_timer(t, jiffies + MARVEL_IO7_POKE_INTERVAL);
+}
+
+static void __init marvel_start_io7_poke(void)
+{
+	unsigned long primary;
+
+	if (!marvel_io7_poke) {
+		pr_info("marvel: not doing the console's periodic IO7 reads\n");
+		return;
+	}
+
+	primary = READ_ONCE(*(unsigned long *)phys_to_virt(MARVEL_CONSOLE_PRIMARY));
+	if (primary >= nr_cpu_ids || !cpu_online(primary))
+		primary = smp_processor_id();
+
+	pr_info("marvel: doing the console's periodic IO7 reads on CPU %lu\n",
+		primary);
+	timer_setup(&marvel_io7_poke_timer, marvel_io7_poke_fn, TIMER_PINNED);
+	marvel_io7_poke_timer.expires = jiffies + MARVEL_IO7_POKE_INTERVAL;
+	add_timer_on(&marvel_io7_poke_timer, primary);
+}
+
+static int __init marvel_io7_poke_init(void)
+{
+	if (alpha_mv.init_arch == marvel_init_arch)
+		marvel_start_io7_poke();
+	return 0;
+}
+late_initcall(marvel_io7_poke_init);
+#endif

-- 
2.56.1

