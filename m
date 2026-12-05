Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796477710;
	b=1ePx7ne9hMj/8+wGQLTh/BZZ8a0ZgqenFEVhHGfIRXEI2fhT1gfP7x93VyrrgF2BFuHv
	 0svRx6MjWvdfOa0DQ+vRlcNOhTBbIY7CTUWtAoVPPxraHBF2lAOzjtwIUWWMf6oncNFxD
	 yKbwswoAdXzHCnKNDFqLzhIpq/Rn7HWlY1THJZbGEVB5FBmecZwyDiJw7OJXoR2vhsRAe
	 yzjkW30DTszOJK6QZICB4tBIQOh8cWkkcxjjsVZPHxv2v/wBx1oLVrnd9EKg7dg57rZM3
	 PICgs46jkqHDz3UIoiEVH7jRznzK1StZwrkYpsPczIJ2bM+EBLaP8jhokVlZSrm5YkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9dLIFxSF9Vudnu2edqw939/mNlRqhdIcMIP1QM5A5pI=;
	b=dx8M715ko1JHNwF1TOzM2OOSZsisMNthLQAAJMa9RvIgW8PukYjFY+l/3lfqAqGCtNZO
	 DXx+7rZClsFuphrz/qWzuDpfmjtQV8btZZQMkdpl+FkVvBh2NpcKbWe+MRwyC/Fk/fQj4
	 fp4BtXJONg5stMMglIci2PZgdyvxnF+qxb/D9vYTDIMPsAMtdQrlbHPpbrudDVJvWedwx
	 p2MT896jZH3HMqsCzA9SP8tP4pks7DcavPMCp1YTNz8TqzXCn3+8jJjFAOpCLrU47RaOH
	 VgguYc5cnV2YobtyvP2cvnQT+W3JcrbUd6t4FN8M2QeVdf35D3TJNY2Fz9ojDOyCO4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOr0r9CP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B48606A322
	for <linux-alpha@vger.kernel.org>; Sat,  5 Dec 2026 13:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOr0r9CP
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so170191566b.0
        for <linux-alpha@vger.kernel.org>; Sat, 05 Dec 2026 05:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796477708; cv=none;
        d=google.com; s=arc-20260327;
        b=VJWVry5wZjnOofmMIkdPCvJv7QCFzrkz5J5MqcfpE1Ds9oJvzGFvB7jwnVW+26NkIf
         2epMDN36kqFAzedbkS1ioZE4/m4fXf5k06txpuNsIHpOsAcbQ2Fap47BNioNCI6m3ElC
         Nak22Vws+RBGxb3wu2LNgL1WynnkI1pXWiwZwS6MUpzY0yUwN7AyLtpONZ/DSV8eSTDi
         hCthBEj3P0ppBObFcHO07ty0uzDSeuT9QseTn9UdyaKBHIl+iFyGHXhtGB4QXvycUKgu
         2K9+0/ogJXXWqgncgpT9s8PjLSxd8vMDbzC08ooMwxXIIs64HUZL9rNPkJ7YxOKbIJB6
         vChw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9dLIFxSF9Vudnu2edqw939/mNlRqhdIcMIP1QM5A5pI=;
        fh=GirSJBMxJFOW8omMZfxVTeuukpEEwFHETg7J+OWi/ro=;
        b=K5yDzAVIjhYka93tOhuL+97ox6Pzny1r0jj6D4AMEPDz0NN3yNARLqZt+Am2o6kYG5
         mRiQOBgHfvkjZv1YlQrQ4tlQwgSTvbudVchH4kZr29XgAJ9K6B7OtYM2Z+YD6CaV9GW1
         Ou4arUaGby5lNDzC/0ordfH0MVlKlquEiRlYGJKw+byYq6PUTRsSOQYNmAWYwGJXyN9R
         Fp6G3E94KS/WuJdCGVhGNWDzwssvju5aXGc6sYDMo1BuWiHwhhk5u70IsC0bP/dNPOb4
         hfY89VGT3TmpeDLsSOqoQ9IgNNFmjVQMG7w+iJeR9qSkU5ErwpbNDEf94Idybsf0KACp
         LN7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796477708; x=1797082508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9dLIFxSF9Vudnu2edqw939/mNlRqhdIcMIP1QM5A5pI=;
        b=dOr0r9CPkoG81q5mMIuqSOcRblGiBcxUuzGXChK6krSDq4/z1wmAOCsZGYn4xPyJEK
         stYZHdm4eHYyIpdWccGYNkD4iwmeEpzL+GnHpG4XgpgeCDDJ+HNA8H13OfxToNX4+E8W
         7xUhWIguiN8O4Ebz9Z6GzwUNWz6FVtVaQuzOZJzJCYWjuTFYh8W/8zLSbe0NW4Ijl6+7
         XcZMpipsh70gLeVlINWcUxtPSiNzzW5dJL5WjYWBQlTJrXcFFAU5BqPExk6o8QcFvWwU
         RG0cawp0uDkZlUPsuynzQRgbidGlg6e4mnYqcbB6FU4rBk/6WBOTU0yuXKmXlAqisBq9
         W1Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796477708; x=1797082508;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9dLIFxSF9Vudnu2edqw939/mNlRqhdIcMIP1QM5A5pI=;
        b=15B/lNPHrMHKQo5iFeboh6CCCIkBN0CC10u0INrDxIXEX/L8RNiHXVLyoMXtwa9xJO
         SV2f6qsSnPOAPlALC+HmbO2nJlb/WwGpUascWCj8LG74EqECTkWQ9uf/K8xhi+D49igO
         w9IchiZbFaSlmgWdQqJwixudCN+K2wM/zgK2lByTEQmnCJV69JwrplkKMdVOkTGSDKRT
         F9/Rybbi6NF0D3y1p/GriWMQAwNG0giiF6R2UumKZYZImlqHXJpVlN3lzT3QIbbOFoOP
         eeftHV6dlUAfGLG6QLVyXNA8zBMEag+NYVIUswg79MI2XJ8p45CyL8nU6LZeFHblHP2A
         1d0w==
X-Forwarded-Encrypted: i=1; AL+hErGjhw3qRpwFeeF66c922KMtjA75aorLMeelJFjONKiqozNUzOUJhhLWGBGBh4ewTeOyPMW1XdL+qJA9Wg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8m+/4Mn1Oc6AJR76JBXPu46exhGsGOnt8xVSfD3GRWdT6/oc5a
	yze65BA8dA8LiBW0sra1ShzrX028PBVlLQpfR9MqgdD5RLMSwM951aLqjTv926wnBnacWzwyxE3
	FEHAKPAkI2a0AtgzveweJFnRcVH9Ykq67rbRRdPzfrg==
X-Gm-Gg: AZFdTZeA1BCBAhPNdjeMk3BuO+0qi1OA7nJB4wB9PrzjLkn+cOXcYh5v/zyM7RUF+Zr
	RFCqJtSAWl4uF8lXVs+DDQO981ylXcocuawwba+WjetgSJEKb3VdbsgjObuZ+KXftqY2PNIjLZZ
	1LvVvoPof3WfvECS10LFEQs2vOIHs9TbZvzSmYr+gHTXER14K5DVA/NFO4d5iQwuZobktWutlHk
	WN7u7q58A6FGg9WPk3dDF5r5EsvYk9YYdV1LL1D3AjYDvy7BUWSIqomOSox37fYRIfT0jrTmiTW
	topXK6Oe9eE+MPFdmJflzzKPnoFJhB41pskmPEkrWZXPeG6aSiVMHukhmypjI09RDwK7SlSme69
	5z04FxIJu3FAF7dHL454tpIvGysznWJWOETtJFdMfCkvVvy5aUkC4LQe+dOSrEc+iWc8tZdoI0j
	049RqYZOkzvGkW79eBO7S1kkcL
X-Received: by 2002:a17:906:99c4:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5262522241mr307596166b.49.1796477707922; Sat, 05 Dec 2026
 05:35:07 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205021159.1048305-1-julianbraha@gmail.com>
In-Reply-To: <20261205021159.1048305-1-julianbraha@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sat, 5 Dec 2026 14:34:56 +0100
X-Gm-Features: Aa3M54qVEEQ7j1KkS_vkVzc_vgV15pTIz3MUpL0PEtMg-RkfpRV937tc8mTtCzQ
Message-ID: <CA+=Fv5Rfb9Rn_hWKUij9LKMbFd_A3ou-GK2d2ZUb=1A-tyJQ5w@mail.gmail.com>
Subject: Re: [PATCH] alpha: cleanup obsolete stack debugging code from lib/
To: Julian Braha <julianbraha@gmail.com>
Cc: richard.henderson@linaro.org, mattst88@gmail.com, 
	linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian,

On Sat, Dec 5, 2026 at 3:12=E2=80=AFAM Julian Braha <julianbraha@gmail.com>=
 wrote:
>
> The 3 files stacktrace.c, dbg_stackkill.S, and dbg_stackcheck.S are
> currently dead code. No Makefile references them, no other C file
> includes them, and they can't be built manually.
>
> stacktrace.c has failed to build since commit ec2212088c42 ("Disintegrate
> asm/system.h for Alpha") moved START_ADDR from <asm/system.h> to
> <asm/setup.h>, and stackcheck.S failed to assemble and stackkill.S failed
> to link since pre-git commit 374eeee8a8a5 ("Update Alpha UP for
> thread_info and scheduler changes.") [1] because the offset generator
> stopped emitting TASK_SIZE and STACK_SIZE.
>
> Let's clean up this dead code.
>
> Link: https://git.kernel.org/pub/scm/linux/kernel/git/tglx/history.git/co=
mmit/?id=3D374eeee8a8a50e12278dfa37021df7b6efe506c3 [1]
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  arch/alpha/lib/dbg_stackcheck.S |  28 ---------
>  arch/alpha/lib/dbg_stackkill.S  |  36 -----------
>  arch/alpha/lib/stacktrace.c     | 103 --------------------------------
>  3 files changed, 167 deletions(-)
>  delete mode 100644 arch/alpha/lib/dbg_stackcheck.S
>  delete mode 100644 arch/alpha/lib/dbg_stackkill.S
>  delete mode 100644 arch/alpha/lib/stacktrace.c
>
> diff --git a/arch/alpha/lib/dbg_stackcheck.S b/arch/alpha/lib/dbg_stackch=
eck.S
> deleted file mode 100644
> index b3b6fc94f7f3..000000000000
> --- a/arch/alpha/lib/dbg_stackcheck.S
> +++ /dev/null
> @@ -1,28 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 */
> -/*
> - * arch/alpha/lib/dbg_stackcheck.S
> - * Contributed by Richard Henderson (rth@tamu.edu)
> - *
> - * Verify that we have not overflowed the stack.  Oops if we have.
> - */
> -
> -#include <asm/asm-offsets.h>
> -
> -       .text
> -       .set noat
> -
> -       .align 3
> -       .globl _mcount
> -       .ent _mcount
> -_mcount:
> -       .frame $30, 0, $28, 0
> -       .prologue 0
> -
> -       lda     $0, TASK_SIZE($8)
> -       cmpult  $30, $0, $0
> -       bne     $0, 1f
> -       ret     ($28)
> -1:     stq     $31, -8($31)    # oops me, damn it.
> -       br      1b
> -
> -       .end _mcount
> diff --git a/arch/alpha/lib/dbg_stackkill.S b/arch/alpha/lib/dbg_stackkil=
l.S
> deleted file mode 100644
> index 6d9197e52a42..000000000000
> --- a/arch/alpha/lib/dbg_stackkill.S
> +++ /dev/null
> @@ -1,36 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 */
> -/*
> - * arch/alpha/lib/dbg_stackkill.S
> - * Contributed by Richard Henderson (rth@cygnus.com)
> - *
> - * Clobber the balance of the kernel stack, hoping to catch
> - * uninitialized local variables in the act.
> - */
> -
> -#include <asm/asm-offsets.h>
> -
> -       .text
> -       .set noat
> -
> -       .align 5
> -       .globl _mcount
> -       .ent _mcount
> -_mcount:
> -       .frame $30, 0, $28, 0
> -       .prologue 0
> -
> -       ldi     $0, 0xdeadbeef
> -       lda     $2, -STACK_SIZE
> -       sll     $0, 32, $1
> -       and     $30, $2, $2
> -       or      $0, $1, $0
> -       lda     $2, TASK_SIZE($2)
> -       cmpult  $2, $30, $1
> -       beq     $1, 2f
> -1:     stq     $0, 0($2)
> -       addq    $2, 8, $2
> -       cmpult  $2, $30, $1
> -       bne     $1, 1b
> -2:     ret     ($28)
> -
> -       .end _mcount
> diff --git a/arch/alpha/lib/stacktrace.c b/arch/alpha/lib/stacktrace.c
> deleted file mode 100644
> index 2b1176dd5174..000000000000
> --- a/arch/alpha/lib/stacktrace.c
> +++ /dev/null
> @@ -1,103 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -#include <linux/kernel.h>
> -
> -typedef unsigned int instr;
> -
> -#define MAJOR_OP       0xfc000000
> -#define LDA_OP         0x20000000
> -#define STQ_OP         0xb4000000
> -#define BR_OP          0xc0000000
> -
> -#define STK_ALLOC_1    0x23de8000 /* lda $30,-X($30) */
> -#define STK_ALLOC_1M   0xffff8000
> -#define STK_ALLOC_2    0x43c0153e /* subq $30,X,$30 */
> -#define STK_ALLOC_2M   0xffe01fff
> -
> -#define MEM_REG                0x03e00000
> -#define MEM_BASE       0x001f0000
> -#define MEM_OFF                0x0000ffff
> -#define MEM_OFF_SIGN   0x00008000
> -#define        BASE_SP         0x001e0000
> -
> -#define STK_ALLOC_MATCH(INSTR)                 \
> -  (((INSTR) & STK_ALLOC_1M) =3D=3D STK_ALLOC_1     \
> -   || ((INSTR) & STK_ALLOC_2M) =3D=3D STK_ALLOC_2)
> -#define STK_PUSH_MATCH(INSTR) \
> -  (((INSTR) & (MAJOR_OP | MEM_BASE | MEM_OFF_SIGN)) =3D=3D (STQ_OP | BAS=
E_SP))
> -#define MEM_OP_OFFSET(INSTR) \
> -  (((long)((INSTR) & MEM_OFF) << 48) >> 48)
> -#define MEM_OP_REG(INSTR) \
> -  (((INSTR) & MEM_REG) >> 22)
> -
> -/* Branches, jumps, PAL calls, and illegal opcodes end a basic block. */
> -#define BB_END(INSTR)                                          \
> -  (((instr)(INSTR) >=3D BR_OP) | ((instr)(INSTR) < LDA_OP) |     \
> -   ((((instr)(INSTR) ^ 0x60000000) < 0x20000000) &             \
> -    (((instr)(INSTR) & 0x0c000000) !=3D 0)))
> -
> -#define IS_KERNEL_TEXT(PC) ((unsigned long)(PC) > START_ADDR)
> -
> -static char reg_name[][4] =3D {
> -       "v0 ", "t0 ", "t1 ", "t2 ", "t3 ", "t4 ", "t5 ", "t6 ", "t7 ",
> -       "s0 ", "s1 ", "s2 ", "s3 ", "s4 ", "s5 ", "s6 ", "a0 ", "a1 ",
> -       "a2 ", "a3 ", "a4 ", "a5 ", "t8 ", "t9 ", "t10", "t11", "ra ",
> -       "pv ", "at ", "gp ", "sp ", "0"
> -};
> -
> -
> -static instr *
> -display_stored_regs(instr * pro_pc, unsigned char * sp)
> -{
> -       instr * ret_pc =3D 0;
> -       int reg;
> -       unsigned long value;
> -
> -       printk("Prologue [<%p>], Frame %p:\n", pro_pc, sp);
> -       while (!BB_END(*pro_pc))
> -               if (STK_PUSH_MATCH(*pro_pc)) {
> -                       reg =3D (*pro_pc & MEM_REG) >> 21;
> -                       value =3D *(unsigned long *)(sp + (*pro_pc & MEM_=
OFF));
> -                       if (reg =3D=3D 26)
> -                               ret_pc =3D (instr *)value;
> -                       printk("\t\t%s / 0x%016lx\n", reg_name[reg], valu=
e);
> -               }
> -       return ret_pc;
> -}
> -
> -static instr *
> -seek_prologue(instr * pc)
> -{
> -       while (!STK_ALLOC_MATCH(*pc))
> -               --pc;
> -       while (!BB_END(*(pc - 1)))
> -               --pc;
> -       return pc;
> -}
> -
> -static long
> -stack_increment(instr * prologue_pc)
> -{
> -       while (!STK_ALLOC_MATCH(*prologue_pc))
> -               ++prologue_pc;
> -
> -       /* Count the bytes allocated. */
> -       if ((*prologue_pc & STK_ALLOC_1M) =3D=3D STK_ALLOC_1M)
> -               return -(((long)(*prologue_pc) << 48) >> 48);
> -       else
> -               return (*prologue_pc >> 13) & 0xff;
> -}
> -
> -void
> -stacktrace(void)
> -{
> -       instr * ret_pc;
> -       instr * prologue =3D (instr *)stacktrace;
> -       unsigned char *sp =3D (unsigned char *)current_stack_pointer;
> -
> -       printk("\tstack trace:\n");
> -       do {
> -               ret_pc =3D display_stored_regs(prologue, sp);
> -               sp +=3D stack_increment(prologue);
> -               prologue =3D seek_prologue(ret_pc);
> -       } while (IS_KERNEL_TEXT(ret_pc));
> -}
> --
> 2.56.1
>

I checked this against my for-next. None of the three files is built,
and the active Alpha stack trace code lives in arch/alpha/kernel/.
Nice cleanup, thanks!

One small nit in the changelog: the filenames in the second paragraph
are dbg_stackcheck.S and dbg_stackkill.S.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
