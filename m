Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721193;
	b=J5OFR29QTfuf3iUsm6fogq3FSN1OWcfYDuRmFPZ+XiiaQpktUXYAUYuUDT29AUjZz6xO
	 RiPfDjgm5H8TsExDGH2K6OjhQw4UsGCZpvMl3xMmsTq/2gYD7BJbVJrJNWJ9g9gq1pi7h
	 LT8qGC38T10hvyD82QdW4+3zQVSpuMNdpEs3p/lD8aPVzcmge56N78oDdwQbMb6aQQnpW
	 bPOdfeFfAsdzpZ/oUJ78Z1DoPchbtr3U3iT61IxTztI2J2WbND9UlEZ5WCAwtGyRPjp/s
	 MojtH2QNoNhRg7dozMS/C1TSfj4VqXf1LmSo/0uSmTm6vIsRiftRqoHnkvgIAJC9X9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
	b=EmEgNq+vPe7aatV9Qk87iUr4pgJ+Z6xEFROR+qs3mwpsMF/behZ37x5wQQao0ZSauwiX
	 zu6bHq/1+f3YcE5Vgf2qToQaONCoVP7AiYHJHI2CJ9JLXBPpLQz4Uj9eZ3895DBX3qEYn
	 wnsNt06MrkHTWfAa9IKKeS2/K7il2nmB6EOOs98wyclj34Vhun1rPN9zGLL9bAqAE8KJY
	 7qa1k1pQhnIQvTLaIPBzqLnM2hnl2VE3CVan0gSkw7XWzfLnNQl7+1GC0XTvqepjZR+eL
	 BpZi2ahtAWwmOTZI39c0wloGiQL9Z8Ik/f6gtxTx2D+3+YfCnIwyOvU4Ks3emELLlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8evtTS+;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DA460A260F
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DA460A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8evtTS+
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559930c761so1028558566b.2
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721191; x=1799325991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
        b=E8evtTS+EYVl1EdcnCEcu3VDwctzzvPLX9GxEKX95YnjwahusAMX23wrNPvi31cAL3
         Y8iAmfor+ixfWMJ+R/RH+maVv6lVNhEvCCvrtx+PJHQoq3TgeEsGksLCXUrLbwwHaC4U
         jK94hFqnb8URTHPPNFdQv0o6TCjO4UVGpsKQinar37UtULZl2absY3sKHFbk2sRk43N+
         dHj8eMkv+CZ7k3+kGnEwal3fFCEbcaDmYgot5dP3n7qTZFxluChCSBBFsXbQIY0x5nQM
         pw5jac5fLnSKSeRxNu+spzSPtnelyfP+vWmigK8VUAihAzE+o+4MTPZ/GvfE3RD8xbLS
         Q4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721191; x=1799325991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
        b=YI/jVVIkNvzs6QBHUr0eIe54/L6VbjrRif6LzQ43vm6wZB9YI39k6uuKukH2EKCah+
         kKVObe0ziz/7LE6ZccvAFRed+J5BdRX5tGdIFfnTO0NB2wjy41TdUl94CnkXsCm5DRzx
         8EhZiFx3DM77hwpC+mHAFwakQqasQ4XN+USJHuOMNMtn17q/INEG+bPiFIg5Dr9Z2oIF
         Dm8Btnj9zsoHVOjrDL3yaiR5wDArz6tnkVzmgqUP2VKhONhm3QSufcNaNgpJ74L3fZUm
         mzoTEjJg4NNcDS1SlEhU2CBr7Yt8aZmJw2KfkgzcQp4z7fjYkaRYq5b62aiFpyHqx5FI
         egMQ==
X-Forwarded-Encrypted: i=1; AL+hErEDOiZ8CSyx2h6VIcnGM2LzULrlJHT5xV6jpcjz/oV+p+4TtJ71w64J+HEh9f9BKxsWr1bjqcotakj4LQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzWmkQuk3MqGYEv8ZnADXiMyLjMN7dAXQNoKW6clBKTmlxNNCs
	lNzdU4a0cNt/++mnSeR0kosouBKNbUZNyZhVsojTUCWA8NQIy9RYEwqu
