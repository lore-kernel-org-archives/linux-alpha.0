Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721187;
	b=bfoqbx4X6ol9rBBgZm4P2SmiizEXfYslw4fQoN9z9thRagpdq5zRuRltIZBejAeUd9Vn
	 A+djmA3KVXpkEuumBM4IovlcS1LwAkY6CdLERQiHUD0/LdQFxRiQr2jmfxyxC95Eopdfr
	 L8S6A4HLxJp95iWtLVC1bgmMm0WuVSVZnTq+WskH6aTbnjmRhlPWipS37RowXpHi+Er32
	 fYX3NLv83aPQ1/rJyumQGbmuM0tF8gtSEMbzvs4T5/FHGzKITK7MD5g+vX3gWYnZK50FL
	 0clbLMYqiebcFiaqXfQbXhKPZj9Q9A5/hVvArElzDYtTxgIDT+DRYzKUV2OEX+R/jWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gTml5Nws0d5Ia5uPSRZgdF2EdnAymUYsB7mLuMdQSm8=;
	b=chN1z7SHYZs31JeXDvBjfG81Dwyta2+uEltn/sM9cMiH88RCjyXLL+ybFgEM+fVGQ6V9
	 +EM/nugqE5oEHUZekEeaFSqGGUrZucIsc2C1lYwV2NTNGiK9jGGz7cibOJCgF2drTz5Ff
	 AuVpcL76GNCti7DWPtXngpN/sTANHxOO4YQGgbD1ev+H6NG47NvrBHfBFpTQ+B9yvfKJV
	 STxH6BbbRx94UxtsgXDcHFd1YOsD7wPl/mhl62LUKXkU4vVMUr8hPNqspZxZKOFv8ZRgW
	 j6oBr3xb+G4bNHvyHD8sktBprYFO15Ut4JVQAmW+XUg6Mimz31R+DqTM6Yjn+YBX1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ubg4Rswf;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283CC606A696
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283CC606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ubg4Rswf
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so5940142a12.0
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721185; x=1799325985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTml5Nws0d5Ia5uPSRZgdF2EdnAymUYsB7mLuMdQSm8=;
        b=Ubg4RswfWRnc8XzjNwbVFx1coOVj40RhATREHOZgBYWxMm7hHzx3HIZQI/GGjxsc9V
         6GibYTenbFWVixXruLZ1SIdcHOthkOF0+xI5OZ/21eS2gp5fZtjoaU7jG1xaZnmoE5zM
         UJE1SakM9ZdwDfUf2r/XEAm4ef4s1Xi7TiQDkU8HsLW/zspD+Q7peyscHVhCyamJFitI
         62hj3HJ45VDHrRwWVRgpiK0lOB3hfFXv173oLSauICNC62pXyRTqsUbk4GtLJ5ipXvHw
         AEtrSVNdJtq9lqwy0i+zR3Jdo31SrewWRB5+UKjCKJ25Le+p8KIbsMRm7ILge8sIeEwb
         0WqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721185; x=1799325985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gTml5Nws0d5Ia5uPSRZgdF2EdnAymUYsB7mLuMdQSm8=;
        b=Sn0z8zHejXd3V8bknuDrzii3b06RWMNhGXmerJNCV8jYiEClkt6ThXfRLi1UN+GY3r
         l+oS1RgUDJZllindBDU/j3pnNaqbiQS9LD9tyT3mGNJLUH2Mfrqgagm2IFLc9z8LltsC
         NaSEoTRPF2V9K4XloUpavn9lT9sNs7MqaGZ1GZtS/2jC/EJnI8iHUNa0dB7YOLRfjHCN
         Tlxn7E4gpc/BU5/P+C5F8KTeH9mXwU85jCCaGtInv3PIwIfC1amrtIXk1j/Tl+R3gqZ/
         +aBZbl8xlu1tlsvD+Xibk2ghAzcT0IQjJswGT1ncVuKyK9+KOA8EwkCiEmBWQ5h6NS4A
         ZGkw==
