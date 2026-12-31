Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721189;
	b=Pl5D5KyFGkSIdTKH1TH8V+zEFomZJxu5z1Bfh4udkuLPdmVh2zlWOTwEmxhPzgAQhm8W
	 g5Li1Pb+BeGpRZE+YNPBgg7O7z6iJypRnpZn7ICHsoMTsXUlcSRMSGytwO/WVKqISISqU
	 17PYL34GbItkhr5yhtXj8XtXzjaidT9KySyIuu2qldOuE+ath1bATCcIqlZ7Agj6ivq94
	 DBZEzBDHlH1EAplDJ29DqB2OfuOt59Pb0sNvkCl4FRZ5AMtnLKkpFhra1JvKIISLYFFKi
	 RBdFkoxAZe+vOvxMEWmaCDKYLRhrl9RvJdUXf/tTZb4DPiFU1rhoDs0M5SKo4E6lGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=31PLra2GzzsAvb8Z6YukJWKKI42J4gFOsNCL4v1z7Dg=;
	b=UV+6wju2bWgLJeZSChjtPjcvgKH2he0nATYZ0G6w7F61GK07M58BXCJi7QX93+2czmx2
	 oEBiFZgJQ4I8C5rMyj/AG7Lls1RhVLt/pAL1J5+ucazMlX40itFfRT6281WlpA0jKw82A
	 zMA/gsODzMp9arTJkoeXqSKdbW7p1A4LRWyB9UTi4PI849wkPYi3lQgCtj4A7BniK4Xjx
	 WjGIm6eN9K5Cf9glSBUq7DT6WdUBjSI/9fcmdXGB65ssRkjycQdnYle9bvcoqxLHpfvf3
	 krTV3ggn7fkNJn4YHxSD78KZn6URHJx6L3BiplYICs/ubZDxSUoRqh3GZ5ACzjqvyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMhT9FGA;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5111D606A686
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5111D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMhT9FGA
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso1122994966b.0
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721188; x=1799325988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31PLra2GzzsAvb8Z6YukJWKKI42J4gFOsNCL4v1z7Dg=;
        b=iMhT9FGAGBXVTLVauTbBMdLWaclvk7nmnsXUW9nAUJRKCsncUHWQ0hPAtYiBYQ77fN
         uuJ68a+czZKJoCO/bvEJbyE9EKPdePtOPQu7k40ELzbJ8s49mRjUlzGNv54e84SZeQdR
         OI4Uu0FG3CN6ZsCFrdlpvlFY6pibQxBY6iBP+PPrqgipto+zsPW4GsIHHTgqvrAhFLT6
         L2cXd6duNPetEsbDekCNVNLbh1x8CNup3OtqYOd284q1pZowrclJ9ZtaJNO9zxEq51Iu
         YoVbF/qGEBkedtfM3h0+swCrvz27YZDLD1hqpSN9CyGjq0JLkgM6xSY3jL8xjXZxoLay
         R+dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721188; x=1799325988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31PLra2GzzsAvb8Z6YukJWKKI42J4gFOsNCL4v1z7Dg=;
        b=dxgSbXKLHO8QSJh39C2aVX5quzwvyCPfOOdKa5N2Ew/IPAUnCsapKKY00r87WnEEmI
         B5Qf1woopqGk8Vdgq5ANv+lsNli39sTCwGZ2VrbIQYCS6R7lL7Qxa0POrdIQUFDEiFQ5
         9fJehbekx/AgqytX4WcOhDvzLL6oE9npy7m5yRSji+GxFYFASwkzUSmr5Z+dOkrLr3Z9
         t5YHsPjFN4Uw7PPvwsOazLsgsbKWVc4YFLVN6RbWJEdcwE1YLeXi4CbAonDbP0i8MHUP
         gPEywk6u3AxFiayqrwgJkHfR9B+AwiNmloNXgBJli89F8NDN3LwEh7CHvPZJujaOy6vd
         /aIA==
X-Forwarded-Encrypted: i=1; AL+hErHYo7P7DSnFOtv/Ozq1F6U18sEG4SYjHKQR2wgYZCOOKlrKk7zQ02C/9vDGP/6K0Fsp/DqV68Tb4JWqMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4GiImH4YmuHUGghIn2cY6HGp6ZT56loOkHNZ0yNkSNprzBCKk
	PyJabCaD2Z0cc/zRDGNnZ1GZaImGL85c3tzxZm7O3CHNNTTETUj7ikwq
