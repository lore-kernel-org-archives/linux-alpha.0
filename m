Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696087;
	b=2wgb8tNsB3T11gzhgGYyjNG/1xI0m1kqFePBy+bT8HaakEs4KsLf4zQuBmkcDK/ikWag
	 SNvUti6Ox+pBACYcPA2dhczrUFYk/NOzn0ZSJIKW6lb0y30qzgQ244rYKkGl0dB42FmBc
	 smeJEf/M7efBcKORcSFgTS8oMt9dOGWTan0CnuRpDXOF1U2aJtWk6Txg7zI5aGERYwWdH
	 oWt6wZrBDBCEZPNaTXfRrYfE/kXBASac9Kiv8e3oZLXZhh8OHFeS1ILfPXakgFcAwO80P
	 9o2SzwtNz2TCGbtq8fpgGQZui77OUm+QGO84OpO9qvL8RLadyhlAhkOCQCIRYmnDqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tv0QJ1Vd1JsqKRFvtBYk2e8H2/SUDBeOPAbcVp0nBDM=;
	b=NtfxU8hAgH7M4TDHKAEdAfzVf+GK8NKUlixRNTITc1Rfu+F8KRS6tck7Zh5QT5O1/Hzs
	 X/2C++akUVSELnXFP6B0JuoKj7SXOxjHvQ50J4TzXgrFREau1atSKL884q9xpiHIiMxKq
	 QBhyOhw7TqyEuBFcQPxgDKi06aysZfqIWnm0VVK/6C894YmXPuWkoIDxC72jSOQ0yQNuz
	 ux41qr5nziNuQdZZrTgp5qfsiCNkYGbYlUo2/NI7hfPRCgmYXi6bpzGloaY6AYI75rERR
	 Gp9T0jEp/J/oj5pE+vEPJyjkbbb8WT4orc8olGnLF51XbEqcpJ07zoaSO0J/uKWij/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rs3qc2/S";
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00FA606A33B
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 02:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00FA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs3qc2/S
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5e346b658so33329347b3.3
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 18:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696086; x=1797300886; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tv0QJ1Vd1JsqKRFvtBYk2e8H2/SUDBeOPAbcVp0nBDM=;
        b=Rs3qc2/SibcHHBEN5oVjLb8pdSt01ewMtA5tSnRzcpCMn1tLgslk0quXVe0cF5t63g
         3uFFetY/bhG+/0mopfhNWRLV9OXsD5Xwl9s9kc7BEL4gQIp0rPQgYa2amOK0e26FYawy
         jMDGjnL8p1ne7GAotDNYqVebK501yF/lvJbUOD6YKbIT5/LllhBRQUal6i5x+EyWMFq0
         sMCVmKMw4vXBzppIXkvLKQDKIYAFLIMYcj3KPn2+9dvUNlFwJ/GFVPOdTPHNiJPmwWj2
         8QtLT3DjvN1ZobJrRQa5iLgZNX+SpDARUnWBc7mGlLJN34WsyHRs8gCknHOz/zRjYfCC
         Dixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696086; x=1797300886;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tv0QJ1Vd1JsqKRFvtBYk2e8H2/SUDBeOPAbcVp0nBDM=;
        b=ToDm7LoZ3Ip9FimZsta2eQrJ55OoBk1iciTFajyCsb1N5AhsqeIkByy3BEKXhvzdpL
         mechGCkWy37qP4PdfUvWP0rSjHKyHIKTrNA/aYEOItrL9Ig6bacxW0CWvIbYsCBSLDvY
         pyuq+N/cTn2iOWzkw8FTzLV9btaxMFxWA7x0vKUgku3Rg4yBYfB4HXh5fo0gjtPOH/ER
         Dl42M7tdlyVINnTgGTGVF9i6WF57oB+Sk2P20Jw37VkIJr2x8yrp7H5GpmkK35dXZHhi
         mkHYjwYxcw45y3QcYwmhihFtxwn5xA57PfTLkz4gORkGeLRRTgIcR+wQFL3RHAHQpZZW
         JxUw==
X-Gm-Message-State: AB4q+uEjLR6dLf7uZlPRla6M4LDslZR8yckSbon0M8XgC6njYjzI76P7
	jECUnSPYXx0eobnsSgL5nXkWgyLa+6r3bxKnVaHLW6yWnyYlktmJAZxZHB60vE+t
X-Gm-Gg: AZFdTZevuTH7ICi+aAGrutZXWgj0FAB+seAqcllIBGxDsaHr0nXRrd1wnVBCnUvOkYJ
	ebpSdcOOKSquf8ZeErZadKhs5RLTjAyJKDrXm5ABDuCMrR0G2ii/ybYAAI+9RlPTr/OQJpCGfxq
	2GL9hkFhDS3Q1w1hZFNwAwz8V+h87LJnsjbYQ7tUTww+74906mClGXEihCVOZ8DQlnQlLFXunJw
	dbz9Iup2peQQbNP1u7Hl9nj98hUWdWe2HduHvAvHbQi7mW+A9O+3+DZh4lvLBFa5KeqS6a0IK5s
	Zn678jl7mAacA/LtX8Z9krU+ls6s3AcsZd2A6PQFOFuAaNxye4snZvbtkIDV1WEUiIT8us9LSfr
	2kV2f25It3ZvUX9jk2dbABEY6x2xrnqtmdcKnkNQRaCe0y1EXarSzl4jouK0TT4XIc/Ifohgt5m
	kXYcH662boJyrE/h1VIuD0FKx4qmf60wgo/l0FTXhGSch9/ZDWy+c8oIh6Fn160hyddeyiO4j2a
	1c1jc2CXfCdMzt45xwCjboCBxaaApvaWlNsF/3n60pAgiFX+sGzXCTO/Hu58DfRz94JEIBMpp/0
	8nvsuVD3HTTqPcMNQUflWH9RCXPBMtJhi8hueNlYmRPWO6JpvDuc41H+Lkj4FqRXusGY1d0efxw
	poKKBF12nKswtyyDze1yxnsdEgKwd8QWaaXbYd43GYA==
