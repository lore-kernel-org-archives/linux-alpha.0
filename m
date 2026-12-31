Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721190;
	b=RIDVsAV0l6SikZaCB3Z8cXRBTbQmGlox0bR4703MY/UuAWb6UecKmgRTEYjzsb3WeTXX
	 X8v1KnJSnOBAmdLoPH/qJ0Hez5HWhDEyqhsB51/obYAccbPVFuLiFL8H75QlRoAmPmDtF
	 vRSUjZV+PuTuRsmNHocV59xDJfcMcWBrwB/sBGt/cuoQIr1vA23feh9kFGloN69+xTajL
	 hUwc5sAq4Q25pKEGHbfF6qhyJxglaJUZfaU9NYM+M+YXkpQMATHHcCe0OS67m00wbsW0i
	 4nqY/zPUVUr6qUd3RMGiojebp6UCam7M+LFZOjEUTTMBmstxEJgBzS0Jdspv20jxBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
	b=R2laaVh26vWQJNo14ScZVNKz/utiLrCZguzzx8bXDk5bV3Zf0JkcyfZ2SDkkhXhICxvN
	 SOrieaT0B6o0m5sZEpzY3ps6R25seQU/Rwv3C4ixTk8F6NvsCNCQd9zCWsyHi7ae8aZFn
	 WvJeGx6En7PvZo0h9ugpNJBpbynt7E8zr/xv4Fa1FAo3Oj72zb7bFk4OM6XXa5CQ3tZP6
	 tyZZ6OEnwui07gaMqRHRXN9DnX6/svRMVFmw2l77eeFCywCkL+Jy30+4mie4Y5O0RiIKs
	 ax/QkqFiIBY4aCsrwOI7g2r1D2R5lFydylUyNQxzm6E+VVLp7GVGh39MUvIqvAr542w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F862606A690
	for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 12:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F862606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598e3634b5so1367621666b.1
        for <linux-alpha@vger.kernel.org>; Thu, 31 Dec 2026 04:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721189; x=1799325989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=NGeyuvEaNA91icFx4KtPSMsf9sJqBNWNxDbKnIs3kX8AZ6w1HV7yoVmgVR78KXRjqL
         /MA5LPebg1twXG0Wk8FeHM20/ECkKRLhVNOVRZJzQ1gV4SGmuvk45iWzl1k7Mbcjr6oB
         IKXY3E5oaTnt265uef35fgZ4W/qs0/496Rfe8X7HGYCceyrdX2CzM+9H6bzNnKbsyTuz
         NiBhTzDxYDxhkcObwbl0lNhumcbMCtUQyqLw45epTuMCOMnEcVD7+A1+SM0MTOkl5BOj
         +wA6JoDewcinb88dEdCYxqbYfHoOkAu7j0S0L9g0rbC4BEBOmtNaGQLfTVC2ZHS2m0fH
         FiHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721189; x=1799325989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=uW7YNNR9TBnHNovilTA1PnBoyHgd0q51wnIL30Da65SEVPpPOBi+VF4jz+xpfjBbyF
         bdTZ6YAMyQmhWksb85Bic/HaG88Cfa1l9IXoho9JlCRrR2u2ythR64HfYUBb3kSJemq8
         meIJ9J2exCFFinVkYtQ6VlYBSMU3XnXzbvF3NkKTucTxpZGEFpr8GU2o3kNiqTXMeGAa
         YRlCdTCHlmEYcovAnJvIbq5lTnakRRib1pRFh00ygT6kW6mGBvTR+fTn5j117jlHANDT
         yHcXXNIQJYlYTW0/9iPp/+uSXRSZvXro6yVbKxKWVMPV7+Dx0cdIA7clLjhrg2CC/T6e
         r7mw==
X-Forwarded-Encrypted: i=1; AL+hErEdqAuRY4bbsd8B1kwHPbBVB2BWcRfT/Umi9PoN9swiFeuwJRBJCbXBOvRZf+6/CxNsHbDS1vepHpuCtw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcEtNl0hosHW9Uzv7XdiLlKkLVOj+gWJ2xjaJz68R9KvjXEY8G
	Cp+/fo77nqAG0OdUaIOKZg2L/pyQNpJblGykJz2vqPPfJImfwWkbQNXm
