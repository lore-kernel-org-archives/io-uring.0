Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833873;
	b=M5Lw4CPMtWiE1O06bcJVrSviyEq9/uLu++weo6QaQDesGKDmmxn1lEAdrXnOOJT7BIRE
	 R2mvFHdZ9o549n1b9YapR6Tx6Ns1v8bw+GGHmVgigZUjui2J7kIXq4AtRjZ8M9+imqHZF
	 peK+xqUe09YZLjwabFZ7Ha79ej+IFIzz6d0w1JDXzsA8spRvFWRjAdv7AUnsTVaFmwgp/
	 t2i/BYvYaFwcl40akY/LXnZ0ZxI1z1xTh4q/MvNV/EhpBjaZYRpQkInhZCEwTLyvDRTT5
	 mUht8OBKfuBQLzRXtpeWR/tx3K3IZdWJ7QfmzR/nblqh+IM0NWk+TNdZ+vbr/k5VV8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQX25PZM+jPY4EZex1CfCbUUVwWwrfv5cGP+azqO6RU=;
	b=PociGQ9LOWGIuc9BzcYaYTuoZ3YKr0t1i/Yv0CkAN0afjVyW4Az/i1eKfjMZPoWylY/6
	 vfc4XdDZr5WSOwJJLhMsWyAeTODKnk9ukjk/sHY8gplDJlm7XjX8Kkgknk0qG/uMHlnS2
	 XrX4sBXfXpMsPIR8f8KLB6kszoxQFBh6NzF6iVDnHROALO8IpnHB6XnbIIzuz5cXET54O
	 fxjc1cgvjj5JQ0v6Hy5AlKJLSprbSg/lHVRm/4HE/Sun5oEauUYMZuj64+iMET6qchC3R
	 DfVWB3NsJdiqpQlw0ohwAiD8b4VbOSXKAKd+D1ZZ70voOxYIG2RBCZr1A0vvIv4xhiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HMpBalpi;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D75B606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D75B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HMpBalpi
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86621a2b4b8so4483818a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833872; x=1799438672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQX25PZM+jPY4EZex1CfCbUUVwWwrfv5cGP+azqO6RU=;
        b=HMpBalpiPFJfGNMTj1SaPIwL6nXCVC1g60ss2u37mUW69/skbRjmj5t/sK1c+sZqI2
         7y/Y8i7SzNOQAZaqZ4pDnfMoZDC88tRjE9nZPRgZRLPMxmEn+tpxDpUGMVw/NJO+Msip
         hAUteaTg5oDep7j7DL0Yzh63oJA0eYJ5wvHwOWpTvgLhTgPneFEDRSoQHIf9i0skhDJa
         ybcLZYyYt92VzWAjWi8p10piqbuPHzsB3BBc4dS0j7Try+7lGbgWR8Ngz+cHBlhl/LMt
         tVAZdSHQ0gxCwTr8jdAS4Yh9dfXlpYVbkWfB1UQHypYwUuMLYUHG74UEABphx74qMQY0
         OIWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833872; x=1799438672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQX25PZM+jPY4EZex1CfCbUUVwWwrfv5cGP+azqO6RU=;
        b=CbSxC+9MIF5hNgMn2dZHAbfoEf4FA2g8YxIIOTS8zDOa2pIMXQja71CBEX2t43kYKI
         meiqCJE5klvREohyl5MCDAplLgOoATi/iPggkN3RA0dj0J7YLXuRpua+Azhml4iW3wwb
         h2qahngD0/yfmGR1Bt3MdLjPkxqm0MmuMlQiWjkHAWKTs4s759jskL15nfluOY0S0SqN
         65OSs6OS3FyO6+iRTA1LiC3OjqmttU3SCiPgO+ZNeex+z8A2/RhgICz0jVnOZGLV1iCm
         AoIvTkzFSCJeP5bWUr4LXLDWaCMgwkl6WqjrDI/4Ba/5Wlb8ke4iSokGajZVh63GxxqH
         vexA==
