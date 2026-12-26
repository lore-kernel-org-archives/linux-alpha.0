Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305861;
	b=RhyAsD4WhpPDuEz71266ZKGE1J2FsJiW6P5/Ac2KmzJlagEcPqi3zq9JK7YIrplip6Ux
	 Krsm+YTLyvBeKGmn7rje8Oyi6/Rdv5iYoqWNTkXIQwzgK9/dNU8KMiDraMjkgXdRE6pdr
	 +NDDgh0yX6rhVChpQ+c+heOZTqdTbc1QKSLdZsfTHpw2zcAFkXUss1+xz7di09rcIGBpI
	 p5UVeF4MxXMlT5IBrn36V9f8TmxPZ0tPGa+OhiooMj7Sg872pKFhtlWoZqVbUJVUkJ1P6
	 ykAFs6mnodXw7s+oW2c1utne1BFBRtkwC63IAnMZ/2nOchs/4mGCrjGVPJaLAlQ+hXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tfLWhneuLL0AlimVk/3WnQ/F0cXZosLjpOSd1c392Tk=;
	b=IorlI9F0bCbVCxF0kLHkRDCi5K3qnfPccACHyFiLtIyYf3jt5WVE1kqcJAnnevkTfga9
	 OLEvZpkVuwh1Z/738SwK0r4jxW42HnLrbs+ZrdcbyK/S0vk864ukx37Quydl/eXZ6J53P
	 rTElLjWMUpsoynt6sJr03kAmEANch/ER+eARGra7neQ8ImKEyScKMhmZPOyxpGuUbNz9l
	 HjAYcEA1ftTjEjG4f9zSq6OnN/GPgkuD2HzOF5D+TYxFKJhugsTiYE9c/TWIy+6g5bECR
	 i1e1LB+VohXgYNbpl++4/FLehxfcpZ4JzSb9kfK4jl7eWhNElrExg9uY8JTxi1HkNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tFSK+e6;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F3C606A31A
	for <linux-alpha@vger.kernel.org>; Sat, 26 Dec 2026 17:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tFSK+e6
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso8906962eec.1
        for <linux-alpha@vger.kernel.org>; Sat, 26 Dec 2026 09:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305860; x=1798910660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tfLWhneuLL0AlimVk/3WnQ/F0cXZosLjpOSd1c392Tk=;
        b=0tFSK+e6sadR1HZijEOeI2k4eRHbFBoTL20QubDG391QV2ZLOwBexzFPWUvaGZvrWW
         yOp+5ae5IshUQ+l8bhAiWQUKrzitHPlM2kl4ZlDGKyBvdKgKJBxR9XCKrflVuHqv3C3k
         0zkhYD5KcILAp+ojwPr1WdYsYK2lR2NbvLq5KN++A+1+2DHSky9mybbIIe05U0iCOrJ0
         ltI3T5cDYMpbS2MhmtMGvOpbaYuNN24qDpYwnGE01awZ7PNyY29EuwdVZBOis8pEsPG3
         oZOCsBkAxOHVtB7h/AQWxLjRph8MbKpfevLUxMqOWWqVE5rO1WuCDaCJcye17DxtvRWd
         Tlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305860; x=1798910660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tfLWhneuLL0AlimVk/3WnQ/F0cXZosLjpOSd1c392Tk=;
        b=jDmiqcohWTIc04ZxwWY+UMMjE8FON7+uYGzIwzxV1HiqRwZ544wj4Xh2Lt5Wd07pm3
         p0YZ7ouR+eRUTLtsvgko75V9UcutLFfSn/RZEnSJrHzd6YZVNfTbnjiGIiqfs9rIkSKm
         gnabGCCI2l1N+qCG2WvO/a0scyfRRgPIY4HDEp9WgmTg9PEPcxouWCPTnNi3+1JJCrsa
         Z1m1qj9J6zVe9WFBBasxdbMtWuIwAuNq+fKQ3UpOObBIlX5c+hJOZ65RDJytgsQyCXD1
         AK6dRKq4Wo6987mYCR1uFmkryBIavAjwjr0pj4EYj0gxybzP5UC2pMYQXjZqsFIsligS
         vIig==
X-Gm-Message-State: AB4q+uGLLn9XSO3RLLIC53wap6yXfEGUE2Hv9HBxv+PHHg8gj3PJwet6
	jJxGMQU2t1T8JRZgHL/2E/UxVRwIeWdNoONGuilzSUTu7W9jzWpYrIIt
X-Gm-Gg: AZFdTZfzXk33I75QDnYcUN+MheL9bIkT7HdYSSaKDhonlUhAcNRHWY5IVIw4GJJxhSw
	knNcubvj2i5K5DEXCoQbLH9hn3HuPZvMdZo79XTgyRNPL5s60baQ3OAvrkrvujCUhncyxQFNvVq
	3WB+bWnbfJnGN42jF4WwwaU+NlqTB5ULDWv6OOPPRa7IMFvINNTMvzndCvWRa4DMCiQQj+LRMsu
	SbC4KxCLmNwwv9ZNUoqh5T3AyP4zPcvpQ3SpzpMhF27vXJrfDyBcEYZh5f3Xf7iqfhAlJvJ4IS5
	bZo8/QDz5rQrQFRAIUXs2vzgPtfLv2UPEjIWYvk9l0js18vFuLMA1DBN5GdAE2pEOJvR6CwHbQ8
	OQeCHH/QQ0lBVlKoCombveRYzyUJVT0Wo0qmnDMEAb46l5nh4EIZqvHyjmH7CSyuPsh1kry6QP4
	LH8WpYwxkDNyuoeOMDjL0UCZ208RT1MTim5JhJCVZvXBGYuQk2RgUvXgoTek7ZW/Y4jz+W5bCxQ
	NcSnigCmBKCGwbKDGwixJc4qiM/XiXsW8WwiU6Cl1ahcBQeF96kyid2S3qKifp0prmgzpTTqV7/
	ziuHMDSVPdOBwdz6U0HAC4TNe3QM/3GcNuR6QqhwncEcrx99IHsKU7HoPEM/A+RASCTZGRyFbmK
	1cGiwGPk9YtpINXFa/Dr1qVhEojFwvP17OCKnGMUR8jlW406Q0Q==
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr13957852c88.19.1798305860115;
        Sat, 26 Dec 2026 09:24:20 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm71412900c88.0.2026.12.26.09.24.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:24:19 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: mattst88@gmail.com,
	linmag7@gmail.com
Cc: linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] alpha: use min() in tsunami_console_data_log()
Date: Sat, 26 Dec 2026 22:53:58 +0530
Message-ID: <20261226172413.4783-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261104150328.33387-1-sinha.aryan03@gmail.com>
References: <20261104150328.33387-1-sinha.aryan03@gmail.com>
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

Hi Matt, Magnus,

Gentle ping on this one, it is there on the list from 4th November and I did
not get any reply on it. It fixes a warning which was reported by the kernel
test robot.

It is still applying fine on next-20261221. Can you please have a look when
you are free? Thanks & enjoy the weekend.

Thanks,
Aryan
