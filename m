Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696090;
	b=4yhscnZqt02j9/GIXPu2JRK5hi6PqBe36zdv6Kzr59jEnuLQE1QSuB4MtX7HI87cnYiU
	 VO1GPJ1SliVaR7m7hNUvxvNFqJde0T9jacohu3hEm/DMRgx5UymOh/+KpdylY5d7QwQ/r
	 CiMicJq2amBKvJi8673wJ9CCQzHPBoWKTqep6XZvMuwDepiniZphXjArtAgjhqwQ9Fyit
	 O+YT6ZtFiRsoFPcO01ebB16V88nIaXzORgJUbxJ7LncVR/lk3kevRDCLzgnKUl9IQ7cFM
	 sCs5R3VnVmkgFNJ6pHSZ9gDz+18CzJM0VVB+d3uFk565m5dsZKsr2QqLQ6f5RW+N3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bkgEt+9fyflawAJhyHamqFiXVJF8adzTWtseB1IvFks=;
	b=RcrVei8ceWpsIKGXcenLG3jgnw+enlHEZkOfK5nUw09cF5NDcCm7E5Q5C1/Oo4gIOj4C
	 WGa7RhssTah5B2e0zn/qUIUNmijUAC9M0hWxJpwITT6gL5mkPXnAzbQGyAI/Cm9mQur8z
	 YUeI0r8OcSEorJMW8e8WKYyCeVRDtih4JFJhqi2X1vsGnpbgvFVSHYfYjh5SU4j9gJj/D
	 rDJW4bUsS7C0MKvg+5Ewj6cHM/aWQGgF9cr/14+ypsqWyhj5/3tyeQ4s7Uik7+MXOcUEC
	 dlIi88WYPBK+A2BV5ztCVq2brKJgVgldt8NelEll7jii+AFwbsOEgrzMv82iVtXdklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOiNYR5Z;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3218C606A334
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 02:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3218C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOiNYR5Z
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b503e2a87bso3096547b3.3
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 18:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696089; x=1797300889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkgEt+9fyflawAJhyHamqFiXVJF8adzTWtseB1IvFks=;
        b=YOiNYR5ZcJMFQ/Z/FHGfQm2DHecdao1cqyc/ZtrvFgzItlGeJOIqXOWuotq+6bIn1i
         Kt6rpWSs/aH6AB6x9P0kGTHzt6G1aHy+rkuzLYyXH+rBSujcHaJnjAESF8motHpfL0HU
         V4aMZ86nQe3nap8gtIzUkOrsD/odLJv17oEvVgh9n+JqQtH/IMF3C1vonVX2SsCmAFev
         apwnm74f2rfiuvG/eHwexxUUf7TaKuOTyDnDJKISglB1agUG4SoJkQW/5OZHi/2t4JMO
         4SoorNcEeZBAZxwnvZ+rZ7OUUI8/rnkfAKAQXOAbtwmcgt6qqo3Z7rpyihRr5amIDgP7
         GIMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696089; x=1797300889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkgEt+9fyflawAJhyHamqFiXVJF8adzTWtseB1IvFks=;
        b=rPS7zfRFVwEUVKD457gmAd0RF7mJld9PeAzVrqklatA/De+TKu4b6sS0wkg4yLyZMc
         2A5KX6FdToW3y1MVomLgzaj+7lQ+Nl61c/RcNXiGmV7Kw1T2XGGG8aT/FNrty3gnUEaF
         yL5DSG0Miz8SPYknZtth0c1OMSx9+wMCxe7KJfY4cyD2trklLcG43XZC3XWmcgkJEPRJ
         EIGLr5Tb2rltgBL/u/7Jon52Do0Ck9rLNrZW44utcBepj0TPyHrcUisg/1FWyNF3mc5T
         kNKdGMD9Kd9+3DZZnIMtFWE+T1pgiF3DLOMRv9akFvLFgBuYJ6Igt+I09DzEZdxDi5oS
         PQBA==
X-Gm-Message-State: AB4q+uESNEpReIWpRrUg9rKeW9G2jlEZ8eU1Fx9E3i9Tt2fftPz0rjd4
	QF+f0zKuEweQmcGQyx65ipl4YwuDi1A4fd7jm+l0lWSFIDixmr2FDqQU47X6wuFD