X-Gm-Message-State: AB4q+uGJDGNpoi2HtznBBx/tffNsldnpOIsa9B1aS5Xkaq/bX2v6a9UL
	BkEQguZDm7spKg7SFoSrxhHorZzJ4PxYu6xIFbSB1d8apaThDkDLRt3ptBrsoscfDD8=
X-Gm-Gg: AZFdTZfw/jM94x7r3MWZp+AK3UM6gt/J4z0q3PyoGAOtWmkNSoCmACMgWGPc4wTE5Bm
	Pzfn5UDRAMS9cz97mLmZ6+AlcsvikhUuIN4gQnxb56nYzY9lKRymzt1e2sL/N0DiyU+rEFTbp5p
	zMhAZZW+H8/4S8A+57e+n1OPNsdRwmkKShNi9nSW++M2dM4O+9rPAMKT53lvnvgjMOzU6X2tQ78
	ZzTNz6RTWY17FwvPjuUA1nU/B5EhbvukeiLn5iXGTYyFn7125s8eQ4BmPPgQOhm5wDjXCqsaOao
	dCdium+k+mMmLtuKTKoUejvOEWXPXhhAYnCynAee1IInTAxudNf84q5bx3iItwS8Q+HifJ49fTz
	7bEqJAD6jqQ3cS6J8rrskEhETfhBno12HcikPnFXXMKpY9icdIl0rtacQkH4wtBH6wLEkPAubd8
	U2I3TDMsof7UaA7paKj7WsexKdYNgJw35dcbExJD+ZsmupopSEmV01Rn+ZSs2Qv3Ont9ief1YtR
	kczWPw49hFF2i4jta/NkZSze/c7y41YPCXCMckMGH4A4ygTvLiDnsh894HRDNWfRKQNB48LReGM
	GTvX+SHvVfmWgSvbUfEtedeO6etR1Ybw+sConAzwTLXkmLBtx0ge9YiJ+O0YWQJYMXI3GzWkl28
	4RiqUJc6CWy+bYxICZa5bbZAcpBPRZ+cj/6/xt51HKvJDqcB5rQiqjE2cuQ==
X-Received: by 2002:a05:6830:6782:b0:866:c784:27f7 with SMTP id 46e09a7af769-866c78486b3mr19106752a34.7.1798833872105;
        Fri, 01 Jan 2027 12:04:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 11/18] io_uring/timeout: split non-sequence timeouts into separate list
Date: Fri,  1 Jan 2027 20:04:03 +0000
Message-ID: <20270101200410.2880912-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Cao Kai <ck@hitmux.com>

Commit 3d1884c726f361ddadc4cbd475b8e1e7b4d2c343 upstream.

Sequence-based timeouts and non-sequence (pure timer and multishot)
timeouts currently share ctx->timeout_list, with sequence timeouts kept
sorted by target_seq at the head and non-sequence timeouts appended at
the tail.

When many pure or multishot timeouts are armed, inserting a sequence
timeout in io_timeout() walks backwards from the tail of
ctx->timeout_list and must skip every non-sequence entry under the
IRQ-disabled ctx->timeout_lock. Likewise, io_flush_timeouts() and the
empty-sequence check in io_timeout() have to check
io_is_timeout_noseq().

Add a dedicated ctx->timeout_noseq_list for non-sequence and multishot
timeouts, packing cq_last_tm_flush next to timeout_lock so the live
fields remain 56 bytes within a single 64-byte cacheline on non-debug
SMP x86_64 builds (verified with pahole: timeout block occupies offsets
640..695 in cacheline 10 with 8 bytes tail padding, and total
sizeof(struct io_ring_ctx) stays unchanged at 1536 bytes / 24
cachelines while removing one 4-byte internal hole). Keep
ctx->timeout_list strictly for sequence timeouts so insertion and
flushing never inspect non-sequence entries, and factor
__io_timeout_find(), __io_timeouts_armed(), and __io_kill_timeouts() to
walk both lists.

