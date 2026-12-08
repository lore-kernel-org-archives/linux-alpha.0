Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716473;
	b=hV6BM2LdUz6bWFFQvrR1BsmhrDocQQVqbqQaGstSLeZ9Jt4zua4Q3L4qLVzlPw68p2G3
	 iWR3/1NN8mOiHtrR9XRIRTsGNSpZsI/lipLnOYHSFWNIRIXuKB46a6XT9VfzDGqIzMp+L
	 AajDbM6k1fFdGiAtXorfRHfojTPTCkO3O29GaH1y5Fog/vmSqe38d5fIeIOL9oubLytnA
	 cF6y8+Meyr6hMyZxMKg6MLe62DBk7IzhbzYsrKRDoJTT8ZFz0nRVU+065rTwfkKe5Et32
	 NIXxfhdfCIAiAxOKMUPZENknzA8Ig+fJ6YpnCiMbXEo8XX2GWyGX/dIoaIyHqvB0xSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
	b=lfrL3DDxLNdakJBLMJ3/bfUP7W/6nhFdlBsxaBwXdG43n8mfBrczOdqlS9OCA1ynEaWJ
	 PolxSdK133oSrt4NjY/KNKHOLvHxLpUP2/C+9F+MtzKk8j1lNy2nLoHr4cTUGmLh3bW2d
	 OBxlDOH9y6nBLst3nH2eFwdf0H305kyAjbOVm6Jj9bdQNPamYe+BnZuBrkMJs9U90Z5Pp
	 7ZPEUeAmnYuC+vhrZR230liVIJPpvdI0wtOI0byjeO0wtYeH4pzWjFCIPak3peI10Z0Nj
	 crpthOXDsvK1TOqqsxJ7Jv0JjF4BjpD+KpAVEtMBsGfx5z/oyJXXanIJcFWN6YMMF5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gY98oSMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B8A606A32F
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 07:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B8A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gY98oSMx
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso506936466b.0
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 23:54:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716472; cv=none;
        d=google.com; s=arc-20260327;
        b=eZJ/+Eh3XuiTXtUMerpefQOdTRLuYe6zpfb+SKNOQXrcmj3Q1rxTKWp88g/hzuD78e
         pK7s3/Bd0cmCN/yU+I1gYxKVQQPXlhmc1wVZLE8WYJO5+TMgjAxQOyzzEb7AYzhIZDuG
         yggSdG/uFjnOsyklGICPBXN2yz62Pbn+481YPWAMoEOt+23XXw6m4XiqGJbbpGnky492
         oLTGuKUU5G+VXv/W306EqL6HHXTKP2ozzEx6MPCM6aCyzm+3EBcivZ9vSIz0CgtHW1ML
         dUqbS97KWTOOO/70Nc/KON9ADdHeWijX3NqMIjicWf4goFxVIRVTK1IIx2wkkVjeWE1C
         T0sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
        fh=0HAk9akgwbya1G6Pd0pkQ98GZUqOyWylDE98EuGrjFI=;
        b=cQ/ovLZpliGwhGnCgWpi3DqUhjAY5OhtRYNe8ONEhP8octkdkQC53+sNWdMFfxqFOu
         nfZtlcNgLGH+VUU2tJqDJgX91FQVUaT73z398S1kGdPBixqbqz7mjZs9mUUgxrzb2m+2
         Kel3Qh80vn/oWDzNUaMXKkbbYTGzcjOCQxiz6Fx92z+II60O/W9fBgWTVN8XlBA2k411
         9atV9oLcnTTLiRaPbzoLi5SGwhM2vduBBHhLzlfHH+qqIcb05NvfC3Upp8XNd4GwFl6D
         ZPM3vNt+wfFSMEtMzlhO7U2UgrKHZevRzQ2hbJQywiyFKMh2Cw5N1U6QcyGXYO3p6vGR
         BoUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716472; x=1797321272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
        b=gY98oSMxq8uHcWdJAdbUlQLBsavc+g6eJ+wM0kj3uw7Kufjo91ZziUSO+aDXhYwzXH
         +IUUHr55+VOoFyxeJ+oKTC85UuIktloLBAiTdyPAxrq08kZYqQ+0jzBPsz1igtFnYfmV
         0edKKOSTpr806XicKlNfrkub6Qa7ZCsYhaXPt+IWme8Pmh/UyrsTZaXbS5FiHugfJqJZ
         rJMgzNVAlFRwiwZdfd3j5XQJ6MrIrbCDFqukWGQN5PaUnXcc2ZVy7VX/COaupuvt0+t3
         RPOxMkAQhFVmdhjiXWkIQWIj7VwJ2ACH76wSm6gEKb5pIG3g4iAjPvJNoz+svrq45YvB
         Va5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716472; x=1797321272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nv+wp7i1Pp3EaZvxJSPJtfXVOIpoIZYviyw5TdZ9Jgc=;
        b=H/eE24eRtAYaPhp5Ltx93zo8laoxlZSifamhJUhy4VAUoYH3zdgeT0tYmnXnlF6ehM
         7jZM1nNnXTTLm7+6T2Ui0cZ/QadjsY0OUr2PywEhos19bkfbjcWMT7TT+jeaKUjqvAoG
         HCt9ppas2tonGZRp57F+VcgJT5iIUl+7znOJVrXgWC9M100oLsy0m3i2reQqmRHZQAj4
         JfgrK579xK+Kl/OTX+BoeXBjieLm40tDhIAcE5/7bAcyOk8wjciuGVSVQ1IdkhAzIvvR
         F8FZDwq4h0CUAd9UJwv2w9zbXTR/Wk14Jo6UnWJBV1btGxxxwZrX88vvCjkIwCcypq9a
         bDaw==
