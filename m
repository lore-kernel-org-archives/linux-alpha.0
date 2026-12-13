Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188559;
	b=NsVQFamb7RaOQGRE3Y5jxiTKkzyUNFyv04ucQ1hhP6G4pBefDhNsa3SqAwQZF/0NJzax
	 d4wVCQeaorO1/uuHA0/Co46oqk5k1EHG8aSapcPADBmTC5n8lkrz1WPdCzauerYomIc19
	 LWpQ6aRGVmoeZAVYgu9JF5EClBXHE/U0tHcsZU5gS55K53gP6yLfnfBhpHfVLbtQuXugZ
	 wAQEUPJe60mc1UaQG65nDtAyvZxnO8l0hh2h9imzeovYeLH7RIps/R5TzUjK4qo24cZhg
	 upHmahhvlzBWESpuXRg+xvNqy5nKaB/B6SUKYwkLplAcRAlP0gOYmoTur2nFYOY/IwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=XiNoNaj8vlfH/OHMIGCeyf89AgMcZQq5P6teR7nYQzU=;
	b=Ylovc5/Z/WEIsRTIRpb+9N1y9o2iNsfpfFYlY5kzQ2CWQhGEnaKX3Ffa5VDQdapCinDm
	 FRHKVJQbNavnH/Mc1BUut//MiELh5b7u7mc7Z/iSAjrWJbBOO7nYatOyj4fwU1azPCf49
	 cJlnP5NWKPWA+Nw0T/jP+eHUBSmbssw37C5tYCUOWZr6AtlQyfHz9sH3g1jnCe/GWauMd
	 TbvkrjQOsqJwM4LE1TG+RShiNXa9KPt455WpcDOwAz+/8ivM+txFPEwDGUOTa7ZsXTN+R
	 YgNWJNvdbxyLh7xgu5mTzt6GhTLwuSGPyh52pF3kXrkhjKQdTh0Fw8qUhbZl15nlnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLgtpMng;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445FB606A33E
	for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 19:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445FB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLgtpMng
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4ea3c5afaso16760877b3.1
        for <linux-alpha@vger.kernel.org>; Sun, 13 Dec 2026 11:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188558; x=1797793358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiNoNaj8vlfH/OHMIGCeyf89AgMcZQq5P6teR7nYQzU=;
        b=pLgtpMng4Lv+l1Zk656FnlIexjk0301pS+jT2IT60rlx1NKnMve26b9SRrYXy+kmLa
         2jncIL+Sp07aw2dHh7m2ffuhfF+LLmcMwEZwJF4xAwOiMLDOYqEo57wZ/ya7N786lQtL
         bgNQl5p3labEOmS3a+FiVtxVEg+nDU8iXTZJZ8mC92SoGh/pHgYZRq0eTCPLaU4qYa40
         DuzKaBQz+MkKfF07abrkgTAsQC+p1aSwqt/5KppnVKcHrEyV5G7CwXOidv6mjz1GJtiA
         WsMS6Zg4EUKt2A+t99+pKaWw+VMAFejpcVHLIlV/5hZgFCGCgYFTwO9LqPx+IrTvGMcY
         t5cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188558; x=1797793358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XiNoNaj8vlfH/OHMIGCeyf89AgMcZQq5P6teR7nYQzU=;
        b=P69MwfWhgWAEn5Lz33UgWZV6dyq8UBvg6qoFI5BVZ2HwupjjxT0cYDPOfFWic4YECP
         qBId0yHwmL1VytH6QcZewqYRaZ/hEyWNwXgzlD/lAPbg09raJSkAdDN8Yfwksi6sOMTO
         8csDtrU7ELqYTp7V1STVauCqGpf5961bVhCkPccuf3lH7d6UDVa4sdypWqQK/AQk6kke
         iB3CG1A86VantmJN4kmMDfMHgBEJcLoiQRmkN7r5SkpSd8KQpuhmMojXOaHcvZxVRcty
         OPvilR4b5l5DtKEltNPLTV2rurbqRwb1PwCmVkKwIAV8GX7fDF6xzlFv9zzM3oJqrsWt
         SKgg==
X-Gm-Message-State: AB4q+uEu1blZOlhogPTUfB6CRd59P2uE65GnkeaVcBwUyzdQjAMLTwJN
	YW+TDKVm6sEWod45wF8IfHu5WZ9d9ioJ5dJmcKr8UHrAB9S/D8aTllWd
