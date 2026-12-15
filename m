Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315197;
	b=ejV8cJYe70pxUIw/izV6jZOVzZde5nQop279biVDY5b2s1Gw7dLk1OaZ10HIqUEXlWcU
	 BebTZyWO4K4HVJnmNr65XqGA7ewG1SuClq7eDy4lv1MoSgBqpVwGY2bqiWV+yLi5gkqUM
	 vayNBsJabEWww8Ylgj87yUSOOnEwcr6FFIpH0XNKSvs8Pi8aw9KMxqC7LeISgjoSBydo6
	 19XrhDu2sTDbubllRRPweiolKBb+15funOCfce5Zucu+N922ja2jjwM924TC+AQKP93gN
	 hDmTsSyFvX5JOQTT5R+7tfI5Kk/nbopFRouFPJGoMyJ1Fvo9wNrdDtRQu79IcVeKelQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
	b=mbbFzzADkP+oN3eRmtd1xcwq2XKkbBVzuC69uZ8AcC7ThxNu2hHBA4mzUrdP4sjDgOg7
	 mOUnaucZpiv0I1cXIXcwL/i20Sf/T1Rwo/NTJdSSUeMRMUr0rte8H2QX7i3AoN6MA5L/x
	 CuMCmGaQftGyGRKlO7VYTKZdiQmuMGD+eJqMy/NJ0T9Zykm9SWgAAcfxFIwa7b3X6dHzu
	 SyIN52Fh9HyN9dmVJ7vl5lsMKT+aRRcZtSiI5qwkdkbmra5aHD+fpvE+EWTG7ipmVw2Up
	 MOVKXqhbjcn8CFtnOe35v2DorHJAxroxA3SNTY0ymi1gQqD281cy2Mj1fykK490Sung==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VijhMN6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCE3606A321
	for <linux-alpha@vger.kernel.org>; Tue, 15 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCE3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VijhMN6P
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c560b2eaa55so61087166b.2
        for <linux-alpha@vger.kernel.org>; Mon, 14 Dec 2026 22:13:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797315195; cv=none;
        d=google.com; s=arc-20260327;
        b=iCU7PTZZoBy9H7lPTLSif30ULGbhdxJLRnKTcTQPb0HCfAGNPNdrzuP95NLG+VhA6s
         j4ep3xjTwQpYF1NYLIxJ56csN5yw9TM1Iz0yWbv0WE/s4xTaMMGZr6/8D7GJOqeCbxiA
         b2rCV7WiSn3lif4dqA4FuV3bSnUu2ruh6iieTeo/aT+tZ26gIkQpqLBoAQbAESX/98lo
         pPjda7x7N+cALlU0+MVgwvw7m6JmsT6vRvlzZJDG4kkuYSvOco7+PFLbHyoVu23YeGeJ
         xpR6b3QVTuV3UrvjaDKZoA+xT8Kk9qJs3RcLErIuwOwRY8HDR8P5JOb2a6miqarUIzwc
         6ALw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        fh=6OvW6zN9B2thjWVUDtp/hYZcQjjOevKSA5F4cF7Iv5k=;
        b=RxDrFLTC8pLRWW3tIoxTKLDXO22i5wwHdnzacOK5JXjhIe9M5dQDkppjBuzY4dk+4j
         HCcAesn1Ufmt9qFB79hClqAGIjf89TWd5HloQeaTm9rMDHDHjNeCvythMTHXsk2hByg2
         h7DCT80jGZ4BSYf29rYx17yJNA3EyN59cfc+D3D51uLkR09HjrK5JeU4W7nw/bHvt9ZA
         FceEQGEKEUZ6IyBee3PFc6tnZ7tqDuwouyAXky08K5iwbIfUDgb06Y7sJDYRTzXdHAOF
         f4ppfTEqeMNxvRqzBXwIk3ZyFW8uWgr+6mdGvcUIj4QucnCy7oQG/BjQg0vkKhPOnpqr
         Tvyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315195; x=1797919995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        b=VijhMN6PjOaZfT2154utRYZav0tcfFWm+Lo2duj9iUKTU8IIgHp8rFqns+X7MpSBGZ
         d5gn+vfEwTsS4HRmBN+qbYRn1xPpswEvSX2OhxdKkrrMzHigZVzkXmgTx0nqTYJgkfKQ
         LxK0It0iJpFVbHLfQp3weNXLAELMEpem/ZGNpl/O0C4dGOUq8DmyIpl9Y7AAGznETOdp
         HrLTSkimH2Tu5vMq2+W77qAu+i0xwUlsIUT6xOOh2jZdH5rMyK+moxzqpIERhm7SYZrD
         75gw6llndrFtqzKg1tIzYd1zHP5QxT0niuG17DjRXXkikLRU1r2OQJFCjmfpIG4RKiTv
         zsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315195; x=1797919995;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        b=E6FzvdwGmyssm/JWjoX3XJcRaalYz+yijMw2J0ri4MTjGMiwmza29Fx/R0Ve0LnBLV
         XOyCaTl2mAM6afM8NIrHrUNVsKCDDVZtXGv7GojJNC6pVQiWIUMGSB9PTLYR+3Ly9K8f
         Q3qYYXqz9HZrjc2m0aH1BXDCeYUyuevJL2BKF17yht2yZAx4KkqLJc6rRowrAQOfU27/
         9x2Rd7TF8ku8BmVmyH55MFYlCmX/Sqi0Q7gOXASfG10H2UMJxT0NzS9D7MlTT4a0QIp6
         s66+s84GTaBpFiZyJfyH9NfSAurY+v5d1NjXLBovRFl1Suc4jVGWpocWfom3+ZXtapVZ
         JN7Q==
