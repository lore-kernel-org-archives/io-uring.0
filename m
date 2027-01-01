Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833761;
	b=0Yzw30Xdrbs4bPhH1chvXhlhtFhcjuRZeqxfWi5TIx+oZjWuNBvYr0ToxfA0hAReOrdA
	 LwaFWMiOC2OxvM1VuIYqYQca+rxMtQRNXmZMn9Vb13ZJppd72ZLoCfSeuno6aM/VRV5SO
	 QL2Wdet7vNKYTEU4ExFiBRN8it3rV4FOJx/bvZe75NwEIM0LSwmqU0sCUyS7v4Bf5Gq6R
	 i4QdABIdasxjhgakXKbX1YOulOjU3wGxUgoi0mgk94NLZNln6zQyasZh15/7I/pB5b7WE
	 KNjGEhhir1qQMc0t9pQMu5+HipL9ku27DmOs+Fk46LDdIGaQEyJVCA6Xm8Nub/zH43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ubMIkFZEX8zSeV0IyEFz6WlK8pDeGWGaN/JmqcXvTE=;
	b=rvQ1O9Zm6hiGx0qubTjtf1UT7xKxDsHtOWsxR0qzl3PllPdPoDnNarmLNRdhRF0L4UkZ
	 6IJcJWzBC/1wQolHOWOps6oGt+xa9CZi1Vw1SY9/ZI8RwoApWL87iv/RMpbX+gGUl3EB3
	 7GRbc73G54gfYVp8JwhEjpxdq+VeM99tL2OwGuJ95ytWq64PacAEEwwJy8CyXOGtlIrXF
	 oqmipM6h/OId2x3+m+QV/t2PWoNVCuZlaz1ODDL3yOn40X4n5WppAeELUW8y8d7g77Veb
	 3MNLd5JCY/Twj4vO4dxd4WnnYUqdZlorQUUxoLlw/ufSIG2p6Z8CfHA49jYd+C5E/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m3L40uPE;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403F9606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403F9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m3L40uPE
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-523d251aaa0so2953640fac.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833760; x=1799438560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ubMIkFZEX8zSeV0IyEFz6WlK8pDeGWGaN/JmqcXvTE=;
        b=m3L40uPEW1sC4EHfcG3fKwsatgOBZy7RvzdsTNsmMtzgEB4H00s/mYMgALacHih90W
         I+vPnYmatmJkarBtR2jYTLoT7Pc1ib4XkEph3yokgmFwrUoaGmOIU9bvyLt0wzSy+7af
         q4J1rGC0uW9/rJYMpQqM2a+BfNWK8HSVm+0mkTNXvRjMJAzn2y5HIHFqsi0fxntzSQdc
         OJZrSndEeOiOL11qdbX9BOip052sfkH9433b3JFc/mclKGSFNZmePWc9WLgOc+61sof8
         sC4iJsogF5nK5XsJBM2aUzE9K3ni/uI0XhoPsz5pCMEXH58VvI53/PIp/JWGJqus+hGr
         t0kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833760; x=1799438560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ubMIkFZEX8zSeV0IyEFz6WlK8pDeGWGaN/JmqcXvTE=;
        b=y6PvfPSHNCUNezSD7puGYX/mVVdMQE7sjQjDwxG3y9hdaRurqdup8nUJNCLqB9U0Xu
         GSOglKF7dMoiyfJEQP0aK+BbWLocxYunY6f/mJtST5qEodvan6+kQbdqrA/Fi73ZBnYt
         7aeFOUQvq78a4hk7MKOLdFAOHlyMeRAZt2kWuCMnd2GFZoY8gRaO5XeDAguqD6vYmB33
         T7FOubPAJtNAN7IObr8Wf45UZMsKL2rYqSxmhNIifYgBXL/YkQVLDyz1esNJt4d9g6IS
         IFWfe7X+iynAlTdYqzj5HBwX07uu3/iyqZkeLe9koCiIspH+QoxbSEsQF09i18Cq8pFP
         jQuA==
X-Gm-Message-State: AB4q+uFTe+19t0Tgk1BBMCObzT9PVt6umaNbDqG55YFoYKompe4rlGkE
	KAYLxtg7MaEC4SWmFTBbIN1PbfLk8brg5VcwNdzrabeHFSXVtErBmvMfMHH0SFxOkUjSnp3DXDL
	YpwXn4IA=
