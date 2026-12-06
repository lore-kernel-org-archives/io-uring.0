Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552098;
	b=28zho0I/uCqfTs/mL805/R+06bAKhQYPb/Y/g/2HvgCxUxJ75cp/Kz5BVZtdKkybRh7o
	 8WvCrxm+zRFMSRwacr1WkroA6kHp14T+3LapwoRHeGY1FCvcV2k6/EyiXCBoSvhlzuGmi
	 s43MGTIBkww18GN0uMVxriQmRaEodmfCiM7Weddv8Rp0DTBob0X4Ni/Rn/u95cJi/XB2u
	 Twiyk04T04FrPe9I5XM3WG0lbQuc7fcM0nOLKusondrZ9w3l+5Db1/DzxSKlkax9fLCp7
	 07C1TwdgTRsh2LCwHlnAEmgNqSSTLDR6Bl15eg4prfmA3tc5Loez963XzrGi+r2Pd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TMVGilVQzOR3rPZqwzcDvfVcj/xyR511A1IWCrR+qTc=;
	b=B4GOR+A+h4mXt8yq4MsSS7xMPueSjKRLfive5vgmCc8fcdSm/HlAo917J75ExdXiRcJi
	 0xYCw5W2DuDqVN2yk2sooLe57y/IxeTIRQSoplyUEofjZ+OGjBiWC6kvyMxK+mCp7VoSj
	 vkbOEw94IVEMRflBIVStPB6Wtk/qzLU1PjImAA/1hu8je5KKygZ8ble8l+U/pO2dXBROW
	 0IwuIN5Ow4CGWqYyKa6oDaczZqMH3GOFzAzM9U65mS3Q/CgfjZNzfM94jv/V4CLTd/RMR
	 +taELuxmqZRIsoKXic4xySeaM/WnorwjUR+uQgqwLUcuEFjbZbYn/HxGXb/KH78XBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SN0HJ4+r;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D030606A31F
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 10:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D030606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SN0HJ4+r
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d846e884eso16372751cf.2
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 02:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552096; x=1797156896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TMVGilVQzOR3rPZqwzcDvfVcj/xyR511A1IWCrR+qTc=;
        b=SN0HJ4+rQoSaWPworlHZasMpMpe7Hmd9JygGPAMglSnGmcCnm7wl9qhhEvczR7jr2K
         7qr3inlDsnT3fFns24dAuUhGY7SJzN4I1bOZSOjCGecXpMDiH54HAHApNHzG9aLvg4MZ
         bNTfrBbindvM7ojUtB6P1BOGtv24Z4KetCjejp9kNCGZU6vqs7/fjssI8+ctIi/eMamB
         /zljkjDt4W+sj0M/CpTYL7NPkSiEmLgmUHa+7S25qYz8q1gISxnZAHX5vXGXAWPB7ZFe
         6sSseaXpClUvQov2lZxgFRVVnrA/FAQQw3ofn9ySt/U8oDPGrK961QM8a9M+hO7UD6GW
         V56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552096; x=1797156896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMVGilVQzOR3rPZqwzcDvfVcj/xyR511A1IWCrR+qTc=;
        b=zo6GFCaWf+8hSA6WStVYEnWrZDcbvboW/ncICsXra+ktB+iru+sIbu7ko+XrigICFB
         /R1z61CbCti+uuphW3NMikcLQqk+6CXxnTlTe0F21q1n/L+N7zkPTr0r2Vrf8jxuUVnP
         z1Bt7s5UTfIjqsRgAUFoUdJ1on7DUZdKVU026MEM+gjVHrwiMix6Hp3VIjC8EFwNUNRU
         4GRzS2knQK1oAzM8N0ZIlczxfM58ljRpUMRZVW3hq+pZ3N5sU1R1ltxtfonAoIbnoQuz
         UOxpiw9shdM7d7U7o9lwt5jv2X1pHwYsfGYQTaO1vY3IcxvmCwcF/5SwDdTd0GILRq8U
         xXYg==
X-Gm-Message-State: APuU4Z/cI4y8MEiGVjZ2tPSAynnHG7C8YXoNcjrtBHwxmEAKGMF0P7pF
	dfJ+lnJ3SCZ9lNbX62d6iUiXzEmPzgACeG8rbmwr96+mC6tUkOeuBaR/
