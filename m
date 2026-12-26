Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254899;
	b=S1jVXcqc7RdHq4/E7J34seOCVOLwveAct9XWhxVEI8FMD0gqIi9pzmrPYatONNdlZEyJ
	 JLI79YhLY00P4Tlyj7LJFMmyR8QyeOAsPgcelCmyJg8pNzNyv3YSLo0az24KmR4dTJvpg
	 qXUlra1WaZywA0x3LqIhfZWs64vx0Ip9R6UBxaQEl8+zWnk+7zUNeqP7WmzbL5J0Bjxea
	 xILaXzK4q/6EpR1HLqXmulvdU4FzWJQu8/zSayD38ISfiVJ++tvB1cka6xyhZbwQDPsAG
	 CknoX+FcShV0yM9FrrwjmewYbuLIJkkoG0DrPyrImRmQhOnPH/O2RqJD4Tl4q8BOGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
	b=Jl1mtd9ictJl1Pz5YKp1k4n1k67GSomGgXpN6um/kSOBm+iFPkOGWwm/9cM9Rlu0glEA
	 iXxFgofF/OZH3D7Zux/R567464I3xhXqzLwXERDjoF5VAGkRW5YZ8FpOIifLMYehiqZZP
	 1LLKz5/Y8e85oEDGvX8kv9va1uZVXvP/ay6cnUtZC975MCMyKTbLMfz9nvQ9R8z2z1U92
	 mul8FPFUGmSVVfHUj0m9gVGrIPnbkK3ffAhwZ4ltVXgFnAv566nd/jaIFNoY7PyMSoGml
	 e/kEleWBkw5pGrGJ7pD4gnlQXwAsj5sQb5RHlnwCIokp2G2uS0Rr39UDVgnLFSl9E6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=N29MzBgY;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13820606A327
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13820606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=N29MzBgY
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86662cef137so1961090a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254898; x=1798859698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=N29MzBgYP4Ff6iBVXbAq1d34zwBf8n5Ahr5Do8OMJ5ev4vK0ZeH36OHIO8rzW8tjBK
         evkQqo7UqRbzFCU5K41jfHIC8CJJmSxHKMaDRSITNwgK0OjBJ4ytZ2Hg8ajDqsHAR9qy
         nPXph0xH2VmYso28Img13SGhoG56IHJPmuLigREVk110KR1Vyr3uPbKmFFxZURUIMGBp
         mQPYzhbocFWCLsRvDrCeJTPPrGrjwPID1awxABoExkdd8B5d1ye/gjVw9blPgKC0rMww
         CYqwkkBSsRo+wYktOkQ17h8pu/K5PY/MD0Tu47yq2YF0hX1EoYzJK/D0OC6dRpy1pdCI
         lwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254898; x=1798859698;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=eZGFAKXo0dx+vBBG1SK7Z9t+nOW95w9RiHL/xrTDbsrXqPr3Farq68JRJVoc//7um9
         M0v/wKHT/1hnbti/mLVIOgb38RIYsgWdgcc4F3uJ903594VvUgRDD8QTRc/5vDBjiKTo
         pzkjkkQ2l2aKXnwBMjBhZfYdsf7Vv8hrJ6wL2JQxzT7o9FmNDw6K8LajJolMpPlVxvMM
         xKVypsDnneXjCiSL19IgnJQSDNoCCaq4QnidFfrcfRlLeFGsWuEL9gJXiwBHijZxknky
         oi7xtAALBvfIPUrTUCc/4NRq2u/xWLkW4Q3ac0PqvXLtj7hVaUYjdsqD+xV2fHfDSw1b
         S+ZA==
X-Gm-Message-State: AB4q+uHhsXClJdEjEB3yoA2Ru2A4Y1jUMAyptoIJTsxMA4iXabBUdOwk
	oEDMePIQiB7OMmP8SpBf2g3lJe/OWjPXYX6ABG8hwHCNUGG7qN1RfBhq30oSSP/3cjdnKH3PkBE
	tVb1cGPY=
X-Gm-Gg: AZFdTZdZvC8Z2gaTx1p45TuOTQbmWRHl3SxePSykel9X1+0/7jYV+crkj8W0P7dn7Kf
	5TNrxIZAedUqM7pGjbwBqJynuNXsP/rGIm2ME56PgRn9uPmHyR+4RzA2jXI6mBI2+XOLxlIj956
	p2K0R3HmoINoBje0wypSv2uIuGGbwau4IGXSvhY9azE+B2tQISpdQsuaubeeMv8CuyTWJzNTorY
	4WkiN7mY5TyzFfd9K5+yNsavxBsdOQ20Uwe6Iu9vUaMJjlMG/UqTkptYdBFP0FsE7TAV+8AgIJb
	7k60lf3l6V5S+9G7KPJQybucdNQqDydgXc6EZI9UY4ynEwz5H93QYuAnles07N/lW/IQ2iSoac+
	xp+sCEoe2RWXbb7VHtRAbiOnzYO0BBOWMrgJBdPx44UkjZ57DdV+dNHFwkzlweodbTsQ/QYeqIp
	SIerXtQ1e0VcTIvbAInTY9tqOM8KI4KM3JBMmrnBjVlPOxMoqYDq1xBqvsPAveRmoikGcYq+kvW
	oirvbOBSRZUadYBTTS9MAPkBW0Wmg0rOR//2KBsUBJeJDU+FWeCtYrTSsfB7jfUTguf7eLTBPpT
	DyHMGdG6JlFRFvevbpKfDIA/+fevlhVPNId1YRI53kSxuUzvlF915NK85iwm69k3HybNju1oSht
	WMNBHrme6dydgMkjIebWlTxBJrD15t7RDrDyDpUy7/m62y3qxtPHH4xlKme/WDJ+2FpKCvz0i7r
	9jiM4=