X-Gm-Gg: AZFdTZe9Ps5VjQyIQbIyY6b6VImqV/BiRwNvP+kpJvSjsafqTzQQ3ODKZSrhXrVjJV6
	rHI1YHnSo+qP9rl3pnlwj05RF6Buis5T2w5O48VISuRJQS3FGzmCGLQSCXIFhyr0r9YkCtjrC9X
	KY82tVvoNoHfkm+L0BhREsFsjoXCuzEBoKmuVNje35COWlU0RFaJIhSeU7c14y7mKsV8IIR4SFU
	ZgyEgA8B1UnpOWpNp/OSPy6xNkGOuzE46OlQAlCtI8OXgtgCsviDuvfHPvf66zOufq3E9DCiPnv
	d+W2TmDbm65dP2eS0JG5N+3u6Rs0N+8tU3D1X4saROmo6CPoTuaQco+zwau9PYK6ZqOCNQpL6du
	/Lig6AEcu+3vm8FIbUlivpbik7ygVkKxQe55YanBktT/Pzr0EAIL15BjYanBz5pD+1hXMzKqWty
	yh24wFeok28ERY7fsaTxoSqatMsWsmkhhyqKl3kouHIc4jkinsl/avpvZ3vus7aZl6mOyz3OSRi
	+ooHpMPS/GFytTeSzDDsRLSOKGjM7c3pqqX0G73FRFI5S0LQ7wViV3rdzG8HsIYDlJQZTIoAM2e
	GL5FH9fU/Rj28XfgXE1O0CHnNrTcsex1/NtbmxeCjVX6oLpvsyuZWaM6/d5KVYf5gakaPpu+fG1
	jl9YX6Lh6OugTPhMHsBfv5uzrRrMg2N+tuOjojRhhQYYrrnhPuP0ifYhvTdm2LzqI273YSTHshg
	+XRL4=
X-Received: by 2002:a05:6870:3e03:b0:48f:e25e:e202 with SMTP id 586e51a60fabf-51a7a15c778mr27077059fac.61.1798833760179;
        Fri, 01 Jan 2027 12:02:40 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 1/9] io-wq: write next_work before dropping acct_lock
Date: Fri,  1 Jan 2027 20:02:27 +0000
Message-ID: <20270101200235.2868480-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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

From: Gabriel Krisman Bertazi <krisman@suse.de>

Commit 068c27e32e51e94e4a9eb30ae85f4097a3602980 upstream.

Commit 361aee450c6e ("io-wq: add intermediate work step between pending
list and active work") closed a race between a cancellation and the work
being removed from the wq for execution.  To ensure the request is
always reachable by the cancellation, we need to move it within the wq
lock, which also synchronizes the cancellation.  But commit
42abc95f05bf ("io-wq: decouple work_list protection from the big
wqe->lock") replaced the wq lock here and accidentally reintroduced the
race by releasing the acct_lock too early.

In other words:

        worker                |     cancellation
work = io_get_next_work()     |
raw_spin_unlock(&acct->lock); |
			      |
                              | io_acct_cancel_pending_work
                              | io_wq_worker_cancel()
worker->next_work = work

Using acct_lock is still enough since we synchronize on it on
io_acct_cancel_pending_work.

Fixes: 42abc95f05bf ("io-wq: decouple work_list protection from the big wqe->lock")
Signed-off-by: Gabriel Krisman Bertazi <krisman@suse.de>
Link: https://lore.kernel.org/r/20240416021054.3940-2-krisman@suse.de
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 still has struct io_wqe, pass that to __io_worker_busy().
acct->lock is taken inside the loop there]
---
 io_uring/io-wq.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index d6a8d6f52127..2d24b19e811e 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -576,10 +576,7 @@ static void io_worker_handle_work(struct io_worker *worker)
 		 */
 		raw_spin_lock(&acct->lock);
 		work = io_get_next_work(acct, worker);
-		raw_spin_unlock(&acct->lock);
 		if (work) {
-			__io_worker_busy(wqe, worker);
-
 			/*
 			 * Make sure cancelation can find this, even before
 			 * it becomes the active work. That avoids a window
@@ -591,9 +588,15 @@ static void io_worker_handle_work(struct io_worker *worker)
 			worker->next_work = work;
 			worker->chain_work = wq_next_work(work);
 			raw_spin_unlock(&worker->lock);
-		} else {
-			break;
 		}
+
+		raw_spin_unlock(&acct->lock);
+
+		if (!work)
+			break;
+
+		__io_worker_busy(wqe, worker);
+
 		io_assign_current_work(worker, work);
 		__set_current_state(TASK_RUNNING);
 
-- 
2.55.0

