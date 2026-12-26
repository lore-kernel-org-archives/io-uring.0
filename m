Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256592;
	b=Kw3iIwHJ9d291660PLQlzSLy1ggj4dOucxzIOJ+WrTAo/1uMnTtCmx+8mxCTIxbdyoq8
	 KaY6QmsGl6+OTUomQQEq8kK23nFHUAvxx5sqpXcAMsb4T3IougnH9uCHtFms+paWbll1s
	 Mn1grCNxgawhCBLFeC4wwfahY74vug6+WLPEXAJMsspMJfvfzpXdrufgOSSR12H2eQ5te
	 6bR99PtSVEzikeIn4e7jc4giq8YOVXUgC9oQTy2mgbaYY7X+zXCxRUvaY8EfqUWdT1zlL
	 WkpgfqEPyFmh8FpLlJimcDelNgQtO1HUFoqixtDzTfeauFt/Zu4XClt00YsGhC41vwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GeaWoTiWlzPVtyHd+z8UBhxRz7yzTUckXdIIUHof544=;
	b=4d774bwMPc564MeJCqSLOMc1LhhPGjbdNc/R/Y5vIMVzx0nqeSle+3E+UU0ywv7O+ReX
	 IXVaF0BtSqKc1gDkHszqwpsCEZUXM6t7bz4IsyQt0xOpqpaEU8AhNy2s95Acr6odAPSm+
	 UyiAYQSERxSaZMKkRhU0oqWI+iwLIuCUbgGLacbKv3FJGd3lqcW5cpztlfHJO2FzPtHfG
	 QW2tyUwdSJ8X03ZIfca5oFKFGkPiU3SRnTbSwBdt0fQe5j0gEYchQ5T2iZNztBJWhxvbr
	 Buj/WuYGl3C4a/xUsgs77adXtnikx9LqYv/nmfgp7pL+mYqRfoC9eUU3s3uuuB6vcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BlmA5ei4;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCE3606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCE3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BlmA5ei4
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866530caba5so2615570a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256590; x=1798861390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GeaWoTiWlzPVtyHd+z8UBhxRz7yzTUckXdIIUHof544=;
        b=BlmA5ei4Ge+aGHDRDGf6TkqfzmCLsdh3kE6pwldeGKuDToC834mOoV0zKzwttACZWs
         /lTe4KAYTADMy9QKNRMZkSfbapvr52reSpR99twppnPbIbFZjsfxinU09EdjhbC+SmrO
         ufv1uIOQ4nyMvzlm3uXRhRM4SXLVm42E4MZ4pq8VW1y3H/C+ylrKfHZ7X66xHQkK9cyU
         WvukU2eYY1F9L043s198wZvc4pEBe61OFw6P+pWnhWE48RvxJAlgWSllkTKRIM6CrJpC
         uEtlF/zL+zGHhf03qDMes/ICvqbrDtEa+6KtkK6syhpDm6+EJksJexil1S2gySpekgz4
         LoIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256590; x=1798861390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GeaWoTiWlzPVtyHd+z8UBhxRz7yzTUckXdIIUHof544=;
        b=gq0JjoT3zZWFt+FaH7UbZondKkdXVrVWZD2Iy0bN0x9mo3qXOSkWNZtHJMMfelNPB3
         xXB0yxBp/3KDKHERhXQUMkfZbNftVdxFzE8TFVHlzgIHb1PsF/wX3Q81SR6NYIpisDbT
         AE3HdBGwEyCjqELgf3RYlpbhfJgyV3hh4mUge2dAEBZXdlFiJJEoplXHJS+BUhxlwD2w
         jt4LqXi5no8Uyd3g+jrtuKy5EN7u6GZvjhLoK5kHxyQgA6rLXktjsrfbM4FAj4m+bRUY
         TkDYU9OhGpE0IdQQQa1voBJaYeRnOVW+50L0gtUOi20swxset5LZJuxQWtarDc3mIMUC
         8zeA==
X-Gm-Message-State: AB4q+uEHuxkDxLJ93FT+bOQyJYIIwsTazRcSupuKt0hejLxiTh6I58Bs
	2B8d/Q4S5cgY90J8e5mvZDEpatkxEYzTzFeESZJHpQwsicK9inZ+7HCMUFcIP6o3oFfuK7zJZXx
	ulY3Os3I=
