Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448788;
	b=VtHEhTT6OrgPy3OtfS4bLjdzkm0hf4hKG9O73Nceel2gnT1cbPSQk8kxeHkQIEa5a6bv
	 CT+n1r2hHbchOsL2xXiTnCLjYYv6sA8ZI3o86xBz+PIDmv7bjceQff78LgJjsU1FmHqpg
	 PU+EiU+5ZrXDmtRRQPqeSic32bgtzmd9CgG5+9f/zdiAx2fJ+h/RCLfxaE4Jx425a9Mmo
	 4M7zPxlX2mrRyQo5Lk6rs33OJlpxbcsmg3AllsUv4MfcwSnvmS6MaElNTCHNM1GkMgjBQ
	 UchML3dBymYU+mxsqEnNXSCvilhbDyOkahxPehnqLcARl0apmgN6lqYVbyGzOBis6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=y5yhg1whqnvGp+RsIHxuJmqRmHYht4FvMiUdpn+YTbE=;
	b=DXpPKv8NrAY/IjVbpMD7l9dIag4+BVcEYp8+IhwLMeCgyDqqXH6EO1zYpWLT77GEWwfL
	 U3eAsO2zlVYwmnpTkK5+1q0VmZjabkxEEpZ9cvbxhWy0W94D0gf1exiauzETETYxpS6C5
	 F8toPoej/Yf5917PSkPyhA78lfecPYYXsmJqoaP4+HLygg4ooMA0ussBBEDgH4dDrr99c
	 VZ8IS2K9VIDc+c3mDBOlWLUlsxoWHgkI2svifpe5witFwlnEZ9Cw37D/GLWXeDCz2m9Ok
	 LTDxI3GiCU0tMj5GQZau1qIZQb8I1uu8L/jb7/WUEmn+Tctr13/51dRfDEm1wauPbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8fvGhN5;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A4E606A322
	for <linux-alpha@vger.kernel.org>; Sat,  5 Dec 2026 05:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A4E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8fvGhN5
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d5e645d1so9358897b3.1
        for <linux-alpha@vger.kernel.org>; Fri, 04 Dec 2026 21:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796448787; x=1797053587; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y5yhg1whqnvGp+RsIHxuJmqRmHYht4FvMiUdpn+YTbE=;
        b=E8fvGhN5eEoTuvRIKBaQYa8RaJxa1iJZoBGmJQx82jsWzARteegwZ1PXWwCEJWEsNb
         AFB+XsqB+7/3EdhO5yT5/2Fak58x0W8Z1tgCh6n4ToQXj1Ig4joWNMg3pblPqM5Dn6mN
         dvG2ENYmmwXa0/RKJif7wqKo/j2YysKzLk8m9nDU8kbVQDuDjM5QHg3wvZLX9Aq1g54D
         fE8KBBmZSv/0s0awHa2m1vFp6D9UU1PuneQ1LgpfpT2rEyGWjYoPpim9JbAGP8fw513m
         TfhqKczL5D0E2J8sybUV6ofdBKcsO+l0nmlRp8JtjHh4aLO1LisW0xhE8ugiMEHMkvFq
         fqTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796448787; x=1797053587;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y5yhg1whqnvGp+RsIHxuJmqRmHYht4FvMiUdpn+YTbE=;
        b=AQZ5djgT1kcQIrB98N3ilUR3PGxoqRZmR3v/jGFTctXbpUxj6ssSKs5M8d3E+1VsK0
         qSiZ42yvdLeawB1Z2KWQTeIk8kAqDN4Eh/bp7qfoKlP1X8Yj+YjCPlibkuiTm/Edv7WW
         PV3miWa8xggsgYr6k59+nxLbX2wTbgYd+Jn8ofVs1s8xAvzSITtiWdJbEDjVXBKegX4Y
         Uw0L8rj0rnDQCu28TBOH/5UfyFXO8ClY79qZhjMhsW8odPmeP5fu5WScPwZblH2mPrxd
         UzX8+dCRxVVNZXOjjPRiZBw2tCxsUjSVa8vyyaHBNoN9QA1NJBaOH17LY0qwgMnR7seN
         r6jQ==
X-Gm-Message-State: AB4q+uH1HRqvqubuiTZLXxPkBiboFk/EvNJ932QM+XVVrPdKrJT77/GI
	7Nfhyg6k0NK1TbCzw83igZfN5pmiMPXV/+oKKf4yJNlIzLHVnE2X2s+/
