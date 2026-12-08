Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722323;
	b=iXKihJmxXo/ZaAbKLgR4ZVgd/vxfhPu5Y5H1qwsFrAVeRlnxfEZeC7kDHCJ7uuc4WgSj
	 c2ITfqmJY7hZ+/y8Z3CWJc/GZ7oNlnQyic+FyNp3YtMMkduDb78iE1TE9rS4LM4aPyDuQ
	 LMNFi+Rw7ZjcHpXSBpadIci1YAIjL1Mr+boGkoWB+2DJfXnmTLBZV/3MDGLvCq4u7qWhn
	 TGp++C0Dj9gXoL3b6RXMWMNtFIeXXYMYdnbYqWo9jQJ9blIEEcx6FKvOLvaKnlBJOvsXe
	 78eifYa7r/0ej4c9SGlzCjZV9OQd4a6lKDP07hbVMI+Fvq6GlXgzG3M47foGuALMpaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722323;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wOO/Ew3gKB9ucVcFT7p04r09KT6peIXWvmtPVN+Bbvg=;
	b=XO2RZXfUHJK1gcEk7Jpu0F0hHBNaKq2/gW1Q8naFLrZ+kLUWY60rDHcHzwTbaPRCRPiD
	 RxadkHW45pTr4NuyWZTnTVPtrfFpyk83zsnXldzntyCtV0nTPp9wjwVbkShakIwb42bqx
	 Mz9p6m2Z2Rj3BFHAh3PPGF8jXTV6jq4zXxeD3ZvsIV0aDiVCOM6Zn/4dsEbpD4Mm31Nf+
	 pu855UqlyKZqK0jZfJtw0YBlIPlBYUgQDBklapjzy1khXcLLlO5GRFgjZjWXib8LBOKNi
	 Cv4cEzgFr/wFQWBm17pw/RM0cAbK33ER+FjOR/VVtPDRu7KZ+BdYk0v8wS/CHeMwooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=dyWOpPlx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XBYG3CzG;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A3C606A32D
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 09:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A3C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=dyWOpPlx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XBYG3CzG
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 8406FEC020C
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 04:32:02 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 04:32:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796722318;
	 x=1796808718; bh=wOO/Ew3gKB9ucVcFT7p04r09KT6peIXWvmtPVN+Bbvg=; b=
	dyWOpPlxLdNKyUAKiuhf5HPXFGtVSJEt5FTy2JAbyfFqKedH+TphxNwMlXHb8fQm
	38CVOYFsy5lpUz1ORaYsCFttHIKToNJkqidbNEdYESUXPHt5Q+0NSIkLDjJ+QGbG
	jtwvBT3rKI4zvytiWRyc4j6a79KLfMjHa1CuNkoEMS44Eh9/FiTmzer+qBoiTqT0
	t/Stw3Li0AWJhlG6pbQyXKPTAeG8UCe6+NrzLm31s9pW/ORo2b5AVtgTq/8qtZNE
	Gss4Q+pwlAbcFMR+hj6lE/VEenZfEznbP2ivGKDX3TESfU2/NdNfS4L6zZUVOvU5
	+IV0Uju57X3Pr/Cgnsi/qA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796722318; x=
	1796808718; bh=wOO/Ew3gKB9ucVcFT7p04r09KT6peIXWvmtPVN+Bbvg=; b=X
	BYG3CzGJOHi2GztcjLs5x50OZOYg0P5gfbGojvT+eohJdNgipgPAsdRPxSZz8dTC
	1KCqxW71NtYxxK9qeg0wFNnLDJ6eFz8jwyPM9d87gMkfgyFpaO7BETefhUYQL+Xi
	8NKaiN5ZyCPmUTLGrVnyEmDnLHrbyZoHhP3gnOsUawuiBRmSzgow+XB7wsr+U3U+
	FRZ11IlRmPcpu5BzsqR8LTI4DeI+dbLhB7lPEds2eGNgW8YujPAuV9LIfeHRds/5
	xs0vbayMk6wDUso1y3a169xM88bwcp4CWuR+qZkbfaRUNdK2KD6wPGg50jnYuFDz
	oNDCnrwL3CakM65kP0YyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796722318; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFscGhhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:mSsdmSE2UIs2ebKkMvEK8nE3rsyegYPpyHfUc6MO5lpUBbD
	mZQIuxlMJ6391YHdT01RfIhh29JoCjr1H8jJfdN6n9vtd1dshTfyXt9MCsOYCVQS
	gs4cTePptr7WQX5XgHo186qWwkTVXqJ+XSfDQ8LzPuTrwKiGdFQKjWLHa6PQr2rp
	WtSHb6Q/HeoR3/VTyJLNLUjv+556nh2CLEyRdVHn0nKUqSjoXBg4V42/gRxZ8yaL
	w3fUhfKLqnkknjXNVxjnOnJvyReNiOjNg37YFGXuw85j2XpnbgJPmuI1Dyn5TB+C
	bYaffy6bILVu6omMpcWfX+R92fIu4oKtRM/8DlQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HKrOdc6/PiMI+c5ZneZS99UgsbqzZbkB5gkh2d8L2vU=:qn4OJsFvEqLckHkXm1q4v8O7yyPYC4Q08Y1riPMeprs=;
X-ME-Sender: <xms:i84Xa50RWVwwpaGtBXe23ucv4xHx6y04DwvjoVyCjCtFozlch8zA4w>
    <xme:i84Xa65hCpYYF52FNpvmG7DrzO2j0wPYT8ERryK20xa_oguH2mi_pN59tlJtyv62R
    AjdRhpDv3ESV5f4rz9Q5M9XXzwfBxob7nQppGXU46u_otBmcQ7J-8wv>
