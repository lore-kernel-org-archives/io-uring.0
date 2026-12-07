Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681691;
	b=3ZIhoKTUIYT32mDafhSEXkhk/tv5LmZfl8wj6UcObRk7YTUqtqpt2ZIbB1r7JmBpDfvF
	 9VR9cxyAiHmIFvknpu4unhGW5EeTIgwOF3TIi7BIX8r2W5mk6qwZ2gABJf62cG+UEuOQD
	 XQFqFrXc+CKSFrIs+yTmQ33VlzrA2bEVHT7t8WhUr0qlRsGpdPZ+XS6SykWWHhu1d7Uw2
	 Adgu1LsWAnddE+R8VcPSLO7zHhOxJosx46ZBZBbcKy1kGORtiTQ3qIPUHXw18+pohZn9q
	 /q96vQS7lDOO/mQ0Cpebb8uEbzZJbwLRLjBHGrRtJ6Fec2DoDNMr1qcKNZoKF7OVWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fyjRotwFqLB1+oHAEh6G61xa3P/xu2qOFQh0d1hovbA=;
	b=WEtgqkNGxazHkwf9NS9O97fP69yDPsywKIgecOEmG8duFjSHN9CmPCRdRXOVohc8C+jA
	 fTj/Z7iRE6Z7c7FkM8CMFRHrhPUarb8LTfUv0HS5NqIZG5JJS/tHc9nIeHHMj+cJbrmEY
	 8tq+6US2qh1Kj2531WLc8E344jy4x8WEvwCqR85oqEel3APURjEefyvEvbYdJicvfJdLi
	 OSQOPucIdM6zx0WlwTOAcYQf/Z9CGoWWUezDZPph1UGMiOMG3kG+ieIdFGJXqv/1UnH0U
	 9tN9BnNS3AOFKqRPhAbY+EkqiqYiH023w4Ai9WrSA4aC1slBJ07WmScdFgfN7OpBY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Bq9o4ss0;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EE6606A32F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 22:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EE6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Bq9o4ss0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5363434c88.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 14:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681690; x=1797286490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fyjRotwFqLB1+oHAEh6G61xa3P/xu2qOFQh0d1hovbA=;
        b=Bq9o4ss0plZeo24ush58Yo5HBf+Al0HM12k59ef9ZqdIGVJMnD+7kuUIFs76wTIww7
         74GkKdhfwObogIZBKGYUAf1fLrTeLHJ9gYhKvdNLldl9ljqQNXG1BgMR4wWrSK2nYLgn
         3zQXVtTxgukiWXvpYWMilwSOjZ/C0FlGEHxG/23GTAXsc0PSgfmL7SVMhjyyEPZeECj0
         tAjCdvelEjo4CjXOtMzY7/8k9kfI7B4/2SFdn5qff1NDJIt+ansILW0sPt2Tokr9Vzkn
         9EODWBZIX80RXDl4zY9OxmIfQ26mSY9uFLajf7GpEUQq5cae9c6MsdWuKUlbWgXtgdP2
         pcXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681690; x=1797286490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fyjRotwFqLB1+oHAEh6G61xa3P/xu2qOFQh0d1hovbA=;
        b=o2AXcxBANUq+q2oL7a2xMOV8H99F2Vk4j7K0QSEk+338WftwcAG6K+BkjOdociromj
         49bkmINoT2maTO6w0Hzk2nB06S8fbF12UFm0Ss04yrzGCrRw4k5/75VzIxcvMDsvu9mN
         CQn3mDjmYQGotGb5p5VM4b04tlY1cMyWg1ym+vd6AR3O+VrDNdulfFGU4hmIEtYMrPaE
         ZK8tfeAB2sykdMbjwbw+RdsQ0EeJUhh7ZU59KZuEMhdtvRlZpY8FuCTvi9QNR58jIBzM
         bIIEYkqGm6WSuHkQG91bw/g4VSTsd40P5YQavNNjPztE183wMdMMP4eh9TRn6A/Rywja
         x7bQ==
X-Gm-Message-State: AB4q+uEY8UKIa1vUjXbfK6JE6iNqaOUkic36v7GZMQ9NisRD1GguzCNw
	LSDVwGlfDPWFki1YvzwDksZRTM9TZnMQqqiGhnnWeoKYrhHOOWOiOHsk3mT7Js+C1C1SDfO0Hds
	Xq745Qi8=
X-Gm-Gg: AZFdTZcRZZRghKDj+d1+J8scewzJTiOdFYhrxzsarD0gRtXL6c/WNouwfu6ijB5NnKk
	bPyKzdR1xBUR7qHGqPIHfdX/lc2UCW4nHWOpVjs+JOUZ8Vfcud72FAcwG2g4zDlN6tM5tsRmFXF
	JTlzOP5oF+yk8uF+7VSAMB7+Pm6LL9i5G+sdj4uVUhkvh1JqEaxLBFZOAvQpLzAz/ZaIYkG7C8M
	6cjZSc19/ZpnoWMx8lwGw0BBE5Zn7Pq2tUl3IiMr2kh6bhAQfuBOCBY60Lg2xAlUSrcKDsaWW6o
	s79CRN30JpK2r67Z+2E5dkhKd57duktvMkk8yRdK/rc6aAhvwn8AawQtHMx0KEWLoUX4N3rGJQe
	VVjlq6vzl1fzabIFfRBI+jYCRJyIsqUpa8aD0vNHPuzOQc3FkpCGeWwO2ekrtOQQR8LQKHeKCWn
	cYh+ULqXkGQrqJE00yohGn5BF0E78TN28pkR+Ly1eJ0u4XnZgjSNioqdXlj7g9Ou4RvIFDqYxhx
	vVnMYIfji7pU1/vch7opd9+4IvGEunkzZPgYeUywcHedxf7EZRjiBuwip4fGjWFYT/4UV3lSsMK
	2gLnq/ckfidQyIzwITYaaYrrC7YcaC2rCmKkytVYMFC0/Kq0xk0NFQm8jU4nulbLp2WSFg5ZxUf
	7SFxwCCRK0gl/I980KDykXAjJYHe0tAhci3g=
X-Received: by 2002:a05:693c:8311:b0:36a:1709:458 with SMTP id 5a478bee46e88-387521653b8mr11801800eec.27.1796681689997;
        Mon, 07 Dec 2026 14:14:49 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50235987eec.19.2026.12.07.14.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 2/5] io_uring: flush completions in a single pass for a lockless CQ
Date: Mon,  7 Dec 2026 15:13:08 -0700
Message-ID: <20261207221437.311540-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207221437.311540-1-axboe@kernel.dk>
References: <20261207221437.311540-1-axboe@kernel.dk>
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

__io_submit_flush_completions() walks the completion list three times:
once to drop the files, once to fill the CQEs, and once to free the
requests. The split exists so the free side stays outside the completion
lock, and so the files are gone by the time the CQEs are visible.

With a lockless CQ there is no lock, and nothing is visible before the
io_commit_cqring() at the end. Do the file put, CQE fill and free per
request in one pass over the list for that case, touching each request
once. A drain in progress needs the list intact after posting, so that
keeps using the generic path.

Factor the per request free out of io_free_batch_list() so both paths
share it.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 95 ++++++++++++++++++++++++++++++---------------
 1 file changed, 63 insertions(+), 32 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index cf9db2298063..ebbdbff38109 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1175,6 +1175,41 @@ static inline void io_req_put_rsrc_nodes(struct io_kiocb *req)
 		io_put_rsrc_node(ctx, req->buf_node);
 }
 