X-Gm-Gg: AZFdTZedRvTHjLwQf14MY7DpWkM9pWqRAkvAHAtInSNp+RNrkA9dnLhwYAtNcFIAc9u
	/M7bioBL1Egy0olq+kNrSLKijOiwRvNqp7810SvenQ281uZa+ag3wW6FvcF0hQJ5y4sdPC9PPP7
	ulQGQNB87iN/a1AqOypHs42qYNVWnwwF2UP3A6WlIYaQ3If2wwc09rBiggvIdlIVQXtf2T2onA7
	kPnHw4NQYGngkz3OsNCHoD//rH5u5Ub1rdsPEdMHHhys5WfiyPDvjWeKO1hqdYJxZCDdAGJmeB+
	JuGdrhy/qTc3qQ5XMjZTmrXPPEsQXLz5ej+efShwLPWeZpwY9FdbVO95FryO5wIxQF2JxeH1xJg
	KCxQH1/MNdb71856PyZguhCe1y9+9xoG2ilRNeOiY4FKpDZva8u7/6k54hIw2scwcDzfdYwPD+3
	QcwlG4bCKK8ytUtRbct2V6XLioSfY3PRI0mXZkXowKWb98PiNdbEgcOS8kyq9GgwA9tJiFiCYWx
	zmGljbwf24q/PTZQRJ9lcFc2OjIf68K/fzLvM/IYt2hnPUzuaNeb0NuGjZ1LBiOaE5XpXx5GVr/
	Jgn7Hl2Ifoi/bLzpV+EFN7HVbEMNBZJukPzv/Ift0vn1ZcMsNnXN3ac40P9KJnW50cP2yU/fpPk
	ScfoTUu37sQzK3M//54nBWKJJjjhQ713zLJxcR3sNtxaKyJt4zztDWZCWVSaae0bDdQ7xjGt0dd
	uKm5Ln8wM1JHFrIBeneQ==
X-Received: by 2002:a05:690c:3010:b0:8b3:b358:f9fb with SMTP id 00721157ae682-8b66066fac8mr17301577b3.25.1796448786769;
        Fri, 04 Dec 2026 21:33:06 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm18935807b3.43.2026.12.04.21.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:33:06 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/2] alpha: Use rpcc as the clocksource on SMP and without
 WTINT
Date: Sat, 05 Dec 2026 00:33:04 -0500
Message-Id: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB0wg1rsVcRFmox1Sqsho0UQ7
 27U5Vv8v4FyFFZ4ZhtE/ovKNCaYPAM32PHNKD4ZqKDaUFGi/YbBYgzOof4CVg013pfGk31AikL
 kXtZr2Ha3dXl92M3nBfb9AEPfdcxyAAAA
X-Change-ID: 20261204-alpha-rpcc-smp-5929dd41d2a7
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2093; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=jNf9SeMCsdzsuONU5X1lT+ulhembkKNP36keBDbW1Rs=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFFwme2/rxaJ7Auuh7Cvxpd4xOrn7On3ih8v1r8c85s
 RUfdqcnd3xkYRDjYpgppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjlE8RE6PQSOzuLg0tUg3raDIIS+/JLEkMz+vWC+/IDWvIL1ALy0zrSQjI7+oOBVohF5eaom
 pq6ObkaGBiaWjhZmThaOpibOzk6GTm6Ojs6uTkaW5iYGzpaOJq6U5AxenAMw1ay4xMnTmvC5S2/
 Nuzoxv3ht/mybPk2eIjNTT8ClzfMonn+PQ85mR4dnqbxXtUx9W7Px996PEGab1yTvNzn86lXWhW
 FfzzeaHDowA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Alpha registers the rpcc clocksource only on uniprocessor machines and
only without CONFIG_ALPHA_WTINT, which most SMP configurations enable.
Every SMP machine other than QEMU therefore runs on the jiffies
clocksource.

Patch 1 makes the WTINT restriction a runtime decision. Not all PALcode
implements WTINT; where it does not, do_entIF() already turns the call
into a no-op, so the counter never stops and rpcc is safe to use. The
Marvel firmware's Tru64 PALcode is one of these.

Patch 2 lifts the uniprocessor restriction by measuring a per-CPU offset
between the CPUs' cycle counters, as proposed for parisc's cr16 [1].
Firmware zeroes each counter separately when the CPU starts and only
PALcode can write it, so the counters cannot be aligned directly.

Tested on an ES47 (Marvel) with two 1.3 GHz EV7s, CONFIG_ALPHA_WTINT=y:

  rpcc: CPU1 offset 607373602 cycles (reference CPU0, round trip 963 cycles)
  clocksource: Switched to clocksource rpcc

Two threads pinned to different CPUs, passing CLOCK_MONOTONIC readings
back and forth, saw no backward step in 3 million round trips, both
right after boot and after 21 minutes.

A draft that remeasured the offsets every minute saw them move by at
most 275 cycles over 20 minutes, with no trend, so the series measures
only once, at boot.

If the parisc patch lands too, the measurement could move into common
code; I'm happy to do that as a follow-up.

[1] https://patch.msgid.link/20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@gmail.com

---
Matt Turner (2):
      alpha: Use rpcc when WTINT is configured but not implemented
      alpha: Synchronize rpcc across CPUs on SMP

 arch/alpha/include/asm/hwrpb.h |   1 +
 arch/alpha/kernel/proto.h      |   1 +
 arch/alpha/kernel/time.c       | 235 ++++++++++++++++++++++++++++++++++++++---
 arch/alpha/kernel/traps.c      |   4 +
 4 files changed, 227 insertions(+), 14 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261204-alpha-rpcc-smp-5929dd41d2a7

Best regards,
--  
Matt Turner <mattst88@gmail.com>