X-ME-Proxy-Cause: dmFkZTFw1NTI/FMnFang3JhDEO9ZZxfst1IYCaQjxCd2z4NGb8NweC37kjSfzB+LlsoTWS
    NKkevy2JTe8Rs6FHFfXwVdeA1YsYrtKPPH2Hrjvug99meSVx/E/sha5j25QzfnawLqf8Yo
    PltjFRhFAXcwqWqGe8Rp5FGx6OvM4cY8jj1ZwZLdZF86moPjRbsesqm3ZeuToiZ96F7AxC
    5F1dHcEpoW0UG3O1a4QtNER9wMiyJUv8gtll8a3zQvTpkL5Cjhw1oKFKMkCssi/s8wEj7B
    GMW5I7kn2i0Obb8wF7Sdyynirp/x0v4tvjNRveA8SCuNxfzfMWguTBqTd9yf6i8oIgIBj9
    e2xp9v3aWBsRX9jnLmbydsFoKf1JOWabFP/oTGmdKyEA/QE86QWlVqkG87zC0Rkci9GdP1
    OSNEANe59YUyQUDg+YYNrSBtLNyWm8w/ZGfpPKGMKmWgU9joWSciN+yerQxLdj/zj+g058
    z7Lg/Q5XZPqMu4IvXYzVe6Y9outoDeAjHt3wmLCW+GtrvuVyieeddlBtM4OKmukcSC6Lvi
    3mmcRbuEWviyFVu6Jgz9UGoz0qWKqIicjctoHKuEGZGnfMQia2XM3MUp59Fw6t/6jALAXv
    EJs0EdvnRN/dUYwEtOHFmdGECwuy3xSxlSn4ASxZe3sT9cohqT8iMMYckYQQ
X-ME-Proxy: <xmx:jM4Xa1WaPpHZyhCyU7Sdohi5JHv1yrDtyd3d6noRIETdcPK3fXclLw>
    <xmx:jM4Xa4oVIUMdNJ6WIk3GQzx6KWZgzRrFTYC3RNr0YKfvMH_pTjH82A>
    <xmx:jM4Xa8D_xTFIJzzxjpr4xg4lMHfDCyETY-RLt_ogJ_CKRXWxokVKxw>
    <xmx:jM4Xa0jcFjOpjJ7zwBQI3Fz_1Cz1VJaSjO3dN02ceELAPi3wswIwvg>
    <xmx:js4XazRJ_C2uOc1ZeDBnukNb1tl-9ZLyJGUuDV__jCB8hhhHFxkymfkQ>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4F75432A009C; Tue,  8 Dec 2026 04:31:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaQ6nIyYvnaw
Date: Tue, 08 Dec 2026 10:31:15 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Magnus Lindholm" <linmag7@gmail.com>, "Thorsten Blum" <blum@kernel.org>
Cc: "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-alpha@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>,
 linux-serial@vger.kernel.org
Message-Id: <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com>
In-Reply-To: 
 <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
 <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026, at 22:39, Magnus Lindholm wrote:
> On Mon, Dec 7, 2026 at 12:35=E2=80=AFPM Thorsten Blum <blum@kernel.org=
> wrote:
>> On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
>> > On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
>> > > The legacy UART I/O port addresses are hard-coded in many places,
>> > > including architecture code and serial drivers.
>> > >
>> > > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> an=
d start
>> > > by using them in Alpha and m68k code.
>> > >
>> > > No functional change.
>> > >
>> > > Thorsten Blum (5):
>> > >   asm-generic: serial: Define legacy UART I/O port addresses
>> > >   alpha/serial: Use shared legacy UART I/O port constants
>> > >   alpha: Use shared legacy UART I/O port constants
>> > >   m68k/serial: Use shared legacy UART I/O port constants
>> > >   m68k: q40: Use shared legacy UART I/O port constants
>> >
>> > I have looked at this a while ago and I think we should remove the
>> > macro entirely.
>>
>> Hi Arnd, Geert, Magnus,
>>
>> I haven't caught up on all the details here yet, but removing
>> SERIAL_PORT_DFNS should be independent of this series, afaict.
>>
>> Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
>> for now, or keep the series as is and have Arnd's patch remove the
>> macro? Any preferences?
>>
>
> If Arnd sends a v2 moving SERIAL_PORT_DFNS into the 8250 driver with
> the fixes discussed here, I'd suggest dropping both Alpha patches
> (2/5 and 3/5) from this series.
>
> Arnd's patch removes the Alpha table that 2/5 updates. The Super I/O
> cleanup in 3/5 is still useful, but as posted it needs a change in my
> Alpha for-next for <asm/serial.h> to expose the new constants.
>
> Leaving those two out lets the rest go through the serial tree
> independently of Alpha. Once 1/5 is upstream, I can pick up the
> Super I/O cleanup through the Alpha tree.

Could we keep the constants out of asm-generic/serial.h though?
I feel this has no business in there, as the constants are
fundamentally machine specific even if it was common in the 1990s
to copy the IBM PC address layout.

For alpha, it looks like there are additional commonalities between
smc37c93x and smc37c669 that could be moved into a shared header
file locally. As these already define constants here based on the
board usage, I don't think we need other names for these based on
what other machines call them.

For Q40, I don't see why the board init even needs to touch the
UART interrupts, as these should already be masked at the
irqchip level. However the q40 irqchip driver does some really
weird things handling external interrupts, so maybe that needs
to be fixed first.

     Arnd