X-Forwarded-Encrypted: i=1; AL+hErElrcFM0z4zuYBh1oUxe399dCeu5q03mJy47gxWCtCUA09eLeDJRzaYTLdo10NDx5aCEkOsQvnsmAeu+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOerVNX+vmgBseUJB6rfCuqRGOD8v93k0RfGn5eaGeo4MQzsjb
	0uTmTuHhB3TKaUYw9ZLjkL0JWZRlgp/drZSPFXonsZyNHjqWmsSesMOa
X-Gm-Gg: AZFdTZeH23TDoKyHnUvh09SjS0UMsykMrEyrSm+YGvxSmpjll4JzIVlIwCKBhqh9AvG
	y+IH2I+odR+eCNiKxEq05m9mU2REA3A3ZWCkThAkgqqj+eFAixp3ceDegkw35l9Z+594AtSgiJn
	hW3NBU4qY2FZegvKSQqwzu8FnJtgk5vOJqoOfOC8j8HzNFV/FTdHjvefRkYfXjkg/OR67Aep0bm
	ss5FFx1fG93p0/L5zUULn7xTH7JD9lClgl1wJEMHn4P4TFeESeNAZaadaZtqt4n4TZZykF22aOV
	zT6M8Hgp/eWBSErF8lHtHshaXuR31ZsEebSra/QV0x9S/jr8tisJ1fnbM9glx58Njh9XdxAebJe
	EvXV8liBN4I7wa2o4Cu5tIARTyMFjBUl50M5+43B7V84tr9zwcqkC7W7Dx4kOB+ufAPsulN68Ep
	7ZOnW27JKmS13O9r/EXQzSl3d3NjnNmJ4uZElbPbStofhrCGlppdUI7gMS9MJVDyeFD+heMcVgR
	90JMonobi3VqYjMuE+J4zrVjZdk6LwNimggj0yXnuyGuoDDMyHPMV2sIu+wt5mTHp5xuQC/ntZJ
	X/bR/lCeHBMe8UCZ0JZGk/57i9ogQyWRfy/fqqrM8BuCO69TXeAgDQc8vBMFjDqUC+RsSTFQtwd
	XWBzrtRpz/kyBAeGwlhu61hbi8ehLHIRsik8imw==
X-Received: by 2002:a17:907:2d08:b0:c4c:c997:8711 with SMTP id a640c23a62f3a-c59ea931b0emr1715373166b.38.1798721185251;
        Thu, 31 Dec 2026 04:46:25 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:24 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 3/8] alpha: copy differently aligned memmove() overlaps a quadword at a time
Date: Thu, 31 Dec 2026 13:45:25 +0100
Message-ID: <20261231124614.1639465-4-linmag7@gmail.com>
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

When the source and destination overlap but differ in alignment,
memmove() copies each byte with a quadword read-modify-write.
Moving a buffer by one byte is particularly expensive.

For moves of at least eight bytes, align the destination and combine
adjacent source quadwords with extql and extqh. Carry one source
quadword across iterations so each subsequent store needs one new
load. Walk backwards when the destination follows the source.

Handle each partial destination quadword with a masked store. Use
the first or last eight bytes of the source for these edges. At the
trailing edge, bytes that an earlier store may have changed are
discarded by the insert. Keep the existing byte loops for shorter
moves and preserve the layout of the co-aligned loops.

In a userspace benchmark of the kernel routines, a 64-byte move with
a one-byte displacement gave these median speedups over the old code
across eight alignments and two CPUs per system.

                          dst = src - 1    dst = src + 1
  AlphaServer ES40 (EV67)        9.96x            8.41x
  AlphaServer 4000 (EV56)        9.00x            9.98x

The text grows by 288 bytes. All 213,394 correctness checks in the
harness passed on both systems. The three memmove KUnit tests passed
on DP264 and GENERIC kernels under QEMU, both UP and SMP.

OpenAI Codex assisted with the implementation, tests and analysis.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/memmove.S | 106 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 101 insertions(+), 5 deletions(-)

