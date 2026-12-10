Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=i8Pke6meQaqpev7Q3y2i+kEmNDNHL6ivg30+XF4CPhKAW8Ztne4VSw0qR3yyppRXP1r9
	 IbSodkF66+qhTuTin9o5SBC4ZONrWmNp3gSRKBOCnmBpGABaLMRoHz/YxjkwtOAKABI6G
	 04ruV+Ot7nMYSKVkP0hZD8YyRL1t3j55X27tRAfXFSZBy+Y/Y9oqhc1wkoIecHs6QQFrw
	 iMdjiiCIH9rRtZWPAGqKYp1qSAZdTVyga83y3aShD1h1dDf21Fst19KzlicUhi7cPPxjW
	 Gjt1RH6Ym+51EMPoRKauCjYa0y2eoSQQSXsbvFzTtnirq14qHRWLNM9TWvPyBYBMM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=V0Udi7zXYVw44zgSvAHsw7UylY8ap4nZeROx0+nC9qnIRlm0n9eoRqtI3rngYAq77tLU
	 UIMZ+BqnoBFKyaY4AipWyiI/0z20sksGhKSJqYbKSYo5mG3PwE8qDxffz08v2rIkgRULN
	 U73O2kAWtKKIRGSeowO6WICTAagM49b6KN1xBPvMrIZjM9DXNeNH0A0VfT+kC+13iyMRJ
	 fnbs116N733lIuaE1KN39iQ/EH1DPcXVT8DWgU3+3eY9fArfH7vWOFG3RkzOX86AiowHp
	 hNSNrdkjvqAKcbHHy1SPGm/AUA00Ks+UyUHPbUJO+1Ks4h8Cf0U11odaWI3gIqaMikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDE9606A6B2
	for <linux-alpha@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDE9606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d02cee5554so4207fac.3
        for <linux-alpha@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=w/915tblLf/d8ht1yuZs+hXtqVzZtQOfraQwawINB3pSjslg54xzajUWMnc27CnnfB
         89MBGFPLPVamtGm0N3Fx5MM3f009TEfPl2jrF7xB0O3YPRN/cKxBoslhGJBaworn1YjQ
         P9YrzzjabNcsaPlNIbXufL3oHaAdBGNn2WO2BT4lWtVb1QpxEsY2po5js42m851q7TSt
         ZR8OV4WqXdfriPXeJ/zbJeV5r2uZWY3UkG7WBwcAziqAuS4GA480v7CrS5aW+XAtC2A0
         6iYsVQrnLkYKFYgQRbZ7fvPBOrqdr3Ta5ID8QrmZikrAY0glNqRLGv4YztiOnJ1gkOIk
         N+Ww==
X-Forwarded-Encrypted: i=1; AL+hErEpNKqLatjfZvZasDIR7n1/mGeu1Esl7/SPadXTIO29xiix3mf6IZISCLow8pWaZukL8+l3X3BZDzjcbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0TCL3k3cSwFE4OiT/y43AcnOECwlw9iYpAlPOmOFEbV4W7tqd
	fenUm1raQPnz/QVpkWe9kQZK9D0fFZjDYlBy8L+AZN5YgQlqeBUJvC9+
X-Gm-Gg: AZFdTZcfMB55CXeCQ/ymnYQNVQtHn3/5u/UvN9vAgQa8vNX/PiEv2i1t20up3tTpyNr
	cNv8LivVouywMnEa/0XuQC2zcaSYG2nn/EbZ90qytKD2GUoh01C/sLbwc5kadw9XJzYltjcKVOa
	Q4MwQggG+F58KgoziGdObKJWvN3zDkfbBceiYbRuhqdxh6UZLYcK2ukO/O7/7BuA3g+gUGfAvR/
	1nutdv9Cw+3sISyGBmffF9T1HsiX9nAvLVFA0ffeArSU1RlK3tfyxRF4VnMVmGDVL4I+TAvp2KW
	xQbwUR8FmF+83JIJc+RnbuPOT6s7LGsaOzGpYQUMcxh8/rbSJBJ+znOpY9RNqvOtQ3OWRUclh91
	+B5Q9bm39DNLjFihn0FEhhqrohhd0zLq6htW1dbsZhRP1LtmqSvBhAQQzbBI2RL2lBWOdJrd4n6
	LQy5MOfVdOPqQ3GyNK0SW1KCtzwgLKVcF395vOcVPYyfWSxrLCnuNqUTC8nCskAv0CwLkW/yBmM
	2H5QEC69JZY5Tlz7sMHWjZVQDB4WtA2+RjOAA3DGW9o7I2uuvVWJFFnRBfNvFJ5qE27u7TbaIo4
	im+zn2yItLQpUigyNZf7fB+Hqo/U1vHYzAFi2O+oQNlWSM0ITzpO8x/rHvQDSQ4n/TD9s6rGqth
	b0xGqYW7WffxtWrp4ITuJWM6oaNbTZLSYyOSVeFEAh+jLZElEBpZU95lAD9KPNnkSKd6BC/JFjs
	rQaBekHX2kb1Kot5ZW7/jYJ8DheehQS97yj3Qw/Y+CY3Fwr4Re7unVv1zZgXpI8yTas2zIhzfHC
	W7TkQ==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

