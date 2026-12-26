Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256557;
	b=pyEL6yLNk5/oyd73GGdyoqpBhKZ07UYV9K81d9v/3LTIJOLAvvURQPOQPdoL/UavqYTv
	 DtoSae5Kaok250z2Gw5wLblE+NRwQxdLRjoWBJddmHjBvhAlPCQn8eqwb+u2vS3zOiX51
	 jXFxXGZ0wUmAXNKwLamEMqJQskdGT6e6Iu6EYpJW7U8yZ/39wOPgIcba40q74+EQ50SDu
	 zoCCRsb2unnyT7v9VHoTO5JDZVJck4g1nL+ePTm19XokS4WdolI78FMM/Qic20AOLRX0I
	 ikbswIxmYWFAI45iqT9V1wsSIQ6Va+PjaIVbAr/irDq0uAFO29JkE3w/rREU1xbESyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u/EF0B6SXumWPqnStrhd+VPhb47MvS3d+qeky1UAEag=;
	b=IDz2lKc7H768eWNjCcDdP0gZw/hX25Z1UnEC4M+9HZ7x007CXmwKLdzovx1HWjha7o+q
	 qLw3oXBlkGyW7pE6BoFVHbdq5BhV69+ZmZFH/qKMPVw5Wu+hN0l9icUgV4NsFEpPT4vKj
	 s+kIhGEpLyV9aayVWElIvAqODGg7+As1A6O/kX0Pj0E4eS4ydiPGW3jZr2X1bKpZFLOBz
	 b5VtjnrTugl0VYVcOHY/Oa8MLR0B+PwgXPfLKGbwbnPLxcq3923gDjFfrYzSN/6vzvQid
	 bFvU+UxwsrXWnueEfFULKsKynwCLzhPpRVfYrRIH9VOleblEbRSJSj7Q8OwL7PQD93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PSXbNI0o;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CFF606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PSXbNI0o
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86621a2b4b8so1818473a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256555; x=1798861355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/EF0B6SXumWPqnStrhd+VPhb47MvS3d+qeky1UAEag=;
        b=PSXbNI0oFD8PZPglgV8ZY0m2CaG9yuz8U/kxlg0U7wvOKDDLt+neuOAeBbQGaHZHfl
         /67TeZ6TnEtsgAhKAQdbXP66y2ZLIoifWnWQsJz36fw+wVfJSST34JtScfKqaP1aA+cG
         eV3NJMTLKKZrIFse6u59k81NtNbDsnfB4baFefKZUbnB/pxOcXrG1zFSLcuiacEDCVPt
         Tqi8FZI4J+alzhndfxeoJ25fAkQpDXXtA08+K/Xf0Spk6EMeFVBltUO85fRZ34W91wN3
         4U1Ntdne24/pH2Mo5cL1VKVLzrYHPQ0L5G1kf5PTKeQFePryppki9iud4q8vLpOGrElM
         Y5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256555; x=1798861355;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u/EF0B6SXumWPqnStrhd+VPhb47MvS3d+qeky1UAEag=;
        b=lhA/df+U9ogjyyPey2ao75ASJKXU3kin934lpfwjNnWE9NME3OSFkfVwmedfVW6g0i
         OdRQTQGUZhSObvtysxawB5GJdV4MT/QLmyqFbm4ePHjIQyKyoWy9BOcjDT5TbbeKwF4B
         42J6cUrBK4RfodR4iZKmie7Nx7LpwPlk8d/H9ZHjue4+5kUUzplhGxMtvp0kwCrYnhwb
         4b7f9EJasTedTVmarVd4DHXVay9OaVpk/t/8DrkymgzPw8uxO7sq4Tuzme0xM+5ZUs/K
         ri6l09Nn31TUeQxMyUanq0KcX8JN0f2qyu/y9qVrDAQ+Sw2HfhhaMFXnMOGAn/C2R/3N
         yCIw==
X-Gm-Message-State: AB4q+uFPEL8Dh7REATHTOnaauRDzkX1OSjNCi4ziVN9sEvgslSx2xc0J
	mIhaaeYPLcPNH3RJWeFnL5Cf/PQeVQG/3qFxiRhNw0KT9tvbtYPrJ7db/9SDbyL9xLVwmeiIPUo
	cVEb3h6E=
