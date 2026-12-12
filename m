Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070520;
	b=LC42s9n5P3yRcsD7Aa8kypCS9Ttf7c4nfkNRq7i2JLw5k6gpXssktGr6VVungNc7X9CQ
	 tYQaawT4u1exAFHVdsxolfJX7l3YyeZYJqJ+QXKsr3j1MLGYx3dC/w7sqtshzjNMHcy0c
	 QZ1S6O/DyA3CjnwoBW0HNiEsCcrDIPTYt1Nu1ED5N9JbZUxAijcqfUGwaONHNaphEMQ1j
	 In/gr3Gxm6YRuxMfOY3oMNGmFdXs6aWlZuHINYUhjOOZKnofIOmG0R+uT4OzgXxDMTFPQ
	 YeeEOzdzy+ZfUNyQA+PPJlX1dRjOJ8uGXZmR5LEu6tgIUeYeaqoQGpuFzNt3Gn3Xtqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
	b=vMvu8NGMjccfUXcbsJZC5xfJEGqrCZja1aW/Z9hhHQOgUNR4UmyAjVTExM+treXb7UQR
	 8AtxI2XV4qdA4fTx0h7od/3tCVq/2ewFHefWikSZh1HTzXCA40o5kx3GLgCZWDf0JODEv
	 jo3LRkrNN9Y8QnhJGH3V+UTK5Gq8uI/hkYF/rGHwUW1Y/ui8f06cwQRM6E/LHfQT4jgtH
	 jZqyMdMa50gtBoJrXtm8yftb+UUK8JaQrg0VeH1AG3ttivztjIcsQCGjQyKb0Hs7TtWvU
	 +lM5PV6kHx1EdGKIf7IamRdlg62OsvMwT7fs96zJ7Ezi8fhDO1T9qxxondZcTx4lPrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3487606A336
	for <linux-alpha@vger.kernel.org>; Sat, 12 Dec 2026 10:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3487606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ca0025c1so330521666b.0
        for <linux-alpha@vger.kernel.org>; Sat, 12 Dec 2026 02:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797070518; cv=none;
        d=google.com; s=arc-20260327;
        b=ozOcmTQcbXxlLfVQkvxokzeDav4bgqs302sH6/pcLLme8pNIZdXuVIIC5wKtLMByNI
         KNezj90Ko6hoCxr1oT+zzz5PKVzzfK5hzqbDdq8tMkYOrP235BbJYvYyUVok61FFfzfn
         qTmRU4vSYkmN3NDBG0ZvNxs2iw6fqE3vcD0kExaRV3DqhDHXs3kOQEXRBWtJ/R5jx243
         sPvDl6mZ3zhTbB4DC6Z44X19EZ03OKs3sTu18/nDmhcY/dOGMrLLoNNqrzc2Bnxllh5W
         DPXHYY3zJg83qUh/gToDUlJ2n4yFsJVI5SKKwrK4yd4+z4ald6EfIsfQonWA7slaJHBV
         UZJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        fh=fSV6HNg+W64qsDOg4BhfAnpVF0hTE4fYMjg7ZDbU4K4=;
        b=c3rIgavOf5m+fYqlE4juq+D2yF+a3MM9xcmxYFJR+ZUXQCd7JM/Zjly3f/yaYciq91
         9d14p/lR4IFuuH5NAL37916hXwoRw4bAC/w859vTk2uYCPiI/rOIN2fGKW8TZQFCInBT
         nApaZaax2wZJ0ry1f4dvo2N0YDrv3ToqL+Lz4QKyvovA0NSoCemFyLvSp07jbAcyVD9q
         Aa/VCYHlRjps/FV2NglhqtOH1B5LCErhSpyy29ycZsFi9yEzIasu4irpJCyKGO9PjP4x
         bZoHF6b1PRvZbWbbhl3gOLJxhomLxXkKZpM6y85Rr0vDEbGKMUVr+6EnON1dChyZhrp4
         zXGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070518; x=1797675318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=ewcYUQgUE5kkbhqVsphYEh7ggbFpMeICgAGH9O2d/eIDkqGVEJGuZ3p4LzqZ061m/K
         MjO7jnA4Gs9xC95wbYBlMIpr4oNEx9AXkbcAS3QFJRZ7qbJEO3TUpGvhA5XLfKVcgVPx
         HLMsj/c+EUdyYv/ktLIkXwGNaVN//jwNuXoSHcumj6xL2QDnzTJliGK0dYKLK9EVLptd
         r6WwDMAmFvpExSnwGmHwhqwxi8BJtXjsiX7nDo3CBlwTwNp1hjIRJWKhLEsoW4Z9FQCg
         dFetGUwxsgVZFrNO+pELZYbywnltv9NikN9EnAh6vGkIwKnevEDpfcmRTDGCvbu5WHaL
         EzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070518; x=1797675318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=ykd1dfegL8rKx5ssI2L96VF5XzjNxcmni/gBaH/JT3REgZrBBaIBjUkGtB7I9e8k0j
         YJ7/fBIFQPpsCLgqKE0Id40EjDt7C0Ma3PVJiQv+FXhp2a/OtyZ/4Gm32eXXO7RO7OYb
         BAamUvSWHJZoad4Kg+9QfY1uHQ6fRsClwrdXb/I1ME4fI5rMmI2CDv35Ad2I57s8zPjq
         yAspTOb74cRB4af8tg1yzj8uZ7WXLlgOuK9WE0bLMA+2EzD3avfjyLA+y9toMWTtt4xh
         0mpl93AC10nCEcR6CxOKUxRim34XHaCcZBQavjs4RqCaPgt1BXRiEjF9YVSSdPyM3/9m
         5vJw==