X-Gm-Gg: AZFdTZfKHbXxPa1BKfnI8WVz0U1yMeYy+yD6XnB8Pm/Arzn1Cm8VTmPf+3HKX5HOlYT
	REqvlxRSPN0QBobyEPWAfUxcdgm66RwZ/d0awFmaOQUgYDBX3nic3LqC8kV4yaSnGG7tnUt/LdG
	9pYbLBPZFo/zd2EL1ahu1tozYEDzxlPoHhoEMUDGL1fzF8pO9VsJfG6HKQgpdCIyQIpWOss6mSz
	vaTSfEpufiF6l2nJj5ptGYPh5Bix/9LDMkorVhU7+GYvzRkvIOGk4bpvrDPMGbzjtUC1WyJ+0GO
	TPjWVMpJvP9jo3F/wFRO6yBtUVDFHQ+C6YLfvyWeR9jg6KSsm5PZ9qniSgHE9t3I99JwiWIkc3D
	IahFqlYCa2KIe/93S8XPXgBidPlG/nnXMyrc8Cbtvv2T8pwAsAG3ExISTg8e3AHrfSfZQJwx1Ox
	H3Rgi7N7WSuXijI/O/W43NFjnS1CJFFN8zw0yJYBVEgRQh0tIlMRdjpvBhnikJJyMrvJQVPrH1Y
	2GDf90wJTvtn8psoHC5JEZsX1T49bOLo6Ly7U+Gw4K96XtQO1OrrDviGmWILotyk12UcIYDrajw
	Rb15XsA9Ru7yd8cWOg7DMsifEw1nO6NNVU510T6l3QUun9wsOQjQLjkp9EmSrtY1ZCNTfDxoald
	epy4lx5umySgD+tN5
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr1757327366b.12.1798721188874;
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/8] alpha: fix unaligned clears in EV6 __clear_user()
Date: Thu, 31 Dec 2026 13:45:28 +0100
Message-ID: <20261231124614.1639465-7-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the destination is unaligned, the first masked store clears
the rest of the first quadword. Adding eight to the original
pointer leaves its low bits set. The unaligned quadword stores
ignore those bits, but the final byte stores use them.

For example, clearing eight bytes starting one byte into a quadword
should clear seven bytes in the first quadword and one in the next.
The byte loop skips that last byte and clears the following one
instead. If these stores run into an unmapped page, a read can
return a short count even though the whole buffer is valid.

Reads from /dev/zero reproduced the misplaced clear on an ES40 and
under QEMU. Under QEMU, 516 of 1,600 valid reads near a page
boundary returned short counts before the fix and none afterwards.

Compute the base of the first quadword in $2 in place of the unused
tail count. Advance from that base after preparing the masked
store. Short clears that fit within the first partial quadword
still enter the byte loop with the original pointer.

On both systems a user-space test checked the return value, the
cleared bytes and their surroundings at all 64 offsets within a
cache line. Mismatches fell from 56,280 to zero in 72,768 calls.

OpenAI Codex found the problem and assisted with the patch and
testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-clear_user.S | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/alpha/lib/ev6-clear_user.S b/arch/alpha/lib/ev6-clear_user.S
index 35f8f8b58055..85a6fe038462 100644
--- a/arch/alpha/lib/ev6-clear_user.S
+++ b/arch/alpha/lib/ev6-clear_user.S
@@ -54,9 +54,7 @@ __clear_user:
 	beq	$0, $zerolength # U  .. .. ..	:  U L U L
 
 	addq	$0, $4, $1	# .. .. .. E	: bias counter
-	and	$1, 7, $2	# .. .. E  ..	: number of misaligned bytes in tail
-# Note - we never actually use $2, so this is a moot computation
-# and we can rewrite this later...
+	bic	$16, 7, $2	# .. .. E  ..	: base of first quadword
 	srl	$1, 3, $1	# .. E  .. ..	: number of quadwords to clear
 	beq	$4, $headalign	# U  .. .. ..	: U L U L
 
@@ -67,7 +65,7 @@ __clear_user:
 	EX( ldq_u $5, 0($16) )	# .. .. .. L	: load dst word to mask back in
 	beq	$1, $onebyte	# .. .. U  ..	: sub-word store?
 	mskql	$5, $16, $5	# .. U  .. ..	: take care of misaligned head
-	addq	$16, 8, $16	# E  .. .. .. 	: L U U L
+	addq	$2, 8, $16	# E  .. .. ..	: next aligned quadword
 
 	EX( stq_u $5, -8($16) )	# .. .. .. L	:
 	subq	$1, 1, $1	# .. .. E  ..	:
@@ -79,7 +77,6 @@ __clear_user:
  * (The .align directive ought to be a moot point)
  * values upon initial entry to the loop
  * $1 is number of quadwords to clear (zero is a valid value)
- * $2 is number of trailing bytes (0..7) ($2 never used...)
  * $16 is known to be aligned 0mod8
  */
 $headalign:
