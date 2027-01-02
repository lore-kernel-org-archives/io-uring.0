Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911494;
	b=vBcTD12tB3vsogheprYYK9rYjji4eeuqgJLsmUigjXu2Kq9g/0oCr1V63bvbZBiwDv0r
	 CckpcM500CwGwBKrXTCalGtBp29fcaCkqNg8pr2TJ++X9QKflWPBpLDHpwFZNtsxrr7OU
	 fHPljosAQ0ROM0mLBxKPfbdNpbBgGxYSgKhkgZXv2iS4ITus3A9nmo7vx9FIOll9yO9iW
	 Yc3giJrGiS2A3T1SXddFgO98jCW7Wuc1G8klNldbPFcYMM+l89F5mzMMVCtPXbUhdE/Ru
	 N7rst70mb4D8TPJNJN/2FEtzlchQsmx9l3TY6BvbHzb4lndgfQgHI3lTUwnytzS+dWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911494;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7XkNyZyTdZttIdfcbwQmd9rpGdfhG6d/AwC6htRires=;
	b=Z4r55KQ16mC+hPOg8fNhagA4gRJ3QBWl5253O8nXcU4kVEDBkPzQsGJrUlIC5NihBuOG
	 yNzt8eXb9SwPMgSKobCEvfoQf9BpnD8Iu8vqHOq/eQkDtoSeZE0zfR/0t0cAT4gIEkCU0
	 Ut5pXx9IDRxdwYd7MWCAY+2noDoMSBfHezLiqU0f6uJllRqKvtFcKUygkn+n1ACGVXUwP
	 t0s0A9ccq6Akn3yL/ciryyXN2iFsntk3snNUJZ2hXB2aCeE7yDBadETAxF8XA0RfvAJIw
	 QnYg36oS/+tjK1Ap9zRQpPP16GQDwrZo43SPEl5b1sV+J4gG/tq/RC8zq+ala3JtOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=nFJ2l8el;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A48C606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 17:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A48C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=nFJ2l8el
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798911491; x=1799170691;
	bh=7XkNyZyTdZttIdfcbwQmd9rpGdfhG6d/AwC6htRires=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nFJ2l8elx53+m3mhtPdxwd08tzp+fCrlveQLVY9b9Y0lVUWARsxn4O5sXzFaONdjE
	 2aaquxoH/vSryObQbqA0rPHdPnO2w0tLvSORHDGet0pBXaBcdxdhgwUdii5UR4k5yS
	 oBebZbcvLoE5n+BVyF30ScKhDHTBRamELj1ak0NK1xXrg7SKEUL3zeYEYNwbbSvo8T
	 FNYVDGbNwUHAUXaHRENILy+fw6keCrCPApMyZyAzAz4FhyTcbmeWlknbnX7IAbPMsI
	 zFHKXm7T1aNneLuznAvZyZPQQR6nwefPGlouE1+67ZCvi5vImGNmflJYEW50DfrsDP
	 gpMHGpkyv9qcA==
Date: Sat, 02 Jan 2027 17:38:05 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: [PATCH v2 2/2] io_uring: start the linked timeout when work is enqueued to io-wq
Message-ID: <20270102173739.852799-3-arsenova@a7snv.com>
In-Reply-To: <20270102173739.852799-1-arsenova@a7snv.com>
References: <20270102173739.852799-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 0ca8e9f1848c6c06f0c252a4e351b39e1ca87952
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

