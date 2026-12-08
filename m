Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739374;
	b=kIC0bcx68u2G9BYoRQj+sayYbXBSOzPV2UdTN51eH0DLuEnNg5/cQ26XYqEofpbTQgYJ
	 9Ka88AMgSSA7cVse5QzaxnS6j77aYB5uiHhxAZeVDalAAr0cjk9avzJMcFQ0pu+baOO1n
	 IvRCE4JUPWnLSZLe4M3U1TACaL1KKyrfSMldhntFQgF91+CU7p8fPw+X+YXqc/t0T3sUp
	 cuQ0r6O8YOvFF2+qkDX6Mi0GkFnLOEui7HkWs9NzMgs9c2kES2dKjy8/dVYoHU+VjzSLW
	 btGEhMepHQwSAAm5phA4PVDhvj5k7VqgXVUY7Cfws2WJYUfcfAnxtjxT7EMkWtdgemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k8sCCaV7TMvt2UXMfwKGZBQZC3Tg/zvZ5x5LyIxH5JQ=;
	b=xSolnhxuJ8r0HlimO52cHOEkHxd5dxCZa4ek9ThUNcN38QBzaKE/a7ZbUeTpf1JD5D2G
	 INt1P9v3fdBNIGn+t9GwgzpFXEbs6FX1pF49ZCh6vTYimu1SQpYzsVgC9CIO8QdDzLJBB
	 FoJpuloAroWLCdlWcPXfGn34yYhCVC6iZxrHctwfK9VTJoAAROuYTOlCxJ29OPpB1WryR
	 e4kBSsXyGq+c7zhECIHD0/rzaRExR4SIs1kNLHI0+20R1140DDF7RJ+/5iu6XbnLFz8Vj
	 tUAV9vjuT1d4XVbUBjAkWV4Ewb3STyIqsp9oatXeP60wKI1mTizLBPJ3NFDQqeqCVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lbak/9Zl";
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439C2606A6A8
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 14:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439C2606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lbak/9Zl
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so5081395e87.1
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 06:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739372; x=1797344172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k8sCCaV7TMvt2UXMfwKGZBQZC3Tg/zvZ5x5LyIxH5JQ=;
        b=Lbak/9Zlnv3uvywUhvJ0VovAay6IwWHgjDqfn2FVLnqH41JdiCJ9QuQ4++syThWWHp
         rAz9sURfWrxgi7Jz2YYDuYdMOPLJq8QH+xuEiMdCWl2cfB+Tt+3aPmDPfRzUfUB1NWDi
         Cm78GczNIghVH5yLNuV+p0a6Flpen1RbfcwA71oUdAT4QHVwuPu4XMF29GC7aCl28Z/A
         rkfFbEzCaxs7Wdj+lSY2AH3RArYI0vhf3MLLlgThlxM6Hww1OCuhZHuJ9Au6iCHY2R6j
         OJyjaPhXjL87hYt+FSjKIbkWJdakE5fbsvqrakCzqB6mM4PA2t6ZUPP/0VXbc5Lh/Ytu
         uiSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739372; x=1797344172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8sCCaV7TMvt2UXMfwKGZBQZC3Tg/zvZ5x5LyIxH5JQ=;
        b=lhzpV1ACpzraEIwStjENKWUygDi7EMrshQrK7U46hipD+jFvzwuKN/gZ2tQ62Zyk+3
         AQa6Sbq8dXbYYxhmvft+lxWqpuAaRefGups0i1KmMiMbpo4qqTsE51a4oJvK6omj3O1v
         qzNLHtYxHa0/hneM4dqM5tcDmw+LHAKnp6RTDoXem6LyhKKbOq2Jitu3O1j0jObcZD+h
         yurzUbAq1GJdw/afJoMUeGk4FUL3eDAIGD/Q7Oi9kIlAZ7qUGnCImMLR4/GIoKFYlTlT
         4k9fbR6MBfhM8L0axwt2F/O7SaEB7hNlcKcE3Y9HHqJ1knCR/HdOjRQOv5NbdjO6sTFz
         B5iA==
