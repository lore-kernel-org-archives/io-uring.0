Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254880;
	b=tOASivGQPjIOmsOb6OZo5YRpYsA9VBxwUXX+fP72xX2gx96lkCKPb5d0DhrvUhc2pwnj
	 fLrOkhMQ7ZQerwe/iiiVy7P2BRtkpNmpqRKuO21CWmfK1RSS4YsUjt7zPzuY/oANW39wL
	 VulkPpyBnJm3EidtGUA9nreVkspFUsGxC223g4rYBsBolBlA/3E+e00820KNUR1pNr4dP
	 lKLLEaS0ilRdkXNCck1DvlAOqMzNWdnxT85vsGi69I12XS0X9psR58crC0HeJsZZdkcEj
	 c6nXcSwSrSvxSj6H17bXuM3KQz5WCOifhLCXPmBNtntmbOBDC/5sUrxROTyYWhFO4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RroR3647trhG4AjtDC8oMZOtcqGC0SSiMM8dg31Qu3k=;
	b=OSAvIsb+FmrjiaODhevUxFrQvaX3flUZIiPsQl0TbZjuEoQcIw+ys/PrOx1gBPMshveG
	 IQjx82Zj7/ao0BbVhy/BrTJ01CAwbmhDPUTN81cEpomckvNWIb2H127hmqcj3wyP1otn6
	 upGutuXdgCh3i2BKc3Xw4rRrkiS5xZ2jfQBprrTU6s4bThZ0OllK1OUwrbgFmKRLPf9At
	 COMEmn6c4YxGNPIb1ZBWhryFFaLvxxFOq7tAXtvRk1ui8QZLHc5Paqhf1KwdBLO0pSpZB
	 I1uqLfbTUXIeb1GSmcS8kZZX8K5SRUW3cB/k5W3h51qQswJ4LFX8HQT0km2v5+v9m6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vD1zPsay;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8E7606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vD1zPsay
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866d2f23036so511529a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254878; x=1798859678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RroR3647trhG4AjtDC8oMZOtcqGC0SSiMM8dg31Qu3k=;
        b=vD1zPsayMxQDV+9pmPqgrYdJKluBJGDs+PAQ4yD7sQz0NKLeLQIWmhcDE/88JOJ9FC
         JsdBmK9cLk7IB01zjoFs0yadDADw5V6AbGnUlmJAqVQcOq+cVuSoR96eG1bAnTmaLKm0
         69UMZEirERz+N/LIgcvMCt4qLTrnBvPsYi0R5wgOVDaQ++fLvDRWDD2QZeoPqbfP6Um+
         puUErNpZHUfpfOBmQ+1eRdqjUz+fykaIHOKeHc+2ZyPYVHeqN4ly74DNcfZnmPHcg7Qy
         Rw9vVMxmTk+C/SnmAFy9WM4Jo9HrD6H+HJNkAczoN6kK7SQKHOMALKk8R9xwQlT3mT6F
         I9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254878; x=1798859678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RroR3647trhG4AjtDC8oMZOtcqGC0SSiMM8dg31Qu3k=;
        b=VGuAflC4qB7OGQ7MUrhixHo+qhXexZ0jPzlZvPAEsa0+OJ3Vnx+3P0Y/lfTGxbE8zT
         t9TeChSMSCADQw3dqAq7es5NzzxKOyjYkU+jN9lfgpu2fLgzgQz+gJ69I+2HC7MFHY1g
         sjxGLJL0jZSJFZiUooby2C1TgEV77BavwB49qdw0v24HopsMyBxql/OG+KmPWUQYsRcH
         8gTgP6qv40+lNWLuu4ElpW083nQnGzm2j/+I+BoEre6dA+HsR/SSRQ64BeJXPRDmz6IG
         +mVPrA45P0bKogVligSXM0S9vTUyzPJgXEm/zIJYvz+OSYWyjIixM+OjazJ6TSXlReo5
         sjew==
X-Gm-Message-State: AB4q+uFT/vBiiqxLTKoUWnJKOkJyx9fD8F6SnSmX2q7oA5ba1StLtZNq
	NinT4GGOZMJrsnFk0JZAC3YHTuf/wBJ0VNvylUAI4DaP6JxOVLu9VekbuHzDNVVvP7s=
X-Gm-Gg: AZFdTZcm/if7w9gl+JlxSLy3dHrAAGcdyCpk5I1x02wqWs8w4PkTbxQx/dDn6rrDcWr
	33fcvkDPE0QGVdtYAGvCyk/rTGiKx6EMRUK4tcFX5o5vj6UQleD0uJgfcmJjT+sxlecy9ZCBk2M
	NSkSfzgsat20TdDIo5NTLMGYBUYeLPM2sIfDlZA/FtgN/Jjog+57XAfeuCHzZQEjCLyb0VD2Gjn
	kn6q1ze23btsJCo4uCQvrCEUhi6JIdpDRG51YpkJIWiWUUiYoTxNJUbWHn9Ccemiaei34GrJAdX
	H67kcRxRRHE+JwjLk4vkmHQk7SBJMQlCK9IiqfOUglEnQDYqfOUa8tOPZ4BUb9Mq7BkIkb6DBeK
	wUpsbqhM8w3t4mJk6bnyDgr+6t3hm2pG5aoFNk7acp1FtL1a+m3UB4V13A7hbrf2gHe4uvsHYJW
	Yb691TWAFLid7qPkneGP1tzpBZWk6T0jGa+Y5krxoAv4kAGjuLUKxAKoaRenoQqcpqYN73B1myx
	Xa4AuG3oavIIf0nDQjtD/1xBRNYtqLuY+vmI2PoeaB8YHSq3+UkUp86asV0BNID3PNExITIiS7Y
	0j24p1Is7yUZ5B2JFkzK8Ud9SeDy285pUGbvSRuyQ0Fs/wXtZuH26TdPKvZOZ9uCce0C9bdrKre
	tsoUrN3ngBs7szGEFqgsI2MtB+pLJEFcbxR82OdjiidrzxJ6Qzmjbco5uDw==