X-Gm-Gg: AZFdTZcqHzaGHferS/HHXkU4ccoAlXgt8MPQn4lbOiNgRIuVDL+vIkMkclfsqv6GCD/
	cAN+bkkyjO/J7XrW02fujUgPNbsSS0i/Mpj2LP6eAS2iQMogpsFF3dEiEbPNdKhrahe35H3UkO3
	4yeVRqvEdTJBnEtJQo1YYqaOCt7K9HZD/x3E66Y6k7FegWoEOsVtdsbtBFkBXQpizuOh/367X2M
	9UKvFla9MxMUCXA8WzdOo1BgKDGzWS8kTJtaHBNWBzXP27cSROGLkcylyu8q+cr6nUR0ZzkUPZC
	CteijdwmVypYA9v0Tiuf546miIlReIjjQIayfPTThMiO/O/ojyXQCB8KqBDzMR1Wov5lTNuW4z1
	pb6jl3jXiwcWbXREtTk+XMp9OJQYUbc8ZgfsmVP+OtJStTXmqjHz3Jl9VDXkQnxW98/9JtO2ROv
	53YXm4hYAtSTeWKP40b8HZUkfTQWqDELhVKat5O19zv73UQ6kNqHHmKfLxn6CO2WH36LfbUa3Uy
	e7LDRYquqLw9yKW5WPv4wGO6Qnm+80DSlFrlIogtG+46Xz1Dva1nJWbelVO/9ScwEHxKVkZcSmX
	LLqxv+nDGKnVQHh27BCQwG4ZbK4y
X-Received: by 2002:ac8:5f12:0:b0:532:d202:3280 with SMTP id d75a77b69052e-55e3895624dmr113790081cf.17.1796552096451;
        Sun, 06 Dec 2026 02:14:56 -0800 (PST)
Received: from redserver ([98.14.224.235])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c16sm64592161cf.10.2026.12.06.02.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:14:55 -0800 (PST)
From: Tristan Tamanji-Stein <tristan.engr@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Tristan Tamanji-Stein <tristan.engr@gmail.com>,
	syzbot+fbbda44f5390494292c2@syzkaller.appspotmail.com,
	syzbot+1348744d623585ce0fc4@syzkaller.appspotmail.com
Subject: [PATCH] io_uring: move drain state out of ->int_flags
Date: Sun,  6 Dec 2026 10:14:50 +0000
Message-ID: <20261206101453.189637-1-tristan.engr@gmail.com>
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

The IO_RING_F_DRAIN_{NEXT,ACTIVE,DISABLED} bits are submission-side
state that is only ever accessed under ->uring_lock. However, they
live in ->int_flags, which is also read without ->uring_lock by io-wq
completions in io_req_complete_post() and __io_commit_cqring_flush(),
and by io_uring_enter().