X-Gm-Gg: AZFdTZdKy54POpCB3+kpJiBFWZYr/VaA0CM3exkMoaGevs6OmiygtVDymJYAUz5mMo1
	AWPxdXLKvZM+t14BQMCtvfBWNZRGz0xKdnRgwYeDJMg4WSQLfrQhKJ2jtnKxL6amlSjNRT5aPQV
	F4eV79S0bW/9Pvh5nKgk6DS/0rkWiYzmTok2XmuCQJHAffR7AYpo6CYmkfV8GVvostENCO7DT6o
	sBh34nkCIeya5pw9++xop3/ImX0oHut9KnOSUTdOsO1ZM/R6avg0X6uwvWEoDMXplTM7CThN8Ru
	thddkvVsAcemkUwyH0dd6GVM7Q6nSQIVP+/i1OuV32I4LqzOuenJRgLpncKQWcoKheCy9za+wmJ
	c+QIfLHz3RsImI+MxcLKhTPDNyOmXcsJCz2MCceavP07gOOHGVx8RJlkuudHXrsIRZskE/wHmDt
	HrjYar8B8r5dccBWqsxcr06iXwUxrXJleCiUlLElWqqGkSnSnM68k9NOHw+ELh19vvGjJmgiYlX
	ZWD58PEe0RFmv+jxwuyBcvwnN2sV6s/KTRBKV8j6fahK1wE/yhKk/CPxnVQoLlwI52CHzY16+ly
	hdcpLWO2wOHZzyzl9NGammMfVtx/yKIgm3qm5W6TCaM8FdQzk4sNTnHY7OmKg7a0aeoKS96ffzf
	Y46T+Co5MU9oNfh/E
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id a640c23a62f3a-c59ea5fc8c6mr1677619366b.3.1798721190969;
        Thu, 31 Dec 2026 04:46:30 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:30 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 8/8] kunit/usercopy: check that clear_user() clears the exact range
Date: Thu, 31 Dec 2026 13:45:30 +0100
Message-ID: <20261231124614.1639465-9-linmag7@gmail.com>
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

clear_user() must zero every byte it is asked to and leave the bytes
around them alone. No KUnit test checks this for unaligned ranges.
Both Alpha versions got the trailing bytes wrong, each in its own way.

Try every offset within 64 bytes with lengths from 0 to 320, and check
the cleared range and the bytes on both sides.

Without the __clear_user() fixes, the test fails on Alpha at offset 1,
length 8 with the EV6 version and at offset 0, length 1 with the other
one. With them it passes under QEMU on DP264 EV67, DP264 EV6 and
GENERIC. It also passes on UML, i386 and x86_64.

Claude wrote the test and ran it.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 lib/tests/usercopy_kunit.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/lib/tests/usercopy_kunit.c b/lib/tests/usercopy_kunit.c
index 80f8abe10968..4615417fbcf4 100644
--- a/lib/tests/usercopy_kunit.c
+++ b/lib/tests/usercopy_kunit.c
@@ -171,6 +171,40 @@ static void usercopy_test_copy_struct_from_user(struct kunit *test)
 		    "copy_struct_from_user(usize > ksize) gives unexpected copy");
 }
 
+/* Test that clear_user() zeroes the requested bytes and nothing else. */
+static void usercopy_test_clear_user(struct kunit *test)
+{
+	struct usercopy_test_priv *priv = test->priv;
+	char __user *umem = priv->umem;
+	char *kmem = priv->kmem;
+	const size_t size = 512;
+	size_t start, len;
+
+	KUNIT_ASSERT_GE_MSG(test, priv->size, size, "buffer too small");
+
+	/* Cover every offset in a cache line and every number of tail bytes. */
+	for (start = 0; start < 64; start++) {
+		for (len = 0; len <= 320; len++) {
+			memset(kmem, 0x5a, size);
+			KUNIT_ASSERT_EQ_MSG(test, copy_to_user(umem, kmem, size), 0,
+					    "legitimate copy_to_user failed");
+			KUNIT_ASSERT_EQ_MSG(test, clear_user(umem + start, len), 0,
+					    "clear_user(start=%zu, len=%zu) failed",
+					    start, len);
+			KUNIT_ASSERT_EQ_MSG(test, copy_from_user(kmem, umem, size), 0,
+					    "legitimate copy_from_user failed");
+
+			KUNIT_ASSERT_TRUE_MSG(test, is_zeroed(kmem + start, len),
+					      "clear_user(start=%zu, len=%zu) left data",
+					      start, len);
+			memset(kmem + start, 0x5a, len);
+			KUNIT_ASSERT_NULL_MSG(test, memchr_inv(kmem, 0x5a, size),
+					      "clear_user(start=%zu, len=%zu) cleared too much",
+					      start, len);
+		}
+	}
+}
+
 /*
  * Legitimate usage: none of these copies should fail.
  */
@@ -321,6 +355,7 @@ static struct kunit_case usercopy_test_cases[] = {
 	KUNIT_CASE(usercopy_test_invalid),
 	KUNIT_CASE(usercopy_test_check_nonzero_user),
 	KUNIT_CASE(usercopy_test_copy_struct_from_user),
+	KUNIT_CASE(usercopy_test_clear_user),
 	{}
 };
 
