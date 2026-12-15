Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357900;
	b=j1ZrJqGjnKbm2yqYDgfjm0/bWPkjiTiDRvbAJ1z+jJTVTqvE47RJpU+IkpN0caKzfid7
	 FhDI26PeeYVFFl15aoDS85yGD17+3vMr6ZoAqgHNCIoEHUnYGt2SB3Q7qjJvM6vzxJt0a
	 pe/QrsqQqROZv9UdatmkVNj+LRy2uv1VGeEa59RagkfGQUOp/BC8boNu+02BnIC7yxaP5
	 NPD4hpB34rGwG3hVJcJaFb7ayg1Te13phgo20ypsoUI04eCgN0rLLhAuEnjPJjvVLW82E
	 t21NbnOXafM44DkV7CZCGodBWwXUfYXUP9bJ+9YfO90gXwTIRZ8PvW0fT4jcjKXmuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357900;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=i6OLG4Ujs0r+ENJz7FhIxwaQs8cNjwiKa7WWkJZpk/E=;
	b=ee/IZfWe2JnGVwvM32QBSTBQPNr3hiXbYGRtLdqe3Y5gLT/Y5fbQowVy1T4zi93+IsO/
	 B0NbMQkgGS3Cq3l/Dwv0XAMGoNW8nieOc2RIUfCQgvWM/H1qG5Fi5lVfS69M4DHOohxHR
	 dulxkYekaD1PWqC4uCgNKKVOkdaakiB7OMswvCk4lSy/IViA5y0JseMwKFg+oZSWjibre
	 /+JnuLNMG9haXBRWn7AFEgrk67Vj/tuEspq3Uvf+FT/1+8A1EtKNkvtLjHH0MdrKk8Ft4
	 Cav4OjrNU+Ge/GmiGGt/jjVmXncekEXaqQsQerfPW4xIf5CaTXdzNIHdIfwLmZfQmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=g+m0KyRd;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D06606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=g+m0KyRd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797357886; x=1797617086;
	bh=i6OLG4Ujs0r+ENJz7FhIxwaQs8cNjwiKa7WWkJZpk/E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=g+m0KyRdHmTDLz4EX96vuwrN/bGBtVtTXPdrCo5JzPHOP10MbKTSdIl++GO7PJhmT
	 MLEbYfh4k9jqp+LNtPQrHDsk6KyfjvitGOkprjgDm2m3EEQMZnbf4FaMeLRTYLOEtx
	 488uL5Y6AruXFQkEgV71aj5g9C5E+TTB/rQT563zTU4er3P+DdFA8vFIMTM2asOR5u
	 VELXkSjBnAD6ivpTG7WRbHQ+ExX/C0hrBxgPhXicYeOBSkHXH0UQLx2K0nsekEm9nZ
	 18I0qx3tuD55jc+EIDvQnL0PH/RAkrW4+wqe//iqUS2Ehvomg642uidfpOU0JgMDZZ
	 7quCvh140RAsw==
Date: Tue, 15 Dec 2026 18:04:43 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Hao Xu <haoxu@linux.alibaba.com>, Anuj Gupta <anuj20.g@samsung.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] io_uring/rw: don't reissue requests that were issued blocking
Message-ID: <20261215180229.100214-2-arsenova@a7snv.com>
In-Reply-To: <20261215180229.100214-1-arsenova@a7snv.com>
References: <20261215180229.100214-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 7b7ae6df3304ed117719b4c22162714b45aa3340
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

io_rw_should_reissue() decides whether a read or write that completed
with -EAGAIN or -EOPNOTSUPP is retried from io-wq. It uses
io_wq_current_is_worker() to tell whether the request has already been
issued from blocking context. That only works when ->ki_complete() runs
in the io-wq worker that issued the request. When the completion runs
anywhere else, for example in the block layer completion path, in the
iomap s_dio_done_wq worker, or in a FUSE server thread answering an
async direct I/O request, the check is false and the request is
reissued even though the previous attempt was already a blocking one.
If the lower layer keeps returning the same error, the request is
reissued forever and its CQE is never posted.

Before v6.14 such completions were not reissued:
io_rw_should_reissue() returned false outside the submitting thread
group and outside task context, and a reissue flagged from an async
completion was not acted upon. The two commits in the Fixes tags made
these completions reissue from io-wq, which is what the nvme multipath
retry from a kworker needs.

The kiocb already records how the request was issued: __io_read() and
io_write() set IOCB_NOWAIT for a nonblocking attempt and clear it for a
blocking one. Use that instead of io_wq_current_is_worker(). A request
that was issued nonblocking can still be reissued once from io-wq, so
the nvme multipath case keeps working, and so does the LVM snapshot
case, where REQ_NOWAIT bios fail with -EOPNOTSUPP while the snapshot is
being created. That retry was restored by
commit 927069c4ac2c ("Revert "io_uring/rw: drop -EOPNOTSUPP check in __io_c=
omplete_rw_common()"").
IOPOLL requests keep their current behaviour.

This can be reproduced with NVMe fault injection. NVME_SC_INVALID_OPCODE
with DNR set is mapped to BLK_STS_NOTSUPP:

  cd /sys/kernel/debug/nvme0n1/fault_inject
  echo 0x02 > opcode; echo 0x01 > status; echo 1 > dont_retry
  echo 20 > times; echo 100 > probability
  fio --name=3Dr --ioengine=3Dio_uring --direct=3D1 --rw=3Dread --bs=3D4k \
      --size=3D4k --filename=3D/dev/nvme0n1

Without this patch the single 4 KiB read uses up all 20 injected
failures, then completes successfully, and fio reports no error; the
loop is only bounded by the injection count. With this patch the read
fails with -EOPNOTSUPP after two attempts, one nonblocking and one
blocking. The same holds for an ext4 file on that device. A FUSE server
with FUSE_ASYNC_DIO and FOPEN_DIRECT_IO that answers READ with -EAGAIN
or -EOPNOTSUPP shows the same loop for IORING_OP_READ.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion ti=
me")
Fixes: b08e02045002 ("io_uring/rw: don't gate retry on completion context")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/rw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index df30bcb2cac8..73a6975465a1 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -494,8 +494,9 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
=20
 =09if (!S_ISBLK(mode) && !S_ISREG(mode))
 =09=09return false;
-=09if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
-=09    !(req->flags & REQ_F_IOPOLL)))
+=09if ((req->flags & REQ_F_NOWAIT) ||
+=09    (!(req->flags & REQ_F_IOPOLL) &&
+=09     !(rw->kiocb.ki_flags & IOCB_NOWAIT)))
 =09=09return false;
 =09/*
 =09 * If ref is dying, we might be running poll reap from the exit work.
--=20
2.56.1


