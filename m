Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696092;
	b=oKv7TfBzgy/9KLGo491gFZQPjQhJLeUZSA+6HK7hC6/SIQV6kDO2lHmHMj85LCi7zTKI
	 5vFg6yPZUs4NSxrM0XeAU2kA31NrotZq4JiRYRBR+O9hRc4C8Y99Hn6D7JEdTvxegnNlN
	 Sp9Zs0eDzTMZtL7bFM+Vve0a4l+hXH6IiDdGTsjLt2h2BjFz21buwZWTonhEUxazPYq8+
	 KvlkM3O06+hZpwM9YWvSbPCDVaLlwo+XbIQ9EE9RLzU6jgZcfnuIMMKgS/ahAChykdhd/
	 Xr8ERdYYKHgpKUwdUDDG3nfsEXiKzihuuyjMZkZIBvUzIkyLfyyONWjYVQkf4puBtig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=LeuDlqUSOxgZwz+XK4AK4VeVvqMgCEUWqjBc2zF5q6o=;
	b=cqZqVipAiarV5sB8G4y39uSQOBTUX/ZOxy4T6ow0YG77gR5fY/aAhfI/ssPgrwpNSxf5
	 0d9OPB5yTcLtHkb2o0++VzSnUu3vE32aQwjmBANZbQG5Ox2MVwJFPMgvQyVwr4lHeIa/W
	 7bzPjhoi67sD6kvS3rVx32HV80rA5CMuMnYfw37VM5tjPu1fsbhM9QloaRHcYd5CGNLyx
	 B6mXJvDF2xoPVoNaYwRVcmOaRcdIlfaO2JJ2DA0N6eEYZrSxu23iGwQxY5MDY+LaECCMS
	 qTF2K/5GnHhoKlUQxxVaVFHlyObZHwroN2LvBYpNlSXZQPOThTwS+rPnm4Yfj9/JNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8w8gQ9e;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A07606A33B
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 02:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A07606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8w8gQ9e
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b503e2a87bso3096687b3.3
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 18:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696091; x=1797300891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LeuDlqUSOxgZwz+XK4AK4VeVvqMgCEUWqjBc2zF5q6o=;
        b=e8w8gQ9eCSyo/bcEWGZIqtGxfeIMtwEwSRSjj5UCir/p8w7rfAmmwy6h/R9HOYoHkB
         V6iMQRRNuVtILxuIKLIdrerbWuIvoiL8kt9dzEa/6CJqhwEyy9iqStLAJCi3fsTAnscc
         4BpJ4NiqNLtGDZZu7XhfDEAehPWhYQykC2P2iN1VjTrXAvUXsvCBnhZIhqb3KZf62XVI
         aZcN52z4v0CkVx5x0ERL55kmjcfErfq7htYotYntEpXadoaEr0EOisj8P5SOk9klr+3x
         ui6Pc8oQn06JxJiEbCxSXzSUYexhcrxY4MS74r/P71V/7lIAjAJVHBgwJcoM24Ee9bNL
         m6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696091; x=1797300891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LeuDlqUSOxgZwz+XK4AK4VeVvqMgCEUWqjBc2zF5q6o=;
        b=Ucffsdgq2wtXrnxvldxaNtXpyBJ5xxCayleYtSdj9Y+oQuXaMWwy7VF39sQB509Crc
         QXMDpt7BgZUCKfezVPA+beivdV0kcZruon9vkgfr7ev48Y+xyY9qGFoN9Nx6OLFnQ5Th
         D0mxLykdklLrsmWUOhfWtt4rze8x4zQUsIkuTkZyOd80x9mMHq88FkW/Wv7xhe4yrtwS
         HLfvgRwn3unM5p7/SHKRAu1aocKcedo+ENGTle0Euhae6bSwPz6ZKgxMD2InbBEOazI2
         aVMU60Nm5jHd7eVSQJtYv6mJG1DhSMcijDzQlJwqFb3HHs0QTRdSt/uJrTovepkqwzec
         sN3Q==
X-Gm-Message-State: AB4q+uEEyYxTjvJoSGbnl//4Fqvduyacqq/w2kXBZ+D8EbR2Y5nFC6EV
	tDg03eKB66lGXQBUSj8T02YenlG7yp2dt7biOqF9WDcTlZ6pLjABfEcdDqnjV0uG
