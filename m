Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188557;
	b=zECAM79Qz8Q6k+Fm0c2HfmI1bKD5QlRn2GB2/M2HAUxk9q0yiMUPlJXgzE/9KUZqDCpm
	 BhesG7SsC3KHpPhfvDtY8H21jcE0IzpIF139NphCqc5yFoyrgjhGSLRZ4gYfgzeHocE3E
	 jXaBX6sbqatVD42ImdxngIbenhMkK8ZUo8Q/IabwXKzr1+/eYOXjh1Wa7+xFm5FzElVJ/
	 fHDoO6+8GMisvf//mWYSqvDEREdC/D4ZWfSBt0u03ABFD2uIqVVRYKXKlACpmbr0IX3hW
	 FfvG7pvQ9hYULGpTLk17ZJI8pzFePXC2OV122MWO8ZMmOv/P9+HYSr4XXEJBEf8s1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nQzd5PoetLAgbiITTWnsT0KsBvmOwHPvdeQDFBSm49Q=;
	b=m9FdgQ5AjtD8786fI3uoeq+AligQEbLKYKB8rOTqiMw3mtkMuDW+G0KSO4qt2aAIpFDs
	 jXzBm2OB3jCTvaQq2X5mWoxWM28hCLVQKLAHwsk7u9+1rMG1n36gdQGqjOmBQl5n2YpHU
	 lnkiUDumzo5hyCVNmOG+jzIJ2Q7N4jcU6vDzyUtxddxapJytnDafVjT3/3impXZDCm0oZ
	 YYBOk3tmy+lHs9H+dyUicu3Nhc/T8cd+cS2y40ylgN3JHKgpksHuCBFyd1TyIUiYeWkIa
	 ODB/tvG5QIpO+ZoRg9h2AtPL+TPQMRTeJmpLrCx5XazzDzFX4IQu5uV/qcEW2ko96Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbr6611k;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62588606A330
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 19:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62588606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbr6611k
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so25124287b3.2
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 11:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188556; x=1797793356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQzd5PoetLAgbiITTWnsT0KsBvmOwHPvdeQDFBSm49Q=;
        b=Fbr6611kcLVW6wHJGyyfh4xY5NcoTzHiRaBD0SlLUy6/Vt0FY5tZPmFezHRA+r4Llt
         wVBf5jQfHM2uwpUPikHK5pxYRHOK/vQPBv3u8PaDPJBXr8tx06p6KJDEDm09+PEIWfnW
         tpPOvpHQ3IAOuIhAkU+K+WSX+AkQiMxQ4Nj84SQ2/48C/SbsDtofKbwfgnG2P4EGPkxh
         rmXQvTkwE8WhLKveCIFHpDVFqOhIevliVlnFVA5BszlDuRK3WztnaTIWkFQBd6oATzIB
         NG1flAjO3gsilmPYfvKp5KnU4MVAkdTCMLYhgorm2fSvrynKoBT+7Q8VVwP4go/+HZH0
         oeCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188556; x=1797793356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQzd5PoetLAgbiITTWnsT0KsBvmOwHPvdeQDFBSm49Q=;
        b=VY/edzC/PXaJi7tFU4crukfN7ur0L55O/dcaqWEj5UsgXSsGu95WuFzwlnRcLY9XtB
         uJopIG5YSlcNfCqZ3grF7iZ/l7PCkwWLFGhVpimiYWeBTX2KKBmyEGBCDEmhZE9ivNdC
         oOYabQjEJ6shSbthL0tEAzCBan3fsYsThEPsww5LFINvJhm7xHGdQZZ/NzbZ3FRqCiCD
         FmUZ++ysYHAh8JfyFcLC5J4ssi2gUSNRmSGhRWirDnVSn1JAEHc7b/oDgZg+ehCzUYPV
         MwtDlzxTRy97T6HlkRzVt4lZUNw6AVXv3Bf4Ii6Q8oZiUe8m0iEhY91gTgd07N2Py3Cu
         nQtw==
