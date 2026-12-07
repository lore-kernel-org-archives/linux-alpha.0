Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679584;
	b=xP5Vc2sGmkQTLBLYzUKU07InDGzEqG7oDLppqeyXtYXDQQdC5gy2abtcJFkKrADqX4Vw
	 RfjMC8+Ed1WhJZd9D4I9Wg6RWBJRCFQ7CkLMjR8hUnv12GQrmAQg0G99K+r9gYNxEp+BN
	 HRkhHUYadlddVdCBZKvge5vfNAP+sCZkC0qwaEKiBvl8hbq0Ho8YrNVfZBYs7I9A+2Wh7
	 RPDqgZqaOwJfhEhqGsYECesaXNo/LLvMqmWoPA3wSnG2e4PjCmlC7f8FMEp68RzL4Fg4j
	 hrRvZyvnRy2bq16jeq8Id1tJu1uTFI/HoqwVK7fCw9LDhxkYOr6j+DGrvrPonc6l0hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
	b=hpqTLIGh74ciD0wL1oX/McJ33HaJfkgRHGpb1TnFpZD9LApDdXbQQv9kRay4HyXQ05mM
	 b1DQaLgLKPIHvh5tO7n5rnPtdUKsn7YGLWryQFgz8Ru/2vNUJbMfRtsla5Kjpz2iFBoux
	 2HYRdcgsT1hkauoGGTlWumpIMgHKz5/3SlacNBuTE7rID1QGmBSPuqRlfgdsDBYte8Dv6
	 AY2rmB5PfCJ0YHGQ9Ufbl3PvqPaltd4YijuJzXGZj2D/2ivE+EbwIxvj1tzqMBvuYX0n3
	 YVSkZmM4WJODMRnBd2gcc9rciunN56Y6HPav5DOA6vOa7QKc+qNgp4ifetnY3C5HtRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHrPDxLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BBF606A33A
	for <linux-alpha@vger.kernel.org>; Mon,  7 Dec 2026 21:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BBF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHrPDxLp
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso4668575a12.2
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 13:39:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679582; cv=none;
        d=google.com; s=arc-20260327;
        b=gbSr2By9UJRs80WvU7gcd+gbh6CeFsSYh3FYUrCCaSsaU2hfPKSvFViU65jAFiF5jQ
         r2z+EwRTLagvjYhOk06F1ZOPPEOXutvril9O+92tlyqp4h/OYEOLoRp84TMXmGLqTVmw
         uE+jbxAk/5IfqEJXBWs76pqhKoYDyDj5ENyUwDmgiXXRNzQpACykmvar9Zdev/9rchXv
         YlJFSRJMTiJUDNg97OhiI5h+Zq4ELeVl4HnrfUEtohxEzvnzMPZnebQAkA+iLVd6Udp0
         tf+abNiqmG4nMxfaSCw2KLbLrwJD2GcwOm8jLlKVXnSubXYpcktLvHFF214151oIXCi2
         Fl+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        fh=unJe1ACBJ3+rAWb6ZI9b7WfQB9y3Yn+WNzAPTVWOLRE=;
        b=pkJ9pT6pl/0n2a3AmR5FDGIZPqudef4R0jFBgflk/l5VwyOf1/yH17Rfc/nxs+sZle
         RSx+U8rHKElG73P6Q+JZKUN5oTpi2ddPdIXLsoD0R1zz6J3L/1dGKhvgWLKClgFgOKGS
         VhZyw7nGpkVDIOZHXaspH9WrXkhkClDgzZ/xC/iMh7fR520XOxecrrK53AiHvrZ3TKDv
         16fG5tpCzWLDEI+LKKLi+CesM0YTFVLJceaffCHVexKR/RsYj2zGHNlj1UUisWPRt2w0
         2bZ7j9vBKko64CsnjWmvcXIZiKaRpd0gYHu7MsoXDuibYyTH/V022LVn1vgKLZRGFLAC
         eRRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679582; x=1797284382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=xHrPDxLpCAhHcAx4eS5eJci5a5SLu4sl4DOsTlj3293kAOwY45rWojnCoLX/KFl4Py
         ZtMKVRr9UxESGYfpDvHnoh7wBkLdBvbxUYDYiZVuARhxud6oRDYsagTieZSc31OCkGY3
         /yejMIAHstwo+YJCwSlzKTr7uLWrVYR59WsF4MyGL1PChaWwG2DBRmnlO70OXQvq2Skv
         /SI9+OJDXu/cxh5EAGFiq9hRtkQeEgfR6iqSyL6WWe1TzsUd2VF+aB/b1gMz4P1b6vl5
         mNtczZ2gh3pjJzF58+14ln7lath5GXol213li/47trjHGcpsvfXdZXfHvbHMsVCmhtAJ
         fdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679582; x=1797284382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=Fff/16aV5mf/7nseUv1SpczwIczFfv9NZdgxYx5uCP3DA2SjMmiSif6m7/srId0uiQ
         ee8WGV9SiM26DrR3kgaqCRnVPlPG2TP7tGlM/YT7Z4RGnMRqVOS3iInuGampnFrPELn/
         bvP9fvEUw3Cw+aXG1STApHGCZRNozfBx2fUWsG4HrPkNgMfUNyBP/F1my13RHVPEgW2b
         fB1z2BgPF3MwHalVNfPG180KJmi55ZOYUWbc/UXhRJKv5rc0RRm1lRGxAZ0KhsDBl9hO
         GN79aG8X85F3ckur2D+sNYjdMbLKlKUmlSnDjXLd9zLJJXUnsem3C9jXeLV9UW1aYqr0
         /ADA==