X-Gm-Message-State: AB4q+uFcs4HHwjnXSp9vAx9vT/znUOB1L5hJf1ZtYLl60f59oqKXPyfw
	eLBT1DSEicHzXFo27o00oWIByOb+NuX5nXsDxzvqHbZ5DB4McQC4iBYZ
X-Gm-Gg: AZFdTZfGNN6WE8x4YodmBWtnhRsG1uZxT+PNPI4XFMyinsky1mpvmvb/VeVRgj/s4Yz
	+kCKX+9CbD3AHycgWkC+2nBFNrtlEDj1hfeoaBVZOWdXMg51dQ204Pl7B6+7ATDqIthAmQyqm2/
	DYvPLLiTDJKIRhFeZn0+B01PwY7qe2HSfxlLpxTgrN+sQ7voqDIVvqbRFHNo3qiPEk5FulJZ/1n
	VurzlBAz6TEaVCeLimBSPyq+eB9Olgub+ZVbZRgmqydLFOfOAkRgYkRfHQ/2VgFBmSvoyU2p2of
	1SeipPQszR6imtJmlw6zeaXU4FeA43t8izmDREUaJKStyi1+pGwUBR3elUnGWq1duVCt7kC5lMK
	qhC8O2pa6VbhDZ1XPMQkzD1gYh8XH8v1XdNtxjUo7CrxfuNVrpld4LLrI/yZA4eaCvFsjaZV/nA
	fwUJZvgNxBNtxyA4Otk2d8ENr5euEf/xAhj4j1XOgGCkYP3O6aFxAVqnadUsJ2BY7WHuy1/GoU2
	fY4x5P+V1qRXWij5/F40RwCrLKZWxwo3RQMwHkh/Og8HEbw1P/iP0qcM8sbhAN+wsYM8ipUzsW8
	pXXRLCwtRaizZXd+6byDQRa2ojGr9hjj7XYr678=
X-Received: by 2002:ac2:4c51:0:b0:5c3:a01a:edd with SMTP id 2adb3069b0e04-5c3a01a10d9mr1499667e87.47.1796739372147;
        Tue, 08 Dec 2026 06:16:12 -0800 (PST)
Received: from Ubuntu-resolute-latest-amd64-base.zst ([2a01:4f9:2a:8b1::2])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3913ab16asm2606850e87.28.2026.12.08.06.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:16:11 -0800 (PST)
From: Sil What <silwhat96@gmail.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org,
	rcu@vger.kernel.org,
	paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	josh@joshtriplett.org,
	boqun@kernel.org,
	urezki@gmail.com,
	rostedt@goodmis.org,
	linux-kernel@vger.kernel.org
Subject: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks QS, stalling RCU Tasks grace periods
Date: Tue,  8 Dec 2026 15:15:59 +0100
Message-ID: <20261208141559.4153-1-silwhat96@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi,

A busy SQPOLL thread pinned to an otherwise idle CPU never voluntarily
context-switches, so it is permanently an RCU Tasks holdout. RCU Tasks
grace periods never complete while it runs, which blocks anything that
waits on them system-wide (BPF trampoline attach via
register_ftrace_direct(), ftrace dynamic ops, livepatch). Stopping the
io_uring process lets the grace period complete within seconds.