X-Gm-Message-State: AB4q+uENlOqGHQ3IQQqvXqSWgB8e7v3bE7WcgdpT+G6BIncD2QQOmWoD
	hxyk/pwuQmFcZxzLvBKC71XdzmiMJgq20L2XCnpN5fdqUR//35mvQtBwTptZ+pis
X-Gm-Gg: AZFdTZcqBtzCwtyRSfGIfoBqZwpPzpVWNUIp/qP9tvs3H53ZXeMhnq7yjV/QJwBFq10
	o9WikGhyV3SBn1i+uRQ1NXoGMSYF4Knyp94deUtmogCowylUPC5Z9DAFubL6wap77zmFEGvAW8q
	8Zi+mBNpu/fJ7gI2VwnibuodZ2upyFzDM5pVD95BTYgrVIBHJy1y+ar6AJqEfJ13hUNpyK+NY0b
	IWy203ML3bUqWNEa6Tvot1EIx+rvCHNT1ktDHHFLHDunAUNDVHH9IAuBL53gSTgoK0txmIRpli2
	Ifm5IU4CyNqg+g8HzcFPSxogHeTNrR6YBg9gQdMZ09YTUbmoCMEt0LCrqkepYCgNbLnD/hcdW9P
	xXl0oIqSw9zpiQ/kn6af3zGB+UAnCxCwfnhYWcLqORNeZ/AVI2i8VvqMAWMfMeKPfBDpPBLvyti
	EblvJlER7CZA1qX36lIiCSVruadHrW5Us4bRHrL04R27lWxqUevPpl/p8kAFJZe/GJqJQf1K1s5
	64VlOmFvVr2OKOK54XZQj6pXI3qgvI8Nu/AfXlw6wxjHBRCqlhrzpxbLYZ5vGvt5eoJbjYiFDmF
	AWnaZz6V8nWhQPQ/zEGqr4YWL114CUjb6C+KPn1QsDiJLiINV8vkMUUSCdU2AcgSmYwB5VPfsD+
	cJpStVa4ACIAzFHhFWj6/mBKD+MEozkpIiC3PavVlkdOqgETwp11rAxGQiEptaH0=
X-Received: by 2002:a05:690c:6b01:b0:8b4:c2c4:1422 with SMTP id 00721157ae682-8b7775d83a0mr12220737b3.70.1797188555813;
        Sun, 13 Dec 2026 11:02:35 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b821ee3sm15123057b3.21.2026.12.13.11.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:02:34 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 13 Dec 2026 14:02:32 -0500
Subject: [PATCH 1/2] alpha: marvel: clear the console CPU rendezvous flag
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
Message-Id: <20261213-marvel-pal-rendezvous-fix-v1-1-7e27a2c183f5@gmail.com>
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3724; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=kn9O977jrUBCTH8IO+k+bbbTSUIY816Iut1lIFwGKfg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlXp8IdrCTELw9b+4B6Qvy0w70/t7D2JjZfF5OeEak2
 OXjdwJ1Oz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaPycY/vBMWPFbSu
 T3saNH5Fu7S8Pk/5YLpKWX2MeHpcflvptsO5GR4Y2qS2le5tsl3pOvt374aiJ6a/8X2Q8qXfOjX
 qv47t95gwsA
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
 arch/alpha/kernel/core_marvel.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_marvel.c
index d2e1e45cdf1e..809e12704bf2 100644
--- a/arch/alpha/kernel/core_marvel.c
+++ b/arch/alpha/kernel/core_marvel.c
@@ -444,11 +444,39 @@ marvel_specify_io7(char *str)
 }
 __setup("io7=", marvel_specify_io7);
 
+/*
+ * The console leaves a CPU rendezvous flag in its shared area. While it is
+ * set, the PALcode parks every secondary CPU at an arbitrary instruction on
+ * its 128th interval-timer tick, until the primary's own 128th tick. Clear it
+ * before the timer starts, when no CPU can be parked yet.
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

