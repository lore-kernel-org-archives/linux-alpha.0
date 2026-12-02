Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254653;
	b=c8hm4Mk/kA7Eimvx3D7NjK8AW+C82p/wjLs4ILWxnhbD4asRy1c4vVs0NsA++BV70NM5
	 te+OVn2GVBCAzBHpUS/jjKYNm1hbsJ2V/FGYeeC4X/GBB2wpntJymarolty1yh9CopXft
	 QvBOzdLSyYcmc9AxksIZPKHNZWct/fgf0Qj4FH4j0pXVkFubKhuTvqchbQeR30iY45Co5
	 PZlo6W63ajsdrLIThP7j18wehMaqbA3/ba4IyQ0r6k4t0mT0xDsiYTk0f/BION1ZzC5Kl
	 3U/ro3UQluEz+g2P2zyoPCJNf8EIizcVV+mICxkIXxCkt9nlNlO2ZPoPukL35r2rd9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
	b=E4PrsRAh/bCkw3+lT6QSD30WmvZLkAmGCZC7tEicH/KZzlXLs/4RSvtJV6CoNquT2M8e
	 vpm1LormLOGpVrK+bHghMldFLqVteGy+PvoaCaP5FbeSdlbUr4oKltvchWVIOapdknnPc
	 c+leAUi/vcLP99lGHPLOLTpF8IJfMDwheHyIQJDRokP2I21Oz8E8xsNIArrJ438XKIxe9
	 10JfsIjN64RluK/vJzG5qAStnUPbHqjy51qIvHODA72MFj4radpMc5sxIr7U+Ht9eBh0u
	 z9p1o5cRXkX7iExGtRXdXcsIXteGSu43T0o9IMc+CJfmQarEcdLuzxhM4Lpj3c9/8Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1FiePUd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97645606A32F
	for <linux-alpha@vger.kernel.org>; Wed,  2 Dec 2026 23:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97645606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1FiePUd
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a192844so1677670666b.1
        for <linux-alpha@vger.kernel.org>; Wed, 02 Dec 2026 15:37:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254651; cv=none;
        d=google.com; s=arc-20260327;
        b=sJns0H8keNUegOa+SPXl3DuOHsbaHNJarA9/ZqhClkpdfy9MWVdrOzq0W8qWC1YNV2
         3mv+4Lv34bmR9d6kq1QEyzICh+Kl7+3q2jQlpDiO7iJHXJeIansjijsHagMDMn8cStAe
         9qB+3HbAwZBoOt6kXbbSUItccSP/iRqfW6RSrlqz5TjlRs0OUdfvxO9J1Wc5PGW53nz+
         P1Uvg4Qp574+CGA0bbI1NdJSjYnTD+mXWMJyR2gYiyI9lrClmzxxmDvxczvU1XmJEiCJ
         c/5hKfwyu7QKJtZQJMF9xTZGAuk5S5gVz0jECK7HrG6Ku55HDPnbxEUtKEEf7g3AqzF1
         bbEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        fh=MYumnKMpS4Bp5JJYsDI3WkPmXVgQ7MRolzlBD8WnXFI=;
        b=mfCtvYWEwY3OrrkLlVzblydVm3HHmUcKkH/oiCh/VgTf6Wmu9rSWVEEKyzv6jX5N2x
         ZAJY08e661oT9whTQuKLd6JbEwnK+dwdKFwxt/weio0GS1WFi/LdilTertWN2944piW1
         0QsW9KouDajmml65aRUynCJ9t3ngPaBKyIy4L8yWLIOMYwPCn3BjZhicygwkh0M0MPKh
         EaKSUsPtZzHoP6jxggLV3ZkRPaq1+MiB5ZrYcBEQwj5JZx7lrrHFusxYCWl+B+18u8pk
         iu3xKM0OplhrTRCZGOZ5qCF7g0x42ZPvEgDVYyZBSlpmtdhRLaPZ+xvOOVvUIqSAbMWq
         ijYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254651; x=1796859451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        b=E1FiePUd0LroahfRcmmBf27TyHXcXuqOVfzjHY8zjXoMcuFhdzx4ZU2ZFDAmotwD43
         UpJPqe2daXuSVzXeUMR32XrYf8CrFXT52V/aebmf46MYZC09SQtBYvsw7YzFb5F9RnFS
         yXaYc//JivjZYMCDp2/mKaeLRuDFLUmAY9cOmTZVhbTCxSGfNxLkLGfrmU5KDaavKQJk
         5bNmyZkdm1u1ZnqqjgXOxjnbn9uxgj+9uSMLJRRUdeGNty6B5U5zmKOINUuVcguRXqb6
         YqKofATrqrGB5MibVnUtac+ThKPZP5v6Vss9XA6RlKQQbC/EWG/kB6p3anN/wQ5rJMp2
         7dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254651; x=1796859451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        b=IDhLvLQ6JhFNEOi3bbxCU+sZD5L/3iP/F+LDUpYlfwwS58077VOjXXiOxTodJtRtFn
         xb6H6mVDOdLgCRo/mVpXN8v7GlbtiCJpnklqh17BNq8a8a8fV6WkpO8gY/voo9Iud5E1
         TlQH7i0JkBMoWX7LAZu7Zy/HcxLHzje8pe163/qCgCM8TcJq2ZQsUhYys2vht11pT1eq
         ZFYqO/MryJDu0FUrV2gDRUd+o/2N2UA8eYA8yvP9ODV1tH4O9HDEPmwDFmO2v3mOqAG/
         dAcYI+94XPAaVeaZy5xM83F/jf0+DHJO8CPpNhMwO3uVh7Xs04nDBva+LT8LMe8BSpVr
         AjQQ==