X-Forwarded-Encrypted: i=1; AL+hErGQyGqUIgBOZGMo6TvMJleckz3gfn8UEM7ti26HLV68ITUwenfbYXM52s1kk57QaXb/ygwI+cOT665fBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqciJGf739nu8ORvv0GTvVycZ0DTyvJgzvn3KhiPmOigriLorz
	CwtsB2uROPhTvda1++B8pzxxMgzGy+zECht1FLgzP1Dzxkg8otAqQKS/GMaFQWbFb98C7JdGHJS
	Goz1y+/hQMbhX3UlK3f2teXLrs0ste2s=
X-Gm-Gg: AZFdTZefB9obNsgvwRmhYP/Y9HOF8dE4F1G1GUJ8wmptm3JEe77uWdYzT+6FBls2a+r
	tDHtHXVG5n2+9xHVE38Sj/ze/H6t7UaWdDqnL8irMyUiqHN3w8AdCLs3+MN9eQnJ++OxKPvCS3w
	HG6J2jZJ4/eqFIthYWblMDbLdDrU15XMclyJ3cBoX33xam1BPas00eDaF/piVRytW9iwSulDv7w
	dO+qr7PKDjlRuL62MvOiFzW8uoZtpl6JISCauoa8havD6TF/+nuc2yot2PZZJmB3GZcRqCJd93p
	hS+H5e5jjBkqgRcHd+j2nxhqUxIagByWhMVocoIaL6u6vNVxnmZKj4SIyVCD4rTOLpPU4nPWFnG
	4AJWSYaSZ7Nq4b77QyUJN1a1QQvetLTNOJ/OMmtnQO7tcqCCp/BN2L3T+DWTLFjhrzmWERpCQP6
	MTs//GY1X4nq4Tg6G4FbbfyzA=
X-Received: by 2002:a17:907:c1e:b0:c52:5dca:6417 with SMTP id
 a640c23a62f3a-c55f397ef5cmr35550966b.23.1797070517763; Sat, 12 Dec 2026
 02:15:17 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com> <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sat, 12 Dec 2026 11:15:06 +0100
