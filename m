Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357888;
	b=yq81bDRDAinb3Dl5a3+hkiE7Bp1a5mwmE5hSG+hp+dDyzRq90XpzxGEe5lsRy7C9MDlp
	 ttg3BLqNHfCuEbpbs7B+qheYlvdaD5cuLxgdHoMAj5E4LjremQ7/kyAq6HLa1fjnprrTc
	 TIp+BiUuHqlAGFaZqq5+7J6FUjPMDJK78aC6T3kWdVG2w0RENQdNcHCi7cyu8s5MCDCF/
	 WhqshUFhB1c2fhYhPaLCP3n9tEkEg3a1ETsm/tV8pvLddbbZB1a3Hk32LXi5u0dI+Xnif
	 28AFGbXUsvy4GvqvY5H1VInA+LF7Tw7h1zwA4Vvc+o3B/jD6xYfWAp/Jm5rackoClDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357888;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b7cx8iDcSG3bICWjQ/18JufyzjA2iRNZb9LYsk6BKyo=;
	b=3457Arq4daXshsCkGxtVtRkL7DdH1pz1DIC6OYL6F2Ea2rcd8gxwUCkXMyIcFJHhmRr2
	 +ZVHpvSvAcSPsjRwYixOmcB48CI1Keu+ADx+9TbqutfjbOTzs0thYbbK3fHhStw6siJS/
	 t2TEH2MHHo7/m6KDXTfqExYBHayOgyiFVVDkqgl6bGGssw6s/3IbJsyfemlCIifnGqK6L
	 Z8pBrE1cKpDq3pWhhml6xahBkNqjxiXWASKnXO+AbO3F9SdzpdqtsbHQg2WqPzNSwp8ce
	 uti7YqvNszKHc335OQQJGpU8xSZb52qQPGvYsBJfmb9CBJQus3qcfNZSfPleILh2mSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=hxu0zeUU;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48689606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48689606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=hxu0zeUU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797357874; x=1797617074;
	bh=b7cx8iDcSG3bICWjQ/18JufyzjA2iRNZb9LYsk6BKyo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hxu0zeUUqzKb33c7Zp263LmRdYcevt7fHF2Yr9wp5cAUHyVxppe2LxoWXu6tYQxZu
	 FMiK7sTFFqQbS6Lx3FkWNbqnwq9ldVf2USqs2raPuFAZXdo717gcqeIkjJSKDxmqfQ
	 nE9lGQeGqZt2zH+3womiOxp8umHq9apDAy/Esej2oMaJQyWZ8soTHDgNZZsL9W2hKq
	 Pu95qPqkkwKKeQ3GLV29Au0OKyibEroUbOqIzKoSvVS+t7AzOpPq+eYON1Q0XzXmru
	 VzDCMsywtr+A1RD/bifDthSWuob/hORHyW0UsV7ui+YPH9MCRT8zySXXsR+kJlM206
	 CQaQ92o2+xfVQ==
Date: Tue, 15 Dec 2026 18:04:27 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Hao Xu <haoxu@linux.alibaba.com>, Anuj Gupta <anuj20.g@samsung.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] io_uring/rw: bound the -EAGAIN/-EOPNOTSUPP reissue
Message-ID: <20261215180229.100214-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 8e9fcc0699669946ce746142b7b8bd0571e2d0c6
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A read or write that completes with -EAGAIN or -EOPNOTSUPP from a
nonblocking attempt is reissued from io-wq. This series fixes two cases
where that reissue has no bound.

I found this while testing the ext4 dma-buf series [1] for bugs. A
direct read into a dma-buf registered buffer that covers [mapped | hole]
of a sparse file fails with -EOPNOTSUPP at the hole every time. The
completion runs outside io-wq, so io_rw_should_reissue() lets the
request be reissued again and again, and the CQE is never posted. An
8 KiB read of 4 KiB of data followed by a hole took 348 device reads
instead of 2 before it returned. A read of 2 MiB of data followed by a
hole had not returned after 5 seconds and had read 15.6 GiB (15932 MiB)
from the device by then. Only exiting the ring stops it.