Commit 8c557449199e ("io_uring: mark known and harmless racy
ctx->int_flags uses") annotated some of these lockless reads with
data_race(), but KCSAN still reports the others. They are hit
constantly because io_init_req() writes the drain bits on the
submission fast path; with IOSQE_CQE_SKIP_SUCCESS, DRAIN_DISABLED is
set on every such SQE.

Rather than annotating each remaining reader, move the drain bits
into a new ->drain_flags field in the ->uring_lock protected
submission section of struct io_ring_ctx. ->int_flags is then only
written for rare one-off events, and stops being dirtied on the
submission fast path.

Reported-by: syzbot+fbbda44f5390494292c2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fbbda44f5390494292c2
Reported-by: syzbot+1348744d623585ce0fc4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1348744d623585ce0fc4
Signed-off-by: Tristan Tamanji-Stein <tristan.engr@gmail.com>
---
Hello, This is my first kernel patch; feedback is appreciated!
Tested in QEMU using KCSAN (4 vCPUs).
- A reproducer mixing IOSQE_CQE_SKIP_SUCCESS and IOSQE_ASYNC NOPs on
  an SQPOLL ring hits both reports, plus a third reader in
  io_uring_enter(), in every KCSAN reporting window (80 reports per
  60s run, 3/3 runs). With this patch: 0 reports.
  Reproducer available on request.

- liburing test suite, before/after: without this patch, nop.t also
  trips the race via the DRAIN_ACTIVE update (io_uring_enter()
  submission vs. io-wq readers); with it, nop.t is clean. No
  functional regressions; the remaining failures are KCSAN
  dmesg-check hits from unrelated subsystems (ext4, mm, net) that
  vary between runs, plus environment-dependent tests (napi-test).

No Fixes: tag, as a report with the same signature was already seen
in 2024, before the recent ->int_flags conversion.

 include/linux/io_uring_types.h | 12 +++++++++---
 io_uring/io_uring.c            | 29 +++++++++++++++--------------
 2 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 7a835113eac3..af1481e34234 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -312,24 +312,28 @@ struct io_alloc_cache {
 };
 
 enum {
-	IO_RING_F_DRAIN_NEXT		= BIT(0),
 	IO_RING_F_OP_RESTRICTED		= BIT(1),
 	IO_RING_F_REG_RESTRICTED	= BIT(2),
 	IO_RING_F_OFF_TIMEOUT_USED	= BIT(3),
-	IO_RING_F_DRAIN_ACTIVE		= BIT(4),
 	IO_RING_F_HAS_EVFD		= BIT(5),
 	/* all CQEs should be posted only by the submitter task */
 	IO_RING_F_TASK_COMPLETE		= BIT(6),
 	IO_RING_F_LOCKLESS_CQ		= BIT(7),
 	IO_RING_F_SYSCALL_IOPOLL	= BIT(8),
 	IO_RING_F_POLL_ACTIVATED	= BIT(9),
-	IO_RING_F_DRAIN_DISABLED	= BIT(10),
 	IO_RING_F_COMPAT		= BIT(11),
 	IO_RING_F_IOWQ_LIMITS_SET	= BIT(12),
 	/* restrictions were inherited from the task that created the ring */
 	IO_RING_F_RESTRICT_INHERITED	= BIT(13),
 };
 
+/* ->drain_flags, submission side only, protected by ->uring_lock */
+enum {
+	IO_DRAIN_F_NEXT		= BIT(0),
+	IO_DRAIN_F_ACTIVE	= BIT(1),
+	IO_DRAIN_F_DISABLED	= BIT(2),
+};
+
 struct iou_ctx {};
 
 struct io_ring_ctx {
@@ -386,6 +390,8 @@ struct io_ring_ctx {
 		 * manipulate the list, hence no extra locking is needed there.
 		 */
 		bool			poll_multi_queue;
+		/* IO_DRAIN_F_* flags, protected by ->uring_lock */
+		unsigned int		drain_flags;
 		struct list_head	iopoll_list;
 
 		/*
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c8690157a..e56721577e33 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1281,7 +1281,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	}
 	__io_cq_unlock_post(ctx);
 
-	if (unlikely(ctx->int_flags & IO_RING_F_DRAIN_ACTIVE) && ctx->drain_req)
+	if (unlikely(ctx->drain_flags & IO_DRAIN_F_ACTIVE) && ctx->drain_req)
 		drain_done = io_drain_req_completed(ctx);
 
 	if (!wq_list_empty(&state->compl_reqs)) {
@@ -1289,12 +1289,12 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 		INIT_WQ_LIST(&state->compl_reqs);
 	}
 
-	if (unlikely(ctx->int_flags & IO_RING_F_DRAIN_ACTIVE)) {
+	if (unlikely(ctx->drain_flags & IO_DRAIN_F_ACTIVE)) {
 		/* a drain request started from the list keeps the drain going */
 		if (io_queue_deferred(ctx))
 			drain_done = false;
 		if (drain_done && list_empty(&ctx->defer_list))
-			ctx->int_flags &= ~IO_RING_F_DRAIN_ACTIVE;
+			ctx->drain_flags &= ~IO_DRAIN_F_ACTIVE;
 	}
 
 	ctx->submit_state.cq_flush = false;
@@ -1488,7 +1488,7 @@ static __cold void io_drain_req(struct io_kiocb *req)
 	list_add_tail(&de->list, &ctx->defer_list);
 	io_queue_deferred(ctx);
 	if (!drain && list_empty(&ctx->defer_list))
-		ctx->int_flags &= ~IO_RING_F_DRAIN_ACTIVE;
+		ctx->drain_flags &= ~IO_DRAIN_F_ACTIVE;
 }
 
 #define REQ_ISSUE_SLOW_FLAGS	(REQ_F_CREDS | REQ_F_ARM_LTIMEOUT)
@@ -1817,7 +1817,7 @@ static void io_queue_sqe_fallback(struct io_kiocb *req)
 	} else {
 		/* can't fail with IO_URING_F_INLINE */
 		io_req_sqe_copy(req, IO_URING_F_INLINE);
-		if (unlikely(req->ctx->int_flags & IO_RING_F_DRAIN_ACTIVE))
+		if (unlikely(req->ctx->drain_flags & IO_DRAIN_F_ACTIVE))
 			io_drain_req(req);
 		else
 			io_queue_iowq(req);
@@ -1828,7 +1828,7 @@ static void io_init_drain(struct io_ring_ctx *ctx)
 {
 	struct io_kiocb *head = ctx->submit_state.link.head;
 
-	ctx->int_flags |= IO_RING_F_DRAIN_ACTIVE;
+	ctx->drain_flags |= IO_DRAIN_F_ACTIVE;
 	if (head) {
 		/*
 		 * If we need to drain a request in the middle of a link, drain
@@ -1838,7 +1838,7 @@ static void io_init_drain(struct io_ring_ctx *ctx)
 		 * link.
 		 */
 		head->flags |= REQ_F_IO_DRAIN | REQ_F_FORCE_ASYNC;
-		ctx->int_flags |= IO_RING_F_DRAIN_NEXT;
+		ctx->drain_flags |= IO_DRAIN_F_NEXT;
 	}
 }
 
@@ -1913,24 +1913,25 @@ static int io_init_req(struct io_ring_ctx *ctx, struct io_kiocb *req,
 			req->buf_index = READ_ONCE(sqe->buf_group);
 		}
 		if (sqe_flags & IOSQE_CQE_SKIP_SUCCESS)
-			ctx->int_flags |= IO_RING_F_DRAIN_DISABLED;
+			ctx->drain_flags |= IO_DRAIN_F_DISABLED;
 		if (sqe_flags & IOSQE_IO_DRAIN) {
-			if (ctx->int_flags & IO_RING_F_DRAIN_DISABLED)
+			if (ctx->drain_flags & IO_DRAIN_F_DISABLED)
 				return io_init_fail_req(req, -EOPNOTSUPP);
 			io_init_drain(ctx);
 		}
 	}
