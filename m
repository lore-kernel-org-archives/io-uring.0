Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833901;
	b=g3XWwMLjbjZd98smKFLOIK5Mr2NTmxGNCTXCABvFCbZG4bdmDXWeEiYXYuJ0UAzjVyC7
	 IH0UNPY+K2w7KmvcVftVyZwdTQ+4/riU+oBAGo/wRuHH/Azz5sRSA92RP1PPIjOT4Ht8P
	 znntNPDf7/Vv8z+Nn5hxkcPjxnPSoHJKUzgkofNmaptEY3qXU+P871VXM8/ZHI48AF/M/
	 KKMB3TFJ+pxeBBj6bnHQJMzRPxVGzGSHZ3XW7j6t3nZWrcZrTuqlg2s67a0TSZSJUNYto
	 mHhD5PWh/QQiL9j+dxFfDNdrWA45+cfPGwltWKYTgJkjgP9KINHIwAslHLQWqYuxLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
	b=bXm+zsnpHjYyCtFuDHPBTL8jjO07IpY2uylrHkm8K86esEhvgwiUyv+f/a7nzC2LVy7A
	 dhIVeTraqFt4dtY4LnDpIgauYgeD9s+83UKBb0AsZl0y8NuAVLBSPFEnagRMbOCUkuQOE
	 Sm/11gOVar/RpL8Hj2JvLjC+PkjHkwle76+mnZno0dFJQbRBhiUgb51WR0wWhnGcMRXV+
	 gpsSdjQIP16+sj8tUzs5r0vVC4sIvEO3UMXzCT0J85NIdZ1HoDhD3/JMQDZY2n3/9eetA
	 Ocn4JIN0Uj+9ZMVZ2OhBYLHiXb2OEmylkT4e3FbwSoZ20ic88UrB7eoPluoqgQoA13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f9Bnku4j;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9A4606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f9Bnku4j
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5848dfa446cso5062348b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833900; x=1799438700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=f9Bnku4jqkRZjIfY5WGlN/4E69S7XM9dxVx/M18X45/Mf1wCWTacx7xUx3vE4fPyRr
         REovdudt8NyS+YKwovPDJPNWKOhWS8tuv7qO9nwmt/9dyfOixImMVSMSKLFbdoQ9LftG
         cL+yYm+OROlHMUiOL48my2nNZPLVnu6PMDElekW17dAjGDYR8uaWsNv61zAfTV6p6qU2
         7EqoJ5WQouinH19n3Z5m+l+0HDS2Y8XRGeXo5uB79r16xfnRLaauCP7Oqb6cvn1grE9G
         7cH8ViKo5gQu5tpW149ENDl/i9PfUt3x0CyonXXR7UJWc8QC9m7afDbjn6TlszhnHvSo
         KS+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833900; x=1799438700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=z0EzOP9syxAksq8MI9j7LeB/I09puSI1uk1QoOxBqiJ3oa3zbVhNyb416qlxXSg8Xj
         cf5JAhEafdC/2DsUYWQtYRj/afArkT3qyLmgjqBQxDAiAcPv+Z0Rh1GiHBFIwvJgQoi9
         tFq4aVusJx7fo8CkUqSledhhHHqIaN66t3bsB89PGjeKlyWM4MbuPuHJn/HjnN4lbRHd
         FmGpnQX6cfU1WVX07vBhLWo0VlVUwLi04mx/kj7NLtDKjuxo6HQvv91pZowC2WFFsG8v
         Lr9LXRVpUZPIhEgvM1vJUJbUP7vMV7ydQa5wgeR1q7IrQ1e/VAOEpJb4E9LVRneiqBW2
         oJnw==
X-Gm-Message-State: AB4q+uFDzGsfktFeEd4FPjCVeDevRHXsCFqAZWzQUgZnLhclthtTxZdg
	JkTQWkRHpIneVELnzB3KVAGJuA80GAlhjUBRAQOBRnnvBARR8KUjXKyTBPpXI6hzlyw=
