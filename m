Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048134;
	b=DdU4XBjHijlrDEBVw8ycdwd+GWtmVkNXzTbJ9nQ/4BaaqmHOQDIE+5U3oDQyqvwOBhwL
	 Tg4vvNtxxTbeTtbg6gZTr/N6B8kNoiP9SuFJzVxrOanmPPas9MmeLfdH5EfcKQbVbIyIc
	 9L+YQGb1a7Lu1NoF3tnqIQxb4V4Phbrfw3+oGJq+uGE3w2k1n5yXVN3stWywLfEy47chL
	 SYYpscsLwlROkCb/XbGkw27ICcZ1ypkgpJU3mAWEZGsk6wGVaEPv1SzhoK9dZ67W1xuuY
	 rhgbPNPmkJKyeBsyjYck/Sf71oDjh3FrWzr+IyDfe3Z+SyWqxwJDxycTEDLyCJ/+rRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048134;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=bhvy7yhdPYa64PjRiyU4LWVmE2Wm0SxWkV/zgs8dZ4M=;
	b=nbjpUD9Jq5CxbdTOB/3B7Gxs4FaMI5ybEcJ2ytHY0HDlAn2j22EbZmDvkSceEmdWxLzb
	 2y/xvqZ3WZnFXZzbp+9GcvopnqVP77OQ1yhJMmwnDEkkLlpBEB2qX/rDagKLHJTOfkFLo
	 z/4LyXu3321FDzdB0bIEddxcZamvvedkq1HnrTVjzGPD35hgwU8SJCtxV3H6GqB497kxO
	 5gwhba9ZQoiEh33XBe/hUtVp6pqAD8jKOMTKsRyQqjN/Y2Z48e6/b+IKho8ux6/nGuae6
	 WBYvHqwCgPw8JlwdcQA5AWYwPAbcrtxEBm80HMvlQbTvQIchKhUk9CicPY61jtteQJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21687606A31D
	for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 04:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21687606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from summer05 (unknown [111.199.69.137])
	by APP-01 (Coremail) with SMTP id qwCowACHrvg5xxxrIBvEAg--.2683S2;
	Sat, 12 Dec 2026 12:02:09 +0800 (CST)
From: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [RFC PATCH 0/3] io_uring: speculative issue on kernel virtual threads
Date: Sat, 12 Dec 2026 12:01:57 +0800
Message-ID: <cover.1797005462.git.zhangweichen2026@iscas.ac.cn>
X-Mailer: git-send-email 2.56.0.windows.4
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qwCowACHrvg5xxxrIBvEAg--.2683S2
X-Coremail-Antispam: 1UD129KBjvJXoW3AFykuw1xAr43KrW8KryfJFb_yoWxXFWxpF
	Z8Krn5Ar4kC347A3s7Aw47CryfXayrCa17GryDWr1UAwn8KFyayryDtFy3XF1UAr97tr10
	qr4I934v9ayqvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF
	1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr
	0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU5BpBDUUUUU==
X-CM-SenderInfo: x2kd0wpzhluxdhqsij2w6l2u1dvotugofq/

Hi Jens,

We have been exploring an implementation of the speculative issue model
from your thread identity handoff RFC using pooled kernel virtual threads.
Each virtual thread has its own task_struct and kernel stack and borrows
the scheduling entity of a submitter or an io-wq worker. The submitter
enters it directly to issue a batch. If it sleeps, control returns to the
submitter, and a worker later resumes the same virtual thread.

Our prototype measurements compare native io_uring, thread identity handoff
(TIH) and this implementation. Microbenchmarks use an 8-vCPU x86-64
hardware-assisted VM, one submitter and a worker limit of four per class.
Values are the median of three runs. Throughput is operations per second.

  Operation       FS      QD       Native          TIH     Proposed
  fsync           tmpfs    1       31,007    1,076,706      479,831
  fsync           tmpfs   32      673,135    2,642,863    2,592,527
  statx           tmpfs   32      380,086      855,596      828,501
  fadvise         ext4    32      573,051    2,079,744    1,915,306

At QD32, these operations reach 2.18 to 3.85 times native throughput and
92.1 to 98.1 percent of TIH throughput.

We also tested batches that put dirty ext4 fsync requests before fast
tmpfs fsync, statx and fadvise requests. With one submitter and four
workers, the submitter can keep trying the fast requests after the fsync
requests occupy the workers. Fast-request p99 latency, in microseconds,
includes the time from batch submission to CQE observation.

  Batch             Native        TIH    Proposed
   8 slow + 24 fast   3,932      3,604         418
  16 slow + 48 fast   7,995      4,850         754

Application tests use 32-vCPU, 96-GiB KVM guests with disjoint server and
client CPU sets. Each method chose its best configuration from the same
candidate set after taking the median of three runs. Complete application
request p99 latencies are in microseconds.

  Application and workload             Native        TIH    Proposed
  PostgreSQL 18.1, scattered-page SQL     2,596      1,083       1,148
  QEMU 8.2.2 NBD, intermittent 4K write     161        104         110
  Samba 4.19.5 SMB, intermittent 4K write  192        139         145