X-Forwarded-Encrypted: i=1; AL+hErEti/mu7UdeWnRLcrBmB9+ivDZMmbxq/2AJ5S2lKu6YkfKDgZIev8YCAHxGw3NDCjkaOe6UWRuP38Z4AQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+eTOBZ19EV0e2MrKfAwzJTkgIhgpcSo2lFiAM/Q8EMWlw7W8TJ
	2tam0hVtDcWzBtlgqMjuIsf8cqJ3nuRhvYLIUif4omDSNa7Mh4MVsvV3Bu6KQX842iQmm6Vw8+j
	vXS0N8fcFpM1hyZ6CiLSV1zY2885aLGI=
X-Gm-Gg: AZFdTZeZQzeB1VOdYyB7+PQRwGE4GGVqhySza/vX/EZ5+UJ3LH023P7KBAfWWfvYZ5V
	qL179KI/pIDVW7kEJgggVHgctpaCFVgf1/SeJnbVPU/+8fdwiNSbP7LSLemdZACSIr0BABsFQ+o
	4YhxgmbeIXOhe4nP15QbhYzD4jOOGl2dOG+ngKwVxG4dHDm7H+w3TtQp5twv5buATY2GIl6XapO
	moGRuyiTP1tWBszHw56MkphTICuts2KDCp7CMHj9Bx/Gs1jGhMTmsN9LXe/I5jZkFNaoRebsgLp
	U9aEQcdQy8xVDKmQpmKopXZSwXT3uzaOy2PqLJX3ALBoE12ij4h1CC7V71hvQA4ntyzcvYZ8I0J
	NqSCym3M7MZ0YbllJaNkwUJF+4ORrn4zBJjgz2kMg5UKeUePydxEDDqf7sOTNjGK1buKa53ajSE
	kC6RKcK+/8pjo0EJ3Dd+U05g==
X-Received: by 2002:a17:906:1c08:b0:c50:95bd:e491 with SMTP id
 a640c23a62f3a-c513a84b2cfmr2616223866b.28.1796254650917; Wed, 02 Dec 2026
 15:37:30 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260816143835.1068971-1-julianbraha@gmail.com> <20260816174129.GU2636677@ZenIV>
In-Reply-To: <20260816174129.GU2636677@ZenIV>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 3 Dec 2026 00:37:19 +0100
X-Gm-Features: Aa3M54rx2hckz2MhNjDbIbtwPNCSJDFqfG28r29H2jdQ2LGS99vxCPZo4oSZuLo
Message-ID: <CA+=Fv5ROLcA2_LDsV9xBJFOr2GcotTAPQ_pgFBZxKzWzGa=C6g@mail.gmail.com>
Subject: Re: [PATCH] alpha: cleanup dead ALPHA_LARGE_VMALLOC
To: Al Viro <viro@zeniv.linux.org.uk>, Julian Braha <julianbraha@gmail.com>
Cc: richard.henderson@linaro.org, qi.zheng@linux.dev, 
	akpm@linux-foundation.org, geert@linux-m68k.org, catalin.marinas@arm.com, 
	rppt@kernel.org, joao@joaoff.com, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	david laight <david.laight@runbox.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian, Al,

On Sun, Aug 16, 2026 at 7:41=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Sun, Aug 16, 2026 at 03:38:35PM +0100, Julian Braha wrote:
> > Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
>
> > meaning that all references to it are dead code.
> >
> > Let's remove this dead option and its associated code.
> >
> > This dead code was found by kconfirm, a static analysis tool for Kconfi=
g.
>
> See https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/

This patch and Al's earlier RFC have been sitting there for a while.
Looking back at Al's RFC and the follow-up comments, David suggested
dropping ALPHA_LARGE_VMALLOC, and Linus questioned whether Alpha needed a
configurable size. Julian's patch is in line with those comments, it keeps
the existing 8 GiB vmalloc area in a single PGD slot, so there are no extra
slots to preallocate page tables for.

Julian, could you include Al's rationale and the link below in the commit
message? The old code relied on the fault handler to propagate new
PGD entries, which was racy. With a single slot, later vmalloc
updates go into page tables shared by all address spaces.

Could you also clarify the comment in callback_init()? With or without
SRM, the vmalloc PGD entry must be set up early so pgd_alloc() can
copy it into each new address space.

Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/

I build-tested Julian's patch on Alpha for-next with defconfig. The
kernel image and modules built successfully.

Regards,
Magnus
