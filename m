Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254974;
	b=y48BweHyztrl+MIHhi4vfLIq9JUyYJYy8Sq3fK+K9QkduYCOIUEgNJeIveLSTsLdHIeu
	 ESRli8X9NVrjvvfHAO4JloKzg6mPxS/JOzifZYcsSWn5nscGHh3snudIBVL6NRYvZf6VS
	 qN3+T/0m2l/OK0AbG5A0E6Mwf9yw9VyUT6E40gH8lDYu0WZITWGFx6fE9VZrsgL2f0ATH
	 jhDMyK3NAhowjHn4+7xG0SJwunRulY/rFb3YGHSddsqTYzrFJCIRVy2uPnxCgrrwvlCj/
	 osVA5LRFoeb0cdu4ZRrcz16xHTAmeAIcHeh1498GWvpKSq90qur1HgBoJqz0jByi9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SnT9k4VrCo/o87HswaVzDHsl01ubFtuSDO3LHopukMc=;
	b=2P7RhHTtful7aj0LboYgkAeosAqOs6ediAzGbYpfj7XSgCZfQsazJI3JebbHfUexrcEK
	 S0Ax+Pi4Ltoef/Q2tfJpemui82iJLmhUg+ohjJmLgKF7u6FvJAKTPcXXpjLb7Qs9/aK9n
	 GPuV6YDdvqJVT3onfdqYsb9kKHOOAsC/0hW98frYxT0KSVZk1x5Y+u9KVuXfRYZkMwRbV
	 6MPdgFu1Q/y5kWt/Y+FoSoMg0BQ/1wOSfRePwX8lYgJsGX0wtc6/j+nJwNMOiA9momVJW
	 UEwr8MRQiStmsoZmgynxAF1Mf0CjwmKWTD5fVeiDgtbKnDNaPSNaj779HgR1xuCnIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AKYYsyje;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDFA606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AKYYsyje
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-864d8135184so2275114a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254973; x=1798859773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnT9k4VrCo/o87HswaVzDHsl01ubFtuSDO3LHopukMc=;
        b=AKYYsyjen8QqXnpPGZowMRT4Bvm7mlCwbdRQafYxMcrZA4jym3q+4yu6dGHB2wvgWA
         ht3dTtH0GrPtVf3fyRdlY+zUykrW8eL7zw0IsHr5+JT17FCe0tblPnEdsuUKWauNK0DC
         6c+i7oL9RrF3VhwP0DMGGrPR1pIAHSlx/x9irpkK3E47/CHZzrYlvWcExFOOCh5E0fWl
         m6LysrDivHgJ5c6x8GOL0SSggEaMUMZ7aKuKqL6fkUK9jffB15NZMtcCQb3i46yp2JCU
         3EbOQ+Z+kSmQO6ifpahQP4U+qN9/l/Ef6okvhCfxAlMfpp9zoO9A3ds3BPIwpGRcE33F
         7hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254973; x=1798859773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SnT9k4VrCo/o87HswaVzDHsl01ubFtuSDO3LHopukMc=;
        b=juBuzKTG5vQTUARQjlYFtpNy3J1aAh3xSv0zIOL1PqOhx6bg+dMSuadwPJUIopV4il
         QdiFyoSgUcJfF1XMklXRxhJmBWVJJyGIQShmVQdD9yca5DcccyE8YcAZQxRDgCS/9gf9
         pYaC3xQAjsXb1OL99h8zEf690VRpb3RCQK4qd+SoVhfrYGvUnws5+vTiuOzixpAZAhy/
         K3vOJsq/ElFMUJr4Cg+gRUDwXHI/s3Z4bTMx/lNGNcMD1Tf8jTwMZOZ2JXVcVa3fNcYM
         qtJ6NbWiMJkfEKf19JlmaPXe6Vus1LNTQI179ikzXsLz2tgvP4b5e+mfHmxFRnyOtDU1
         NIcA==
X-Gm-Message-State: AB4q+uEZB/CWlUohCMeKvOPdPHQdFpZ/5i9fr3KtUcnbtNClIGvItcAO
	tfjnNLSjC0JFZ0TlJ2snjGUky4tFwTll4GP8nGXnVU15zZyW9TDUryZ8skPTAzl6Hgw=