PostgreSQL uses a 16-GiB table, 4-GiB shared_buffers and a loopback NFSv3
tablespace backed by ext4. The QEMU and Samba backends use buffered ext4
files. The TIH application build also attempts handoff at the buffered
FMODE_NOWAIT write fallback. Both speculative implementations retain the
native nonblocking attempt before that fallback.

A virtual thread keeps its task pointer, stack, lock ownership and
journal_info across sleep and worker continuation. Submitter and worker
identities also stay fixed. The virtual-thread pool lets speculation
proceed independently of idle workers.

Entering and leaving a virtual thread adds overhead when IO completes
synchronously. This accounts for the lower throughput on very short QD1
operations. A batch shares a virtual thread across its synchronous
requests to amortize that cost. Each virtual thread uses an ordinary task
allocation and a full kernel stack.

The series starts with the io_uring workflow, then adds carrier scheduling
and lock-owner helping:

* Stage eligible requests during submission and issue them after dropping
  uring_lock. On sleep, enqueue the active continuation on io-wq and try
  the remaining requests on another virtual thread. Publish synchronous
  CQEs in a batch through the submitter.

* Keep the carrier as the runnable scheduling entity while current and
  the kernel stack identify the virtual thread. Direct switches retain
  the carrier's fair entity and runtime interval. Ticks and ordinary
  scheduling account for and preempt it. A worker stays bound while its
  virtual thread sleeps. Wakeups reach that worker, including wakeups
  recorded before a carrier is attached.

* A worker waiting for a mutex or rwsem can temporarily run a queued lock
  holder, including one from another submission context. Read-lock
  records let a writer help the relevant virtual-thread readers.
  It returns after the required unlock and unwinds nested dependencies
  in stack order. The borrowed virtual thread stays in io-wq; its ordinary
  dequeuer waits for the rescue claim to end. Complete blockable worker
  requests also run on virtual threads and use the same helping protocol.

The patches apply to Linux 7.3-rc2. The scheduling interface separates the
virtual thread from its carrier; this series supplies the x86-64 context
switch implementation and uses CONFIG_SCHED_PROXY_EXEC. It reuses the
blockable opcode classification and submission refactoring from your RFC.

We would appreciate your thoughts on the virtual-thread execution model
and the sleep-to-io-wq transition.

Thanks,
Weichen Zhang

Weichen Zhang (3):
  io_uring: issue speculative IO on kernel virtual threads
  sched: run io_uring virtual threads on carrier scheduling entities
  io_uring: help queued lock owners within worker limits

 arch/x86/include/asm/io_vthread.h |   32 +
 arch/x86/kernel/fpu/core.c        |   15 +-
 arch/x86/kernel/process_64.c      |   64 +-
 fs/coredump.c                     |    8 +
 fs/exec.c                         |    3 +
 include/linux/cgroup.h            |   11 +
 include/linux/freezer.h           |    4 +-
 include/linux/io_uring_types.h    |    6 +-
 include/linux/io_vthread.h        |  204 ++++
 include/linux/posix-timers.h      |    2 +-
 include/linux/rwsem.h             |   12 +-
 include/linux/sched.h             |   19 +
 include/linux/sched/task.h        |    5 +-
 init/Kconfig                      |    9 +
 io_uring/Makefile                 |    1 +
 io_uring/eventfd.c                |    4 +-
 io_uring/io-wq.c                  |  112 ++-
 io_uring/io-wq.h                  |    4 +
 io_uring/io_uring.c               |  395 ++++++--
 io_uring/io_uring.h               |    2 +
 io_uring/opdef.c                  |   29 +
 io_uring/opdef.h                  |    2 +
 io_uring/rw.c                     |   13 +-
 io_uring/rw.h                     |    2 +
 io_uring/tctx.c                   |    2 +
 io_uring/vthread.c                | 1438 +++++++++++++++++++++++++++++
 kernel/cgroup/freezer.c           |   52 +-
 kernel/cgroup/legacy_freezer.c    |    7 +
 kernel/exit.c                     |    7 +
 kernel/fork.c                     |   23 +-
 kernel/freezer.c                  |   27 +-
 kernel/locking/mutex.c            |   20 +-
 kernel/locking/rwsem.c            |  134 ++-
 kernel/sched/core.c               |  373 +++++++-
 kernel/sched/cputime.c            |   26 +-
 kernel/sched/fair.c               |   66 +-
 kernel/sched/psi.c                |   52 +-
 kernel/sched/sched.h              |   10 +
 kernel/sched/stats.h              |    7 +
 kernel/signal.c                   |  130 ++-
 kernel/time/posix-cpu-timers.c    |    4 +-
 kernel/time/timer.c               |    7 +-
 42 files changed, 3160 insertions(+), 183 deletions(-)
 create mode 100644 arch/x86/include/asm/io_vthread.h
 create mode 100644 include/linux/io_vthread.h
 create mode 100644 io_uring/vthread.c


base-commit: df2908090cda368b01ff43709f51890076c56157
-- 
2.43.0

