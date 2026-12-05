Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436725;
	b=DsnyZH954ilmwUs62+n2wB+wK9E/hDblkD6QxCYedWHShTXk0IrlN77NGfyVJ9JqcZmJ
	 Y6k8dP/ljXLaeHIj9qnqYXSWfXKDJrjOvJk7vy5aF60YkjGsliw/BwC3HSOgM7CqPOMw/
	 8DqvdIWiTMItgBq46ohn4SeqTIBoLOt7g6W+uiyC924mCX6T+oSw07+hibV+U0tkMDqJ+
	 l3UbvCVa/Pvtiv/1h14HCN8buPSFI1yqB0Pf2Bd7m5WMoNITRlpmC6JZ23RO8qstoC1mo
	 Ug514cnoklgUC+K60+C5xkmjmNZAXAFHRdpoIetENvzBPqlo3404E/96AADvEtrxvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHax5o4TeJvatw1XpVvjNUaMUx9ngViQIaAYUAqc+vo=;
	b=2ZDQNy67QRX3N5eNiJibQ7SNEZOf7yzyG641GMO/fLyYGnLQ5pEoPL0oS6eRgPtMviu3
	 UeOFa1MmSqp0dPyBYy+u6iC4Hnk1UC/3pZbaw4E7RwpxLG/nEidzp43EGf4kRaOeYcPph
	 RsUXc4QHsHIRVY8ahJ3DFVOSjzbZtfeT2uWO1ad0N65+yWD/G7TyJghZBhcZ3VxWFVdhM
	 KoEHS12SJ9qijUcZg2dQxTIczxwBmfpCwhZAUA72uSpITrfXebaeAsKL1Ure7dGNLVwn4
	 fM261HvgmoPx+ROh0L1opUxLjYO4AW2rbLp92S0n2s0LBaNzIXDum1gy35cOrIk2m/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1xDse6M;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAB1606A32C
	for <linux-alpha@vger.kernel.org>; Sat,  5 Dec 2026 02:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAB1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1xDse6M
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1321435f8f.0
        for <linux-alpha@vger.kernel.org>; Fri, 04 Dec 2026 18:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796436723; x=1797041523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHax5o4TeJvatw1XpVvjNUaMUx9ngViQIaAYUAqc+vo=;
        b=Q1xDse6MIo+zke1UP3dFBwMGfyQaIK5RampAyiWehYCozGwubI0LKzA9/f/oeK4Fk1
         gZv37e7H3+xpfbpAsh+sae/8rj4iXViA3tNvpCiegaXQ+qFY6DcZciM1rGeHd+SCCqvn
         VCDBZejgLLonxxzqOHsV6KiHoCFiaDj6vZReMTl/GKSVrv+T33rJtQ8oySd1/yLRzqf1
         RCqzx7MWrITN6o+A8/iBo50jcik2NyPIQwB5fDKOPfxhs1JO3Z4ETJTfuEfBNgQ3SJIc
         amx5F4XJ9GvXKvSYB2vPN1joNXfSUw0ud0XXGErqovRJtHcTfqRuHWwUqQvIIej928bI
         BAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796436723; x=1797041523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHax5o4TeJvatw1XpVvjNUaMUx9ngViQIaAYUAqc+vo=;
        b=F03UXHMFVa1YdVlnA7LnxZs8lN76fm9wSnMYa7YhjpUkylKA9In6uvtTc1hbQE7OAO
         I2dRfJauzlZRBNLD7NtmKFdJIdwuYiTAfKEGcXHFxmXbQoqQzVo8eEoAvqdQSBVZixnD
         maLi+Vx2W/pcEYRWJGMR0jHFZvXtwA0qFAm6ZuXkOXWzMTgEUMc7topXnHil2GStK3aI
         otbvd4Jik5HUouKHParfa1r0zNzALlXZj5J+BVyKG6xwpFimWkJDjemKUBPppa3NCIe7
         B3JsNYvQAWx2woHDYeP7LTl5kd8Ck33u7gaz0WXYhWvdL6xVnoJVajwUR7WnKkhskhpy
         THjw==
X-Gm-Message-State: AB4q+uF/yEwQU0LbkojhpZFPvBFWiMDquqBfNevARbj1p5lojvlePSII
	Dz1BoTM6/zEk6qexthsJRH/yXGuQsaVCuYybcszyb8vdnxFgbWPIgjUV
