Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721188;
	b=jEwPgdsopo8A5xghnrfS6jlQoMSPP1rUTRj6i0l5EjGn4fTvejb6opPweJdcqeQaPozj
	 iqe938VZdV+hMWo0aMPQEMcXWNxn9VWOZ+fWxktop2xzeUJZXPSZwqC6ZARBj7l3YSJ+7
	 4/s3FCtzaoHYAtbTXgnKXmhD6j2+lJk6TdrSenrnMvP6/Jv0zg/3XxUVKTaFgBiQgO2P4
	 O/DtEaII70DjAN4zqX8+Bj5tLZOxcwDdfAywibFj9Mfs9J3xKHVEWfPITgQK5fJH/FgB9
	 Sba1Ih9/GUQWyp8HgwkL5ekrTMEqZ4/sGeUXShag058/vLFCKsZkZLNw6UZBUHe5v2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
	b=yjnpkEilIvuqiDIksg7s55J+j/yZk5iFN7a+y+6yARn0VSR5HsUSQ68q80udexFgp9N0
	 GUU/FkkSXXknH9mCm91x6gHFHgGz36N3GY2DJTKvt6f/DRzZhGj3MfsYgRuzPZfSXI7IM
	 NjJy4pn+MoFLCgTgmLmDUv60oXdW1gLWEHQ6v+7V4uDmCcudMP75fG1aQ3tu/YPyFq+cB
	 3b6CDa8KahVmfpQi6ltW8jg/KO2bmk24Gh2q+0xFOKTEudGBZ+FFp+A0CIRiD9WuzMdpN
	 ZpDbZy9O817VUEN//d9yZUoQYu7n/q2q0vF32FJqkQTpuHMGoElsDM/b6S3HwIhY2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPXme9+d;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2979E606A6A1
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2979E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPXme9+d
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5552e47aa3so1065003066b.3
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721186; x=1799325986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
        b=qPXme9+deBZ7WSPGAvRcCHZjBFaxxQ//I5UEeQP8T3NTAPK8D87bSoOnXRlibOkQzb
         L9NvLR3wQMQtthdgMlls+At0fEnsniD2VBPvykvjjc/1uQxXicypnpV+dOsSwxKgPvg4
         WA33NRzxNzJeEoxaWb0clz1ZV1NZgjcBiSHMQKsfDO0mXFDoK7P/mqKk79Z8Qhs9QeA0
         OJIP8eXmJVytli9eGMuB1RWAC4yROrP6lo5M//rLv9Yv1EV+GV+luwwcDfe+xp6FtrfY
         kLyKze5CVlUIUwjegGR/MjENK3KmjoCqQ+5owsyV+vayJSAuE3A85gfaGr7p3PF6Vpjp
         CynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721186; x=1799325986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
        b=r6HlMwbnSrFw69nw4D98OV5LprGxSoM0raDMsV0vBSq1c4zwiCeDuNMVol0qw9sIff
         zPpRX5+FkQ9MABUqUxB+QKybNujeRg8vQ/VbO6ASYmGQt18kpvyj0BW+9tHbZVRgviJf
         MWVz9dlgGpi0hHBcoyTVmjJbpF2TPwe7BnGClFzhvjVqyp1krmzmyIbT6lpvrEiQXhXZ
         4oTBcyIIsOA0hzd5/HMgWT6rq3LmkYHu+lfmS/vNnkgedSEBjfWeafHQnHNV10Pr1zlS
         sbHsCSi5jBuBKSVz47U26P/KySFRqaO5HiNUPM5Oxo+AQvbC/eN6BDL2HUHmsKXsAI3a
         E65g==
X-Forwarded-Encrypted: i=1; AL+hErFu1qlKyjw5R3Z9IdRh8PUCklsBkbZLB9rIwYbMuPDTCOaw+sovw3k/RB+PsbKMQYrU36Hgc6TgGB4phg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFu3fl7NPkyFzjMUgHfRjVsspH/gd+kLTb67ZNazuT6W/6LFb+O
	vC2wZhVj6JyvBL9TtbdwWRT7fua1fA+3fBxx4JHcSSNlXOXP3+sMw2o6QT25//tY