X-Gm-Gg: AZFdTZcTNeksqXbwA/ezlA+BCCEiOoX8GT1Y8jIdXVCXRJw0xbsntrghGKvlBl77AIq
	Wrq+JZYykdeaM0Ow1c5vJgnXA0LqyjhVqSZVTJbWoHbHzv/uW6KIFgwQ21IEeGgZMJHnuhoro4n
	GVqxgyQ7u/wpXlbsLOS1l9CHirdqhho+HnF0/5wi+pIMCW1hcDpWHUM0OYJOu4HIp1uPS5MpGJy
	vj8kGmJH98CZaehzvO6h4OhWkkL5OiPd4It1ST6HtV5wI478uLptDfagI0P8fuWIrOBuOZHuw/D
	bklD3CTJw4atAdoEBPNnhHbTvoDeAqiZOgbW45gpY6oaTr/JIpcHg9bsUliE44VSMhKDnxBzMXz
	wivurLnwJJrksuY8KrO8Jqh7c0cwSWS8EWrZtKRdhdmBC3AqMeRgbBSiOxAQaTY4Vec6G/fUD1a
	owwjB/3uncee/M5MSBxzOcdwiNVylAUmcScjmGXIUabQhP7upWfXJ2Tparieqoe9HW8sPtvbWPm
	PNpveyo5lJwxw0h7IP4Iz3YDzzu3N53jiwwoK8UxaECUUL26BXtEeZiQDvbFUUqFgaFyBY6vDkp
	U6TAFmsRcRzE1Tzq0etihSy9olO4Ze6P4CKX2RFTRnGwE/yUb3APcaDEF/Ca+rU8+bbHc3pAfFw
	T6KOUXBI4VpwfPpa2PMDRclD8S0u60utIkc8B8bf9JBJtbTOuCKhivmVf4w==
X-Received: by 2002:a05:6830:438a:b0:862:c4ae:7ff8 with SMTP id 46e09a7af769-86683fe7ea1mr11738362a34.7.1798256590649;
        Fri, 25 Dec 2026 19:43:10 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 19/24] io_uring/rw: don't reissue requests that were issued blocking
Date: Sat, 26 Dec 2026 03:42:26 +0000
Message-ID: <20261226034232.3326424-20-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ca7ab4a48cb3a1349426572659d77a74f3e35eac upstream.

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
commit 927069c4ac2c ("Revert "io_uring/rw: drop -EOPNOTSUPP check in __io_complete_rw_common()"").
IOPOLL requests keep their current behaviour.

This can be reproduced with NVMe fault injection. NVME_SC_INVALID_OPCODE
with DNR set is mapped to BLK_STS_NOTSUPP:

  cd /sys/kernel/debug/nvme0n1/fault_inject
  echo 0x02 > opcode; echo 0x01 > status; echo 1 > dont_retry
  echo 20 > times; echo 100 > probability
  fio --name=r --ioengine=io_uring --direct=1 --rw=read --bs=4k \
      --size=4k --filename=/dev/nvme0n1

Without this patch the single 4 KiB read uses up all 20 injected
failures, then completes successfully, and fio reports no error; the
loop is only bounded by the injection count. With this patch the read
fails with -EOPNOTSUPP after two attempts, one nonblocking and one
blocking. The same holds for an ext4 file on that device. A FUSE server
with FUSE_ASYNC_DIO and FOPEN_DIRECT_IO that answers READ with -EAGAIN
or -EOPNOTSUPP shows the same loop for IORING_OP_READ.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Fixes: b08e02045002 ("io_uring/rw: don't gate retry on completion context")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index cf20597ba6a8..ba07d361d471 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -490,8 +490,9 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
 
 	if (!S_ISBLK(mode) && !S_ISREG(mode))
 		return false;
-	if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
-	    !(req->flags & REQ_F_IOPOLL)))
+	if ((req->flags & REQ_F_NOWAIT) ||
+	    (!(req->flags & REQ_F_IOPOLL) &&
+	     !(rw->kiocb.ki_flags & IOCB_NOWAIT)))
 		return false;
 	/*
 	 * If ref is dying, we might be running poll reap from the exit work.
-- 
2.55.0

