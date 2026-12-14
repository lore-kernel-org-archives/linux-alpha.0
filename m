Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273680;
	b=s3sGd4ku5u92LQoyE57paYOlYn6sXSYQPY1kMZX0LlWoTwidDcr1lMxZWKCcamUKA4Oi
	 Z+EQIMWv4sHib7cnLjk1C3tt1LnXgkpUrk/+rOLo5Uir65+7BmwkBCNpF7evZQXXiA4BE
	 aG0WqaJ221qY+CyMTTVjo9lqCTopVqh2pMC5BYbrgKsdOmj2FajY3C6wDw7NqOdvDRhCc
	 BqJbpKN2mQPi0e0K5waXJn3WwdQf0yKduMIiL1BnxHzus5MkTRF+9xF5QqLKKLmwgP4dd
	 LxGVdu/wayp/Ug1BvPIYD0Up0tmqxtSaI5mFoUPJe4rsi65sQyu/syi5aOYwwbxb1nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
	b=W/B95CoAsID88ngW+/g0b6AsSOP1Jc0WDnGpRHHhEMfUG+ZT3xp8EivN5JJCKWLRKrC9
	 EZPdhAyKxW4SJ4dkezZaJ9nq5vUo76/wgcRg2nhDE0DcuN+LSBhh/mewX2ciXqjfkXT+T
	 NP8f6ZhHTVPqGSxaNh+rQhcDJJeN3nbje3vzdG4A2Im1f/I7AspsphKuOCRTrCvMo82r1
	 LyQ9PF1WbDsq3qUAKOj4MFPYnvjl3L0kUMLknAfit6gg9ek9ugptcnnt5D+kKhtMPv4/4
	 6TYKDlbkYQ2RpL+Ym6w44F0uSkbKrSSGXW8guBVklHf+SJ8XzntXdCL4oJDo7l3TFrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dwss/iiY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B90606A31F
	for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwss/iiY
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3935409e87.1
        for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 10:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273679; cv=none;
        d=google.com; s=arc-20260327;
        b=NgiOd9uAaD4VN+g2ZppnDGa1dZcCN2ndK9NNJ4/QCo/gjWF2PpR0nfuovlkOs+kRix
         UFSimrwTScrpLoOqnYrpdSiJ9YBBk0yo/xcRjmh7isNFGspbcVT/MDq0LfFDQzQ4K+Xd
         /zdWhzDEPmx8FmehYCHWqULkiwdUjPfjfmDVr5ZSqfIjejbxA/ti3L1Eqh1Nnydkckfh
         bGurwq7iveo/iZT/D61PGQ0tjYJtkjzEmmXGeTvX0vsdXAx3fx9RF+AkimwIKRmHw4sh
         2HvdPxUai5jkrfOZ8kuTXQxapQyYrOqgFKoK3jkV01oI17XegYEI0tTaFAE2Sz3OjdMY
         T6AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        fh=voCc5GAEngFPOiOFOrCRrNvzsc2jtPteuDBg+Zgy0kk=;
        b=dU2sReWsZPc6nBx0eqyzJu2Zd0DMtowUpZAf4cSH0OEPXg021l+fN+BN0EWuK1r5s0
         QHDSmstVdlmSQG6t0WRnYqdi6VtEucRP34yarYRNpR81AO3kMb8FYBRLH2UCPatAxwBZ
         ZC3XMGNSAWNkwbRly+wHdw0E1QeHIfW2J6bqAxFWjho0kPXEuT7ZIaFICohvyo5YMNGN
         dkKU6MgkIXBq/7G1N6fRQEhCdfWT3g8xQeFlDMOOrBq31fNKZebKIaeDJhtF4wpOvd3E
         W+Dx7sTLuKg0bWqOFncvmg06ovMVPFoc2sBMRtXiwdmLhlCv7MMb1pzsdpJCnEGsszes
         wXmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273679; x=1797878479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        b=Dwss/iiY7HOlIozB8EX/s/EE1mo4zeoM8niBC+q4kA20CpQVO/c4fs25nLAyPq4HhE
         J16RrrpY3YLOLfVxnZbsxI7za9YmwmcCQoT+5KlbdJMTqlodj12zmSGewCPIRSVJDX/u
         pswCMJWUzBl3jCa5VgCigAtdROUL2N4400BwXOzsKSBj6ME2phNQJ+4Z+AsX/FljAHH5
         5RAZ7j0+uxAsJb+wi8lmBuRoxg4dLEwbo/3VA2aMA//m9QuSoo1z3CiO7EL04/QHWj2U
         ESTxJKfYxOhMVFH+/92UkoYCZ0pBmCluXXtKi0zcY//TL6GQ19zQvnNZa7PuB/ZTWnCZ
         7q+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273679; x=1797878479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        b=VJs5w5cn1BNg7FYlBv2oqu3myYtl2+JUBcQYwAInydB2vFlecm7kv+kJDEJ/KP7oUU
         rIqG+56f7hzTCc4zuCwm6KOX6bMiikIhOvoQWabo3Djr3b2ZxWcniKmPKJrkSq1c3nE8
         iS6YOiQQaC0Bo3zJPqtwxZG9YuTBD0eefUj08n9vsudZMA2is8JfBrz3+L4+WsHxFoEL
         eLD2HGW7IJgDWrNlxMbIZ39no+ebVx25AmHNpcbMtX6XU+RB3wkCywXSZF/1WcDYZWqF
         KR2fJQDu+m1RIR5af/+eqgyocYwUXf/TYhiKmbWvaEfa7iwz0I3hyS3Ufm2aYvF0RH0e
         44qw==
