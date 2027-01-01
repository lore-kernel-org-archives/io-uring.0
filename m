Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833860;
	b=lhocV9yZjBPOpO1J1fpJS9aGNWdTWwpmw5U3nwHDc1SitcyyNvZbM0WVoOZNDZA+9YDv
	 tFa5ZuLh8y5CGPB/k2Izgjb/VsVYsmDUy91JG/R14RGbkpUsNSj1FHqV09+H+N0CyyCVx
	 3OvpVCmzjJ9BwRNVXDaybIzb/CIrwtkNJd0SXCaAYE11IVQJ+bTNBU2id2mKDoLy7MtKH
	 DlNKH3g+dUONBIcz7/hCtIjliVsy4fHBm2Zqr3bQyRu1D7UroOqPXR8+hJ2eyN0Sn/roW
	 JKv9wH7Ej1ngfSDo/odBuWWfN1LdANOmwR2EHYlKapdSrBOsnHVpNmbHVF8l8Tb5lAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kE5epdnE4Bs/KeN/70aLqpTXQ51+h/pPURLynRq11jQ=;
	b=eZHzC8HfXUJ4vsxqNTubLH9ZwoO8NlXd7rLTxTKe1EZnCbY6WqrrFQmNIc/sP6H14r/I
	 uUR2AqvoF3IGFFNnnK36UmYnIFyNTvXsOx7+79o7agu7pnFidf3B76ugOnDioQ4zZIBaf
	 Ncp00ttroSketwjEYavrzGvAW0sRENMTTX2DkXHMBjmfwIft72jjioNP8dyq8iOGs/2Hw
	 5iHfsSXotdNj+ijRq/kKqrAdbUONSreuGqL4eM4oDceFjG1/A015hcou2G/8Kga7AOmFq
	 qLphrc6MRbU0tkcmTxU0ASJK7EoX7sgLXBZq+icEZ4/hO+TR5el35WQlHh6x/XQdq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=maonhIBk;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310BB606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310BB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=maonhIBk
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-716b58a4365so4765798eaf.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833859; x=1799438659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kE5epdnE4Bs/KeN/70aLqpTXQ51+h/pPURLynRq11jQ=;
        b=maonhIBkgd3UB5GRE3zYITmesi3XI1tm6hEB2kdu85Er+4e2CuSy6AzyJrX6nA8LD+
         OYXwnYigYFBaluWJzlLCobZkNfTmXSOmJgCtYnxFkOMlEf24Kw6XrQQB4aig++CgbEAP
         /GlN3HBCNu82lCzomraTzAy/WYZBXJ6eEjLWU9fd9A8SQ5BQhAe9RIJh3fw+qsj+ZqUq
         Uwp9k2HHO8MT0WzMZ7dM8wyLnl7/YqRsG0vRr0INRT0YWD8YIutywWSlakCRbISWwq5q
         BafBaOMHVmyK6aDDn3zLpyUNJou+Tgps8SgDTHKeNOWIYBoDH8G2NLl86Pjeg69sCVNv
         O2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833859; x=1799438659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kE5epdnE4Bs/KeN/70aLqpTXQ51+h/pPURLynRq11jQ=;
        b=UQG6zLdrYlxq4KPJhPTHgLuM/EZgqOWhJHCbBFOwJFceKONGJcJNhaQx3A3OUZMTn8
         +sLDDu2fTvR6oRAafA+HGpf+BW66wEdR62oP+0R6nXyZUMmBXFp9PzLnjIME7sazvo/A
         1L0jczh3udQmDBrG32/w5x6AV8ByTXvBmIP7s5Sbl5UXZFCq7A5EFlgFQ+Nj0ai45rex
         34V3s/x+Zp3XQ8rLMYSL0JvSQGstH0MdOHxYcF1d/WdJbH3fAoBfQ43nJpSCyZTttklO
         hHlXQkwDftlHwb03xs3e6UrsIqjRUt0zVXOtGR6dfxc0ndTPNbQbykN/SGHqUbpgjuuo
         tPMQ==
X-Gm-Message-State: AB4q+uHi5TSzzgpxWl14zCAfznTTXcA3PkGJu56hfHga8yR5oTUt9cj1
	wZa9OCezPKUcg+tx9g5LnAyfHgrxsM5dL1a1vT5gYHz8sl9oYKj71ksdYDFuIfJjrKM=