+static __always_inline void io_free_batch_req(struct io_ring_ctx *ctx,
+					      struct io_kiocb *req)
+	__must_hold(&ctx->uring_lock)
+{
+	if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
+		if (req->flags & REQ_F_REISSUE) {
+			io_req_clear_flags(req, REQ_F_REISSUE);
+			io_queue_iowq(req);
+			return;
+		}
+		if (req->flags & REQ_F_REFCOUNT) {
+			/* CQE posted, the last put only frees */
+			io_req_set_flags(req, REQ_F_CQE_SKIP);
+			if (!req_ref_put_and_test(req))
+				return;
+		}
+		if ((req->flags & REQ_F_POLLED) && req->apoll) {
+			struct async_poll *apoll = req->apoll;
+
+			if (apoll->double_poll)
+				kfree(apoll->double_poll);
+			io_cache_free(&ctx->apoll_cache, apoll);
+			io_req_clear_flags(req, REQ_F_POLLED);
+		}
+		if (req->flags & IO_REQ_LINK_FLAGS)
+			io_queue_next(req);
+		if (unlikely(req->flags & IO_REQ_CLEAN_FLAGS))
+			io_clean_op(req);
+	}
+	io_put_file(req);
+	io_req_put_rsrc_nodes(req);
+	io_put_task(req);
+	io_req_add_to_cache(req, ctx);
+}
+
 static void io_free_batch_list(struct io_ring_ctx *ctx,
 			       struct io_wq_work_node *node)
 	__must_hold(&ctx->uring_lock)
@@ -1183,39 +1218,8 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		struct io_kiocb *req = container_of(node, struct io_kiocb,
 						    comp_list);
 
-		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
-			if (req->flags & REQ_F_REISSUE) {
-				node = req->comp_list.next;
-				io_req_clear_flags(req, REQ_F_REISSUE);
-				io_queue_iowq(req);
-				continue;
-			}
-			if (req->flags & REQ_F_REFCOUNT) {
-				node = req->comp_list.next;
-				/* CQE posted, the last put only frees */
-				io_req_set_flags(req, REQ_F_CQE_SKIP);
-				if (!req_ref_put_and_test(req))
-					continue;
-			}
-			if ((req->flags & REQ_F_POLLED) && req->apoll) {
-				struct async_poll *apoll = req->apoll;
-
-				if (apoll->double_poll)
-					kfree(apoll->double_poll);
-				io_cache_free(&ctx->apoll_cache, apoll);
-				io_req_clear_flags(req, REQ_F_POLLED);
-			}
-			if (req->flags & IO_REQ_LINK_FLAGS)
-				io_queue_next(req);
-			if (unlikely(req->flags & IO_REQ_CLEAN_FLAGS))
-				io_clean_op(req);
-		}
-		io_put_file(req);
-		io_req_put_rsrc_nodes(req);
-		io_put_task(req);
-
 		node = req->comp_list.next;
-		io_req_add_to_cache(req, ctx);
+		io_free_batch_req(ctx, req);
 	} while (node);
 }
 
@@ -1247,6 +1251,33 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	struct io_wq_work_node *node;
 	bool drain_done = false;
 
+	/*
+	 * For a lockless CQ, nothing is visible before io_commit_cqring().
+	 * Hence the file put, CQE fill and free can be done per request in a
+	 * single pass. Drain needs the list intact after posting, leave that to
+	 * the generic path below.
+	 */
+	if ((ctx->int_flags & (IO_RING_F_LOCKLESS_CQ | IO_RING_F_DRAIN_ACTIVE)) ==
+	    IO_RING_F_LOCKLESS_CQ) {
+		node = state->compl_reqs.first;
+		INIT_WQ_LIST(&state->compl_reqs);
+		while (node) {
+			struct io_kiocb *req = container_of(node, struct io_kiocb,
+						    comp_list);
+
+			node = req->comp_list.next;
+			if (!io_req_shared(req))
+				io_req_put_file(req, true);
+			if (!(req->flags & (REQ_F_CQE_SKIP | REQ_F_REISSUE)) &&
+			    unlikely(!io_fill_cqe_req(ctx, req)))
+				io_cqe_overflow(ctx, &req->cqe, &req->big_cqe);
+			io_free_batch_req(ctx, req);
+		}
+		__io_cq_unlock_post(ctx);
+		state->cq_flush = false;
+		return;
+	}
+
 	/*
 	 * Drop the files before the CQEs are posted, so they're released by
 	 * the time the completions are visible. Not for requests that are
-- 
2.55.0