Commit 2604d657a316 ("io_uring: start a linked timeout before the first
attempt in io-wq") made a worker start the linked timeout first, then
execute the request. But when there is no free worker, the request is
still queued, so the linked timeout doesn't start.

For example, there is only one worker, occupied by request A. The next
request B has a linked timeout. B and its timeout get stuck until A
finishes. It's the same with buffered writes to the same file, since only
one write can be performed at a time.

In v6.14, io_queue_iowq() put the request into the queue, then started
the linked timeout. Commit b53e523261bf ("io_uring: always arm linked
timeouts prior to issue") moved the code that starts linked timeouts to
one place, and io_queue_iowq() no longer starts them. When a worker
finishes a request, it may put the next request in the chain in the
queue. That never started the linked timeout either.

Work is enqueued in two places. It's easy to miss that both have to start
the linked timeout. So do it in one function, io_wq_enqueue(): prepare the
linked timeout, enqueue the work, and finally start the timeout. The
original io_wq_enqueue() is renamed to __io_wq_enqueue().

Time spent in the queue now counts towards the timeout. Requests without a
linked timeout only incur one extra flag check.

One case remains uncovered: a worker can pick up buffered writes A and B
to the same file at once. While A is running, both a linked timeout and an
explicit cancellation can only mark B for cancellation, so B is not
canceled until A finishes.

In my tests, with a timeout of 100 ms, for all three cases (one worker,
the same file, and work enqueued by a worker):

  without the patch: neither B nor the timeout has completed after 1000 ms
  with the patch:    timeout -ETIME, B -ECANCELED, both after about 100 ms

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/io-uring/G_fvuCd1pycFa9BlcsKOxMcWxOYdYixJi4-g=
kNxJELjIgOEJPkSqA0lUCOIbh9u3z4wilkCLoZa4koQFKNCwAWN-_Y5xPcgjf4TvGXLCgSw=3D@=
a7snv.com/
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/io-wq.c    |  6 +++---
 io_uring/io-wq.h    |  2 +-
 io_uring/io_uring.c | 19 +++++++++++++++++++
 io_uring/io_uring.h |  1 +
 4 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9c6167e0484f..093259e7dbff 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -710,7 +710,7 @@ static void io_worker_handle_work(struct io_wq_acct *ac=
ct,
=20
 /*
  * The worker has decided to exit, and has given up its ->nr_workers slot =
and
- * its place on the free list. io_wq_enqueue() may have picked it from tha=
t
+ * its place on the free list. __io_wq_enqueue() may have picked it from t=
hat
  * list, or seen it running, after it last looked at the work list. Leave
  * ->nr_running as well and check again. Returns false if the worker has t=
o
  * stay.
@@ -821,7 +821,7 @@ static int io_wq_worker(void *data)
 =09=09if (io_run_task_work())
 =09=09=09continue;
 =09=09/*
-=09=09 * io_wq_enqueue() leaves new work to us for as long as we are
+=09=09 * __io_wq_enqueue() leaves new work to us for as long as we are
 =09=09 * accounted as running. Get out of ->nr_running before taking
 =09=09 * the last look at the work list, rather than when scheduling
 =09=09 * out. No need to ask for another worker then, we can do it.
@@ -1140,7 +1140,7 @@ static bool io_wq_work_match_item(struct io_wq_work *=
work, void *data)
 =09return work =3D=3D data;
 }
=20
-void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work)
+void __io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work)
 {
 =09unsigned int work_flags =3D atomic_read(&work->flags);
 =09struct io_wq_acct *acct =3D io_work_get_acct(wq, work_flags);
diff --git a/io_uring/io-wq.h b/io_uring/io-wq.h
index 4103c6b46565..e4504ebc90fb 100644
--- a/io_uring/io-wq.h
+++ b/io_uring/io-wq.h
@@ -45,7 +45,7 @@ void io_wq_exit_workers(struct io_wq *wq);
 void io_wq_put_and_exit(struct io_wq *wq);
 void io_wq_set_exit_on_idle(struct io_wq *wq, bool enable);
=20
-void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work);
+void __io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work);
 void io_wq_hash_work(struct io_wq_work *work, void *val);
=20
 int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask);
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 32258191424c..1ca1dd97cfb7 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -435,6 +435,25 @@ static void io_req_queue_iowq_tw(struct io_tw_req tw_r=
eq, io_tw_token_t tw)
 =09=09io_queue_iowq(req);
 }
=20
+/*
+ * Prepare the linked timeout before enqueueing the work, as the request m=
ay
+ * be freed once a worker starts. Arm the timeout after enqueueing, so it
+ * can find the request in the queue.
+ */
+void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work)
+{
+=09struct io_kiocb *req =3D container_of(work, struct io_kiocb, work);
+=09struct io_kiocb *link =3D NULL;
+
+=09if (unlikely(req->flags & REQ_F_ARM_LTIMEOUT))
+=09=09link =3D __io_prep_linked_timeout(req);
+
+=09__io_wq_enqueue(wq, work);
+
+=09if (link)
+=09=09io_queue_linked_timeout(link);
+}
+
 void io_queue_iowq(struct io_kiocb *req)
 {
 =09struct io_uring_task *tctx =3D req->tctx;
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 2e8c356346f7..14a95151e7b4 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -210,6 +210,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *=
ctx);
 bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked);
 void io_wq_free_work(struct io_wq_work *work);
 void io_wq_submit_work(struct io_wq_work *work);
+void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work);
=20
 void io_free_req(struct io_kiocb *req);
 void io_queue_next(struct io_kiocb *req);
--=20
2.98.0


