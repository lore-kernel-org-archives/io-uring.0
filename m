Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885668;
	b=aujHC9m2vERp7zuTSBilMKlkO1atwfJ54Sdi2Fqhq70t3aPvYmFLU18CmLP4cIJRKqD1
	 0d1BgOh1jOP2zlheNAFzl86h2gYg4gUGYbUD8ALLuq1Y7x+Ki0Jrx62f6PBMEcKs1Y4+j
	 grfzpIMkc5YaX/xtiY8XKwzLA2DR0S2CN9ux5nDPXsHCoi/OwKbPBX2dlpMYxrWYedsqA
	 ZwyjuIduJiJ4uMRpbJBGUu9fUJ/cH3+08UTfNt2zIzUg0huiwpzS51BrTRu/zerihIrOT
	 V7QdazikrG8n90iowiBRtZk9BkvvOq4w2WcQTNWyLEknH1uJqXSXV9wY4n3ILmNQ9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:Subject:Content-Language:From:
	 Content-Type:Content-Transfer-Encoding;
	bh=iFXKtK8Rzf6gUT8z912ci76PRaUtzFSNd5pTsX3yA8A=;
	b=RoZvpp0vWE4+q/jsbtOh3fYcPJUr9wOGO87rl4Obmz1roXyy1t0zsCblH94uTB8eEtU6
	 iRR0KKuV518LaZZR6CtcAcKyHobRRjw5yjMQgxlu/Ju1nI8HdnKuG2J1DNILdF2K7c+Lp
	 qMJsFjzThilolhZBuSqbhSOnwItZCapNnzto9Gz3JdoiTVpjHgmg/PmpCQEsat3AUxezF
	 FF+Shnws1cTW6Sinr9hHmuJXN0rsyd27f40NfLZkiKUbtqQ25Exlfpp3hHfoq3hA4RXLr
	 GI1GQTHDTQjUrNfLjktd92Cs4Hku24MaZlf1bXGc3ZGzhuMXadD5SnAYrgwnyfzeG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kC+v1BBy;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C48606A31A
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 20:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kC+v1BBy
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so198595c88.1
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 12:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797885666; x=1798490466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFXKtK8Rzf6gUT8z912ci76PRaUtzFSNd5pTsX3yA8A=;
        b=kC+v1BByFMJPtsEyhfxBjL84j7rAFD+xBx4Q04Ugp53fkSLHoGGxWY6Y4mdNJ3ypjM
         8QL5/prqnv3YVaZNS3VTGWEFPLXu0lDnhAnvjahx0nvD1b3yaJu3krUUPAQMSQTuKgk0
         uBoj5XA4M3sQDAOm8h6+K9LTtDvm4KP5nX4V7bcxpQjohVMILWz5f/lwxp+BY+tN7g44
         7zHhXcpHomVp9eDOidygb0PabE2/FXpJbl+R7+7xobAeNiJt3Pg4Na/6T6wvg5Ntn7H6
         UuuPi4hav+G8LyJVWqiMCZvuH8Pux5jChDpny0RFPp1ppnXEV7q314K3iLOziDB+seaH
         T5iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885666; x=1798490466;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFXKtK8Rzf6gUT8z912ci76PRaUtzFSNd5pTsX3yA8A=;
        b=y9DnUAiEEA/G88f25nc9bLHlnYh6gS0y6rtrfWop+AUDICGsb4NrrAo/6PFrOxy5oX
         5hi/ysO82Qc2VRK1+pYAyb9I2uQS0Av9XmnjfrRY9cp9hl1gq49y6HiTV2x6rg9vnyiM
         QKogephnnHMNVohaZHIv0wF4jCaIcfLyJ3vV+3ewdY832u6k/4rLviD88p8leAUVXiym
         sI2GY5+/GDZxGfQ1Vy0WqVAq7B2Buuj+SwcXttV8ICQiPizjhCkvOlAfp8K7L9z8owKz
         V3idND24FTTj4RtlUpxjLkInpQjQW9VWNN6bBaCVNGpV7VWZGXa3CeguOcTzSAhMiPN2
         oWbQ==
X-Gm-Message-State: AB4q+uFjHRGUultx3Smj04DAAlwK5yuhkl7hAuB88Nj3oIqbRfxgF0Xg
	2e8zOnfIAh6Cc0j1mJESbk/StzabgB4Igy3ID9spfQRHxqXD7zDRCqX0rS1csiHhoKviIGbDhWv
	XS8d340Q=
X-Gm-Gg: AZFdTZcX+l+C28pocRaaS6J9GQi20xx9llY9HJ2X7nUza8k6lO2jiIEmtIB4aRlp1s6
	KWwtg9dntX8OjHuc+3I5orca/Cb1pvG/V6eLP/ylfzQdUaNxJGCURhol8yA8hdfTAql/gCB6cPV
	SZjnU1pDIeLHC908B2A603Qrz5dU8w/UelJvxbN7XPkv73Wr0SzQflxb3+pDLBVb9/dXvkklKBY
	5SvIULiWtEyJsN0Y3m3/hh3vAAm6hhg5hbevktenfNXG3twi1EPK7j5TDHwaMYnUWLaDWiZN/K1
	CpPRFIYI3yekKq55L+T+W0M6MbgtIJyzfLXWUEteEZADW2DD6kzL56ENURXUYjAY+U72v09BpRv
	DpWTctcCPjF5yVGyPl67+53OyeOLPWfIQaiQ3Hng2pmZeZBtsRNlf2Eaeafx1VRNAbv4Oz9qbGl
	UryaoWqBLfJ/IYkgfqPBa2fuNPmf34kMwNd83L6bjMqYH7Yi3zRbeqUdVL1GQLan4R5KLO5P1Al
	mJ5EeFvaTU56vTSl3wioP/PJ4d5zz7O8ScxC1ssA0dGmhzD4lZ9LRgaWT9vxiseZPklKsGbNzkS
	Xtz2j4vPl1Afn9YfFeJAURITpkYH9PHf2ipQ0fOdTwDXpntKTEKeLAsC32sptDh1ZdShY8Qiq07
	y9XBlAxdHbuaVvF+j/8p5BHahaUcFQF3pAqHnbpxvMomE5S3FVZvuR+HdbkJWVaaZOS7jljNE
X-Received: by 2002:a05:701b:4585:20b0:1b6:195b:e772 with SMTP id a92af1059eb24-1c1c313e638mr7522126c88.22.1797885666026;
        Mon, 21 Dec 2026 12:41:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm31591830c88.11.2026.12.21.12.41.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:41:05 -0800 (PST)
Message-ID: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
Date: Mon, 21 Dec 2026 13:41:05 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: torvalds@linux-foundation.org
Cc: io-uring@vger.kernel.org
Subject: [GIT PULL] io_uring updates for 7.5
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Here are the io_uring updates for 7.5. This pull request contains:

- waitid updates: add multishot support with the child state passed
  back in a 32b CQE or a provided buffer, add IORING_WAITID_RUSAGE,
  and hash requests that wait for a specific pid.

- Add IORING_OP_COPY_FILE_RANGE, which makes reflink and server side
  copies available through io_uring.

- Support fixed files for IORING_OP_EPOLL_CTL. More of a cleanup than
  anything else, not a proliferation of this API.

- NAPI updates: per-ring busy-poll budgets, and IRQ suspension support.

- Add timeout support for BPF event loops.

- Charge the remaining io_uring allocations to memcg: request async
  data, imported iovec arrays, the ring and task contexts, and various
  per-object allocations.

- Wait path optimizations: split the no-wait case out of
  io_cqring_wait(), set up the wait argument in the slow path only,
  keep just the task_work check inline, and only run task_work once
  for DEFER_TASKRUN.

- Flush completions in a single pass for a lockless CQ.

- Skip the async msghdr for a plain send.

- Add and use helpers for setting and clearing request flags, which
  avoids store-to-load forwarding failures with clang.

- Avoid needless NULL checks in the alloc cache and async data
  allocation paths.

- Pack struct io_kiocb down to 248 bytes.

- Fail requests with a negative result in the core issue path rather
  than in each handler.