X-Forwarded-Encrypted: i=1; AL+hErF/U+bJbwuhdUIOMSR1da9y5X0smiY3IO73wFdi4/xQy53Wzkb5kgQohfNENeJmnk8OuuwDCDBA4cXkjg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FEGpXp8nU6xS6cxMq3JNvUSY83Aw2MKYvAhx8+1k0AYALuSw8
	4kocapuUamuCudX55lhevTLRTzj6+erLYdszCstzYgrOSZncI25WhPeHKhU97l7F6y42C2yOjJo
	UXwPxeUIO272HQjT/uBKIMJ1VNnHKW+4=
X-Gm-Gg: AZFdTZf/nL7paS+S662JiogdsCgtK/spRdzmegvyhxNOoKzH+YLodnnfpAEyQ8OLojU
	r/KH+Wz86r//G8ZEAA0wJ0zMOZVuuEt2RTzPqww1avphTTcv4YIflLBBBN4/VgtQbSkHovoxqYO
	A3JBZ0MMAWimYI/lpaYoVaB8jNJYkfXVHwzL9PXtPA3xPDXvv927nLAOhB8XjnZ9vLJitC4Hphs
	zb22LDB4fgP7RNedo7v1vWHaG10cZuLGU0xeWIquN9R+69t2BdIoUqQO1hH+Xv3OnxaPhHEqm49
	iNNYUgLFW4l+y9l5n35vlYMntqlW+5TU1vC9zZmIGiaDxM3bB+SyH/F+hUfzpNfq4qC7j5fsFcf
	ShT5SdRbs6ir64Xk02mEfs5qZm/0s0gATiIS48AmCw7xSR5WZzmlY5Bg7m34N9R+MzzTNgXRI6N
	Ol29ecgRuvRoLJPH20+sqYgnM=
X-Received: by 2002:a17:907:5189:b0:c55:a853:5d98 with SMTP id
 a640c23a62f3a-c55f3853f3emr506263366b.10.1797315194808; Mon, 14 Dec 2026
 22:13:14 -0800 (PST)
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
 <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com> <ayCsxEtrZPbJ6t02@google.com>
In-Reply-To: <ayCsxEtrZPbJ6t02@google.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 15 Dec 2026 07:13:03 +0100
X-Gm-Features: Aa3M54qM2TEGe9xwu1n4JAimigQ7rt7NmZqYhT70R7wsy7WSaYbj_iP9CZ7z5yY
Message-ID: <CA+=Fv5Rr4KAf5Tx522REghHx=YiYCh7yREvgQha1SvjK7Om7kQ@mail.gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
To: Namhyung Kim <namhyung@kernel.org>
Cc: Matt Turner <mattst88@gmail.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, 
	Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namhyung, Matt,

On Tue, Dec 15, 2026 at 3:58=E2=80=AFAM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hello,
>
> On Mon, Dec 14, 2026 at 01:41:06PM -0500, Matt Turner wrote:
> > On Fri, Oct 16, 2026 at 10:02=E2=80=AFPM Matt Turner <mattst88@gmail.co=
m> wrote:
> > >
> > > Add the alpha perf register tables so that -I/--user-regs and
> > > --call-graph dwarf work.
> > >
> > > r9-r15 cannot be sampled and are left out of the mask. Perf register
> > > numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GC=
C
> > > uses as the alternate return address column on alpha, so libdw's
> > > frame_nregs is 65.
> > >
> > > Assisted-by: Claude:claude-opus-5-5
> > > Tested-by: Magnus Lindholm <linmag7@gmail.com>
> > > Reviewed-by: Ian Rogers <irogers@google.com>
> > > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > > ---
> > > This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> > > HAVE_PERF_USER_STACK_DUMP support", posted as part of:
> > >
> > > https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-1765474222=
6a@gmail.com
> > >
> > > --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> > > and frame_nregs), which I sent to elfutils-devel:
> > >
> > > https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760=
216dfb7@gmail.com/
> > >
> > > Without it, libdw rejects the thread and perf reports the error;
> > > -I/--user-regs work regardless.
> > > ---
> > > Changes in v2:
> > > - No code changes.
> > > - Fix the link to the kernel series, now pointing at its v2 (Ian).
> > > - Link the elfutils posting.
> > > - Collect trailers.
> > > - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-reg=
s-v1-1-2a5940e22548@gmail.com
> > > ---
> >
> > Arnaldo, Namhyung: do you want to take this through the perf tools
> > tree? Or should we take it through the Alpha tree? I would like to
> > make sure it's in v7.5.
>
> Is the kernel change merged to the Alpha tree?  If so, I can take it to
> perf-tools-next for v7.5.
>
> Thanks,
> Namhyungll 19 failures are known C-variadic cases reporting E0658. They'r=
e scheduled for the subsequent opt-in test run.

New regressions: 0
>

Yes, the kernel changes are in my for-next:
https://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git/log/?h=
=3Dfor-next

I'm prepping the PR for 7.5 merge window now.

Regards,
Magnus