X-Gm-Gg: AZFdTZfkj3T0k7JpwSMaGLaGrRKcSaQM/MUmeGUqUMS+Y+znGmqwgo+bkg6G1CuNd53
	Y4tU1DIsuXU2YvF5oLfgAkFlwDLo4FZ4V4BAy5GOWGLOCyEvTBRrOTBIX9qoCELfmJCQ6hQf16W
	CHwyORMQmvJKkjWYYJW08qMm1fFgMC42cnK318RXr/Q8nGbjyNDfGFAOmaPI8cuZOX7Wd9KU7KT
	taC3vnoDuuE2Ubyb+CwTTSDweDtzt1al7DHwhoWtzVS7wFS6HU3svZenLJbA3mHv4D/4j+yKDyV
	W/8wlYHDZNMZ/dwGD+M2qDVhvJ+hBtCrylKyEB8q0XL+WjPwFsnLvC3xXXxGmIFtO812ctWFSGq
	Edg1VF2YB72JgdGSDRrj4F+jdIHc1uQEri7wjLrpDAHeRvyolI5a17IpPs+ySecjyxseuzkkpVm
	cqJdoKdySvdJHz7B5+vPJXFH/u+Lqou1CsCDMA1o2D3CgCOkAwFJnFkVGbHpiAPv3e6qZDuk/j8
	C0XlXWAHXebt3x2uwUfGV5SY8L4QfNkZmK2v3kTBKFzZZynS/iSDLK0fJ4zx/PDdLPKWnbvnD2F
	VBIOqMB0qxdk/y1EKi/mT6OdwfZpKTEE4i0xT09Cd7ms2sbpovdoVYITiupONWFOHu3IezR98gc
	663MhF9VAangzr2vCIkpZXLHeIJoRnV64aRWZQsLNiMtXCRPcsYvBzOv/uyusj97RDxvQmlrsJB
	CZR64=
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id 5614622812f47-5899c7baec9mr30789724b6e.15.1798833899725;
        Fri, 01 Jan 2027 12:04:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 06/21] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
Date: Fri,  1 Jan 2027 20:04:31 +0000
Message-ID: <20270101200446.2885154-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

Commit ef3a640da41c54572874f94a7a69a41d8df9cb51 upstream.

Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
even though __io_run_loop() only runs pending task_work after
io_loop_wait() returns.

Requests submitted by loop_step() can queue TWA_RESUME task_work on
current (for example, ____fput from IORING_OP_CLOSE, fixed-file
teardown, or deferred fput() on io_uring files). Because TWA_RESUME
only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
pending. If the awaited completion depends on that deferred work (such
as a pipe write-end close delivering EOF to a reader), io_loop_wait()
sleeps until a signal or an unrelated wakeup arrives.

This was pointed out by an LLM while testing a change that defers the
release of bpf_link files to task_work.

Return early from io_loop_wait() when task_work_pending(current) is set
so __io_run_loop() runs the pending task_work before sleeping. While at
it, move the misplaced closing parenthesis of unlikely() to cover the
full condition (non-functional branch-hint cleanup).

Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/20261219034738.2729132-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/loop.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/loop.c b/io_uring/loop.c
index 2340459164a1..c1a4cebda7cf 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -22,8 +22,9 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 	io_cq_wait_arm(ctx, nr_wait);
 
 	if (unlikely(io_local_work_pending(ctx) ||
-		     io_loop_nr_cqes(ctx, lp) <= 0) ||
-		     READ_ONCE(ctx->check_cq)) {
+		     io_loop_nr_cqes(ctx, lp) <= 0 ||
+		     READ_ONCE(ctx->check_cq) ||
+		     task_work_pending(current))) {
 		io_loop_wait_finish(ctx);
 		return;
 	}
-- 
2.55.0