diff --git a/arch/alpha/lib/memmove.S b/arch/alpha/lib/memmove.S
index 3a27689e3390..eee06ce35a79 100644
--- a/arch/alpha/lib/memmove.S
+++ b/arch/alpha/lib/memmove.S
@@ -2,7 +2,7 @@
 /*
  * arch/alpha/lib/memmove.S
  *
- * Barely optimized memmove routine for Alpha EV5.
+ * Alpha memmove with forward and backward overlap handling.
  *
  * This is hand-massaged output from the original memcpy.c.  We defer to
  * memcpy whenever possible; the backwards copy loops are not unrolled.
@@ -83,10 +83,10 @@ $skip_aligned_word_loop_dn:
 
 	.align 4
 $misaligned_dn:
-	nop
+	cmpult $18,8,$2
 	fnop
 	unop
-	beq $18,$egress
+	beq $2,$unaligned_dn
 
 $byte_loop_tail_dn:
 	ldq_u $3,-1($5)
@@ -152,10 +152,10 @@ $skip_aligned_word_loop_up:
 
 	.align 4
 $misaligned_up:
-	nop
+	cmpult $18,8,$2
 	fnop
 	unop
-	beq $18,$egress
+	beq $2,$unaligned_up
 
 $byte_loop_tail_up:
 	ldq_u $3,0($5)
@@ -179,5 +179,101 @@ $egress:
 	nop
 	nop
 
+/*
+ * Differently aligned overlap of at least eight bytes.  $3 is nonzero for
+ * a forward copy.  $16/$17 point to the start and $4/$5 to the end.
+ */
+$unaligned_up:
+	addq $16,$18,$4
+	addq $17,$18,$5
+	beq $1,$forward
+
+	/* The insert drops source bytes that earlier stores overwrote. */
+$partial_low:
+	ldq_u $1,0($17)
+	ldq_u $2,7($17)
+	ldq_u $6,0($16)
+	extql $1,$17,$1
+	extqh $2,$17,$2
+	mskql $6,$16,$6
+	bis $1,$2,$1
+	insql $1,$16,$1
+	bis $1,$6,$1
+	stq_u $1,0($16)
+	beq $3,$egress
+
+$forward:
+	negq $16,$1
+	and $1,7,$1
+	addq $16,$1,$6
+	addq $17,$1,$7
+	subq $18,$1,$18
+	lda $18,-8($18)
+	blt $18,$forward_tail
+	ldq_u $1,0($7)
+
+	/* Carry the high source quadword into the next iteration. */
+	.align 4
+$forward_loop:
+	ldq_u $2,7($7)
+	extql $1,$7,$1
+	lda $18,-8($18)
+	extqh $2,$7,$19
+	lda $7,8($7)
+	bis $1,$19,$19
+	mov $2,$1
+	stq $19,0($6)
+	lda $6,8($6)
+	bge $18,$forward_loop
+
+$forward_tail:
+	and $4,7,$1
+	bne $1,$partial_high
+	ret $31,($26),1
+
+$unaligned_dn:
+	beq $1,$backward
+
+$partial_high:
+	ldq_u $1,-8($5)
+	ldq_u $2,-1($5)
+	ldq_u $6,-1($4)
+	extql $1,$5,$1
+	extqh $2,$5,$2
+	mskqh $6,$4,$6
+	bis $1,$2,$1
+	insqh $1,$4,$1
+	bis $1,$6,$1
+	stq_u $1,-1($4)
+	bne $3,$egress
+
+$backward:
+	and $4,7,$1
+	subq $4,$1,$6
+	subq $5,$1,$7
+	subq $18,$1,$18
+	lda $18,-8($18)
+	blt $18,$backward_tail
+	ldq_u $1,-1($7)
+
+	/* Carry the low source quadword into the next iteration. */
+	.align 4
+$backward_loop:
+	ldq_u $2,-8($7)
+	extqh $1,$7,$1
+	lda $18,-8($18)
+	extql $2,$7,$19
+	lda $7,-8($7)
+	bis $1,$19,$19
+	mov $2,$1
+	stq $19,-8($6)
+	lda $6,-8($6)
+	bge $18,$backward_loop
+
+$backward_tail:
+	and $16,7,$1
+	bne $1,$partial_low
+	ret $31,($26),1
+
 	.end memmove
 	EXPORT_SYMBOL(memmove)
