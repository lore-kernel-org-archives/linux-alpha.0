Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721186;
	b=kg0J9gTVO60vjYXxadNhAGXl0bj9R6XIDhENpqfS2zI8aO0lA4E7GdOniYfKZNnHWGg/
	 j0+R6QlWMQeGc+LnUV/HskLOJOdT6h8myXeASUbW/AHTnEkYi+2bpgaw/PILOzQTA+wfz
	 OphnUpbzRATsFObXF7WeoKlxdNn+kg9Ix0xPMOeOU/TkolBMgWwsxDu+xWDnstYyIB5aB
	 bo5/y1HOqiQJnIOiRPIO+WwBXeZegLW7Xn55HqH46WQB8REz3SAlI/NF7jsgG9MN01Tkn
	 A6k1Z7JQ/OEgVmPEBe8HSJtnjA3kfAwgQwR75DmshyLsztl7UlbyF/IsQZO6uUCmZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
	b=CgN8+AAU0Wy+tCv6uDc+wK8Z7kBRM5T71chIovI8QAuJbeMARwQU7YNopXWNnXDHfUFZ
	 VWOHlt5+Ou1UH7arrg6AHNc+PJW8VzPUOyCtZYDuWt+gPAWSl2QWn6bX0zt13n/gfIhbV
	 HOqis08BTiAIArggZVM3nZr7vPpQudQEVgKTWua0OmKVGCsMOVHvuQvUE41hY4qPsT9K6
	 oeNC7kJT2hwp9qPUgnAqZWNgIG87Hyy1OuuKD8zQ3Oi9fGnxQlWITqsi9SNScIt09NMD9
	 N5Lpa27de7r2E8/EnxtuT8l3kMPT6N93cBwLQ5HjIXEGjWLrgz/RzLkXsZIrQIfComg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQCzlAd3;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F31606A695
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F31606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQCzlAd3
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566cf8359cso1238648166b.0
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721184; x=1799325984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
        b=nQCzlAd3io+EhEcHJFOwlsHT5xD/2TMkl8duiBItRkYDK3qoeROneyu+Dx+Cl6hgBw
         zxqbb+9ESfliUCyHihteiA+ZZdPpeCQrtDqUYsr8ZyTb4Or49gYZuopKP80uhm1BR0Ur
         gJbXBWp+yHuBtp3CtU1TyQ5EPC4xRopO5Twu4WdE4rRPmuFa2lC5R5gtO67yZgD3EtnA
         +GvdY3tlro9+ZM8WZtzFHubPztGQdq4+ZWxhJ61NyO9UNq/KN82tR/h9NNCZipMoagI6
         18jchLPum0s+BSWGuUnPFd1DYhQF9EDP9D4pS+lmog0n25K2AjGOD2dArNDXvs6q18CY
         7Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721184; x=1799325984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
        b=0oqWXa9Tv/dXSOStWe/tRiRzlucuMPpzH7vmKdNnSTVdWWAJmFgYpO2JGGrJPEZEDa
         i7Gus6TixeQWOR4jvX+WRZG36F4geOPG0jE1PNK8HfM7ej2XuvWJeeEE3z+pOIPQS9dV
         brIpzRX8ZGrpaBBSJdv8p16TejPq+D67yVvHMYwZiAPIF/DotNa2Q/CkHAg5jtPop1dl
         3lsQEt3vEECxJhJYhUioVZ9wbPPwXUKqb7jbWgQm3gmHiXJUoNUuucUqqm8mJT7cXzWj
         Ua93Jbj/CWv+LPQCQKFsO8CFixJg/ttE6OFOZV0scXQm2NWZdhESGZfyBnnBvUmaj7bd
         4GRA==
X-Forwarded-Encrypted: i=1; AL+hErFTxAGKBLAvQQ9Fc3Hq4HG+GjO/faZdJXDWvGQox1K21GOOhGMuJfViqZRku/uZhgcBpFWARIYEWwTyLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHErY7sYt+bdlB/n6/YLGim73Q+3K5gGeWUrEA5NBGm50Hsn3Sa
	KqnJJ0+1S+OTRj+8cT0GOjf0A9FOlP99b+ktBPr8OQZ1mQKSJT3W3eEZ
X-Gm-Gg: AZFdTZcLYJ3O0ycG39PKTBSaUl/0iPD0kL9zcPG7T8GQE+icrvWyhsxaKAF7fwV3rcz
	fBtRRUfh37tljNrCzsJFn8P1cbZNpmLZLbeZrX0N5vfjJltijvvURF400LQEXwlfdhS21BFHJNO
	Tk6O8gtSrAVarS+gzSQpi+5nzr/elCScuKwhGQJAuMGUdF+YA8vvxIMUJzMZ3ZVyYaGnqMjnh9s
	HEuOt65/w9vFeTb/ya+DAvel4KjEdDXtFN42ECRVF6i59pxUETqKoPe2OVJwV5ElL8UIPYgGmXl
	mIIRHW6AgB6aEW5n5bgnTy/AZFsyLQpNewCHvrO5XZGV8Y4zpyJtp29D9mxJfFf6SpmaEDqSgtP
	YTM2M0OCmCQkP8D+mmJwAxdqRSdV1ZiqTrAt9uOI/fFpIQlBdgzBmLFE4qzzB3jI8juq7uklczW
	LjVzEKUwm6ux7cB5Ezsz44MkdsINT0h4yxMTclnX80OnELXZlIKY4sxvrTvK7CCV7GBKc+Qurkt
	Ois/c0+jK8NQ7tUGc4fJx+5hbZL9QIbTQhjd4VkRYTEFBAQ33LdtgIx6tVuSXfzRePK6+EU9Esr
	ufQOzDBVk4N57hbrYWsu9nEO8nopBhm0KVwaCgbX06wmk2DyD8xlbVUbRrN+ba+6qHsnhF6qUkt
	lAlFEbh1hgNBAH7hemi1UKTnEosD6MsQ68rKDXw==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr1726527166b.14.1798721184234;
        Thu, 31 Dec 2026 04:46:24 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:23 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 2/8] lib/string_kunit: check strncat() termination across word boundaries
Date: Thu, 31 Dec 2026 13:45:24 +0100
Message-ID: <20261231124614.1639465-3-linmag7@gmail.com>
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

A zero-filled destination can hide a missing NUL when strncat()
appends exactly count bytes. Seed the next two bytes with nonzero
values and check both the terminator and the following byte.

Vary the starting offset so that the last character and the NUL
land in different words in one iteration. On Alpha with
CONFIG_ALPHA_EV67, offset four fails without the strncat() fix.
The test also passes on UML, i386 and x86_64.

OpenAI Codex helped develop the test and ran it on Alpha under QEMU.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 lib/tests/string_kunit.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index 0819ace5b027..9ecce617b843 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -595,6 +595,23 @@ static void string_test_strncat(struct kunit *test)
 	KUNIT_EXPECT_STREQ(test, dest, "fourAB");
 }
 
+static void string_test_strncat_alignment(struct kunit *test)
+{
+	const char src[] __aligned(8) = "d";
+	char buf[16] __aligned(8);
+	int i;
+
+	/* The appended byte and its terminator can span two words. */
+	for (i = 0; i < 8; i++) {
+		char *dest = buf + i;
+
+		memcpy(dest, "abc\0!!", 6);
+		KUNIT_EXPECT_PTR_EQ(test, strncat(dest, src, 1 + unconst), dest);
+		KUNIT_EXPECT_MEMEQ_MSG(test, dest, "abcd\0!", 6,
+				       "destination offset %d", i);
+	}
+}
+
 static void string_test_strlcat(struct kunit *test)
 {
 	char dest[8] = "";
@@ -902,6 +919,7 @@ static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_test_strscpy),
 	KUNIT_CASE(string_test_strcat),
 	KUNIT_CASE(string_test_strncat),
+	KUNIT_CASE(string_test_strncat_alignment),
 	KUNIT_CASE(string_test_strlcat),
 	KUNIT_CASE(string_test_strtomem),
 	KUNIT_CASE(string_test_memtostr),
