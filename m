Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833897;
	b=KKMq3Z0j5smnH37y89mqOJbglauehvM4sxD+DV+RcPwJ6hL16KD+eDHq2A+o916hDL3k
	 /2ZoE5WiH2OV06Xqeq/DVTCRA/IhFVxqWtGsdRrLXOC2gDvcFZv0df/tO2gxk9LQdmzKv
	 aBKrwOIpxRZsTjv5kDROGJI1qQ9x33D2nVZPMKOv+Od9gZ3miekWsckVudqEf03BVNsvL
	 6q2/lUiLdVkwk5F1X8WxzvMsYnCZd4bgQyVeIde49mjhC5FCoPJ8c/0aNDJvNJjlDPMZW
	 0NfXkw5VH/3e5itXCCy/93EP19QhGmiTWt6/e9D+b7+yF3s8tj/kGHFSzc+TAhNsumQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UHBRzpuJiVglOZerpASlBmw5WXbuZBP2G3vmoxcxRDA=;
	b=m+vCR34x2QbL4wbyCGzipIKKO0xJ9GP44ackZU4qo57XsDkd4C9WwGwYtSIND2+YyH7R
	 eOHlvp/WzQ3gifU10TJsCNF2FboO3b01VZuca8QOtUdSXlnYc2Dcln35wpq4a9vVuDFm9
	 jiGY1HTY/7/gYAn/wSLAmrwZ5AFWFNGSyBnKDfY6JycE+R/KQfWFh1sLOvmt6YEyJUI8H
	 xVMDEfbudZ2G4+Wh8xYtLBI+i0D2uwY33IFVIO5kkuThey16OkkJ0XvHy3+BLpzc9WfuO
	 6er6mjaN6yXkFJLMm0/XVIO4l/o4WvCVWTotFn173DGjhv67nTDEheoAwCpG9sJzLqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wkssf9dP;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7B3606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wkssf9dP
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-5863053fbfdso5446343b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833896; x=1799438696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHBRzpuJiVglOZerpASlBmw5WXbuZBP2G3vmoxcxRDA=;
        b=Wkssf9dPwNcyRQURe9nVLpFbgbADNo21znLJoXX/H0tiicmRbAognrcOU8RYekRfCa
         pc2dWAzmDq6yxd6nvFRP6gL4dO9lNXRqYH7TTrGt05UN4nhigG0yKZ+oDsAKm3tJCfXJ
         CFmznU87zHG3q24sJc2G+swREuvTEefZy4Gzwbz3E/f1uXtreEcdRy2XQBVl91eukkIu
         Z8VinhL3ejHooKToZ5M45WL/IamzjQii9Z8ginXSwv32vQyNToNoy+vyNLEt5zMWll9c
         NUnHERbKg3LdMWWB69z6WBXT1edj6n72d+dxf3Tk30O16+SlfphyuQKUIyCDXU2S6X7d
         Ab9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833896; x=1799438696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHBRzpuJiVglOZerpASlBmw5WXbuZBP2G3vmoxcxRDA=;
        b=gd+ppQnWTuDP3IbOe2MOQmDreyVJXb/WTEI46o0iGJHfJ0iJrEIn88yFPJqhFB5SSC
         scjJttofDgXkE7JRYXECRagnQ2ev6VXIYjQ08M0C2Wde3s1y+FuIpGXBgSAjKMsNUytP
         x3ByKKCryhej5JnVyq4bUqnfV7CqSGlMu/MBTnO5SGe+k0F+JtIjoTDZJ1nHRih9fh8t
         g8Z1N4knbhDvpu9FxhIXE9Xj07RObh/wwLlbc6mlDXrwCSqGjFbTV83uF6sH2Gtv22Th
         09b7g7e9oDKwsVkt2k0VClRbq7JSLbtRSv7DICbbOk5fso8AaI9kTh3BAldiGRPcvYp9
         u7jA==
X-Gm-Message-State: AB4q+uHPyrwocEULZ0qLXKFcjGhT31xckCWiuDVXCF4R7y4wXX61VNZK
	Jc4W2agDzLAsgKY0c1Tsjgr6GK7z9OgstTrtplm6GGwgW/oXjM92he2PXVFZ5g+hWcY=
X-Gm-Gg: AZFdTZeNkW0LaB/rK4GnUYDEF5NZSGMKm5b5l3JvF44U9XbEw4MSfC8u9QHolkZMRVF
	rSr6nYzFtRexH9zVuCrSWSuPImXz3kWhA/hnDfC6oCKuPWZ0WJHnp0RywdHj4pPkQerxuwmnvw0
	DZzxXmt6fAI0HMqNK/VEvUadR8SK/SbmLxv5FK7Ukf6wqsYgJOHNSn6rIVN0RJLXEDfo4Y9FyWD
	wLdPnUfsqS9votwMYdWfLow9pzb+mYd4zQsB0bCrnGemjHzu59oa3Uzn+8G1kJ+NuBYkKXd1dJX
	ZQtymO5eQvEAW71YgHR00olCLjev6m90paouvKhH0HZQdMA5rI1q1K0Aberibr4KWcl3KbRiB3A
	8rr3RoOReDbttSEAKeRZdsvDQHxzx7BLjxRYn7ycLt5YG5atx0Ap2BZpvlZdHUQ7ldCFuL68FHI
	x8g2+P4hybd489jQkCxvlaiRuKUy4Hw8niYMHFWbbMh4zqeDG24J3VlqqYZjDvmNzC0q36KN9H+
	e60pneHT4U9v8eCIMKEjKas55c4WvKQQcqM9IZBmxMppT6w/hB/c2ywlkf/mQnQ2kffNit2jdAV
	4jh50zJCtLhW4h8wFY7+UqGU9xIt4dWj5/bYbnWvH7pAnkKiecwm1JWgHD6WyEUN5DmRlsWjLAr
	/W1eK5lZ8/OvYwpI41Tx5ZjK1HsmHN8ChV4lzhASWicyTm9mWdi1Ybjrepg==
X-Received: by 2002:a05:6808:c232:b0:53a:9d3c:caad with SMTP id 5614622812f47-5899cdb9638mr30421772b6e.25.1798833895742;
        Fri, 01 Jan 2027 12:04:55 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 04/21] io_uring: retry running local task_work when a push gets in the way
Date: Fri,  1 Jan 2027 20:04:29 +0000
Message-ID: <20270101200446.2885154-5-axboe@kernel.dk>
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
index 41b3b9422d41..a0a8eeca0220 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -330,8 +330,13 @@ static int __io_run_local_work_loop(struct io_ring_ctx *ctx,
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
@@ -353,14 +358,6 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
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