X-Gm-Gg: AZFdTZd1mQdZVH+opYpzkoOyfaWQXrCkvVRR3JqtgYA5P0sDF07Omvqga+fXhv1ASl7
	uMGdXcQQB0+sWPiXMrcIX4YbQ81EgO5c7DgyHgr4mcOoMXWFnI7BQU15gE7ZH3CGuLfboDOErnP
	t9V1yCdsVLdBTNIUtTvAkHHmKCOzUq2kFdfFi1CP5zLAysLYtKWD+4W6fYjMeDmpmkAKsD+EyYr
	Nktd3JW4ZP1nQ0nQadCKySYkR999HGZWARyECqBokNjIyvYblGc9lO8Mx4FzKKW6xSRCMgN8J9L
	1RwGHpR5w9Ef124xzt02g7i6DM2UWQCm/jBGBK4gPCR3KJ9ygwp7v9k51BkLI8aAFsP21IiVpCT
	ZCa/FzBk7xO0QOWgmNwYMqwdLorCTckHS80/vK9iZaSC8Mg1yfpSxr/WnY27mbiCoPIfWkM/WHv
	fdn31gJE0F0fnOWljJapZxACOZmPFR9rndr2ocEPCYnblNgHolJI1zBaTrs1B3bTS+0X357SY9F
	lc98yiKiQWJo7Jt4+DUcA7noXh0gRSE9FJ+efUG/X7NylGRRzQENSQF2tnAQv7P3c/KEuBN2g5e
	tKsBSCb1NzA6bvXe76SkyKebnR3Fpb67rSfr3NnCMaxay3uG6z5Df7EMZ3VIwvzk7Qhix+agrI8
	kYw4zXvSXjJz1hpI=
X-Received: by 2002:a5d:6f13:0:b0:490:a3e7:8af3 with SMTP id ffacd0b85a97d-4d1ea1d5fc3mr6827799f8f.35.1796436722861;
        Fri, 04 Dec 2026 18:12:02 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm8458831f8f.18.2026.12.04.18.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:12:02 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linmag7@gmail.com
Cc: linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] alpha: cleanup obsolete stack debugging code from lib/
Date: Sat,  5 Dec 2026 02:11:59 +0000
Message-ID: <20261205021159.1048305-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The 3 files stacktrace.c, dbg_stackkill.S, and dbg_stackcheck.S are
currently dead code. No Makefile references them, no other C file
includes them, and they can't be built manually.