- Process exit cancelation fixes: let io-wq finish bounded work, don't
  miss the last completion when waiting, and skip SQPOLL rings in the
  group-exit scan.

- Read/write reissue fixes: don't reissue requests that were issued
  blocking, and clear REQ_F_FORCE_ASYNC when reissuing.

- Networking fixes: cap a non-bundle multishot recv at the remaining
  limit and per invocation, restore msg_controllen on a compat sendmsg
  retry, recheck buffer exhaustion before continuing a bundled send,
  and don't retry MSG_WAITALL receives on SOCK_SEQPACKET.

- waitid fixes: don't copy siginfo on cancelation, and flush deferred
  completions before posting a 32b CQE.

- zcrx fixes: reclaim returned fallback buffers before failing with
  -ENOMEM, and check the DMA address alignment of large rx buffers.

- Keep the ring provided buffer selection length within MAX_RW_COUNT.

- Fixes for 32-bit overflows in NAPI busy poll timing and in the
  min_wait_usec conversion, and clamp min_events as unsigned.

- Don't change the io-wq CPU mask on CPU hotplug, as that mask is now
  the registered affinity.

- Give ring mappings the cache colour of the kernel mapping on all
  architectures with aliasing data caches.

- Restore the previous fixed files when IORING_OP_PIPE setup fails.

- Don't fail a canceled futexv wait that got woken.

- fdinfo fix for dumping 128-byte SQEs on SQE_MIXED rings.

- Annotate the remaining racy ctx->int_flags reads.

- Various little cleanups.

Please pull!


The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/for-7.5/io_uring-20261221

for you to fetch changes up to 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c:

  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET (2026-12-18 06:21:27 -0700)

----------------------------------------------------------------
for-7.5/io_uring-20261221

----------------------------------------------------------------
Alireza Salamat (2):
      io_uring/napi: configure per-ring busy-poll budgets
      io_uring/napi: add IRQ suspension support

Artem Andreenko (1):
      io_uring/loop: add timeout support for BPF event loops

Caleb Sander Mateos (9):
      io_uring: split io_uring_alloc_async_data()
      io_uring/alloc_cache: mark cache success paths as likely
      io_uring/alloc_cache: assume io_alloc_cache_get() doesn't return NULL
      io_uring/futex: avoid ifd NULL check in io_futex_wait()
      io_uring: return io_req_flags_t from io_slot_flags()
      io_uring: add multishot_flags constant in io_wq_submit_work()
      io_uring: add io_req_{set,clear,switch}_flags()
      io_uring: use io_req_{set,clear,switch}_flags()
      io_uring: only run task work once for SETUP_DEFER_TASKRUN

Colton Pawielski (1):
      io_uring/memmap: give ring mappings the kernel's cache colour

Dominik Maier (1):
      io_uring/epoll: support fixed files for IORING_OP_EPOLL_CTL

Forest Huang (1):
      io_uring/net: recheck buffer exhaustion before continuing bundled sends

Hang Zhengyang (10):
      io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
      io_uring/net: restore msg_controllen on compat sendmsg retry
      io_uring/fdinfo: don't skip the SQE after a 128-byte one
      io_uring/futex: don't fail a cancelled futexv wait that got woken
      io_uring: charge request async data to memcg
      io_uring: charge imported iovec arrays to memcg
      io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
      io_uring/net: cap a non-bundle multishot recv at the remaining limit
      io_uring/zcrx: check the DMA address alignment of large rx buffers
      io_uring/net: cap a non-bundle multishot recv per invocation

Henrik Ma Johansson (1):
      io_uring: add support for copy_file_range

Jens Axboe (13):
      io_uring: remove handler-local failing of negative results
      io_uring: fail negative results for multishot issue too
      io_uring: split the no-wait case out of io_cqring_wait()
      io_uring: flush completions in a single pass for a lockless CQ
      io_uring: set up the wait argument in the wait slow path
      io_uring: keep the io_run_task_work() check inline, move the work out
      io_uring/net: skip the async msghdr for a plain send
      io_uring/waitid: hash requests that wait for a specific pid
      io_uring/waitid: pass destination pointer to io_waitid_copy_si()
      io_uring/waitid: add multishot support
      io_uring: flush deferred completions in io_req_post_cqe32()
      io_uring/waitid: add IORING_WAITID_RUSAGE
      io_uring/cancel: let io-wq finish bounded work on process exit