-	if (unlikely(ctx->int_flags & (IO_RING_F_OP_RESTRICTED | IO_RING_F_DRAIN_ACTIVE | IO_RING_F_DRAIN_NEXT))) {
+	if (unlikely((ctx->int_flags & IO_RING_F_OP_RESTRICTED) ||
+		     (ctx->drain_flags & (IO_DRAIN_F_ACTIVE | IO_DRAIN_F_NEXT)))) {
 		if (!io_check_restriction(&ctx->restrictions, req->opcode,
 					  sqe_flags))
 			return io_init_fail_req(req, -EACCES);
 		/* knock it to the slow queue path, will be drained there */
-		if (ctx->int_flags & IO_RING_F_DRAIN_ACTIVE)
+		if (ctx->drain_flags & IO_DRAIN_F_ACTIVE)
 			req->flags |= REQ_F_FORCE_ASYNC;
 		/* if there is no link, we're at "next" request and need to drain */
-		if (unlikely(ctx->int_flags & IO_RING_F_DRAIN_NEXT) && !ctx->submit_state.link.head) {
-			ctx->int_flags &= ~IO_RING_F_DRAIN_NEXT;
-			ctx->int_flags |= IO_RING_F_DRAIN_ACTIVE;
+		if (unlikely(ctx->drain_flags & IO_DRAIN_F_NEXT) && !ctx->submit_state.link.head) {
+			ctx->drain_flags &= ~IO_DRAIN_F_NEXT;
+			ctx->drain_flags |= IO_DRAIN_F_ACTIVE;
 			req->flags |= REQ_F_IO_DRAIN | REQ_F_FORCE_ASYNC;
 		}
 	}
-- 
2.53.0