X-Gm-Gg: AZFdTZdF19nk7hN5UKhCbnDb+fzLwckcU1YxRuU+o+pGii+KMUWN7HSvVVWnI9adnIR
	7PIlyojgjr0uRBELaYCo+aTRcyJ5INrrajwSDvAVpaRbWSAu5IdwWhJ9EpvF1r20KpnApETw07T
	EKWhIl2WXPsDSoHvGYAAa3tQlnOz6uNP8SRR0yUjtJIHQQuUNEdm5qnggzx+umwG5gddk7e8r+i
	TvJa1FSTOdks2fAfIMZ0MPOH0EiiTD4B7JSUlp2xorDMXIREPHoVHwRwASeR0N2au7gPOGXNf8X
	y0Xb79f7dhzOo1OqyDsaJyqtYPlOLtp+AoTrkI9mioohnVOUXXITnwenEUnn3IMCPXpIlpSMin0
	6xPB71jtfQvpbVNrk1J64CesYfJx7se2AF1UOb4uFKvsN1alU0MkFefhKFLty6LnayZklHypnPG
	ZvFUcj/mkbCOBI+GtrY0e7OUi+BZBZXP6TukpYwWdiUqCqu6/QnFbSmcfd9EA3mBL2VAzHEgFko
	NXSg2kH7JOd0MRO3Jn8kDiMLsCkalRiWpcbJ+alz12Nm97+Nf8KmLER6KLiHB3zN1wFOlTp2vVL
	q/bWhfPuGeHbXB0c6ebzk1404317qygBFCYU0C00LmuVHkFVnEvP2K801mpmuAapi30tFcQ7uqh
	wufqLMBh5SUt7lKofewDI8K9U8fojfXgACZL0Msw1fvlnHwB8R+1Cd8R7hxG7Jl8MXuGrzFnai2
	SewQM=
X-Received: by 2002:a05:6830:4391:b0:866:879f:f6e2 with SMTP id 46e09a7af769-866879ffc0emr10942124a34.5.1798254973279;
        Fri, 25 Dec 2026 19:16:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 01/13] io_uring: avoid normal tw intermediate fallback
Date: Sat, 26 Dec 2026 03:15:57 +0000
Message-ID: <20261226031609.3146085-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit af0a2ffef0e6d23412dd55df29f5caef8f3583f2 upstream.

When a DEFER_TASKRUN io_uring is terminating it requeues deferred task
work items as normal tw, which can further fallback to kthread
execution. Avoid this extra step and always push them to the fallback
kthread.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/d1cd472cec2230c66bd1c8d412a5833f0af75384.1730772720.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 21 ++++++++++-----------
 io_uring/io_uring.h |  2 +-
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c27b0b3c4e7c..c47cf938682e 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1108,9 +1108,8 @@ static inline struct llist_node *io_llist_xchg(struct llist_head *head,
 	return xchg(&head->first, new);
 }
 
-static __cold void io_fallback_tw(struct io_uring_task *tctx, bool sync)
+static __cold void __io_fallback_tw(struct llist_node *node, bool sync)
 {
-	struct llist_node *node = llist_del_all(&tctx->task_list);
 	struct io_ring_ctx *last_ctx = NULL;
 	struct io_kiocb *req;
 
@@ -1137,6 +1136,13 @@ static __cold void io_fallback_tw(struct io_uring_task *tctx, bool sync)
 	}
 }
 
+static void io_fallback_tw(struct io_uring_task *tctx, bool sync)
+{
+	struct llist_node *node = llist_del_all(&tctx->task_list);
+
+	__io_fallback_tw(node, sync);
+}
+
 struct llist_node *tctx_task_work_run(struct io_uring_task *tctx,
 				      unsigned int max_entries,
 				      unsigned int *count)
@@ -1318,16 +1324,9 @@ void io_req_task_work_add_remote(struct io_kiocb *req, struct io_ring_ctx *ctx,
 
 static void __cold io_move_task_work_from_local(struct io_ring_ctx *ctx)
 {
-	struct llist_node *node;
+	struct llist_node *node = llist_del_all(&ctx->work_llist);
 
-	node = llist_del_all(&ctx->work_llist);
-	while (node) {
-		struct io_kiocb *req = container_of(node, struct io_kiocb,
-						    io_task_work.node);
-
-		node = node->next;
-		io_req_normal_work_add(req);
-	}
+	__io_fallback_tw(node, false);
 }
 
 static bool io_run_local_work_continue(struct io_ring_ctx *ctx, int events,
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 1cdfc5725e01..730e32b06b6c 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -132,7 +132,7 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 		 * Not from an SQE, as those cannot be submitted, but via
 		 * updating tagged resources.
 		 */
-		if (ctx->submitter_task->flags & PF_EXITING)
+		if (percpu_ref_is_dying(&ctx->refs))
 			lockdep_assert(current_work());
 		else
 			lockdep_assert(current == ctx->submitter_task);
-- 
2.55.0