Jingyi Sun (2):
      io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
      io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

Josef Bacik (1):
      io_uring/cancel: don't miss the last completion

Juanlu Herrero (1):
      io_uring/zcrx: reclaim returned fallback buffers before ENOMEM

Samridh (1):
      io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

Shawn Shao (1):
      io_uring: restore fixed files when pipe setup fails

Tao Cui (2):
      io_uring: account the per-ring and task contexts to memcg
      io_uring: account the remaining per-object allocations to memcg

Tomás Senart (1):
      io_uring/waitid: don't copy siginfo on cancellation

Tristan Tamanji-Stein (1):
      io_uring: annotate remaining racy ctx->int_flags reads

Wahyu Febri Tamtomo (1):
      io_uring: pack struct io_kiocb to 248 bytes

Yichong Chen (1):
      io_uring/wait: clamp min_events as unsigned

Yun Wang (2):
      io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
      io_uring/rw: don't reissue requests that were issued blocking

Zhao Gongyi (1):
      io_uring/cancel: skip SQPOLL in group-exit scan

 include/linux/io_uring.h       |  35 +-
 include/linux/io_uring_types.h |   6 +-
 include/uapi/linux/io_uring.h  |  39 +-
 io_uring/advise.c              |   6 +-
 io_uring/alloc_cache.c         |   5 +-
 io_uring/alloc_cache.h         |  25 +-
 io_uring/bpf-ops.c             |   2 +-
 io_uring/cancel.c              |  18 +-
 io_uring/dma-buf.h             |   4 +-
 io_uring/epoll.c               |  12 +-
 io_uring/eventfd.c             |   2 +-
 io_uring/fdinfo.c              |   1 -
 io_uring/filetable.c           |   3 +-
 io_uring/filetable.h           |   2 +-
 io_uring/fs.c                  |  25 +-
 io_uring/futex.c               |  34 +-
 io_uring/io-wq.c               |  78 +--
 io_uring/io-wq.h               |   1 +
 io_uring/io_uring.c            | 192 +++++---
 io_uring/io_uring.h            |  31 +-
 io_uring/kbuf.c                |  37 +-
 io_uring/kbuf.h                |   4 +-
 io_uring/loop.c                |  28 +-
 io_uring/loop.h                |  19 +
 io_uring/memmap.c              |   3 +-
 io_uring/msg_ring.c            |  11 +-
 io_uring/napi.c                |  89 +++-
 io_uring/napi.h                |  43 ++
 io_uring/net.c                 | 172 +++++--
 io_uring/nop.c                 |   2 +-
 io_uring/opdef.c               |  14 +
 io_uring/openclose.c           |  49 +-
 io_uring/poll.c                |  33 +-
 io_uring/refs.h                |   4 +-
 io_uring/rsrc.c                |  61 ++-
 io_uring/rsrc.h                |  15 +-
 io_uring/rw.c                  |  45 +-
 io_uring/splice.c              |  53 +-
 io_uring/splice.h              |   3 +
 io_uring/sqpoll.c              |   2 +-
 io_uring/statx.c               |   3 +-
 io_uring/sync.c                |   6 +-
 io_uring/tctx.c                |   4 +-
 io_uring/timeout.c             |  12 +-
 io_uring/truncate.c            |   2 +-
 io_uring/tw.c                  |  38 ++
 io_uring/tw.h                  |  45 +-
 io_uring/uring_cmd.c           |  14 +-
 io_uring/wait.c                | 109 +++--
 io_uring/wait.h                |   6 +-
 io_uring/waitid.c              | 855 ++++++++++++++++++++++++++++++---
 io_uring/waitid.h              |   1 +
 io_uring/xattr.c               |   8 +-
 io_uring/zcrx.c                |  41 +-
 54 files changed, 1739 insertions(+), 613 deletions(-)

-- 
Jens Axboe


-- 
Jens Axboe