X-Gm-Gg: AZFdTZe0/Rvm48XcB3DYyWRYucX3Q+4SGvhJie4quamH0kTgo4Ti7MGP+6FK+SOfXhv
	daHhgYGODyE9Y1v3poz+WFrVVUpdp+ZKOesL/6a2Ppm11Hp5gmkPW0Ik+0VQMBFTZG1rbVszCP/
	jQVDwZ7sZfKjkaNFbvOVU3mk1jaA2xt16YVOnBmbG4IpXSrbl2EtonVo3mqfB/NarQjlX4jIrXv
	Nlt2rD1jrtJAs6vGgF/o7BRCox1uO1wWakN16iM1nGCrWrZqxNN7FjTzMBtC5hvQyf2pDpB+C+w
	/FPT9Zh34RdY3XOIl8l4sykbPCro1E00CuSwaBNOeP5jvx+goektnJCQKxiRB/dX3/DVKd/PJpP
	Cdz1Qti1+kLvUL/xfbtVbUQSS28HI74yThZsZUI9lc+tSWaTNcH+7OKDqjAzXPZ1NdigaCxFQZp
	rFWoxTZCaEfNYDHLUFsG2GA+e1is/3cvvkRfPbP9kG4eGYgLEoLID4PiKTyzQk/RfvaW80J6Yh7
	VMZKJYKaxjzsmTNYCYfzUDsBAO6gJuLEZKhzHid1jJQYsNMwjJ7edXiIZ8Da0fTiYNtWoIZtDqx
	eUdTWSxZFR3BYjVbSzcf8M/7MB5fztOz24jE6R3QocfBwTdMFqI2DwzGpQ5KLcydCSL0Jsiq4Up
	0Wy1N2BD/VKe/nu0nySNhfvp1/f7C2K6e43NF615lJA==
X-Received: by 2002:a05:690c:3512:b0:8b5:ef1a:93b5 with SMTP id 00721157ae682-8b660662908mr59537567b3.13.1796696090541;
        Mon, 07 Dec 2026 18:14:50 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10441sm55103647b3.42.2026.12.07.18.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:49 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 07 Dec 2026 21:14:44 -0500
Subject: [PATCH v2 2/3] alpha: Use rpcc when WTINT is configured but not
 implemented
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
Message-Id: <20261207-alpha-rpcc-smp-v2-2-12c3c524cf34@gmail.com>
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4868; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=6VfdPEtwovy3GfxHHhx7ERvpQarM9h5LRqDTHW/8UN4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4S12tS8XMO/vJaa/+5Uv5530EoWq7bzXT2FnzfZT
 U1tFc/r+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGsiWBkZblRPe+N6TX
 eX0t2ZRrfmnT7+1/TepTfP5UOPKM4//OGj2m9Ghil2t1//WbHi8g4Gz56dKyy1vrO72ii9v1gyi
 0Mg+L+zPAMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

With CONFIG_ALPHA_WTINT, which most SMP configurations enable, the
rpcc clocksource is compiled out: CALL_PAL WTINT may slow or stop the
cycle counter while the CPU waits for an interrupt. But not every PALcode
implements WTINT. Where it does not, the call raises an OPCDEC fault
and handle_entIF() patches it into a no-op, so the counter keeps running
and the kernel is left on the jiffies clocksource for no reason.

The Tru64 PALcode in the Marvel (ES47, GS1280) firmware is one of
these: its WTINT entry is the same stub as its unassigned CALL_PAL
functions, and on an ES47 the call traps.

Always build the rpcc clocksource and record in handle_entIF() that WTINT
had to be emulated. Register the clocksource from a device_initcall()
instead of time_init(), which runs with interrupts disabled, and before
that call WTINT once with interrupts enabled: where it is implemented
it returns at the next interrupt, and where it is not, the emulation
says so.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/kernel/proto.h |  1 +
 arch/alpha/kernel/time.c  | 40 ++++++++++++++++++++++++++++++++--------
 arch/alpha/kernel/traps.c |  4 ++++
 3 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/arch/alpha/kernel/proto.h b/arch/alpha/kernel/proto.h