X-Gm-Gg: AZFdTZdSxHdjbAqdmyp+5jRx7LGEPEKUikpyljr3DIYH7LWJabiwkaoErJeTh9kRHhG
	TlrXCQL4Cjcqj8H5k+E+Mp6zmUQ3+VyI6m2cVklTgAtpdXSVSDYlcovdeZUpShL4pnKFaIqglKo
	mgG8GRVA3oe/qzBjq1zfDrrJ+Ha3gwfBis1TE4vTVl32KjVGDvgHTO+TNF6thz0SldZ8KjABJ/B
	nAHlU6aIGZ2vVxKg6hiQu3oKhQV0CjfxHK0tgShKKRj9O+wFUCuZBwe3N0uKsYcGSlMV3xg/mZU
	bm5ZRACNWKE3O3dveLH0FQePagWOqzjqd1Pk188WZVbYD/ONZMOpof6VQ7At20Nl/lt0RyZlHfB
	QzcvWi7inWP6NExgxgk1vVAehnhNJEgaddftZfD2KV2iRE8N6USXxtqELY5kzDKvXw8MiYBt0nQ
	IqS1wvWinGQc2jMvbks2zwBBWUMzcPoDl8ypNvWh74ymnACc4n5+/+NtRojgvjfc+FTd0molwuY
	EM04kSawdxA+Ut3yl2TCB5aCyHzgcYOhNyQTmMW9JTyvzndSE5er2IIjWfkW6YlXvSOKPDNjm7E
	W+vPKhTxzFLUmLCTteHHbWjpx6+3w0uOzEXOBR9f3DjM1MgOs7i42g0XkBI3kJDqO5dZnthTbIZ
	LuHeg9pLob2Oj/3gHc16TK1jHxhfk73q5diR4uw==
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c59ea5fc95dmr1893026966b.1.1798721187749;
        Thu, 31 Dec 2026 04:46:27 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:27 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 5/8] alpha: avoid hinting an already cleared line in __clear_user()
Date: Thu, 31 Dec 2026 13:45:27 +0100
Message-ID: <20261231124614.1639465-6-linmag7@gmail.com>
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

The EV6 clear loop computes the address for the next iteration's
wh64. With fewer than three full lines left, it selects the
current line as the fallback. By the time the hint issues, the
loop has already zeroed that line and moved on to the next one.

WH64 can leave the contents of the entire 64-byte block
UNPREDICTABLE (Alpha Architecture Reference Manual, section
4.11.11). The loop must overwrite the line after issuing the hint.

Use the next line as the fallback, as the EV6 memset loops do.
The loop repeats only when at least two full lines remain, so the
next line is always in range when the hint issues. Compute its
address in a spare nop slot and keep the store order and exception
handling unchanged.

A user-space test on an ES40 and under QEMU replaced wh64 with
stores that clobber the hinted line. Of 6,184 quadword-aligned
clears, 4,872 failed before the change and none failed afterwards.
With real wh64 instructions, both versions passed those cases.

Claude found the problem and proposed the fix. OpenAI Codex
assisted with the patch and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-clear_user.S | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/alpha/lib/ev6-clear_user.S b/arch/alpha/lib/ev6-clear_user.S
index af776cc45f91..35f8f8b58055 100644
--- a/arch/alpha/lib/ev6-clear_user.S
+++ b/arch/alpha/lib/ev6-clear_user.S
@@ -124,10 +124,10 @@ $bigalign:
  * staggered fashion, we can still do this loop in 5 fetches
  * The worse case will be doing two extra quads in some future execution,
  * in the event of an interrupted clear.
- * Assumes the wh64 needs to be for 2 trips through the loop in the future
- * The wh64 is issued on for the starting destination address for trip +2
- * through the loop, and if there are less than two trips left, the target
- * address will be for the current trip.
+ *
+ * The next iteration issues the hint computed here.  Hint two lines
+ * ahead if both remain to be cleared, otherwise hint the next line.
+ * Never hint a line we have already cleared.
  */
 	nop			# E :
 	nop			# E :
@@ -146,7 +146,7 @@ $do_wh64:
 	EX( stq_u $31, 16($16) )	# L :
 	subq	$0, 16, $0	# E : U L L U
 
-	nop			# E :
+	addq	$16, 64, $6	# E : Fallback address for next wh64
 	EX( stq_u $31, 24($16) )	# L :
 	EX( stq_u $31, 32($16) )	# L :
 	subq	$0, 168, $5	# E : U L L U : two trips through the loop left?
@@ -155,7 +155,7 @@ $do_wh64:
 	subq	$0, 16, $0	# E :
 	EX( stq_u $31, 40($16) )	# L :
 	EX( stq_u $31, 48($16) )	# L :
-	cmovlt	$5, $16, $3	# E : U L L U : Latency 2, extra mapping cycle
+	cmovlt	$5, $6, $3	# E : U L L U : Latency 2, extra mapping cycle
 
 	subq	$1, 8, $1	# E :
 	subq	$0, 16, $0	# E :