X-Gm-Gg: AZFdTZcgsWD4iqU28YUTLezZR/ngjDp8hu/9/o0VLaTTT8s9zcb2Iv+/oG1w+BAS1AE
	mYOG+P15rYTOHCAFlhdqkOH8GsBTYNQ2X+vPNPSc0wZPC2eymIkAUvM7Pjl+wbm9a1m+A+PCIEE
	im5cSj26+PTafYJc/rU7zDGEn8+RJWO3RyYf7k2lSkhScOoE3JDchqqAFZ4+/bTi1tkX+SQcaYG
	ivi/CydZR3MuQR2S0Yyty44oOAnbq7DtWqenzATdsU/LRwLWnthOPWVKvaRCReju11XEJ/WWpr6
	iEt/k79KWOt4T0wGK/+9/kU1vRc511jfEFtlOYvh+vf6HqHFUHMS3+nZayHIlFx3XoKNl66Vx0Y
	lykFU6cqgyY+4Hf2YsXySQyYR51Ieuqa9ctV5gftt8GFGuXjq5dcqJAn+mbkbTf5pNoIbvxxN6X
	2+56YJcItAo73aO/IjXjhcZnW6aqnr+7InTJ21jGhqJhknrb11cy1gX4nOFxABZ7AnlnMusOr6C
	DfMkqK+ycGApgsnnciEZFa5QvWJLFr5DclBhNp+517fQddudVSTCFTHCPatAM2KrzQbJAA3y1Ti
	Qb39jOejH+MX2Z59NGwmK/rHmAnmsdoukymQcPSWRLXyrAzuYUSYmDHZLs90Ym8qCPu6tiCEXsK
	7j5W5XdOoMVRa1g3XaKGpLWTfz27xUa9aXpfvuI9Dd5fk98TnOyXXm746kg==
X-Received: by 2002:a05:6830:7182:b0:821:a094:b26d with SMTP id 46e09a7af769-8668405491dmr11778890a34.13.1798256555172;
        Fri, 25 Dec 2026 19:42:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 00/24] io_uring fixes for 7.4-stable
Date: Sat, 26 Dec 2026 03:42:07 +0000
Message-ID: <20261226034232.3326424-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Greg,

Here are 24 io_uring patches for 7.4-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.4 plus queue-7.4 at stable-queue commit
56908054c73e. It also applies to v7.4 alone.

Patch 18 needed changes for 7.4; the [axboe: ...] note at its end says
what was changed. The other patches are the upstream commits as they
are.

Please take patches 18 and 19 together, they fix the same reissue loop.

Testing: the liburing test suite (liburing-2.16-rc1-41-g16b26efb) was
run in KVM guests with PROVE_LOCKING on two kernels: v7.4, and v7.4 plus
these patches and eight more io_uring fixes that are not in Linus's tree
yet. The patched kernel fails only tests that v7.4 fails too (napi-test
times out; cbpf_filter, read-mshot, read-mshot-fuse, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf and zcrx fail), all from the test
environment. v7.4 also fails accept-cancel-wake, buf-ring, futex,
recv-msgall-seqpacket, recv-mshot-fair and recv-mshot-limit; the patched
kernel passes them. A stress test of waitid requests by pid (3000
children, with cancellation and ring exit) passes on both kernels and on
a KASAN build of the patched one. No WARNING, BUG, lockdep or KASAN
report in dmesg on either kernel. io_uring/ builds without warnings on
v7.4 plus queue-7.4 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/24 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
       CPU hotplug changes the affinity of the task's own io-wq workers.
       The cpuset is still applied to every new worker.
  2/24 io_uring/net: restore msg_controllen on compat sendmsg retry
       A retried compat sendmsg fails with -EINVAL. The cmsg conversion
       only reads the caller's own memory.
  3/24 io_uring/fdinfo: don't skip the SQE after a 128-byte one
       fdinfo skips an SQE and shows stale entries of the caller's own
       SQ ring.
  4/24 io_uring/futex: don't fail a cancelled futexv wait that got woken
       The links of a woken futexv wait are cancelled. Only the caller's
       own requests are affected.
  5/24 io_uring/kbuf: keep ring buffer selection length within
       MAX_RW_COUNT
       The same provided buffer is handed out twice. It is the caller's
       own memory and its length is still checked.
  6/24 io_uring/net: cap a non-bundle multishot recv at the remaining
       limit
       A multishot receive goes over the byte limit that the application
       set, into the application's own buffer.
  7/24 io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
       Copy fallback fails with -ENOMEM although buffers are waiting in
       the refill ring. zcrx needs CAP_NET_ADMIN.
  8/24 io_uring/zcrx: check the DMA address alignment of large rx
       buffers
       A misaligned area is accepted for large rx buffers. Registering a
       zcrx area needs CAP_NET_ADMIN.
  9/24 io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
       polling
       32-bit only: the busy poll wait spins past its deadline. It ends
       on any signal or completion, so the task stays killable.
  10/24 io_uring/cancel: skip SQPOLL in group-exit scan
        A group exit waits for the lock of a busy SQPOLL ring. It is
        delayed, not stuck.
  11/24 io_uring: avoid 32-bit overflow of min_wait_usec in
        io_get_ext_arg()
        On 32-bit, a min wait of 4.3 seconds or more wraps and the wait
        returns early.
  12/24 io_uring/waitid: don't copy siginfo on cancellation
        Needs a ring shared by two processes. 24 zero bytes land in the
        canceller's own memory, no kernel memory is involved.
  13/24 io_uring/memmap: give ring mappings the kernel's cache colour
        The rings don't work on CPUs with aliasing data caches. A
        functional bug in the caller's own ring mapping.
  14/24 io_uring: restore fixed files when pipe setup fails
        The caller's own fixed file slots are left empty after a failed
        IORING_OP_PIPE. The references stay balanced.
  15/24 io_uring/waitid: hash requests that wait for a specific pid
        Performance: every child exit ran the callback of every pending
        request. Requests that aren't by pid still work that way.
  16/24 io_uring: flush deferred completions in io_req_post_cqe32()
        CQEs of one ring can be posted out of order.
  17/24 io_uring/net: cap a non-bundle multishot recv per invocation
        Fairness between the application's own sockets. Nothing stalls.
  18/24 io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
        With IOSQE_ASYNC, a failing read or write is still retried. Each
        retry waits for a new completion, nothing spins.
  19/24 io_uring/rw: don't reissue requests that were issued blocking
        A read or write is retried while the lower layer keeps failing
        it. Each retry waits for a new completion, nothing spins.
  20/24 io_uring/wait: clamp min_events as unsigned
        The wait returns early for a min_complete above INT_MAX.
  21/24 io_uring/net: recheck buffer exhaustion before continuing
        bundled sends
        A bundle send stops early, without IORING_CQE_F_MORE. Only the
        application sees it.
  22/24 io_uring/cancel: don't miss the last completion
        An exiting thread can sleep forever after a race on a shared
        IOPOLL ring. No CPU is burned, nobody else is affected.
  23/24 io_uring/cancel: let io-wq finish bounded work on process exit
        Queued writes are cancelled instead of finished when the process
        exits. The caller's own I/O.
  24/24 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
        Records are merged or cut short in the caller's own receive, or
        the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Forest Huang (1):
  io_uring/net: recheck buffer exhaustion before continuing bundled
    sends