X-Forwarded-Encrypted: i=1; AL+hErFs3zdibbKQ50NFswT0fu7ZYIxuA5Uitr57aeJhJxm/kY/HLnHXwAY1LAa74iQZU/oWnx5OtBSDcGs2mA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9uOQRyGEtbYoxdMVJYqa1b/dChGpmfr8EPSNiFGXe0UXt8AZwd
	twrp9Y5mO2QXahC4W4pz8UBl6jdOOn8Tnj6BpqbHgilHkUGu9ZPi1hyDRSWatFppz+eOWeyFeCd
	s4+UpGo+CJOTmAffjKrJCfz2t3m7le4hprHUXV8I=
X-Gm-Gg: AZFdTZcc0dHIPwXA42/vs8JqLyMpkeD71IX5fKA3GHWCoCtTe5RGrjCSO/ODIsEsATt
	1CNP0EqKm5B5JlzHrlAXfTMR81nGhdZChy1KRgDlYhY8lLOj3/qK41Wnb6JrxxcwrpbJjK98CCn
	wiw8unTVgbkA/Z8BihiT0yYKLCkC7S5bKeqE0Mjxs/OwvTA9F0orloNd1QOOzcCjvNBnXNgPyf2
	/QVbxUL/5qnNIoa9zUTr54m1qSaWpLHm3z4i0ggVv7U4pv+h7LawFCBTCE/Jf9IHBN5VHgfn4vC
	TAJTDKjkVoPKe/xjiVqw7MG7eviHj+k+CHU46AJMjGDG9yXcg9pzm/HLp2aAozXwMjExprfoLB4
	QdJv8yMtVHWo+CilgL4E1JRy9YjF7Rkjj8V8IjY/g0oDUw/4xQg0luIbGrq+V9Zbc8U0kt4o6hF
	0iCQeyIzE53CdtdK2/D4e7rUwcAI7UxeKeBbu5KgFRtOoM
X-Received: by 2002:a17:907:73c6:b0:c40:80eb:c543 with SMTP id
 a640c23a62f3a-c5261eca96fmr795325866b.4.1796716471678; Mon, 07 Dec 2026
 23:54:31 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com> <20261207-alpha-rpcc-smp-v2-1-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-1-12c3c524cf34@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 8 Dec 2026 08:54:20 +0100
X-Gm-Features: Aa3M54pnvgMdxJz3-22OUZltahCSqhL6_ax92aUgGuof86WSfkCJC9uoC0z2RZQ
Message-ID: <CA+=Fv5SqRtkoPm-gEa0djT-Lsjs_6zwZO2MJ+msP+uxJGJmzhA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] alpha: Do not oops on WTINT that another CPU has emulated
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> Where the PALcode does not implement CALL_PAL WTINT, the instruction
> fault handler overwrites the call with a no-op and executes an IMB. IMB
> flushes only the local CPU's instruction cache. Another CPU that already
> holds the old instruction in its Icache, or that faults on it at the
> same time, still executes the CALL_PAL and takes the fault. The handler
> then finds the no-op where it expects the CALL_PAL and calls
> die_if_kernel().
>
> Accept the no-op as well: the call has been emulated already, so return
> as for the first fault, and IMB to drop this CPU's stale copy.
>
> Fixes: 7f3bbb82e0c3 ("alpha: Primitive support for CPU power down.")
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/traps.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
> index a4209bca3806..e2d37585cf1d 100644
> --- a/arch/alpha/kernel/traps.c
> +++ b/arch/alpha/kernel/traps.c
> @@ -215,6 +215,9 @@ do_entArith(unsigned long summary, unsigned long writ=
e_mask,
>         irqentry_exit(regs, state);
>  }
>
> +/* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. =
*/
> +#define WTINT_EMULATED 0x47e01400      /* mov 0,$0 */
> +
>  static void
>  handle_entIF(unsigned long type, struct pt_regs *regs)
>  {
> @@ -235,8 +238,16 @@ handle_entIF(unsigned long type, struct pt_regs *reg=
s)
>                            the insn.  */
>                         unsigned int *pinsn
>                           =3D (unsigned int *) regs->pc - 1;
> -                       if (*pinsn =3D=3D PAL_wtint) {
> -                               *pinsn =3D 0x47e01400; /* mov 0,$0 */
> +                       unsigned int insn =3D READ_ONCE(*pinsn);
> +
> +                       /*
> +                        * Another CPU may have overwritten it already, a=
fter
> +                        * this one fetched the CALL_PAL: its IMB flushed=
 only
> +                        * its own Icache.
> +                        */
> +                       if (insn =3D=3D PAL_wtint || insn =3D=3D WTINT_EM=
ULATED) {

This makes sense. A second CPU can trap on the old instruction after
the first CPU has patched it. Doing the IMB on the second CPU covers
that case too.

> +                               if (insn =3D=3D PAL_wtint)
> +                                       WRITE_ONCE(*pinsn, WTINT_EMULATED=
);
>                                 imb();
>                                 regs->r0 =3D 0;
>                                 return;
>
> --
> 2.56.1
>

I confirmed that my ES40 took the WTINT emulation path. I couldn't
tell from that boot whether two CPUs hit the same site concurrently.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>
