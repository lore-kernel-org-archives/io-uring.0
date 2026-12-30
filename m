Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590100;
	b=UlBJoXhbS7mfcgXR1wXcr5+OD5FMTyFAiJHvjjZOR7t5q81KpF30kVWNEfBbiItbdFCs
	 QjUN1ucU1zZCLHyKjflgLMIGKShUQj8wghHUSEGkXd+FfSvuAqtRm81j6zBTP+XmKMgdG
	 GEPWmVZ7VsTj46TkNNFWfM5X26jb09gNso5LZ2yGByoLj4D09rwwcOIuhZcYkyyLilh54
	 lWT1lVCr7tikqLhBQgyBhMvKA4OsVgaeu05Xe/ji62YvZOvemdR0RqPsLTWrTRaq6Evc+
	 pHgtsjRU+U/q99oPUs3jJpGQxCF08WVFZ4t7maVfxq4VSyioy7eFFPFik9Nv/5X3xcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590100;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9duWhQyXB6rvKU+O3a9AMxGyNaJmarYNxRmTo/8upLg=;
	b=BlhGL5ICF+664PMCZcuSVbaQ5dmyqQ6eYkFdY2VEDg6OlPxHFTaDIgrmHFbfhpNnKPPx
	 6oBLtfSPYjXUhB9UN26IDHoCnCRMFDDT1f7vrr6hK8ukjARp6VIj50eFL2UotZNPQH13d
	 A7nOPxZv8iQiBGuf7S+5gj/wQbZcqJsYUFAvEtM9xoHJA0P+IVJizKJ9rLSe92C0EIowd
	 cY8BD/1niNJu2KT8F2YP+90j76OwceSDFy108lA/oZq6dT08LbNZKhTJ2cOasCbV0dgm1
	 2mUf1jaJDj550fKGm2vl7SBhlU4GTrfvgy9PdcDFl5EOq5TefVWfKQAbFoFXeasaOHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=kUVYg4WS;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06419606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 00:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06419606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=kUVYg4WS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798590097; x=1798849297;
	bh=9duWhQyXB6rvKU+O3a9AMxGyNaJmarYNxRmTo/8upLg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=kUVYg4WSmR8ENXAlNOkq3MTii3NWEaMiDEJsmLrIZCMdWJXIrHEcxZEzJz5ers7Rc
	 FUsj+JxnRm/QOXrMbl9lzJ0yOXnAdyAckI+hTyX5jEy+BtRXvrq+2Nz0yEwS+MLgfy
	 E+SHZmblEczOxVemPCpUhL1Y7bnIzKCHx8RLMwaWK0C2kzF7d/9JtlYpYuOIIkkSFp
	 ft62xJfUP+A04Gg1hIHb4faiNZZwQNlB7oQWUxn8kfD4I7J8eomaRoJM2d+mlqREbk
	 ghA/LazV5W9Dj9tGLjePul48v6ZMtfHdl9H0eOs/y/k5jqdUIfpK+pIecRV7zO23MF
	 G7GyJ++lJ4J4w==
Date: Wed, 30 Dec 2026 00:21:34 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: [PATCH 2/2] io_uring: start a linked timeout when its request is queued for io-wq
Message-ID: <20261230002112.556973-3-arsenova@a7snv.com>
In-Reply-To: <20261230002112.556973-1-arsenova@a7snv.com>
References: <20261230002112.556973-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: c07b1e0d9c3af1871d9f08024407f2696672473f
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

A request may have to wait for an io-wq worker, but its linked timeout
isn't started before a worker gets to it. If that never happens, then the
request never times out:

  IORING_REGISTER_IOWQ_MAX_WORKERS, one worker
  A: SPLICE from an empty pipe, the worker blocks in it
  B: SPLICE from another empty pipe -> LINK_TIMEOUT, 100 ms

Neither B nor the timeout completes. It's the same without a limit, if A
and B are buffered IOSQE_ASYNC writes to the same file, and A is stuck.
These run one after the other.

io_queue_iowq() used to start the timeout, until the commit below removed
that. Start it there again, once the request is queued.

A worker also queues the next request of a link, if it has something else
to do first, like another write to the same file. That has never started
the timeout, do it there as well. What's left for io_wq_submit_work() is
the next request of a link that the worker goes on with itself.

This doesn't help if a worker has taken both writes from the queue at
once. Then B is only marked as canceled, and completes when it's its turn.
It's the same with IORING_OP_ASYNC_CANCEL.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/io-uring/G_fvuCd1pycFa9BlcsKOxMcWxOYdYixJi4-g=
kNxJELjIgOEJPkSqA0lUCOIbh9u3z4wilkCLoZa4koQFKNCwAWN-_Y5xPcgjf4TvGXLCgSw=3D@=
a7snv.com/
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/io-wq.c    |  2 +-
 io_uring/io_uring.c | 21 ++++++++++++++++++++-
 io_uring/io_uring.h |  1 +
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9c6167e0484f..987213ca99cd 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -682,7 +682,7 @@ static void io_worker_handle_work(struct io_wq_acct *ac=
ct,
 =09=09=09}
 =09=09=09io_assign_current_work(worker, work);
 =09=09=09if (linked)
-=09=09=09=09io_wq_enqueue(wq, linked);
+=09=09=09=09io_wq_queue_work(wq, linked);
 =09=09=09/*
 =09=09=09 * Not before the link is current or pending work again.
 =09=09=09 * This may be the last time that a task is woken up
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 660816b65082..587ada06067c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -435,6 +435,25 @@ static void io_req_queue_iowq_tw(struct io_tw_req tw_r=
eq, io_tw_token_t tw)
 =09=09io_queue_iowq(req);
 }
=20
+/*
+ * Queue the work, and start its linked timeout, as it may take any time u=
ntil
+ * a worker gets to the work. Not the other way round: the timeout may fir=
e
+ * right away, and has to find the work then.
+ */
+void io_wq_queue_work(struct io_wq *wq, struct io_wq_work *work)
+{
+=09struct io_kiocb *req =3D container_of(work, struct io_kiocb, work);
+=09struct io_kiocb *link =3D NULL;
+
+=09if (req->flags & REQ_F_ARM_LTIMEOUT)
+=09=09link =3D __io_prep_linked_timeout(req);
+
+=09io_wq_enqueue(wq, work);
+=09/* the request may be gone, but the timeout isn't before this */
+=09if (link)
+=09=09io_queue_linked_timeout(link);
+}
+
 void io_queue_iowq(struct io_kiocb *req)
 {
 =09struct io_uring_task *tctx =3D req->tctx;
@@ -480,7 +499,7 @@ void io_queue_iowq(struct io_kiocb *req)
 =09=09atomic_or(IO_WQ_WORK_CANCEL, &req->work.flags);
=20
 =09trace_io_uring_queue_async_work(req, io_wq_is_hashed(&req->work));
-=09io_wq_enqueue(tctx->io_wq, &req->work);
+=09io_wq_queue_work(tctx->io_wq, &req->work);
 =09return;
 cancel:
 =09io_req_task_queue_fail(req, -ECANCELED);
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 2e8c356346f7..0a7553c22785 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -210,6 +210,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx);
 bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked);
 void io_wq_free_work(struct io_wq_work *work);
 void io_wq_submit_work(struct io_wq_work *work);
+void io_wq_queue_work(struct io_wq *wq, struct io_wq_work *work);
=20
 void io_free_req(struct io_kiocb *req);
 void io_queue_next(struct io_kiocb *req);
--=20
2.98.0