X-Received: by 2002:a05:6830:25d0:b0:866:65d2:1832 with SMTP id 46e09a7af769-8667b645a93mr9412249a34.36.1798254877815;
        Fri, 25 Dec 2026 19:14:37 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 00/21] io_uring fixes for 7.3-stable
Date: Sat, 26 Dec 2026 03:14:12 +0000
Message-ID: <20261226031434.3144574-1-axboe@kernel.dk>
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

Here are 21 io_uring patches for 7.3-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.3.11 plus queue-7.3 at stable-queue
commit d3463d4c1919. It also applies to v7.3.11 alone.

Patch 17 needed changes for 7.3; the [axboe: ...] note at its end says
what was changed. The other patches are the upstream commits as they
are.

Please take patches 17 and 18 together, they fix the same reissue loop.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v7.3.11, and
v7.3.11 plus these patches and seven more io_uring fixes that are not in
Linus's tree yet. The patched kernel fails only tests that v7.3.11 fails
too (napi-test times out; cbpf_filter, read-mshot, read-mshot-fuse,
ringbuf-read, send-zerocopy, timestamp, vec-regbuf and zcrx fail), all
from the test environment. v7.3.11 also fails accept-cancel-wake,
buf-ring, futex, recv-msgall-seqpacket, recv-mshot-fair and
recv-mshot-limit; the patched kernel passes them. A stress test of
waitid requests by pid (3000 children, with cancellation and ring exit)
passes on both kernels and on a KASAN build of the patched one. No
WARNING, BUG, lockdep or KASAN report in dmesg on either kernel.
io_uring/ builds without warnings on v7.3.11 plus queue-7.3 plus this
series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/21 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
       CPU hotplug changes the affinity of the task's own io-wq workers.
       The cpuset is still applied to every new worker.
  2/21 io_uring/net: restore msg_controllen on compat sendmsg retry
       A retried compat sendmsg fails with -EINVAL. The cmsg conversion
       only reads the caller's own memory.
  3/21 io_uring/fdinfo: don't skip the SQE after a 128-byte one
       fdinfo skips an SQE and shows stale entries of the caller's own
       SQ ring.
  4/21 io_uring/futex: don't fail a cancelled futexv wait that got woken
       The links of a woken futexv wait are cancelled. Only the caller's
       own requests are affected.
  5/21 io_uring/kbuf: keep ring buffer selection length within
       MAX_RW_COUNT
       The same provided buffer is handed out twice. It is the caller's
       own memory and its length is still checked.
  6/21 io_uring/net: cap a non-bundle multishot recv at the remaining
       limit
       A multishot receive goes over the byte limit that the application
       set, into the application's own buffer.
  7/21 io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
       Copy fallback fails with -ENOMEM although buffers are waiting in
       the refill ring. zcrx needs CAP_NET_ADMIN.
  8/21 io_uring/zcrx: check the DMA address alignment of large rx
       buffers
       A misaligned area is accepted for large rx buffers. Registering a
       zcrx area needs CAP_NET_ADMIN.
  9/21 io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
       polling
       32-bit only: the busy poll wait spins past its deadline. It ends
       on any signal or completion, so the task stays killable.
  10/21 io_uring: avoid 32-bit overflow of min_wait_usec in
        io_get_ext_arg()
        On 32-bit, a min wait of 4.3 seconds or more wraps and the wait
        returns early.
  11/21 io_uring/waitid: don't copy siginfo on cancellation
        Needs a ring shared by two processes. 24 zero bytes land in the
        canceller's own memory, no kernel memory is involved.
  12/21 io_uring/memmap: give ring mappings the kernel's cache colour
        The rings don't work on CPUs with aliasing data caches. A
        functional bug in the caller's own ring mapping.
  13/21 io_uring: restore fixed files when pipe setup fails
        The caller's own fixed file slots are left empty after a failed
        IORING_OP_PIPE. The references stay balanced.
  14/21 io_uring/waitid: hash requests that wait for a specific pid
        Performance: every child exit ran the callback of every pending
        request. Requests that aren't by pid still work that way.
  15/21 io_uring: flush deferred completions in io_req_post_cqe32()
        CQEs of one ring can be posted out of order.
  16/21 io_uring/net: cap a non-bundle multishot recv per invocation
        Fairness between the application's own sockets. Nothing stalls.
  17/21 io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
        With IOSQE_ASYNC, a failing read or write is still retried. Each
        retry waits for a new completion, nothing spins.
  18/21 io_uring/rw: don't reissue requests that were issued blocking
        A read or write is retried while the lower layer keeps failing
        it. Each retry waits for a new completion, nothing spins.
  19/21 io_uring/wait: clamp min_events as unsigned
        The wait returns early for a min_complete above INT_MAX.
  20/21 io_uring/net: recheck buffer exhaustion before continuing
        bundled sends
        A bundle send stops early, without IORING_CQE_F_MORE. Only the
        application sees it.
  21/21 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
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

Jens Axboe (2):
  io_uring/waitid: hash requests that wait for a specific pid
  io_uring: flush deferred completions in io_req_post_cqe32()

Jingyi Sun (2):
  io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
    polling
  io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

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

 include/linux/io_uring_types.h |   1 +
 io_uring/fdinfo.c              |   1 -
 io_uring/futex.c               |   8 +-
 io_uring/io-wq.c               |  68 ---------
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
 15 files changed, 335 insertions(+), 146 deletions(-)

-- 
2.55.0