X-Gm-Gg: AZFdTZebF3pZJ78hoI+6CT/coe4nNGKS29ZzKdkn1goy437xbLg+WLCoBwYkVHX/EK+
	D0M/qV7Uw7wyk38f42/qAm450m6DLs8uWwU+84DfK+CSwvBFGhrPCLyG00ZX7vZEOm2M6UzokMX
	uRUf5e1/hjwS2Lg5pJf/aWStl5OmWFq8x2oVUTm9bYdPgMdmQ7b4aQMnBGxU8PmRWSMH77xuXZp
	DpCAO2K9NbpPtWLClVc4lBElqf2tYFbHvOywcCJ/5dCaNDkeTpMnqmCdOr9CBoSDqbafzGuIIwj
	c3qqHkBQOAnDKh0SuuQaT0EuNZM8enRP0bQWzO/pp/dthE1w2/b4znICIVKAJvwoUcrmTt0Wfcu
	KtwMjfJjxDRQ4jjVHoT4RZXYK5Ste3hgUcxhuRFhYotBvDZsgWMvlg0FU8KtPqiVOFKNNFApGPe
	orGX2SDKtbebsspxd2AP0mZG5vCa1YJfryaO7MmAlg5Sz4kS4H3HKof7nqL9UXPXNz9NYrCllBt
	fbRvpsyEOLerRClR8BJm36bfyhCkessI2uvTr7MmEN8REhHVrbn3TWgpJIYqYCsiHWfsGnf+vUS
	lShPwWF5CaX1v/KT+mqQ/eJCxtep70MXRpMCREQB2oJy9RLE4Om54rizalxi3sxujfFNckGrj5i
	Rpol3LJ04wheac2txG4upmG0dPGHQqtIlIW1S0wEybw==
X-Received: by 2002:a05:690c:660c:b0:8b5:f6a2:3b9a with SMTP id 00721157ae682-8b7771d3675mr11261147b3.15.1797188558156;
        Sun, 13 Dec 2026 11:02:38 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b8645b2sm15201397b3.43.2026.12.13.11.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:02:36 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 13 Dec 2026 14:02:33 -0500
Subject: [PATCH 2/2] alpha: marvel: keep the console's periodic IO7 reads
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
Message-Id: <20261213-marvel-pal-rendezvous-fix-v1-2-7e27a2c183f5@gmail.com>
References: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v1-0-7e27a2c183f5@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5055; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=SQhXyYvJ4dJ0gdmNGJ7bKCJPOq1nQS1xInRkkI+1eWI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlXp9QvX+qalvEYUXXBxN1jlcfclj8XDZKKereQRHFs
 8rbrMNtOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYa/2qGf8pMfm47Xj
 KaXbZK+L/1kW5w3uGtx17HfNkwM4fpqHSV2hNGhi5Oe8s/rS67pPeu+M4eUygmcfLxsS2HVi7R8
 F1dvuGaHA8A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

With the console rendezvous flag at physical 0x140 set, the primary CPU's
UNIX PALcode does more on each 128th interval-timer tick than release the
parked CPUs. Before sending RBOX_IREQ<23>, it walks the console's
galaxy_iop_mask (the EV7s with an IO7 attached), and for each one it
executes mb and reads POx_SCRATCH on ports 0-3, discarding the values. A
final mb follows. Clearing the flag to avoid the rendezvous deadlock stops
these reads as well.

Nothing in the console, the PALcode or Tru64 says why it does them, and
they change no IO7 state. Do the same reads from a timer pinned to the
console's primary CPU (physical 0x100) every HZ / 8 jiffies, which is 128
ticks at HZ=1024. Start it only when Linux cleared the flag, which is
when the PALcode stopped doing the reads.

marvel_io7_poke=0 on the command line leaves the reads off. Writing 0 to
/sys/module/kernel/parameters/marvel_io7_poke at run time stops them
without removing the timer.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  9 ++++
 arch/alpha/kernel/core_marvel.c                 | 67 +++++++++++++++++++++++++
 2 files changed, 76 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..7c2d21ed1f66 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3773,6 +3773,15 @@ Kernel parameters
 			different yeeloong laptops.
 			Example: machtype=lemote-yeeloong-2f-7inch
 