X-Received: by 2002:a05:6830:4111:b0:821:94d2:83cd with SMTP id 46e09a7af769-8668402a3f4mr10964158a34.9.1798254897909;
        Fri, 25 Dec 2026 19:14:57 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 11/21] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:14:23 +0000
Message-ID: <20261226031434.3144574-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

Commit 6a2bf82d9143a219769b077111cf948a151c3f2d upstream.

When an io_uring fd is shared across processes with separate address
spaces (for example via fork(), SCM_RIGHTS, or pidfd_getfd()), canceling
another process's armed IORING_OP_WAITID request with a non-NULL infop
pointer via IORING_OP_ASYNC_CANCEL or IORING_REGISTER_SYNC_CANCEL writes
24 zero bytes to the submitter's infop virtual address inside the
canceling process's own address space.

io_waitid_cancel() calls io_cancel_remove() with io_waitid_cancel_cb(),
which invokes __io_waitid_cancel(req, true) -> io_waitid_complete(req,
-ECANCELED, true) -> io_waitid_finish() -> io_waitid_copy_si(). That
writes six zeroed 32-bit siginfo fields to iw->infop in current->mm (the
canceling process, not req->tctx->task), and __io_waitid_cancel() then
immediately queues -ECANCELED via io_req_queue_tw_complete(), discarding
even any -EFAULT.

Skip io_waitid_finish() in io_waitid_complete() whenever ret ==
-ECANCELED and free the request state via io_waitid_free() instead. This
matches the existing no-copy cancellation paths in io_waitid_cb()
(tw.cancel) and ring teardown (NULL tctx), removes the now-redundant
copy_si parameter and cancel callback wrappers, and leaves normal
completions unchanged since __do_wait() never returns -ECANCELED.

Verified with scripts/checkpatch.pl --strict, W=1 builds on x86_64 SMP
and UP configs, and a paired QEMU test covering cross-process
SYNC_CANCEL and ASYNC_CANCEL cases alongside normal waitid controls (a
reproducer is available privately to maintainers on request).

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Cc: stable@vger.kernel.org
Assisted-by: Perfloop
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/waitid.c | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 986fb46639e8..de130a586141 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -126,7 +126,7 @@ static void io_waitid_remove_wq(struct io_kiocb *req)
 	}
 }
 
-static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
+static void io_waitid_complete(struct io_kiocb *req, int ret)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -138,7 +138,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
 
-	if (copy_si)
+	if (ret != -ECANCELED)
 		ret = io_waitid_finish(req, ret);
 	else
 		io_waitid_free(req);
@@ -147,7 +147,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	io_req_set_res(req, ret, 0);
 }
 
-static bool __io_waitid_cancel(struct io_kiocb *req, bool copy_si)
+static bool __io_waitid_cancel(struct io_kiocb *req)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -166,32 +166,22 @@ static bool __io_waitid_cancel(struct io_kiocb *req, bool copy_si)
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
 		return false;
 
-	io_waitid_complete(req, -ECANCELED, copy_si);
+	io_waitid_complete(req, -ECANCELED);
 	io_req_queue_tw_complete(req, -ECANCELED);
 	return true;
 }
 
-static bool io_waitid_cancel_cb(struct io_kiocb *req)
-{
-	return __io_waitid_cancel(req, true);
-}
-
-static bool io_waitid_cancel_nocopy_cb(struct io_kiocb *req)
-{
-	return __io_waitid_cancel(req, false);
-}
-
 int io_waitid_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd,
 		     unsigned int issue_flags)
 {
-	return io_cancel_remove(ctx, cd, issue_flags, &ctx->waitid_list, io_waitid_cancel_cb);
+	return io_cancel_remove(ctx, cd, issue_flags, &ctx->waitid_list, __io_waitid_cancel);
 }
 
 bool io_waitid_remove_all(struct io_ring_ctx *ctx, struct io_uring_task *tctx,
 			  bool cancel_all)
 {
 	return io_cancel_remove_all(ctx, tctx, &ctx->waitid_list, cancel_all,
-				       tctx ? io_waitid_cancel_cb : io_waitid_cancel_nocopy_cb);
+				    __io_waitid_cancel);
 }
 
 static inline bool io_waitid_drop_issue_ref(struct io_kiocb *req)
@@ -221,7 +211,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 
 	io_tw_lock(ctx, tw);
 	if (unlikely(tw.cancel)) {
-		io_waitid_complete(req, -ECANCELED, false);
+		io_waitid_complete(req, -ECANCELED);
 		io_req_task_complete(tw_req, tw);
 		return;
 	}
@@ -252,7 +242,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 		}
 	}
 
-	io_waitid_complete(req, ret, true);
+	io_waitid_complete(req, ret);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -354,7 +344,7 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 		 */
 		if (!io_waitid_drop_issue_ref(req)) {
 			if (io_wq_cancel_seen(req, issue_flags))
-				__io_waitid_cancel(req, true);
+				__io_waitid_cancel(req);
 			io_ring_submit_unlock(ctx, issue_flags);
 			return IOU_ISSUE_SKIP_COMPLETE;
 		}
-- 
2.55.0