stacktrace.c has failed to build since commit ec2212088c42 ("Disintegrate
asm/system.h for Alpha") moved START_ADDR from <asm/system.h> to
<asm/setup.h>, and stackcheck.S failed to assemble and stackkill.S failed
to link since pre-git commit 374eeee8a8a5 ("Update Alpha UP for
thread_info and scheduler changes.") [1] because the offset generator
stopped emitting TASK_SIZE and STACK_SIZE.

Let's clean up this dead code.

Link: https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git/commit/?id=374eeee8a8a50e12278dfa37021df7b6efe506c3 [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/alpha/lib/dbg_stackcheck.S |  28 ---------
 arch/alpha/lib/dbg_stackkill.S  |  36 -----------
 arch/alpha/lib/stacktrace.c     | 103 --------------------------------
 3 files changed, 167 deletions(-)
 delete mode 100644 arch/alpha/lib/dbg_stackcheck.S
 delete mode 100644 arch/alpha/lib/dbg_stackkill.S
 delete mode 100644 arch/alpha/lib/stacktrace.c

diff --git a/arch/alpha/lib/dbg_stackcheck.S b/arch/alpha/lib/dbg_stackcheck.S
deleted file mode 100644
index b3b6fc94f7f3..000000000000
--- a/arch/alpha/lib/dbg_stackcheck.S
+++ /dev/null
@@ -1,28 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * arch/alpha/lib/dbg_stackcheck.S
- * Contributed by Richard Henderson (rth@tamu.edu)
- *
- * Verify that we have not overflowed the stack.  Oops if we have.
- */
-
-#include <asm/asm-offsets.h>
-
-	.text
-	.set noat
-
-	.align 3
-	.globl _mcount
-	.ent _mcount
-_mcount:
-	.frame $30, 0, $28, 0
-	.prologue 0
-
-	lda	$0, TASK_SIZE($8)
-	cmpult	$30, $0, $0
-	bne	$0, 1f
-	ret	($28)
-1:	stq	$31, -8($31)	# oops me, damn it.
-	br	1b
-
-	.end _mcount
diff --git a/arch/alpha/lib/dbg_stackkill.S b/arch/alpha/lib/dbg_stackkill.S
deleted file mode 100644
index 6d9197e52a42..000000000000
--- a/arch/alpha/lib/dbg_stackkill.S
+++ /dev/null
@@ -1,36 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * arch/alpha/lib/dbg_stackkill.S
- * Contributed by Richard Henderson (rth@cygnus.com)
- *
- * Clobber the balance of the kernel stack, hoping to catch
- * uninitialized local variables in the act.
- */
-
-#include <asm/asm-offsets.h>
-
-	.text
-	.set noat
-
-	.align 5
-	.globl _mcount
-	.ent _mcount
-_mcount:
-	.frame $30, 0, $28, 0
-	.prologue 0
-
-	ldi	$0, 0xdeadbeef
-	lda	$2, -STACK_SIZE
-	sll	$0, 32, $1
-	and	$30, $2, $2
-	or	$0, $1, $0
-	lda	$2, TASK_SIZE($2)
-	cmpult	$2, $30, $1
-	beq	$1, 2f
-1:	stq	$0, 0($2)
-	addq	$2, 8, $2
-	cmpult	$2, $30, $1
-	bne	$1, 1b
-2:	ret	($28)
-
-	.end _mcount
diff --git a/arch/alpha/lib/stacktrace.c b/arch/alpha/lib/stacktrace.c
deleted file mode 100644
index 2b1176dd5174..000000000000
--- a/arch/alpha/lib/stacktrace.c
+++ /dev/null
@@ -1,103 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <linux/kernel.h>
-
-typedef unsigned int instr;
-
-#define MAJOR_OP	0xfc000000
-#define LDA_OP		0x20000000
-#define STQ_OP		0xb4000000
-#define BR_OP		0xc0000000
-
-#define STK_ALLOC_1	0x23de8000 /* lda $30,-X($30) */
-#define STK_ALLOC_1M	0xffff8000
-#define STK_ALLOC_2	0x43c0153e /* subq $30,X,$30 */
-#define STK_ALLOC_2M	0xffe01fff
-
-#define MEM_REG		0x03e00000
-#define MEM_BASE	0x001f0000
-#define MEM_OFF		0x0000ffff
-#define MEM_OFF_SIGN	0x00008000
-#define	BASE_SP		0x001e0000
-
-#define STK_ALLOC_MATCH(INSTR)			\
-  (((INSTR) & STK_ALLOC_1M) == STK_ALLOC_1	\
-   || ((INSTR) & STK_ALLOC_2M) == STK_ALLOC_2)
-#define STK_PUSH_MATCH(INSTR) \
-  (((INSTR) & (MAJOR_OP | MEM_BASE | MEM_OFF_SIGN)) == (STQ_OP | BASE_SP))
-#define MEM_OP_OFFSET(INSTR) \
-  (((long)((INSTR) & MEM_OFF) << 48) >> 48)
-#define MEM_OP_REG(INSTR) \
-  (((INSTR) & MEM_REG) >> 22)
-
-/* Branches, jumps, PAL calls, and illegal opcodes end a basic block. */
-#define BB_END(INSTR)						\
-  (((instr)(INSTR) >= BR_OP) | ((instr)(INSTR) < LDA_OP) |	\
-   ((((instr)(INSTR) ^ 0x60000000) < 0x20000000) &		\
-    (((instr)(INSTR) & 0x0c000000) != 0)))
-
-#define IS_KERNEL_TEXT(PC) ((unsigned long)(PC) > START_ADDR)
-
-static char reg_name[][4] = {
-	"v0 ", "t0 ", "t1 ", "t2 ", "t3 ", "t4 ", "t5 ", "t6 ", "t7 ",
-	"s0 ", "s1 ", "s2 ", "s3 ", "s4 ", "s5 ", "s6 ", "a0 ", "a1 ",
-	"a2 ", "a3 ", "a4 ", "a5 ", "t8 ", "t9 ", "t10", "t11", "ra ",
-	"pv ", "at ", "gp ", "sp ", "0"
-};
-
-
-static instr *
-display_stored_regs(instr * pro_pc, unsigned char * sp)
-{
-	instr * ret_pc = 0;
-	int reg;
-	unsigned long value;
-
-	printk("Prologue [<%p>], Frame %p:\n", pro_pc, sp);
-	while (!BB_END(*pro_pc))
-		if (STK_PUSH_MATCH(*pro_pc)) {
-			reg = (*pro_pc & MEM_REG) >> 21;
-			value = *(unsigned long *)(sp + (*pro_pc & MEM_OFF));
-			if (reg == 26)
-				ret_pc = (instr *)value;
-			printk("\t\t%s / 0x%016lx\n", reg_name[reg], value);
-		}
-	return ret_pc;
-}
-
-static instr *
-seek_prologue(instr * pc)
-{
-	while (!STK_ALLOC_MATCH(*pc))
-		--pc;
-	while (!BB_END(*(pc - 1)))
-		--pc;
-	return pc;
-}
-
-static long
-stack_increment(instr * prologue_pc)
-{
-	while (!STK_ALLOC_MATCH(*prologue_pc))
-		++prologue_pc;
-
-	/* Count the bytes allocated. */
-	if ((*prologue_pc & STK_ALLOC_1M) == STK_ALLOC_1M)
-		return -(((long)(*prologue_pc) << 48) >> 48);
-	else
-		return (*prologue_pc >> 13) & 0xff;
-}
-
-void
-stacktrace(void)
-{
-	instr * ret_pc;
-	instr * prologue = (instr *)stacktrace;
-	unsigned char *sp = (unsigned char *)current_stack_pointer;
-
-	printk("\tstack trace:\n");
-	do {
-		ret_pc = display_stored_regs(prologue, sp);
-		sp += stack_increment(prologue);
-		prologue = seek_prologue(ret_pc);
-	} while (IS_KERNEL_TEXT(ret_pc));
-}
-- 
2.56.1