The loop is not specific to dma-buf or ext4. It happens whenever the
completion of a blocking attempt keeps returning -EAGAIN or -EOPNOTSUPP
and does not run in the io-wq worker that issued it. It can be
reproduced on a raw NVMe namespace with fault injection (see patch 1),
or with a FUSE server that uses FUSE_ASYNC_DIO and FOPEN_DIRECT_IO. The
loop exists since v6.14. Before that, these completions were not
reissued at all.

Patch 1 makes io_rw_should_reissue() look at IOCB_NOWAIT in the kiocb
instead of at the current thread. A request is still reissued once after
a nonblocking attempt, so the nvme multipath case from commit
b08e02045002 and the LVM snapshot case from commit 927069c4ac2c keep
working.

Patch 2 clears REQ_F_FORCE_ASYNC on reissue. Without it, an IOSQE_ASYNC
request on a pollable file (FUSE) is issued nonblocking again from
io-wq, and patch 1 alone does not stop the loop. Both patches are
needed to fix the loop for every case.

Testing, on for-7.5/io_uring (2340fc21310a):
- NVMe fault injection in QEMU, raw device and ext4: without the series
  a single 4 KiB read uses up every injected failure and then succeeds.
  With it, the read fails with -EOPNOTSUPP after two attempts, or one
  with IOSQE_ASYNC.
- FUSE reproducer, default and IOSQE_ASYNC, with -EAGAIN and
  -EOPNOTSUPP: without the series the request is reissued until the
  reproducer's server gives up after 20 failures (21 READs). With it,
  the server sees 2 READs. Also run with KASAN and lockdep: no reports.
v1 was also tested on a KIOXIA BG5 with NVMe fault injection, and with
the ext4 dma-buf series, where the sparse-file read above returns after
two device reads. The changes since v1 do not affect either case: those
completions do not run in an io-wq worker.

The series is based on for-7.5/io_uring. For stable, patch 2 will need
the v2 version, as older trees do not have io_req_clear_flags().

Changes in v3:
- Rebase onto for-7.5/io_uring, as requested by Jens. Patch 2 now uses
  io_req_clear_flags() in io_free_batch_req(). No functional change.
- Patch 1: add Anuj's Reviewed-by.
v2: https://lore.kernel.org/all/20261207112821.1026630-1-arsenova@a7snv.com=
/

Changes in v2:
- Patch 1: drop the io_wq_current_is_worker() check. IOCB_NOWAIT alone
  tells whether the previous attempt was blocking (Anuj Gupta).
- Patch 2: add Anuj's Reviewed-by.
- Drop v1 patch 3 (no -EOPNOTSUPP retry for dma-buf requests). It is
  not worth a dma-buf special case in the core read/write paths while
  dma-buf I/O is still evolving (Anuj Gupta). I'll revisit it with the
  ext4 dma-buf series.
- Rebase onto io_uring-7.4.
v1: https://lore.kernel.org/all/20261129183214.3303492-1-arsenova@a7snv.com=
/

On tool use: Gemini (gemini-4-neon-high) found the IOSQE_ASYNC path that
my first version of patch 1 missed, which patch 2 fixes. The patches,
the changelogs and this cover letter were written with AI assistance
(Claude, claude-opus-5-5). Claude was also used to build the tests that
do not depend on the ext4 series (NVMe fault injection, FUSE), to check
that the problem is not caused by that series. I reviewed the patches
and the test results.

[1] https://lore.kernel.org/all/20261113070621.273953-1-mengmeng.zhao@linux=
.dev/

Yun Wang (2):
  io_uring/rw: don't reissue requests that were issued blocking
  io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request

 io_uring/io_uring.c | 2 +-
 io_uring/rw.c       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)


base-commit: 2340fc21310ab1507fb660a2b5b7eedb64527573
--=20
2.56.1


