Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512379;
	b=aO+xaZ/oO5OTqqjTSnSLjraUGb0DzqW8jhVgturLwT4rmQe1T5e3baGTra3N00Xi04WC
	 LE7je5f/Ro+ajpnaDee0sK2hf0RTWQG959wVMi88Z0fR1hShYdu/tvOx7lIlJ4ze8A6no
	 VTBxSb0LD1mM+jUruByaKBA1SigmrLiiaH63UQ58FO26CrQ0REJoLEGzIOnDjqN04TVbU
	 Sqe/SR+ocCucRHEt6FX5WidGbujgti04IFujdPtSFFSMeyLTaJD3qMF6KPD1JuGAF3imv
	 9lxE3OpkvbzKLaGf8iG6EjjgezQZcDcX45vzJXm7loJ8sxXeErUvm1ptI5Ez9Ehwx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LcSAyEWAUCbeNdf5p6MY1etju9UAfYfZXc+pObgiy8Q=;
	b=ysMJzy4DW89CGUFWfv1qVU4mXFNj0fpSZpnAFSyuqd/WsOG/yMrxdzGP3AiRaw0dPjx6
	 EXW70fHMthsCA0wyg7gxfcErbRDW08/hnQCZjyrAuB58cQSRglyXmA642k5D4Jrv7ZHGJ
	 Y2AF4IUwGHkUdj+rVN3675E4+G9GUWQo1mt1IL306AwNYi53DGV2K20q536zT2vG9sX33
	 WFrS/RFXFg/2FW79gxAiyxSHTi5B1KgdjYncBtK1ycoO0FnFevd3BOhFnudePXnIEjchH
	 JxK5Z7sOrsAXXxz43+lf4FX6yXtxi8u69neh7oNPQoqqd7gSgd2AfsvkFu21JXTQIlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="gL/ktTfB";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E88606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gL/ktTfB
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8631e07b756so1282218a34.3
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512378; x=1797117178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcSAyEWAUCbeNdf5p6MY1etju9UAfYfZXc+pObgiy8Q=;
        b=gL/ktTfBjxPi0wyCv9tNP8nOX+EUvWR6AGif+0W0CK6gpgizIncMzGXrlsYFZbnqQw
         2TTLGv+EejgKudKYN65es15rTE4GYs4e3YnCEPfZ/7Xo9EbnQtLzElELkoAhXkOO7dU2
         4zSXbxSpsYNDJKnksviNYivWBUXlD1eJIVoDUJMUPlCwSsHD1Jr5NpA/yypuDF8sh8Fk
         1hp/aPl5nW/+3b43WyUVe9T7+eNJcZQdFU0S1kwAUveVG225K4Fvrcvfwrh0VJQyTTKo
         MHo78hIUB53uFlHTBn8zdeylBcFYrrqjYr5rw7gyOtaCSjwMOzGxMhxbd4QxnHKE6ayM
         HgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512378; x=1797117178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcSAyEWAUCbeNdf5p6MY1etju9UAfYfZXc+pObgiy8Q=;
        b=qRLCrGdJ/S3ZhOxF+u3p2DHbHlhjhxG5Sk2MR9PpRgm4XLzUarGgSQ/TdXO4o3Jg/l
         9CVKlXoLtPBgCRgFUPfUvFrz1XWrr1vw27FRMQ6jbsE3xyegem3rK7+IAiEtq5cCdveC
         vrR9++WKFITZ+Wjw621E8a3pYyYtiArN5dz/u7WS8VzhQo0YKORX4RDiHtfSbvj/eZRk
         /6ClXDhH4RLdvZo32kbAYXnL4oz1ir+gIWIY7Y2+OqTZKyFw0psI4U2Zs1dBBdrUJlAj
         6A+oW5J81Ab/wRohPM/Cz6F5kZlO4MtRujglkuMrPCq19IlwFYH2W2Rd+LEjP0Wij8J8
         cbHQ==
X-Gm-Message-State: APuU4Z/1EkbmHPw5ZTAsk3n6wdk65XQLEAoAPapIlow6NHq3p+ikxB5v
	GLmBY1Bjqrl/Iyt8wqNQBw+zpybsaKa1BruPD+msIBg3FDQGH/xu+7MiTIjZQgvol1s=