Hang Zhengyang (8):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/fdinfo: don't skip the SQE after a 128-byte one
  io_uring/futex: don't fail a cancelled futexv wait that got woken
  io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
  io_uring/net: cap a non-bundle multishot recv at the remaining limit
  io_uring/zcrx: check the DMA address alignment of large rx buffers
  io_uring/net: cap a non-bundle multishot recv per invocation

Jens Axboe (3):
  io_uring/waitid: hash requests that wait for a specific pid
  io_uring: flush deferred completions in io_req_post_cqe32()
  io_uring/cancel: let io-wq finish bounded work on process exit

Jingyi Sun (2):
  io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
    polling
  io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

Josef Bacik (1):
  io_uring/cancel: don't miss the last completion

Juanlu Herrero (1):
  io_uring/zcrx: reclaim returned fallback buffers before ENOMEM

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

Shawn Shao (1):
  io_uring: restore fixed files when pipe setup fails

Tomás Senart (1):
  io_uring/waitid: don't copy siginfo on cancellation

Yichong Chen (1):
  io_uring/wait: clamp min_events as unsigned

Yun Wang (2):
  io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
  io_uring/rw: don't reissue requests that were issued blocking

Zhao Gongyi (1):
  io_uring/cancel: skip SQPOLL in group-exit scan

 include/linux/io_uring_types.h |   1 +
 io_uring/cancel.c              |  14 +-
 io_uring/fdinfo.c              |   1 -
 io_uring/futex.c               |   8 +-
 io_uring/io-wq.c               |  74 +---------
 io_uring/io-wq.h               |   1 +
 io_uring/io_uring.c            |  10 +-
 io_uring/kbuf.c                |   2 +
 io_uring/memmap.c              |   3 +-
 io_uring/napi.c                |  11 +-
 io_uring/net.c                 |  41 +++++-
 io_uring/openclose.c           |  37 ++++-
 io_uring/rw.c                  |   5 +-
 io_uring/wait.c                |   4 +-
 io_uring/wait.h                |   2 +-
 io_uring/waitid.c              | 247 ++++++++++++++++++++++++++++-----
 io_uring/zcrx.c                |  41 ++++--
 17 files changed, 352 insertions(+), 150 deletions(-)

-- 
2.55.0