+	marvel_io7_poke=
+			[ALPHA,SMP] On Marvel, repeat the console's periodic
+			POx_SCRATCH reads of each IO7 from a timer on the
+			console's primary CPU, after clearing the console's CPU
+			rendezvous flag. The PALcode did these reads only while
+			the flag was set. Default is 1; 0 disables the timer.
+			The parameter can also be changed at run time, but
+			setting it to 1 has no effect if it was 0 at boot.
+
 	maxcpus=	[SMP,EARLY] Maximum number of processors that an SMP kernel
 			will bring up during bootup.  maxcpus=n : n >= 0 limits
 			the kernel to bring up 'n' processors. Surely after
diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_marvel.c
index 809e12704bf2..e7240d29e31a 100644
--- a/arch/alpha/kernel/core_marvel.c
+++ b/arch/alpha/kernel/core_marvel.c
@@ -452,6 +452,8 @@ __setup("io7=", marvel_specify_io7);
  */
 #define MARVEL_CONSOLE_RENDEZVOUS	0x140UL
 
+static bool marvel_rendezvous_cleared __initdata;
+
 static void __init
 marvel_clear_console_rendezvous(void)
 {
@@ -468,6 +470,7 @@ marvel_clear_console_rendezvous(void)
 	pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", old);
 	WRITE_ONCE(*flag, 0);
 	mb();	/* the store reaches memory before the timer starts */
+	marvel_rendezvous_cleared = true;
 }
 
 void __init
@@ -1181,3 +1184,67 @@ static int __init marvel_env_init(void)
 							       -1, NULL, 0));
 }
 device_initcall(marvel_env_init);
+
+#ifdef CONFIG_SMP
+/*
+ * With the flag set, the primary's PALcode also reads POx_SCRATCH on every
+ * IO7 port on each 128th tick. The reason is unknown. Clearing the flag
+ * stops the reads, so do them from a timer on the same CPU at the same
+ * rate, unless marvel_io7_poke=0.
+ */
+static bool marvel_io7_poke = true;
+core_param(marvel_io7_poke, marvel_io7_poke, bool, 0644);
+
+#define MARVEL_CONSOLE_PRIMARY		0x100UL
+#define MARVEL_IO7_POKE_INTERVAL	(HZ / 8)	/* 128 ticks at HZ=1024 */
+
+static struct timer_list marvel_io7_poke_timer;
+
+static void marvel_io7_poke_fn(struct timer_list *t)
+{
+	struct io7 *io7;
+	int port;
+
+	if (READ_ONCE(marvel_io7_poke)) {
+		/* Same sequence as the PALcode: mb, the port reads, mb. */
+		for (io7 = NULL; (io7 = marvel_next_io7(io7)) != NULL; ) {
+			mb();	/* order earlier stores before the reads */
+			for (port = 0; port < IO7_NUM_PORTS; port++) {
+				io7_ioport_csrs *csrs = IO7_CSRS_KERN(io7->pe, port);
+
+				(void)csrs->POx_SCRATCH.csr;
+			}
+		}
+		mb();	/* complete the reads */
+	}
+	mod_timer(t, jiffies + MARVEL_IO7_POKE_INTERVAL);
+}
+
+static void __init marvel_start_io7_poke(void)
+{
+	unsigned long primary;
+
+	if (!marvel_io7_poke) {
+		pr_info("marvel: not doing the console's periodic IO7 reads\n");
+		return;
+	}
+
+	primary = READ_ONCE(*(unsigned long *)phys_to_virt(MARVEL_CONSOLE_PRIMARY));
+	if (primary >= nr_cpu_ids || !cpu_online(primary))
+		primary = smp_processor_id();
+
+	pr_info("marvel: doing the console's periodic IO7 reads on CPU %lu\n",
+		primary);
+	timer_setup(&marvel_io7_poke_timer, marvel_io7_poke_fn, TIMER_PINNED);
+	marvel_io7_poke_timer.expires = jiffies + MARVEL_IO7_POKE_INTERVAL;
+	add_timer_on(&marvel_io7_poke_timer, primary);
+}
+
+static int __init marvel_io7_poke_init(void)
+{
+	if (marvel_rendezvous_cleared)
+		marvel_start_io7_poke();
+	return 0;
+}
+late_initcall(marvel_io7_poke_init);
+#endif

-- 
2.56.1