X-Gm-Gg: AZFdTZdzUw4YpeAT+nmpg0kP6roB+TT1Ki5FalSes08HSs4Z6mj1KX+oeF+cMHmI8Y6
	hCXUY085TUM68NjKbVn/iTCL1PT7YnESRV+nx84Saqh65TuPc816hy57SdJ6Rlf0pt7SkPqElXy
	15l77KVXmgfbTccRzkPXvp9b+zjVhnkDiKDPUblPyy1TuRTtvkqhfkoba0p2Ci+d3U35NjTNd/a
	JwSVVpAITSb2i+k11dUQWQVMOCEj8Bioj6YWJZp3WiMS8f/LTA8gBYKlR3VgE9sa0GY7jE2oYFR
	vJf5PMOeX89Nt3CV59rlFF0Cy6ZmO42ojWKxQA6WufU16sAeHXmMM3bpdnCDuFPhuk4MJxIhDZQ
	8bB4YMa/Bi35Uxlw8gfHqOBODLypVNsLVDszvJY4qNsuSmMwCPt6JDFQmLqzZMvzCVdrDFArB9f
	ZbAAgy2Xn+DHApQ1aEGCGB1N56Ys81/ydQgJHP8ZLoxQx47Mcm++qS3cDDdgPrTi6r8ZFQeLeYz
	7WVecptmo8GolBEh55SnkpSz22/ikWl/ysbglTiONmFsvmp6BFMqxOAQu8lpq8CalxlZSIKF7Xz
	xyWIPAwVGCUvM4FiuMO7qx43WfLB6KtLe/jCNytmVhfL8mF2ABthp1QZgYptrQk63yCMfYZ7249
	5U3CWIIObNNUslrnZ3va3PcylWiD6jk4afYE6
X-Received: by 2002:a05:6830:7195:b0:863:ad49:1f74 with SMTP id 46e09a7af769-863f898cd6amr5791806a34.9.1796512377796;
        Sat, 05 Dec 2026 15:12:57 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 13/13] io_uring/cancel: arm local work wakeups only for submitter
Date: Sat,  5 Dec 2026 23:12:33 +0000
Message-ID: <20261205231233.4140988-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit 709d9af776febf3a0773727939742460a55e14e2 upstream.

io_uring_try_cancel_requests() arms cq_wait_nr on every DEFER_TASKRUN
ring it visits, so that io_req_local_work_add() wakes the caller.  The
wakeup goes to submitter_task, which need not be the caller.  A
cancelling task can visit a ring whose local work belongs to another
task, and ring release and io_ring_exit_work() call in as well.

A cancelling task can also visit a ring that is still disabled, where
submitter_task is NULL.  A later ZCRX event then passes it to
wake_up_state():

  BUG: kernel NULL pointer dereference, address: 00000000000008e4
  RIP: 0010:_raw_spin_lock_irqsave+0x1b/0x50
  Call Trace:
   try_to_wake_up+0x51/0x790
   io_req_local_work_add+0xbb/0x1b0
   zcrx_send_notif+0xf9/0x120

On an enabled ring, the same arm can replace the submitter's cq_wait_nr
batch threshold and cause an early wakeup.  If the submitter is not
waiting on the ring, a later local work add can still find the count
armed and wake the submitter from an unrelated interruptible sleep.

Arm cq_wait_nr only when the caller is allowed to run the ring's local
work.  The submitter-only rearm before cancellation sleeps already uses
the same ownership check.

ZCRX could skip disabled rings, as msg_ring does, but that leaves the
wrong arm on enabled rings.  Work that ZCRX queues on a disabled ring
waits there until the ring is enabled, or until io_ring_exit_work()
drains it.

ZCRX events are the only local work a disabled ring can receive, so the
NULL pointer dereference needs commit 0719e10d826a ("io_uring/zcrx:
notify user when out of buffers").  Older kernels only see the early
wakeups.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that execs with
an io_uring request pending while ZCRX copy events target a disabled
DEFER_TASKRUN ring.  v7.4-rc5 hit the NULL pointer dereference above.
With this patch, 1000 runs completed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 360cd42c4e95 ("io_uring: optimise io_req_local_work_add")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204184949.185716-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has io_uring_try_cancel_requests() in io_uring.c]
---
 io_uring/io_uring.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 0f5b7ce5f618..d5bca05c6b21 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3501,7 +3501,8 @@ static __cold bool io_uring_try_cancel_requests(struct io_ring_ctx *ctx,
 	bool ret = false;
 
 	/* set it so io_req_local_work_add() would wake us up */
-	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN) {
+	if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
+	    io_allowed_defer_tw_run(ctx)) {
 		atomic_set(&ctx->cq_wait_nr, 1);
 		smp_mb();
 	}
-- 
2.55.0