X-Forwarded-Encrypted: i=1; AL+hErEE+V2QLbBFQt6o0Y9DDgDtArNF4V4LxJFVidDmZHV9zSlEQjFdomDtjHTTdbUdSve8cqY4QoTEKm6Z8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF21+X0al6s1sgQWHeofEHLZxCVAL3xF3mYbHQllZAHmnuiWm2b
	x6G9XPWf19DMvAjK1rMsJQVt9tMOVmh0ToP4FUArNMHOy9sRNQJT19z/uGe1UsmbGd+Y9Aoryz6
	9GLVgMCIrjB448cbePKndWzWObJpcxvY=
X-Gm-Gg: AZFdTZf+sYGeysnIbx3CWTwM/sErOT+9QRi9jAJpMbrA6TicUyF8ZdEfP5+NWOzf0rf
	jn54Zi6OochsBEZynfa+pTJ8TUE6nuaGGGdBI8M0yLe9V8duLUwUBX2Iasowzf0x1JCvAuLMbKu
	MZKhStJc/QUuVygdOyswMYR7llRgDRIguZapTBTzDOkUKr+pVp4c3O25YOWH8/KU8WbZBH+oI9l
	vjgf2i7IAq0HwcEeAcIhxb8tEFhChtDyjneLlkQA+i2acmomlaT0dWG7ZCimYDiFL9nl5vxZPXF
	b1h4dgmWWsuAlRXN1BPmK1HZX7tTGVlmxGcYpDUVIC8KD/nz8cASSvagkgWfAd0dyT7wC2+IZ5G
	SHA96slsvfJHvgFTRB08CAm7Zt0PlNpEBuRzKvWy+aAB5pLNY0tAnEbi9sNIhNM9LdQtzanP7sl
	mhycLTfgvtc5OuYQGRRH46Es8=
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr7327377a12.38.1796679582415; Mon, 07 Dec 2026
 13:39:42 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
In-Reply-To: <axaaB18hgF0mUc7t@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 22:39:30 +0100
X-Gm-Features: Aa3M54rbLoSU7_hRKNzdBXSJW-mVcKYepnlJ8qvXgoB1nXSAICGTdHZ0z44hM8M
Message-ID: <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd, Geert,

On Mon, Dec 7, 2026 at 12:35=E2=80=AFPM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
> > On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > > The legacy UART I/O port addresses are hard-coded in many places,
> > > including architecture code and serial drivers.
> > >
> > > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and st=
art
> > > by using them in Alpha and m68k code.
> > >
> > > No functional change.
> > >
> > > Thorsten Blum (5):
> > >   asm-generic: serial: Define legacy UART I/O port addresses
> > >   alpha/serial: Use shared legacy UART I/O port constants
> > >   alpha: Use shared legacy UART I/O port constants
> > >   m68k/serial: Use shared legacy UART I/O port constants
> > >   m68k: q40: Use shared legacy UART I/O port constants
> >
> > I have looked at this a while ago and I think we should remove the
> > macro entirely.
>
> Hi Arnd, Geert, Magnus,
>
> I haven't caught up on all the details here yet, but removing
> SERIAL_PORT_DFNS should be independent of this series, afaict.
>
> Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
> for now, or keep the series as is and have Arnd's patch remove the
> macro? Any preferences?
>

If Arnd sends a v2 moving SERIAL_PORT_DFNS into the 8250 driver with
the fixes discussed here, I'd suggest dropping both Alpha patches
(2/5 and 3/5) from this series.

Arnd's patch removes the Alpha table that 2/5 updates. The Super I/O
cleanup in 3/5 is still useful, but as posted it needs a change in my
Alpha for-next for <asm/serial.h> to expose the new constants.

Leaving those two out lets the rest go through the serial tree
independently of Alpha. Once 1/5 is upstream, I can pick up the
Super I/O cleanup through the Alpha tree.

Regards,
Magnus


> Thanks,
> Thorsten