We hit this in production: an io_uring-based database (Monad's TrieDB)
uses SQPOLL under constant load, and our eBPF-based security agent hangs.

Reproduced on:
  - 7.4.0-rc6 (kernel.ubuntu.com mainline build), preempt=full(lazy)
  - Ubuntu 7.0.0-43-generic, preempt=full(lazy)
  - Ubuntu 6.8.0-151-generic, preempt=voluntary
  AMD Ryzen 9 7950X3D, 32 CPUs, HZ=1000, two hosts. No isolcpus,
  nohz_full or rcu_nocbs on the command line. SQPOLL pinned to CPU 31,
  fio on CPU 0. fio 3.36/3.41, bpftrace 0.20.2/0.25.0.

Reproducer (identical run without --sqthread_poll shows no stall on
all three kernels):

  fio --name=sqp --ioengine=io_uring --filename=/dev/shm/test.dat --size=256M \
      --rw=randread --bs=4k --iodepth=32 --registerfiles=1 \
      --sqthread_poll=1 --sqthread_poll_cpu=31 --cpus_allowed=0 \
      --time_based --runtime=600 &
  bpftrace -e 'fentry:vmlinux:vfs_read { @c = count(); } interval:s:3 { exit(); }'

The SQPOLL thread runs at 100% on CPU 31 and its voluntary_ctxt_switches
stayed at 0 over a 30 s sample on all three kernels. It is involuntarily
preempted (nonvoluntary_ctxt_switches 16 -> 38 over the same 30 s on
7.4-rc6), but that does not end the grace period.

On 6.8, bpftrace blocks in D state for as long as fio runs (~70 s here)
and completes 4 s after fio is stopped:

  [<0>] __wait_rcu_gp+0x17e/0x190
  [<0>] synchronize_rcu_tasks_generic+0x64/0xe0
  [<0>] synchronize_rcu_tasks+0x15/0x20
  [<0>] register_ftrace_direct+0x36c/0x410
  [<0>] bpf_trampoline_update+0x43a/0x620
  [<0>] __bpf_trampoline_link_prog+0x10d/0x330
  [<0>] bpf_trampoline_link_prog+0x33/0x60
  [<0>] bpf_tracing_prog_attach+0x3c5/0x5f0
  [<0>] bpf_raw_tp_link_attach+0x206/0x2d0
  [<0>] __sys_bpf+0x8a6/0xa10

On 7.0 and 7.4-rc6 bpftrace itself exits, but the grace period it
starts never completes. On 7.4-rc6:

  rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
  rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 40207 jiffies old.
  INFO: rcu_tasks detected stalls on tasks:
  000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
  task:iou-sqp-2487    state:R  running task     stack:0     pid:2488  tgid:2487  ppid:2452   task_flags:0x404050 flags:0x00080000
  Call Trace:
   <TASK>
   ? clockevents_program_event+0xfb/0x1d0
   ? tick_program_event+0x3e/0xa0
   ? __hrtimer_rearm_deferred+0x97/0x180
   ? irqentry_exit+0xc4/0x830
   ? sysvec_apic_timer_interrupt+0x54/0xd0
   ? asm_sysvec_apic_timer_interrupt+0x1b/0x20
   ? tctx_task_work_run+0x118/0x270
   ? io_sq_tw+0x3b/0x80
   ? io_sq_thread+0x2d5/0x800
   ? __pfx_autoremove_wake_function+0x10/0x10
   ? __pfx_io_sq_thread+0x10/0x10
   ? ret_from_fork+0x197/0x2a0
   ? ret_from_fork_asm+0x1a/0x30
   </TASK>

(srso_alias_return_thunk frames trimmed.) The 6.8 and 7.0 splats show
the same holdout with nvcsw: 0/0.

The thread keeps taking timer interrupts and being preempted, yet nvcsw
stays 0/0 under both voluntary and lazy preemption, so only a voluntary
switch or an explicit QS report would end the grace period. As far as
I can tell, the io_sq_thread() loop relies on cond_resched(), which
doesn't schedule when nothing else is runnable on the SQPOLL CPU. This
looks like the same bug class fixed for threaded NAPI busypoll in commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll"), which
reports the QS explicitly from the poll loop. Something similar in
io_sq_thread() seems like the natural fix, but I haven't tested a patch.

Full results for all three kernels (environment, kernel config,
preemption mode, context-switch samples, stall splats, fio output and a
clean no-SQPOLL control run) and the reproducer script are available on
request.

Thanks,
Sil What