X-Gm-Gg: AZFdTZeEYMtfv0DhoftVJri02jsqm8+/a0EdehSflEcP+khEFYAb/Bwjrq5G0S0OY3V
	QBi0V8e3qbMgrlWprl7X44RVCVMxPmdUvde/1KqUEy1D3cLmBU7ZhcTIbBsrToxNOfCVZUjV8U5
	JHShy6wlgUIPwW3TOY+/fUDYx8y1fsjDgtgdClNWntei+UDhRp28ISG4NhA0XEfHU41GQP4/Yfw
	P1LI0T4DUXnO0LY2uzisaAmT2yRq6gGTZDh8nz2Is+pEJPcW25rg5CiYDxCYH/G5S6nshT2xXJl
	+/6uxjnJh7CLvkpd75AAZx6XvJHgj3pHLi7UexQ1H2LsqUmqLq3oLszBAnYnAS6LhyRzB5LlS0k
	DBgn45xOAjuGqVi8amvvkWSDJ8QQZ6nnNg5WCQlSzmT0RL0b16vGAdIOr+GGNcejAxtNg/TBmgo
	oxGhPJPrYEfoCo8WQY3x863vTeHfEWzBky6+z4/jvYEPy/YA38iqAuuS85VE0VBtB8vpK5EZ4l1
	wWzkyOSJuJVP6WL6U38UTguSuapzW4uklvC5EYjhAa14Mw011Zjbv6NZjd/5SC0xSXj/TZvhQJG
	ICrn+DFl61He8t+lGsGOR89dGLDImGZMeMznOKJLKQNVHGtR5rFUOpMbSqkYc0H24LSNfNdxRnV
	IkK8WeFGiX5kKt3z9ghVSM662luerQ0HUAHWNXO/eR0BcpN6Mau3OGtPMHQ==
X-Received: by 2002:a05:6820:a182:b0:72d:4107:ca7d with SMTP id 006d021491bc7-73ac696146cmr24243331eaf.53.1798833859135;
        Fri, 01 Jan 2027 12:04:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 04/18] io_uring: retry running local task_work when a push gets in the way
Date: Fri,  1 Jan 2027 20:03:56 +0000
Message-ID: <20270101200410.2880912-5-axboe@kernel.dk>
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

From: Matyas Hurtik <matyas.hurtik@cdn77.com>

Commit 604734cca858ff80f29e3593552b727f140c5060 upstream.

mpscq_pop() returns NULL on an empty queue, and also when a push takes
the tail while the last node is being detached. A run of local task_work
stops popping on that NULL. If it has already run as many entries as it
was asked to wait for, which may be none, it returns with the rest queued:

  submitter                           producer
  // work list: A; eventfd read
  io_uring_enter()  // GETEVENTS, min_complete 0
    mpscq_pop()  // head == A
      READ_ONCE(head->next)  // NULL
                                      io_req_local_work_add(B)
                                        xchg(&q->tail, B)  // A
                                        WRITE_ONCE(A->next, B)
                                        // list not empty: no signal
      try_cmpxchg(&q->tail, &head, &q->stub)  // fails; pop returns NULL
    // nothing ran: no CQE, no eventfd signal
  epoll_wait()  // on the eventfd

On a DEFER_TASKRUN ring, a producer signals the eventfd and wakes
ring pollers only when it adds to an empty queue. A task waiting for
either before calling io_uring_enter() can sleep with work queued.

Check whether the list is empty and retry the pop if it is not, as the
other two mpscq_pop() callers do. Remove the now redundant outer
cond_resched().

Backports need commit 68a95c396889 ("io_uring/mpscq: disable preemption
while pushing").

Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Closes: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
Link: https://patch.msgid.link/31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/tw.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index 0b5066f97224..b92ff6141a2a 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -329,8 +329,13 @@ static int __io_run_local_work_loop(struct io_ring_ctx *ctx,
 		struct llist_node *node = mpscq_pop(&ctx->work_list, &ctx->work_head);
 		struct io_kiocb *req;
 
-		if (!node)
-			break;
+		if (!node) {
+			if (mpscq_empty(&ctx->work_list))
+				break;
+			/* A concurrent push can make a nonempty queue look empty. */
+			cond_resched();
+			continue;
+		}
 		req = container_of(node, struct io_kiocb, io_task_work.node);
 		INDIRECT_CALL_2(req->io_task_work.func,
 				io_poll_task_func, io_req_rw_complete,
@@ -352,14 +357,6 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	if (ctx->flags & IORING_SETUP_TASKRUN_FLAG)
 		atomic_andnot(IORING_SQ_TASKRUN, &ctx->rings->sq_flags);
 again:
-	/*
-	 * If the last loop made no progress while work is still pending,
-	 * a producer has published a node but hasn't linked it into the
-	 * queue yet (see mpscq_pop()). Give it a chance to finish rather
-	 * than spinning on the queue.
-	 */
-	if (unlikely(loops && !ret))
-		cond_resched();
 	tw.cancel = io_should_terminate_tw(ctx);
 	min_events -= ret;
 	ret = __io_run_local_work_loop(ctx, tw, max_events);
-- 
2.55.0