X-Gm-Gg: AZFdTZcATEwqWtKPBy+KrTc9D5Rj/kM1C/8x4nzHudbfuBQ964BZMBDnecoYEXbNapX
	wWzRiaeazxxZ03Vq/ViPAabcBm+Lo7w7qrMJXwLXtZnxEdEU9+dleJKbuFGb+PMWp4TWwrx3Ive
	c1M0tfl47BygYJHcMBTaCRPIw+pL92ncgGMaBPwUJ09tqdmLd0Vl89buqsnPkp9yToBcduxz6DK
	rWUICMZicU2793mFbSzxWaIQz0rRk0QXGquTXG2f2M2WCgtzquDR/vR00UnzKQahxngnN+tVKn0
	B2BTLfV02xNu1UzGMTd0r9NvI9/jfG2uUTc3BWqdPPOazmfjJnY/casR5DMIl/aTFKo/hwLYFqB
	RfAAhPQHZ7GMBRvkyEMzjN3O8rEf+k83SoCNenuj41xO0eMcyQURc7wDHAaAyxIIn21o22XlAKa
	LSMPuoyzvacaKs4veODd45HPc/u6sZ3inkJnln2x+YEDXyi0XdJmiKXgcD+1NRlBrkc9fuSWHhl
	WuslrnOqzM9tbtcRZKXVpFIMvR2SXo7CYyXhN8OdxLblug5U6Cl4+IgrD3tUxSFiYNHm9DqoCd4
	JiwIxsJ/hWWFxEXOFiklAODoJouCNqUUKPcAr3ImpwVkqHhNrqFPdgpE1LiuVAo8BG1wuj6to0E
	XzSdghkmDbnpjaRl3IoSMhR5+aNLZxyYATChxxrXweQ==
X-Received: by 2002:a05:690c:740a:b0:8b0:acc6:8e5c with SMTP id 00721157ae682-8b659dcd00dmr62212707b3.9.1796696089109;
        Mon, 07 Dec 2026 18:14:49 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db504esm55161847b3.30.2026.12.07.18.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:47 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 07 Dec 2026 21:14:43 -0500
Subject: [PATCH v2 1/3] alpha: Do not oops on WTINT that another CPU has
 emulated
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
Message-Id: <20261207-alpha-rpcc-smp-v2-1-12c3c524cf34@gmail.com>
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1943; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0KnsMtv3IOpFTxUGjOmxJ2R79wbKoZbjVV2y1O+F4M0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4QDudVavwZe52L8MOHSgvdf7wg4qguVzi806ooT/
 hl0VOJDx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzjEcvIsG3L9ITpb4
 v43l1qMjr+UmjnvZsWNY9zKlT+7Hl3v22BxDRGhkX7Q8qnLbxVLhR26nNJrOYlxpu8jiuvPF671
 ITbw4RxHjcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Where the PALcode does not implement CALL_PAL WTINT, the instruction
fault handler overwrites the call with a no-op and executes an IMB. IMB
flushes only the local CPU's instruction cache. Another CPU that already
holds the old instruction in its Icache, or that faults on it at the
same time, still executes the CALL_PAL and takes the fault. The handler
then finds the no-op where it expects the CALL_PAL and calls
die_if_kernel().

Accept the no-op as well: the call has been emulated already, so return
as for the first fault, and IMB to drop this CPU's stale copy.

Fixes: 7f3bbb82e0c3 ("alpha: Primitive support for CPU power down.")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/kernel/traps.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
index a4209bca3806..e2d37585cf1d 100644
--- a/arch/alpha/kernel/traps.c
+++ b/arch/alpha/kernel/traps.c
@@ -215,6 +215,9 @@ do_entArith(unsigned long summary, unsigned long write_mask,
 	irqentry_exit(regs, state);
 }
 
+/* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. */
+#define WTINT_EMULATED	0x47e01400	/* mov 0,$0 */
+
 static void
 handle_entIF(unsigned long type, struct pt_regs *regs)
 {
@@ -235,8 +238,16 @@ handle_entIF(unsigned long type, struct pt_regs *regs)
 			   the insn.  */
 			unsigned int *pinsn
 			  = (unsigned int *) regs->pc - 1;
-			if (*pinsn == PAL_wtint) {
-				*pinsn = 0x47e01400; /* mov 0,$0 */
+			unsigned int insn = READ_ONCE(*pinsn);
+
+			/*
+			 * Another CPU may have overwritten it already, after
+			 * this one fetched the CALL_PAL: its IMB flushed only
+			 * its own Icache.
+			 */
+			if (insn == PAL_wtint || insn == WTINT_EMULATED) {
+				if (insn == PAL_wtint)
+					WRITE_ONCE(*pinsn, WTINT_EMULATED);
 				imb();
 				regs->r0 = 0;
 				return;

-- 
2.56.1