X-Received: by 2002:a05:690e:191d:b0:679:9b73:bfaa with SMTP id 956f58d0204a3-67f6ec7710fmr6946703d50.35.1796696085787;
        Mon, 07 Dec 2026 18:14:45 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm5285144d50.5.2026.12.07.18.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:44 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v2 0/3] alpha: Use rpcc as the clocksource on SMP and
 without WTINT
Date: Mon, 07 Dec 2026 21:14:42 -0500
Message-Id: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Nyw6CMBBFf4XM2jFtKSqs/A/DorQjjOHRtEg0h
 H8XMG5cnuTcc2eIFJgiFMkMgSaOPPQrqEMCtjF9TchuZVBCnaQSGk3rG4PBW4ux85jlKndOS6f
 MGdaRD3Tn1x68lV+Oz+pBdtwqm9FwHIfw3h8nuXm/ePYfnyQKFBdt07wyRDq91p3h9miHDsplW
 T4vqTnuvgAAAA==
X-Change-ID: 20261204-alpha-rpcc-smp-5929dd41d2a7
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3260; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=wckIpAi+UaOMA5v5DDskYBaqSoZfD6A1zF1kRDY//2c=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4R937fWvZJ9GLfXcYm2Vv455ylcJU6N07J/rTvUe
 ObhkpXdHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHONsAIjQ8/r8FW63F
 zassxnVlTNl5o2n+GR93SfRcpmv2oS+BUv32Jk2OC7QumNotnXSxW7PGdONJxk/i1QtiLTSSLW5
 +mxXjUbHgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Alpha registers the rpcc clocksource only on uniprocessor machines and
only without CONFIG_ALPHA_WTINT, which most SMP configurations enable.
Every SMP machine other than QEMU therefore runs on the jiffies
clocksource.

Patch 1 fixes an oops in that emulation when a second CPU executes the
CALL_PAL after the first has replaced it with a no-op.

Patch 2 makes the WTINT restriction a runtime decision. Not all PALcode
implements WTINT; where it does not, handle_entIF() already turns the
call into a no-op, so the counter never stops and rpcc is safe to use.
The Marvel firmware's Tru64 PALcode is one of these.

Patch 3 lifts the uniprocessor restriction by measuring a per-CPU offset
between the CPUs' cycle counters, as proposed for parisc's cr16 [1].
Firmware zeroes each counter separately when the CPU starts and only
PALcode can write it, so the counters cannot be aligned directly.

Tested on an ES47 (Marvel) with two 1.3 GHz EV7s, CONFIG_ALPHA_WTINT=y:

  rpcc: CPU1 offset 584632779 cycles (reference CPU0, round trip 653 cycles)
  clocksource: Switched to clocksource rpcc

Two threads pinned to different CPUs, passing CLOCK_MONOTONIC readings
back and forth, saw no backward step in 30 million round trips, either
right after boot or after 21 minutes.

A draft that remeasured the offsets every minute saw them move by at
most 275 cycles over 20 minutes, with no trend, so the series measures
only once, at boot.

If the parisc patch lands too, the measurement could move into common
code; I'm happy to do that as a follow-up.

[1] https://patch.msgid.link/20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@gmail.com

Changes in v2:
- Rebase onto Magnus's for-next, where the WTINT emulation has moved
  into handle_entIF() (Magnus).
- Where a CPU's HWRPB slot gives a cycle counter frequency of zero, use
  the one in the HWRPB header, as Table 26-4 of the Alpha Architecture
  Reference Manual specifies, so that such a CPU is still compared with
  CPUs that give their own (Magnus).
- Pass the flag just loaded as RPCC's operand, so that the counter
  read cannot run ahead of the load; a memory barrier does not order
  RPCC (ARM 4.11.8).
- Fall back to jiffies instead of using a zero offset when the cross
  call to a CPU fails.
- New patch 1: do not oops when a second CPU traps on a WTINT that
  another CPU has already emulated.
- Note in a comment that the per-CPU frequencies only check that CPUs
  agree; the clocksource is registered at the system frequency.
- Link to v1: https://patch.msgid.link/20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com

---
Matt Turner (3):
      alpha: Do not oops on WTINT that another CPU has emulated
      alpha: Use rpcc when WTINT is configured but not implemented
      alpha: Synchronize rpcc across CPUs on SMP

 arch/alpha/include/asm/hwrpb.h |   1 +
 arch/alpha/kernel/proto.h      |   1 +
 arch/alpha/kernel/time.c       | 267 ++++++++++++++++++++++++++++++++++++++---
 arch/alpha/kernel/traps.c      |  19 ++-
 4 files changed, 272 insertions(+), 16 deletions(-)
---
base-commit: 645efa59aedabfdf8304e805c09b96dd1b5da9bf
change-id: 20261204-alpha-rpcc-smp-5929dd41d2a7

Best regards,
--  
Matt Turner <mattst88@gmail.com>