X-Gm-Features: Aa3M54ozgl9CsULpABh_o-zG2sLuxFCjpsdypqSfTOoIl-OsmUMFqT4V3BJLaMc
Message-ID: <CA+=Fv5R-OmUyHoUZbA9N8qGRTdgGDXr5OoqxPCGp1MR6ktMbMQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/8] uapi: serial: define framed transmit message ioctls
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, "David S. Miller" <davem@davemloft.net>, 
	Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, 
	linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-api@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-alpha@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-sh@vger.kernel.org, 
	sparclinux@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi James,

On Thu, Dec 10, 2026 at 8:28=E2=80=AFPM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> Some serial protocols treat an idle interval as an in-band frame
> delimiter. Ordinary writes cannot express an atomic sequence of frames
> with delays measured from physical transmitter completion.
>
> Define ioctls for submitting ordered opaque transmit frames.
> Each transfer has a post-TEMT guard and an optional minimum duration from
> frame start to its completed boundary. A capability ioctl reports the
> supported frame and message limits. SERIAL_MSG_CAP_RS485 indicates that
> the driver can preserve the framed contract with standard Linux RS-485
> mode enabled.
>
> Use aligned 64-bit fields so native and compat tasks share one layout.
> Reserve flag and padding fields for compatible extensions.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  arch/alpha/include/uapi/asm/ioctls.h   |  2 ++
>  arch/mips/include/uapi/asm/ioctls.h    |  2 ++
>  arch/parisc/include/uapi/asm/ioctls.h  |  2 ++
>  arch/powerpc/include/uapi/asm/ioctls.h |  2 ++
>  arch/sh/include/uapi/asm/ioctls.h      |  2 ++
>  arch/sparc/include/uapi/asm/ioctls.h   |  2 ++
>  arch/xtensa/include/uapi/asm/ioctls.h  |  2 ++
>  include/uapi/asm-generic/ioctls.h      |  2 ++
>  include/uapi/linux/serial.h            | 42 ++++++++++++++++++++++++++++=
++++++
>  9 files changed, 58 insertions(+)
>
> diff --git a/arch/alpha/include/uapi/asm/ioctls.h b/arch/alpha/include/ua=
pi/asm/ioctls.h
> index a09d04b49cc6..cb2a003ddff0 100644
> --- a/arch/alpha/include/uapi/asm/ioctls.h
> +++ b/arch/alpha/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/mips/include/uapi/asm/ioctls.h b/arch/mips/include/uapi=
/asm/ioctls.h
> index 16aa8a766aec..9afdc1872f86 100644
> --- a/arch/mips/include/uapi/asm/ioctls.h
> +++ b/arch/mips/include/uapi/asm/ioctls.h
> @@ -95,6 +95,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T',Hi James,

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