Verified with dedicated multishot, sequence-to-noseq update, process
exit, and ring teardown tests as well as liburing timeout regression
tests (all IORING_OP_TIMEOUT tests passing; only min-timeout-wait.t
hit host scheduling jitter on its tight wall-clock bound in KVM,
matching baseline). In a 4-vCPU KVM VM pinned to CPU 0 (warmup + 11
runs, submitting and flushing a sequence timeout alongside N armed
non-sequence/multishot timers, measured on top of patch 1):

  N=256:   3.50 us -> 1.51 us (-56.9%; baseline 2.96 us)
  N=1024:  9.07 us -> 1.24 us (-86.3%; baseline 8.24 us)
  N=4096: 80.41 us -> 1.45 us (-98.2%; baseline 86.67 us)

Signed-off-by: Cao Kai <ck@hitmux.com>
Link: https://patch.msgid.link/20261226130103.486775-3-ck@hitmux.com
Fixes: 93bd25bb69f4 ("io_uring: make timeout sequence == 0 mean no sequence")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.3 has no io_timeouts_armed(), so there's nothing to convert
there and no __io_timeouts_armed() helper]
---
 include/linux/io_uring_types.h |  5 ++-
 io_uring/io_uring.c            |  1 +
 io_uring/timeout.c             | 63 +++++++++++++++++++++-------------
 3 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 9bbe9becaa23..f86138882439 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -462,9 +462,12 @@ struct io_ring_ctx {
 	/* timeouts */
 	struct {
 		raw_spinlock_t		timeout_lock;
+		unsigned int		cq_last_tm_flush;
+		/* sequence timeouts, sorted by target_seq */
 		struct list_head	timeout_list;
+		/* non-sequence and multishot timeouts */
+		struct list_head	timeout_noseq_list;
 		struct list_head	ltimeout_list;
-		unsigned		cq_last_tm_flush;
 	} ____cacheline_aligned_in_smp;
 
 	spinlock_t		completion_lock;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c8b01eb2e338..b712c1fdbbb5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -280,6 +280,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	INIT_LIST_HEAD(&ctx->iopoll_list);
 	INIT_LIST_HEAD(&ctx->defer_list);
 	INIT_LIST_HEAD(&ctx->timeout_list);
+	INIT_LIST_HEAD(&ctx->timeout_noseq_list);
 	INIT_LIST_HEAD(&ctx->ltimeout_list);
 	mpscq_init(&ctx->work_list, &ctx->work_head);
 	INIT_LIST_HEAD(&ctx->tctx_list);
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 9bf1d0af23a4..704242033fd5 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -119,7 +119,7 @@ static void io_timeout_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 		    io_req_post_cqe(req, -ETIME, IORING_CQE_F_MORE)) {
 			/* re-arm timer */
 			raw_spin_lock_irq(&ctx->timeout_lock);
-			list_add(&timeout->list, ctx->timeout_list.prev);
+			list_add_tail(&timeout->list, &ctx->timeout_noseq_list);
 			hrtimer_start(&data->timer, data->time, data->mode);
 			raw_spin_unlock_irq(&ctx->timeout_lock);
 			return;
@@ -184,9 +184,6 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 		u32 events_needed, events_got;
 
-		if (io_is_timeout_noseq(req))
-			break;
-
 		/*
 		 * Since seq can easily wrap around over time, subtract
 		 * the last seq at which timeouts were flushed before comparing.
@@ -330,13 +327,12 @@ static enum hrtimer_restart io_timeout_fn(struct hrtimer *timer)
 	return HRTIMER_NORESTART;
 }
 
-static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
-					struct io_cancel_data *cd)
-	__must_hold(&ctx->timeout_lock)
+static struct io_kiocb *__io_timeout_find(struct list_head *list,
+					  struct io_cancel_data *cd)
 {
 	struct io_timeout *timeout;
 
-	list_for_each_entry(timeout, &ctx->timeout_list, list) {
+	list_for_each_entry(timeout, list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
 		if (io_cancel_req_match(req, cd))
@@ -345,6 +341,18 @@ static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
 	return NULL;
 }
 
+static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
+					struct io_cancel_data *cd)
+	__must_hold(&ctx->timeout_lock)
+{
+	struct io_kiocb *req;
+
+	req = __io_timeout_find(&ctx->timeout_list, cd);
+	if (!req)
+		req = __io_timeout_find(&ctx->timeout_noseq_list, cd);
+	return req;
+}
+
 static struct io_kiocb *io_timeout_extract(struct io_ring_ctx *ctx,
 					   struct io_cancel_data *cd)
 	__must_hold(&ctx->timeout_lock)
@@ -518,7 +526,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_move_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_noseq_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
@@ -689,7 +697,6 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	struct io_ring_ctx *ctx = req->ctx;
 	struct io_timeout_data *data = req->async_data;
-	struct io_timeout *first;
 	struct list_head *entry;
 	u32 tail, base, off = timeout->off;
 
@@ -708,7 +715,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * a pure timeout request, sequence isn't used.
 	 */
 	if (io_is_timeout_noseq(req)) {
-		entry = ctx->timeout_list.prev;
+		entry = ctx->timeout_noseq_list.prev;
 		goto add;
 	}
 
@@ -720,9 +727,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * timeouts waiting for one. CQEs may have been posted since the last
 	 * flush, and a target that has been reached must not fall behind it.
 	 */
-	first = list_first_entry_or_null(&ctx->timeout_list, struct io_timeout,
-					 list);
-	if (!first || io_is_timeout_noseq(cmd_to_io_kiocb(first)))
+	if (list_empty(&ctx->timeout_list))
 		ctx->cq_last_tm_flush = tail;
 	base = ctx->cq_last_tm_flush;
 
@@ -741,10 +746,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 */
 	list_for_each_prev(entry, &ctx->timeout_list) {
 		struct io_timeout *nextt = list_entry(entry, struct io_timeout, list);
-		struct io_kiocb *nxt = cmd_to_io_kiocb(nextt);
 
-		if (io_is_timeout_noseq(nxt))
-			continue;
 		/* no target is behind the last flush, see io_flush_timeouts() */
 		if (timeout->target_seq - base >= nextt->target_seq - base)
 			break;
@@ -795,11 +797,27 @@ static bool io_match_task(struct io_kiocb *head, struct io_uring_task *tctx,
 	return false;
 }
 
+static __cold void __io_kill_timeouts(struct io_ring_ctx *ctx,
+				      struct list_head *timeout_list,
+				      struct io_uring_task *tctx,
+				      bool cancel_all, struct list_head *list)
+	__must_hold(&ctx->timeout_lock)
+{
+	struct io_timeout *timeout, *tmp;
+
+	lockdep_assert_held(&ctx->timeout_lock);
+	list_for_each_entry_safe(timeout, tmp, timeout_list, list) {
+		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
+
+		if (io_match_task(req, tctx, cancel_all))
+			io_kill_timeout(req, list);
+	}
+}
+
 /* Returns true if we found and killed one or more timeouts */
 __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx,
 			     bool cancel_all)
 {
-	struct io_timeout *timeout, *tmp;
 	LIST_HEAD(list);
 
 	/*
@@ -808,12 +826,9 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx
 	 */
 	spin_lock(&ctx->completion_lock);
 	raw_spin_lock_irq(&ctx->timeout_lock);
-	list_for_each_entry_safe(timeout, tmp, &ctx->timeout_list, list) {
-		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
-
-		if (io_match_task(req, tctx, cancel_all))
-			io_kill_timeout(req, &list);
-	}
+	__io_kill_timeouts(ctx, &ctx->timeout_list, tctx, cancel_all, &list);
+	__io_kill_timeouts(ctx, &ctx->timeout_noseq_list, tctx, cancel_all,
+			   &list);
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	spin_unlock(&ctx->completion_lock);
 
-- 
2.55.0