X-Gm-Gg: AZFdTZeauAcKuJyabquE7qDRNH4BrsZer8JN5YODf/GROIRpY6jrD5LGKi2ke+TRdDz
	BgPJ7shxxyVUrtW2CdJHl2+Mxo+58ff1fSFfiToa+cDAJzp8E8r+1w1a8GqFpoTjPrAPLA5fd4l
	snJeuy+8/y9qsZK9Xh7d4eZLL8HZko+CqqHfaFr08vQLGWBgeNgt1bC+awyUzvBg9LauC9EUwdH
	JUasCjmECAtCk3YT+imivg0UrEa+qTYBN1GT84CEu/wW5RPy8jlFn0CzIc964i5/O+/hxuWB03p
	NBv8Tjoxw1rqZo88dHaQW9ZnIdQNb2WjOcR3ztWdIKP/QRo0B6w87GgnLy4kNX6+XTVR1PGHchr
	cLTe5P56C/7+x43xy0LKTY5uFdoC84/cXbolrEGpzkCiEmRlUb4pmhlgaRWQohaqgFHJ/UypYI9
	NKq4dM5xz91dRsuCsXPxcyG9JokN+pglwSMIbAsDtByCbcU58qvEvp4XNCHp3y/xZM0z9nwHPiZ
	VNh+VitdMgWThpdcqm45eh6HSMXbeUvQ1YGuVRZdIcQbA9BzgPTfyMe/7BUkeEHAQOWpySq5AGw
	oI5IyCu4zkXVLtL/RUeZEYJ8+FJ9b8MH2P/XUKgxaFZInZUdEyLlghp+e8VOCKV6IK2lH5wIVHY
	sTw8Q8Mk2/VXhEI3JnMeMz0BV1SPa7V40VUfPwg==
X-Received: by 2002:a17:906:4788:b0:c50:521f:13de with SMTP id a640c23a62f3a-c59ea82a2a3mr1958861066b.35.1798721186488;
        Thu, 31 Dec 2026 04:46:26 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:25 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 4/8] alpha: issue write hints earlier in the EV6 fill loops
Date: Thu, 31 Dec 2026 13:45:26 +0100
Message-ID: <20261231124614.1639465-5-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The EV6 fill loops prepare the next wh64 address two cache lines
beyond the current store. The hint issues one iteration later, so
it leads the stores by one line. Increase that lead to three lines
for memset, __memset16 and __constant_c_memset, the same lead that
ev6-clear_page.S uses.

wh64 leaves its whole 64-byte block UNPREDICTABLE (Alpha Architecture
Reference Manual, 4.11.11), so only hint a line that the loop will
overwrite completely. Use lda to compute the address four lines from
the current pointer. Require 40 quadwords, including the eight in the
target line, before selecting it. Otherwise keep hinting the next
iteration's own line. Keep the initial hint and the existing loop
layout. Only two instructions per entry point change.

To check the limit, the fill tests were also run under QEMU with each
wh64 replaced by stores that trash the hinted line. They pass, and
fail if the limit is lowered to 39 quadwords.

On an AlphaServer ES40 (EV67), the kernel routines in a userspace
harness took about 34% less time for aligned 4 KiB streaming fills
on each of two CPUs. Across four fill patterns and five offsets,
median time fell 23% at 1 KiB and 35% at 8 KiB. Hot buffer medians
were essentially unchanged.

There is a trade-off for medium streaming fills. Median time rose
2% at 384 bytes and 7% at 448 bytes. Choosing the distance by size
avoided that slowdown but cost about 3% on hot 128-640 byte fills.

OpenAI Codex assisted with the patch, testing and analysis.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-memset.S | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/arch/alpha/lib/ev6-memset.S b/arch/alpha/lib/ev6-memset.S
index 89d7809da4cc..2e784a4673c8 100644
--- a/arch/alpha/lib/ev6-memset.S
+++ b/arch/alpha/lib/ev6-memset.S
@@ -28,6 +28,14 @@
  * is worth it.
  */
 #include <linux/export.h>
+
+/*
+ * Computed one iteration early, so the hint leads the stores by 192 bytes.
+ * wh64 may trash the line, so all of it must be inside the fill.
+ */
+#define WH64_OFFSET	256
+#define WH64_QUADS	((WH64_OFFSET + 64) / 8)
+
 	.set noat
 	.set noreorder
 .text
@@ -151,19 +159,15 @@ $bigalign_b:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64_b:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
@@ -329,19 +333,15 @@ $bigalign:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
@@ -517,19 +517,15 @@ $bigalign_w:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64_w:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