For the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus 0x44, struct serial_ioc_message_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  /* I hope the range from 0x5480 on is free ... */
>  #define TIOCSCTTY      0x5480          /* become controlling tty */
> diff --git a/arch/parisc/include/uapi/asm/ioctls.h b/arch/parisc/include/=
uapi/asm/ioctls.h
> index 74b4027a4e80..7e6ec9049266 100644
> --- a/arch/parisc/include/uapi/asm/ioctls.h
> +++ b/arch/parisc/include/uapi/asm/ioctls.h
> @@ -64,6 +64,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450  /* these numbers need to be adjusted. */
>  #define FIOCLEX                0x5451
> diff --git a/arch/powerpc/include/uapi/asm/ioctls.h b/arch/powerpc/includ=
e/uapi/asm/ioctls.h
> index b5211e413829..063d65e17bf9 100644
> --- a/arch/powerpc/include/uapi/asm/ioctls.h
> +++ b/arch/powerpc/include/uapi/asm/ioctls.h
> @@ -104,6 +104,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/sh/include/uapi/asm/ioctls.h b/arch/sh/include/uapi/asm=
/ioctls.h
> index 11866d4f60e1..483d634d739a 100644
> --- a/arch/sh/include/uapi/asm/ioctls.h
> +++ b/arch/sh/include/uapi/asm/ioctls.h
> @@ -97,6 +97,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83) /* 0x5453 */
>  #define TIOCSERGWILD   _IOR('T', 84,  int) /* 0x5454 */
> diff --git a/arch/sparc/include/uapi/asm/ioctls.h b/arch/sparc/include/ua=
pi/asm/ioctls.h
> index a8bbdf9877a4..ff84d0091f23 100644
> --- a/arch/sparc/include/uapi/asm/ioctls.h
> +++ b/arch/sparc/include/uapi/asm/ioctls.h
> @@ -29,6 +29,8 @@
>  #define TIOCSRS485     _IOWR('T', 0x42, struct serial_rs485)
>  #define TIOCGISO7816   _IOR('T', 0x43, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x44, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x45, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x46, struct serial_ioc_messag=
e)
>
>  /* Note that all the ioctls that are not available in Linux have a
>   * double underscore on the front to: a) avoid some programs to
> diff --git a/arch/xtensa/include/uapi/asm/ioctls.h b/arch/xtensa/include/=
uapi/asm/ioctls.h
> index 6d4a87296c95..f491ba1907eb 100644
> --- a/arch/xtensa/include/uapi/asm/ioctls.h
> +++ b/arch/xtensa/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83)
>  #define TIOCSERGWILD   _IOR('T', 84,  int)
> diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic=
/ioctls.h
> index cdc9f4ca8c27..0e665b5f7ff8 100644
> --- a/include/uapi/asm-generic/ioctls.h
> +++ b/include/uapi/asm-generic/ioctls.h
> @@ -81,6 +81,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450
>  #define FIOCLEX                0x5451
> diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
> index e6f61538fc28..309a91ea73c7 100644
> --- a/include/uapi/linux/serial.h
> +++ b/include/uapi/linux/serial.h
> @@ -187,4 +187,46 @@ struct serial_iso7816 {
>         __u32   reserved[5];
>  };
>
> +/*
> + * Serial framed transmit message interface.
> + *
> + * A transfer describes one complete, opaque frame.  Drivers advertising=
 this
> + * interface guarantee that the frame can be queued to hardware without =
an
> + * additional idle gap between its characters.  Timing values are in
> + * nanoseconds.
> + */
> +/* serial_ioc_message_caps.flags */
> +#define SERIAL_MSG_CAP_RS485   _BITUL(0)
> +
> +struct serial_ioc_transfer {
> +       __aligned_u64   tx_buf;
> +       __u32           len;
> +       __u32           flags;
> +       __aligned_u64   guard_ns;
> +       __aligned_u64   min_interval_ns;
> +       __aligned_u64   reserved[2];
> +};
> +
> +struct serial_ioc_message {
> +       __aligned_u64   flags;
> +       __aligned_u64   transfers;
> +       __u32           transfer_count;
> +       __u32           completed_transfers;
> +       __aligned_u64   completed_bytes;
> +       __aligned_u64   initial_guard_ns;
> +       __aligned_u64   timeout_ns;
> +       __aligned_u64   reserved[4];
> +};
> +
> +struct serial_ioc_message_caps {
> +       __aligned_u64   flags;
> +       __u32           max_transfers;
> +       __u32           max_frame_bytes;
> +       __aligned_u64   max_message_bytes;
> +       __aligned_u64   max_guard_ns;
> +       __aligned_u64   max_interval_ns;
> +       __aligned_u64   max_timeout_ns;
> +       __aligned_u64   reserved[3];
> +};
> +
>  #endif /* _UAPI_LINUX_SERIAL_H */
>
> --
> 2.53.0
>

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

So, for the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus
