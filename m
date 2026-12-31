Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721192;
	b=5rhrxqKfVk/V0HxKW/DFvY/UNW5rZmTpoKRRSaNEX7KqkvgmjtwC0JAF9HSDksXDJO4l
	 g2m1tMiDIOYhLXiFa0zyMOoXapxvkmX8ayqtYl/R0n6s+9aql8z+HM3yMru26j33la7dj
	 OUrxtKjI8x2J2GoTMCSyECS0b14cqD1O9PPRu8Bs4/LAeZSgiUS81gCd40Po5hqmxkuOu
	 BzEU/8QphYuvO/ggmJhwjkwYwfYSMMZ/Osfc9z0V3VxVGiZvhzl6VoZYw4twRlY1czlZ5
	 txlZJD5nQ/xpWIE+jSExVR+ziTIJGEfKHaCYxGYW16ngRijpICRW9DJB5Bnw4YKRS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
	b=X9HVH27JTiWMjfO+oPWPyxTUAQs2U3jwX3u7UaG4WVl3KzZhY3UEmoAnQYiM3eYFAIrD
	 H/4Es6PuoCA4XKXRzf58L1Nj8JiNDYrcHh2RXgsqSeY43tHzgGib9WIi+drNubBtvZ03b
	 yqT4ppvPxg6IOmSwGheasg2HVqg1+iXXpAEmwLVpjupCaRCcEshNBFnMyt07qWDoWzHmu
	 /bNSLIYUDL8G04a1s3edUDZdcx+vHYiXvuCY7x0YdkPTBxWo4C9Jk3deGAFvPBRVvooIB
	 DTolXsIwsE9PNxtymkGWHTnfqewUBFLYbN0gUwFA2FdnOyJPJ8GfVYZI+9ZotvSph1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EB9606A6B5
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EB9606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5a9c790146so98924066b.2
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721190; x=1799325990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=j1D8gUWB1lmwG4RAfIPf7Bz5xFjhob1cUt8mpTiK1MA6w5PN7vvkm0dBcfikaTVICk
         AxtVRQMsm4pknNfWdAdWxZJA9XKP3Xhn788xSPFCKxKKe3NcEVCGmagsZZnJtHYG3Vkk
         AjCB1JJgrQTDyD893ARRAr7DozGyrJ2VeDTZqeAyveOd5n+OPa4x1Vs+KYyhT2jDsiGK
         odOCLdC+boWtMFIwDP1i9ISLqcndasH20zTOW/AfmA60XG+8EZgrm3sLXdNC/YOY6g6g
         0QQzxKdyQ7xQDXSzr/EypWBXfETZtamen8niODbMIeUvK5Ij9OoSFRjxgzMIDkl1Fl55
         nrjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721190; x=1799325990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=YAbI4S0uTaLDcG0dJtwJ6L78QM5DwGFcyq69RssZPouP0zZx+2Im8kyfECSOoKv7+8
         tN79genyRnyBZ5HCPK68WMi17sVCPii85kOSeh5zWhp/V46D73t1awqVaoyrnFXnlCki
         CwZjKuB19gdbWcCgquxhZvtlxjuRnfk2QsxGYpOtQi3BOh2zSG09kWCUaasLWxCpYnKI
         PgvPP/6JhzAHgZaAjWNzDFg52bFWUoitYVxHuHOIBJvVopIR2qYxaiN34GbQ5ngioHKy
         0CVMRHAV+nvHGLUIzEZ98Dh19rhd2pGAS5VmfG848oYwe37WEcqmJEps/GMwT6aFGbu0
         uFlw==
X-Forwarded-Encrypted: i=1; AL+hErFp9xolns0pgRHKilIxJLPs6Afj5L7WjdFNaiggZMizR9yzKS5tVuXgRpmgKhTQNGpZmqJSJ35FevOw8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAOVwKyyDiQCuk+zhqgZW/tlC+jiC/KdBit7oYbjjtu5E8O3S4
	MzmXGbsHrG/V3m7aIueg8Hqzz3b09i5h4TmGa73PtaDEJaF2NPzsXWcK
X-Gm-Gg: AZFdTZcmt2ynAv7axuvdu15O9CMvj3FN4X/jPcGbFphcr2oGXwwTG50X59EyJWkT9uV
	g8Oh26XJrNmwMCGJG09o23zLfkuOh9LgmUTMeJsc6/LQf2PJY2leXgbVV0fKCDp2pTR43TAD1Bx
	o4TRLXBQhNKpxzXzPStLMOfdfnC2q5dGaZnFhlmFO3UDfQqCh8NQiiBH8nnd6cLSCXlZkrbhUok
	g3Vb+IuPYJlsO+GxfvxeF0kh6AscUPZBoaaGHR0Agg3r+t/VN5pP7y7U4kBN1SPF5e3R//Wg83u
	nCpA2IobnNbslZlNoYXAMaKYjJ2v2stKzkhTuN4i+6bwwISV9sI1dz4ro07nd+18CifKVw9RFtP
	2IwLgYiqI+DEpDTVY3IM/MzqWGK52sUoHviAzqArvIpn689IFtkQrGjQafkbXEc9IaB6HOGZg0X
	iNmAm70Hd9wcluvMetkpAU9uokcJg9dKvYKNBjhGJCgBIcjSRIOaU3TlW6b0g4YYYNaolk6jgQD
	1lS/cMND92fQ/6pcpJ4JCCiBOPbJHZZgLOyBpPDWQBQeijgkRNPyyT1DbO8bCZWOiHJgT1ADBTd
	yCewyMR6Lyidfz7l30B3zRcLWOxSlqeZB1ybGMwrSIeti5bxmPAZuq6JwkDfWk60mSzLt0slX76
	wxhdKv6i6QJpAreRF
X-Received: by 2002:a17:906:a49d:b0:c27:420b:7c79 with SMTP id a640c23a62f3a-c59ea957a55mr1676531266b.48.1798721189980;
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/8] alpha: clear the trailing bytes in __clear_user()
Date: Thu, 31 Dec 2026 13:45:29 +0100
Message-ID: <20261231124614.1639465-8-linmag7@gmail.com>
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

The non-EV6 version of __clear_user() clears $0 before using it
as the byte count for mskqh. With a count of zero, mskqh leaves
the loaded quadword unchanged. Even a one-byte read from /dev/zero
into an aligned buffer can report success without clearing the byte.
inotify terminates names with clear_user(), so a reader whose buffer
is only 4-byte aligned can get a name without its NUL. GENERIC
kernels use this version on every CPU.

Move the clr past the final store. This gives mskqh the remaining
byte count and preserves it for the exception handler if the store
faults. The separate EV6 implementation is unaffected.

An AlphaServer 4000 (EV56) reproduced the failure with /dev/zero.
A user-space test of the assembly found 63,448 mismatches in 72,768
calls before the change and none afterwards.

OpenAI Codex found the problem and assisted with testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/clear_user.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/clear_user.S b/arch/alpha/lib/clear_user.S
index 848eb60a0010..c0edd86de244 100644
--- a/arch/alpha/lib/clear_user.S
+++ b/arch/alpha/lib/clear_user.S
@@ -60,10 +60,10 @@ $tail:
 	ret	$31, ($26), 1	# .. e1 :
 
 1:	EX( ldq_u $5, 0($16) )	# e0    :
-	clr	$0		# .. e1 :
 	nop			# e1    :
 	mskqh	$5, $0, $5	# e0    :
 	EX( stq_u $5, 0($16) )	# e0    :
+	clr	$0		# .. e1 :
 	ret	$31, ($26), 1	# .. e1 :
 
 __clear_user:
