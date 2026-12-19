Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672234;
	b=LSTnXNGmA7e7J29XxLjoAH49+O2BIzfRhn/1/HXGQrJuaeyQOrebuWa8rN6sa4urKHA4
	 A5DOAQaPmh6+fvBqmCrE9S19c27z+djI9xUk/l16TieAy4ZwaOV2cekuOYlGcyKUOFhW1
	 c/r1CJ9lMABYbwX28kVI5cQwWxHg6hrIqWhHV4v5Cp5PU29+iUyim7/RkGIoU0CuNrslv
	 RHKFw5iGxsutWhvJyXSfNzGXpADIIKIg+XqjYX+1Dtfo2s7fRJAYRThJhes1p1RHrWkKL
	 RRU00NWJaTfSzI72RHJySG+LwuZDmiVTd6Pe6q0uRYjAgCM+BfFuVUeeK6Zn8yYR4iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=J6OEKeLLcLNjgOLIk+6TFFWu002IsVzjn9kfprICkEc=;
	b=EUbIJ/3OvxxA48IzEomXrKoFv3NU7OIsR7H/ZuZsoj92fKJ1uC8G8LC1qViKUbwQVYr3
	 KSSmPzWpo+vaoZ4yNtEwdID4A76trpbZpaPk3LCyN7v2UIGeY1CVUh1nbF6gunl5csWpX
	 U9Hy1pyAZs9yWAg58/CopVG+Ita9TerSpzUudKVi/qTLgojCgmKkT23IcwI4rusAAh9kv
	 WeK1y+O5J7abgUFiThYKlQyGm4h4mQldAdBnxqdFXtXdTfELpbzEjdiWz71yNVzn8JgcH
	 T9G1mAKnyPoF3U048JtaCYrXbBmn90FZy7jipdPeeUe7oGftS3xtMBT2WjYuG0H4vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04lnWP68;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8501C606A32F
	for <linux-alpha@vger.kernel.org>; Sat, 19 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8501C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04lnWP68
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso488637266b.1
        for <linux-alpha@vger.kernel.org>; Sat, 19 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672232; x=1798277032; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6OEKeLLcLNjgOLIk+6TFFWu002IsVzjn9kfprICkEc=;
        b=04lnWP68xEYlEY40GQibKtck7D5509CCHy9Y62mjvmqhI/iqdNY3vBYMMLLjglASn4
         IJzNz5z1YIIMxTnvgcCib6xzR7e3seI7xzVvehdT6IlAGsMdOuhGSGJn030MJCqHe/gb
         1E/Q2aPnkZYB8lv5a9r+gqcrIIknsXrLd/ZBglnrigOypIJk0JhCe4CjOqEohTztEaV5
         7XTCqIKtbSlbcikl03V4SENscrbW8+gcQA6/HMaI94sZBRgWMpJfGfcpLEA0U5AuuP47
         WH5Mnvao0+1r39khb19megSMIVIbwhRKxJUiVuQpltmAotCGdTnJAuzjl0MH48F/5/uI
         WyXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672232; x=1798277032;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6OEKeLLcLNjgOLIk+6TFFWu002IsVzjn9kfprICkEc=;
        b=ic3ZKfdMCBgBsXco3l62R3R0JOYPxuDCAk1cfG2UwgkAA0Q/95MV1vhXeZN2mME8n2
         UtETM81HlQBOW4/jMjcclnqtPKkntqr3Hvuv3GluqSpFHVBiPrCp4DvNrRmlYTXcDoa9
         KybV1FMkjIjpqwMqk5S/r9qxuR+RE/sx/DM5wyqTD4Miz1guAJk/U/TGuo+6KfzIOyVC
         wiSXpxleNQfRl/8WvcsiVmB7Bd60E2ehfPYK7ZSUhgdX1vpBBrr5e7HsxF416WguduUl
         4FXi2BR8ykxKdcb6kNEyo0mdyrywmuQDu+KK4TSGfsithDUdhV5sGfwkDwIkUMXcIGEn
         aFcA==
X-Forwarded-Encrypted: i=1; AL+hErHvs21DC3wMWij/JVl3yx92qfmPNdGS5+zhyH2Zc4H2Xvsrl6tSHlLqZV/St2Qim7AG8bp9/6FBjG6vgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGL/T26QTo8C4azkJFdrF4QjUdOyutZgc3PvzCDB+CW1lxxzGsN
	VCHYzKWMmirG/u8aV9CuVwOb9Uelo4XEItm9PXZqyp/yMJJOoc1n5n//
X-Gm-Gg: AZFdTZcFlob/TAt21WPPajFxq71Yp44+KgqRgS0lpi4qWbqok57Z9TTe54LBoUDO/EP
	GpkpaL8ci46bTrwAFHBJvv5BquM+UiCa2zGXYMEQSiw10J59BybIOy4S5iF053uHWXFfOQO+Neb
	ZicGwqOhm+lXIdo1KX7wg2K5Q7rDF9QF9bUzERHLd/XQYrl0TyPEkFrg6pKwYFP0qPy46lWVhg/
	1SMRh0gNbxy3MWiaPGZn9InoyjTcPbAmb6qS7eYIKix+Ev4vHxEd/3Xf1Vx0u19SJGbiDw+GO+k
	EFWlT7MYC0v3/pLWhPdIheEQvOaOalp/tljm7ORSLrbnjfahU09vkXATVMfImZ0JOu7Hm6KEumb
	lsQ5eNb15o81bftOCwNAmKmOU9L968fmcBtrDAIRKC+7NRIsmr7NKSuACnkS5QVnblXx3aZFcxK
	bcKJQ2ArjcJbE3Fygmc6/gXxAHanDjj71t3kfR9/aBKXodd7JKc+OUETgV6GG58bVIhYLCkdn1L
	2lkyrClrernPZiXUIsIO/Kg51YeMuqtg3+YZ2YKnaqTLn29eN+41sEuakKLmgztR1Teq955NQHu
	6ncIVnWxXiDmRNjVBGTQbYiIDFaXF0jlPxXBkpcGJYO0cK9ArGeXy1NrLNyBxevCfjq79GfM226
	NURSHNOlNRFc=
X-Received: by 2002:a17:906:4789:b0:c51:de44:dcdf with SMTP id a640c23a62f3a-c599c6e172bmr58043566b.43.1797672231576;
        Sat, 19 Dec 2026 01:23:51 -0800 (PST)
Received: from z440.darklands.se ([2001:9b1:ff:d701:2bd1:cd54:e839:9f71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm27451466b.27.2026.12.19.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:23:51 -0800 (PST)
Date: Sat, 19 Dec 2026 10:23:49 +0100
From: Magnus Lindholm <linmag7@gmail.com>
To: torvalds@linux-foundation.org
Cc: linmag7@gmail.com, richard.henderson@linaro.org, mattst88@gmail.com,
	namhyung@kernel.org, m.szyprowski@samsung.com, kuba@kernel.org,
	linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] alpha updates for v7.5
Message-ID: <ayZNJRQEnIL-0G4O@z440.darklands.se>
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

This pull request follows up on Alpha's GENERIC_ENTRY conversion,
replacing architecture-specific code with generic helpers and fixing
syscall, signal and register-reporting issues.

Julian Braha's cleanups remove the unreachable ALPHA_LARGE_VMALLOC
option and its dead code, along with obsolete stack-debugging code
that is no longer built.

This pull request also adds ProfileMe sampling and tools/perf support,
carried through the Alpha tree with acknowledgements from Ian Rogers
and Namhyung Kim. Marvel environmental sensors gain hwmon support and
notifications, with Guenter Roeck's acknowledgement. Jump-label and
DMA CMA support are also included.

On SMP Marvel systems, Matt Turner fixes a deadlock by clearing the
SRM console's CPU rendezvous flag at boot while preserving the
console's periodic IO7 reads. His rpcc clocksource improvements enable
its use on SMP systems with matching counter frequencies where WTINT
is disabled or unsupported.

In coordination with Marek Szyprowski and Jakub Kicinski, the Alpha
tree was rebased onto Marek's stable dma_alloc_coherent_node_api tag
at 31f7e12d621b. The four DMA API commits are shared with Marek's
dma-mapping pull request for v7.5, allowing Alpha's CMA support to
use the new API directly.

In linux-next, the perf tree conflicted with this tree in
tools/perf/check-headers.sh. Mark Brown resolved it by keeping both
Alpha entries in the FILES array, perf_event.h and perf_regs.h.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git tags/alpha-for-v7.5-tag

for you to fetch changes up to cd78cfa52d91ff74db1799c26933796de0689747:

  alpha: marvel: keep the console's periodic IO7 reads (2026-12-14 12:19:46 +0100)

----------------------------------------------------------------
alpha updates for v7.5

- alpha: marvel: keep the console's periodic IO7 reads
- alpha: marvel: clear the console CPU rendezvous flag
- alpha: Synchronize rpcc across CPUs on SMP
- alpha: Use rpcc when WTINT is configured but not implemented
- alpha: Do not oops on WTINT that another CPU has emulated
- alpha: cleanup obsolete stack debugging code from lib/
- alpha: cleanup dead ALPHA_LARGE_VMALLOC
- alpha: enable contiguous memory allocation for coherent DMA
- alpha: parse early parameters before reserving contiguous memory
- hwmon: (marvel-env) Notify userspace of environmental events
- hwmon: Add driver for Marvel AlphaServer environmental sensors
- alpha: marvel: register a platform device for the environmental sensors
- alpha: marvel: notify environmental events
- alpha: marvel: refresh environmental readings through the console
- alpha: marvel: report environmental events without VERBOSE_MCHECK
- alpha: marvel: fix the environmental subpacket layout
- alpha: Add support for HAVE_ARCH_JUMP_LABEL
- alpha/serial: Add include guard to asm/serial.h
- alpha/serial: Use generic BASE_BAUD in asm/serial.h
- perf alpha: Add perf mem support
- perf python: Add alpha-profileme.py
- perf alpha: Decode ProfileMe raw samples
- alpha: use generic CPU device registration
- alpha: use generic getrusage for OSF resource accounting
- alpha: use memparse for memory size options
- alpha: use generic ptrace memory writes
- alpha: use generic syscall audit classification
- alpha: remove obsolete core dump register hooks
- alpha: use generic syscall exit for new tasks
- alpha: use generic entry helpers for interrupts and exceptions
- alpha: dispatch system calls from C
- alpha: distinguish skipped syscalls from invalid numbers
- alpha: fix syscall restart eligibility
- alpha: preserve rolled-back registers for SIGSYS
- alpha: report syscall errors correctly to audit
- alpha: fix saved registers in page-fault oops dumps
- alpha/perf: honor exclude_user and exclude_kernel for ProfileMe events
- alpha/perf: sample only retired instructions for precise events
- alpha/perf: add ProfileMe sample filters
- alpha/perf: report the data source of ProfileMe memory accesses
- alpha/perf: report the ProfileMe window count as the sample weight
- alpha/perf: optionally randomize the ProfileMe sampling interval
- alpha/perf: attach ProfileMe status as PERF_SAMPLE_RAW data
- alpha/perf: implement ProfileMe sampling
- alpha/perf: ignore overflow interrupts the counter does not account for
- alpha/perf: do not report user registers from the entry code
- alpha/perf: clear PERF_HES_UPTODATE when an event starts counting
- alpha/perf: add sysfs format and event attributes
- alpha/perf: pass PERFMON_CMD_LOGGING_ALL to the logging options call
- alpha/perf: do not update an event that has no counter in alpha_pmu_del()
- alpha: Use symbol assignment in SYM_END
- alpha: fix PR_GET_UNALIGN flag mask
- dma-contiguous: pass the NUMA node to dma_alloc_contiguous()
- iommu/dma: pass the NUMA node to iommu_dma_alloc()
- dma-direct: add dma_direct_alloc_node()
- dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()

----------------------------------------------------------------
Jakub Kicinski (4):
      dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()
      dma-direct: add dma_direct_alloc_node()
      iommu/dma: pass the NUMA node to iommu_dma_alloc()
      dma-contiguous: pass the NUMA node to dma_alloc_contiguous()

Julian Braha (2):
      alpha: cleanup dead ALPHA_LARGE_VMALLOC
      alpha: cleanup obsolete stack debugging code from lib/

Linus Walleij (1):
      alpha: Use symbol assignment in SYM_END

Magnus Lindholm (18):
      alpha: fix PR_GET_UNALIGN flag mask
      alpha: fix saved registers in page-fault oops dumps
      alpha: report syscall errors correctly to audit
      alpha: preserve rolled-back registers for SIGSYS
      alpha: fix syscall restart eligibility
      alpha: distinguish skipped syscalls from invalid numbers
      alpha: dispatch system calls from C
      alpha: use generic entry helpers for interrupts and exceptions
      alpha: use generic syscall exit for new tasks
      alpha: remove obsolete core dump register hooks
      alpha: use generic syscall audit classification
      alpha: use generic ptrace memory writes
      alpha: use memparse for memory size options
      alpha: use generic getrusage for OSF resource accounting
      alpha: use generic CPU device registration
      alpha: Add support for HAVE_ARCH_JUMP_LABEL
      alpha: parse early parameters before reserving contiguous memory
      alpha: enable contiguous memory allocation for coherent DMA

Matt Turner (29):
      alpha/perf: do not update an event that has no counter in alpha_pmu_del()
      alpha/perf: pass PERFMON_CMD_LOGGING_ALL to the logging options call
      alpha/perf: add sysfs format and event attributes
      alpha/perf: clear PERF_HES_UPTODATE when an event starts counting
      alpha/perf: do not report user registers from the entry code
      alpha/perf: ignore overflow interrupts the counter does not account for
      alpha/perf: implement ProfileMe sampling
      alpha/perf: attach ProfileMe status as PERF_SAMPLE_RAW data
      alpha/perf: optionally randomize the ProfileMe sampling interval
      alpha/perf: report the ProfileMe window count as the sample weight
      alpha/perf: report the data source of ProfileMe memory accesses
      alpha/perf: add ProfileMe sample filters
      alpha/perf: sample only retired instructions for precise events
      alpha/perf: honor exclude_user and exclude_kernel for ProfileMe events
      perf alpha: Decode ProfileMe raw samples
      perf python: Add alpha-profileme.py
      perf alpha: Add perf mem support
      alpha: marvel: fix the environmental subpacket layout
      alpha: marvel: report environmental events without VERBOSE_MCHECK
      alpha: marvel: refresh environmental readings through the console
      alpha: marvel: notify environmental events
      alpha: marvel: register a platform device for the environmental sensors
      hwmon: Add driver for Marvel AlphaServer environmental sensors
      hwmon: (marvel-env) Notify userspace of environmental events
      alpha: Do not oops on WTINT that another CPU has emulated
      alpha: Use rpcc when WTINT is configured but not implemented
      alpha: Synchronize rpcc across CPUs on SMP
      alpha: marvel: clear the console CPU rendezvous flag
      alpha: marvel: keep the console's periodic IO7 reads

Thorsten Blum (2):
      alpha/serial: Use generic BASE_BAUD in asm/serial.h
      alpha/serial: Add include guard to asm/serial.h

 Documentation/admin-guide/kernel-parameters.txt    |  10 +
 Documentation/core-api/dma-api.rst                 |  17 +
 .../features/core/jump-labels/arch-support.txt     |   2 +-
 .../features/io/dma-contiguous/arch-support.txt    |   2 +-
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/marvel-env.rst                 |  73 +++
 MAINTAINERS                                        |   8 +
 arch/alpha/Kconfig                                 |  22 +-
 arch/alpha/include/asm/console.h                   |   5 +
 arch/alpha/include/asm/elf.h                       |   7 -
 arch/alpha/include/asm/entry-common.h              |  11 +-
 arch/alpha/include/asm/err_ev7.h                   |  16 +-
 arch/alpha/include/asm/gct.h                       |   2 +
 arch/alpha/include/asm/hwrpb.h                     |   1 +
 arch/alpha/include/asm/jump_label.h                |  65 ++
 arch/alpha/include/asm/linkage.h                   |   8 +
 arch/alpha/include/asm/marvel_env.h                |  17 +
 arch/alpha/include/asm/perf_event.h                |   2 +
 arch/alpha/include/asm/pgtable.h                   |   4 -
 arch/alpha/include/asm/ptrace.h                    |  25 +-
 arch/alpha/include/asm/serial.h                    |  17 +-
 arch/alpha/include/asm/syscall.h                   |  24 +-
 arch/alpha/include/asm/thread_info.h               |   5 +-
 arch/alpha/include/asm/wrperfmon.h                 |  36 ++
 arch/alpha/include/uapi/asm/perf_event.h           |  31 +
 arch/alpha/kernel/Makefile                         |   4 +-
 arch/alpha/kernel/asm-offsets.c                    |   1 -
 arch/alpha/kernel/audit.c                          |  62 --
 arch/alpha/kernel/core_marvel.c                    | 163 +++++
 arch/alpha/kernel/entry.S                          | 300 ++-------
 arch/alpha/kernel/err_marvel.c                     |  39 +-
 arch/alpha/kernel/irq.c                            |   8 +-
 arch/alpha/kernel/irq_alpha.c                      |  41 +-
 arch/alpha/kernel/jump_label.c                     |  79 +++
 arch/alpha/kernel/osf_sys.c                        |  56 +-
 arch/alpha/kernel/pci_iommu.c                      |  20 +-
 arch/alpha/kernel/perf_event.c                     | 675 +++++++++++++++++++-
 arch/alpha/kernel/perf_regs.c                      |  13 +
 arch/alpha/kernel/process.c                        |  32 +-
 arch/alpha/kernel/proto.h                          |  18 +-
 arch/alpha/kernel/ptrace.c                         |  48 +-
 arch/alpha/kernel/setup.c                          |  61 +-
 arch/alpha/kernel/signal.c                         | 151 +----
 arch/alpha/kernel/srmcons.c                        |   3 +-
 arch/alpha/kernel/syscall.c                        |  85 +++
 arch/alpha/kernel/syscalls/syscall.tbl             |  10 +-
 arch/alpha/kernel/time.c                           | 267 +++++++-
 arch/alpha/kernel/traps.c                          | 137 ++++-
 arch/alpha/lib/callback_srm.S                      |   1 +
 arch/alpha/lib/dbg_stackcheck.S                    |  28 -
 arch/alpha/lib/dbg_stackkill.S                     |  36 --
 arch/alpha/lib/stacktrace.c                        | 103 ----
 arch/alpha/mm/fault.c                              |  49 +-
 arch/alpha/mm/init.c                               |  10 +-
 drivers/hwmon/Kconfig                              |  12 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/marvel-env.c                         | 678 +++++++++++++++++++++
 drivers/iommu/dma-iommu.c                          |  30 +-
 include/linux/dma-direct.h                         |  11 +-
 include/linux/dma-map-ops.h                        |   5 +-
 include/linux/dma-mapping.h                        |  14 +
 include/linux/iommu-dma.h                          |   2 +-
 kernel/dma/contiguous.c                            |  12 +-
 kernel/dma/direct.c                                |  22 +-
 kernel/dma/mapping.c                               |  40 +-
 kernel/dma/ops_helpers.c                           |   5 +-
 tools/arch/alpha/include/uapi/asm/perf_event.h     |  31 +
 tools/perf/Documentation/perf-mem.txt              |   3 +
 tools/perf/arch/alpha/Build                        |   2 +-
 tools/perf/arch/alpha/util/Build                   |   2 +
 tools/perf/arch/alpha/util/mem-events.c            |  17 +
 tools/perf/arch/alpha/util/mem-events.h            |   7 +
 tools/perf/arch/alpha/util/pmu.c                   |  11 +
 tools/perf/check-headers.sh                        |   1 +
 tools/perf/python/alpha-profileme.py               | 178 ++++++
 tools/perf/util/Build                              |   1 +
 tools/perf/util/alpha-sample-raw.c                 | 156 +++++
 tools/perf/util/sample-raw.c                       |   2 +
 tools/perf/util/sample-raw.h                       |   2 +
 79 files changed, 3119 insertions(+), 1037 deletions(-)
 create mode 100644 Documentation/hwmon/marvel-env.rst
 create mode 100644 arch/alpha/include/asm/jump_label.h
 create mode 100644 arch/alpha/include/asm/marvel_env.h
 create mode 100644 arch/alpha/include/uapi/asm/perf_event.h
 delete mode 100644 arch/alpha/kernel/audit.c
 create mode 100644 arch/alpha/kernel/jump_label.c
 create mode 100644 arch/alpha/kernel/syscall.c
 delete mode 100644 arch/alpha/lib/dbg_stackcheck.S
 delete mode 100644 arch/alpha/lib/dbg_stackkill.S
 delete mode 100644 arch/alpha/lib/stacktrace.c
 create mode 100644 drivers/hwmon/marvel-env.c
 create mode 100644 tools/arch/alpha/include/uapi/asm/perf_event.h
 create mode 100644 tools/perf/arch/alpha/util/Build
 create mode 100644 tools/perf/arch/alpha/util/mem-events.c
 create mode 100644 tools/perf/arch/alpha/util/mem-events.h
 create mode 100644 tools/perf/arch/alpha/util/pmu.c
 create mode 100755 tools/perf/python/alpha-profileme.py
 create mode 100644 tools/perf/util/alpha-sample-raw.c