index dc4ae0e0ed05..28150670bb83 100644
--- a/arch/alpha/kernel/proto.h
+++ b/arch/alpha/kernel/proto.h
@@ -189,6 +189,7 @@ extern void do_entDbg(struct pt_regs *);
 struct allregs;
 extern void do_entUna(void *, unsigned long, unsigned long, struct allregs *);
 extern void do_entUnaUser(void __user *, unsigned long, unsigned long, struct pt_regs *);
+extern bool alpha_wtint_missing;
 
 /* irq_alpha.c */
 extern void notrace lockdep_on_restore(unsigned long ps, unsigned long ip);
diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
index 4d01c392ab14..7a5aa0ce5ac5 100644
--- a/arch/alpha/kernel/time.c
+++ b/arch/alpha/kernel/time.c
@@ -246,7 +246,6 @@ common_init_rtc(void)
 }
 
 
-#ifndef CONFIG_ALPHA_WTINT
 /*
  * The RPCC as a clocksource primitive.
  *
@@ -258,7 +257,7 @@ common_init_rtc(void)
  *
  * When using the WTINT PALcall, the RPCC may shift to a lower frequency,
  * or stop altogether, while waiting for the interrupt.  Therefore we cannot
- * use this method when WTINT is in use.
+ * use this method when the PALcode implements WTINT.
  */
 
 static u64 read_rpcc(struct clocksource *cs)
@@ -273,7 +272,8 @@ static struct clocksource clocksource_rpcc = {
 	.mask                   = CLOCKSOURCE_MASK(32),
 	.flags                  = CLOCK_SOURCE_IS_CONTINUOUS
 };
-#endif /* ALPHA_WTINT */
+
+static unsigned long rpcc_freq __initdata;
 
 
 /* Validate a computed cycle counter result against the known bounds for
@@ -434,17 +434,41 @@ time_init(void)
 		       "and unable to estimate a proper value!\n");
 	}
 
-	/* See above for restrictions on using clocksource_rpcc.  */
-#ifndef CONFIG_ALPHA_WTINT
-	if (hwrpb->nr_processors == 1)
-		clocksource_register_hz(&clocksource_rpcc, cycle_freq);
-#endif
+	/* Registered by init_rpcc_clocksource().  */
+	rpcc_freq = cycle_freq;
 
 	/* Startup the timer source. */
 	alpha_mv.init_rtc();
 	init_rtc_clockevent();
 }
 
+/*
+ * Registered from an initcall rather than time_init(), which runs with
+ * interrupts disabled, too early to probe for WTINT.
+ */
+static int __init init_rpcc_clocksource(void)
+{
+	/* QEMU uses qemu_cs; time_init() leaves rpcc_freq unset.  */
+	if (alpha_using_qemu)
+		return 0;
+
+	/* See above for restrictions on using clocksource_rpcc.  */
+	if (hwrpb->nr_processors != 1)
+		return 0;
+
+	if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
+		/* Returns at the next interrupt, or traps if unimplemented. */
+		wtint(0);
+		if (!alpha_wtint_missing)
+			return 0;
+	}
+
+	clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
+
+	return 0;
+}
+device_initcall(init_rpcc_clocksource);
+
 /* Initialize the clock_event_device for secondary cpus.  */
 #ifdef CONFIG_SMP
 void __init
diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
index e2d37585cf1d..fbf2784b680d 100644
--- a/arch/alpha/kernel/traps.c
+++ b/arch/alpha/kernel/traps.c
@@ -218,6 +218,9 @@ do_entArith(unsigned long summary, unsigned long write_mask,
 /* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. */
 #define WTINT_EMULATED	0x47e01400	/* mov 0,$0 */
 
+/* Set once handle_entIF() has had to emulate CALL_PAL WTINT. */
+bool alpha_wtint_missing;
+
 static void
 handle_entIF(unsigned long type, struct pt_regs *regs)
 {
@@ -250,6 +253,7 @@ handle_entIF(unsigned long type, struct pt_regs *regs)
 					WRITE_ONCE(*pinsn, WTINT_EMULATED);
 				imb();
 				regs->r0 = 0;
+				alpha_wtint_missing = true;
 				return;
 			}
 		}

-- 
2.56.1