X-Forwarded-Encrypted: i=1; AL+hErHVe4AYDn0IuajDDcMRkCdAIUc0pnJbKv0wC/LG+v3MzTVeCuuBArKAX9V1x6wnMIinGi8Zp8c8G/n+8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhGZLq8EA2QUzTT4/g3lpksunxigx2ZJzAlMzTKlN695AwjSi3
	83kL2eZuQZOgfI+7okleCdWijDyA77bET4cVzdOiGrkyJDKfJM+G4g+L/YAXGfmhAatelgMr20e
	ZoOGAB1VBkacud+YwmMUYKH+OmJJhekg=
X-Gm-Gg: AZFdTZdCa8aF85OuEPuWLwi+N/FMEa9e9R1xqJbZGyoespVrGYPTwDSK9sYOcpelOHF
	89LUkAOsZkTSLeYA8m/LbzbQbW1GnjJj8ETPYxwwAozo9XuGs9SXSqKngc6EnOHFb7Haame+nvK
	lOvkOaQlY0ZzQnDz8RxKQJ8dGydHN7Hxka837BnI5pVb1McBests5ZdPPr1guYpVBG6wHrJZouU
	0U4VRdGtuumfPz0Z44ahm3vAjy93y74cdvz+N3fX9bssgPmLrJudvxsCitjhgu+dnO/6AhPl8AN
	QFqF4Enj/Vb3Q+fgTarE6yUs250Wf1tXT+4jSNaPuPH+mDm1a45f6Jfr8GBBl3fIM0O7OHwXwkJ
	Ad8hu9+G9cyQ4jk+tXra13bBOi3G6xSv88DpKlMvWFV/BmaXK0lrQTnvWlYhn5/LOb/GxVN5qVd
	mL8JN2pRDBsavJxv0NYmjV7t4iJAjkOu7RrYN5CRiPW1PROO875mWxA2Zc+7bxgP1SwjXPtGk5m
	ULBCRYy4XCK
X-Received: by 2002:a05:6512:6c3:b0:5bf:d2c5:a585 with SMTP id
 2adb3069b0e04-5c5189e7a06mr1968297e87.66.1797273678500; Mon, 14 Dec 2026
 10:41:18 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
In-Reply-To: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 13:41:06 -0500
X-Gm-Features: Aa3M54r4BFFJRdnvjI9WdeiLKlnTz8x6DN_ORBteKkxC_Z4yK5h1YPOrdLW17_w
Message-ID: <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	Magnus Lindholm <linmag7@gmail.com>, Richard Henderson <richard.henderson@linaro.org>, 
	linux-alpha@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 16, 2026 at 10:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> w=
rote:
>
> Add the alpha perf register tables so that -I/--user-regs and
> --call-graph dwarf work.
>
> r9-r15 cannot be sampled and are left out of the mask. Perf register
> numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GCC
> uses as the alternate return address column on alpha, so libdw's
> frame_nregs is 65.
>
> Assisted-by: Claude:claude-opus-5-5
> Tested-by: Magnus Lindholm <linmag7@gmail.com>
> Reviewed-by: Ian Rogers <irogers@google.com>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> HAVE_PERF_USER_STACK_DUMP support", posted as part of:
>
> https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-17654742226a@g=
mail.com
>
> --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> and frame_nregs), which I sent to elfutils-devel:
>
> https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760216d=
fb7@gmail.com/
>
> Without it, libdw rejects the thread and perf reports the error;
> -I/--user-regs work regardless.
> ---
> Changes in v2:
> - No code changes.
> - Fix the link to the kernel series, now pointing at its v2 (Ian).
> - Link the elfutils posting.
> - Collect trailers.
> - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-regs-v1=
-1-2a5940e22548@gmail.com
> ---

Arnaldo, Namhyung: do you want to take this through the perf tools
tree? Or should we take it through the Alpha tree? I would like to
make sure it's in v7.5.

Thanks,
Matt
