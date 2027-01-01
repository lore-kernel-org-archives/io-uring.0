Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833904;
	b=u+etNiJNgvl8UZC8jM1zRGGqx6pQqpYgBP9ZIxv1IAuE1ioXInjdHdetuElsOS1fmgM3
	 aFnu+ClrfijOsJPnFR+NlnrW3/uWr3y+x8bx914gf3arzKW/zBTglYBYrNVDEk2tKU9ZI
	 10KIdvCyH+jY6FgxLF+W8FH+S8XgbXKxir6CNzmLYmNpN/YMmQ1Y4dfacwuPL06NWTovP
	 WjXLX+SzHHZzGGAunuP+4tSDSHKE/D/yEuxQ80kFxrTy4MZGDkmshg+nMQVuPFIsEjp+Z
	 KL93dl9NZKGq9D1552VDmA7QUWcWGVfQw4niFMcr8yY6HfA5bjNTKEM9+2hovT/TzNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZPegQ5qgQer2p5su9CIc8baLtIIB5AptOSJynbdGuOI=;
	b=5J98gIWLXuqhwIvOTG9we1cmtSXqeQx/vuqwLJjjp8d0xOg8R+fBsNnwGzYr7f0W46lv
	 vL0NY3FiE4GTWsHjc38Il6y4m3qyYlhTjvtIuX5L6MRD/f2cAMLZqVVnOSah3n9KMsiii
	 bud4pX9Qg586YYcMpS/LdjJtaRUxaTb2jqJ1SMYOxo908rhSFSuOQtQ5BhHAAw18sylET
	 m+5q3BwtpJwCeiUetGhJN/UoGshsR9Y47BNpZ4iqVkNhONDqXdtIIKm2/aIgkKXx1xdeU
	 wY3QQvs4cWhizK/NO1VO3fSoZqvEdJnGvExV36TuWfFKUHMnPzvkRUzsDYht/Ei5loA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LWkmOnzN;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B56B606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B56B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LWkmOnzN
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-58640fc199eso3329967b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833903; x=1799438703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZPegQ5qgQer2p5su9CIc8baLtIIB5AptOSJynbdGuOI=;
        b=LWkmOnzNgAFLPqn8NNN5RfumvPnGm1yYffgxAZUoiOxaGGmaO/wZkyW+j0eY7L8gBl
         CVhv2fHitdYCpwULP5AQb3cnY/GspR2aCUlhxefaOQpsSmhGV1YxM3sNa47SXirhGf8x
         80uzgR+g3XrfMrqcPDaSRM7GmmLv+WTZ5s72FNCzxv1iwy9KesaaNJEGXN7JZXAN7eqa
         bm4w6y+bEKzSGjyygPMdPoMpZPOGnqB4QjMVl6rIt7FDxIeZKfrpZ3Bqw56VfltCYaHc
         C4MNqhs2J5NFctf7IKIseMvXvaJHnATb1nq08NS4KWmgaraGPr8U/Zof/x8XQwDB0vCJ
         +KFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833903; x=1799438703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZPegQ5qgQer2p5su9CIc8baLtIIB5AptOSJynbdGuOI=;
        b=xaDidq4CqXCwNVHsc5ymTI7L/sabrclaE/rvxqySlzJZuabnca+cLlWxUo/saZno9o
         XB3xRkYJcQ0XVLcIELUqLBrLOCXqADMjsa3oN0HoGzXP7Kg4foPDFySfTHuDK0OZHjFR
         uEzyHQZRF7lsc0nZQviZqisuaFJQeoYUJCdG9yoC/7VJFRTqOYss7ourkJZC0xEz7yhF
         TAQ7qCwVYwRaXS2xJAFYMWBmmomuwxng1GwYfCWcSWN10mA9ZA0ATVtLO5rN79+l8CX2
         PqozJ+9haxyHh3ZPIF/7hI8DcEbRUVPSZz3YnHbYn1TDXH2ZjQU0X27c/btZMAQdytwC
         A92Q==
X-Gm-Message-State: AB4q+uEk98KtxjthTb0q+iRcWwLgIjiELP+kbEcC6O1U4bKSPcsqL5U6
	oYx7xd9d8j9+N3BaXR13FDUbmBUJT1BZBjKESwSyUVxMDA0PWtT5w8MwkfJDro9eU19q/If3iTk
	IplKWRQM=
X-Gm-Gg: AZFdTZcadIuzu6O1fqqiswZKtdNvclivONYb7f3yngMQ4KiQO/9GWTVengDVHJnImX9
	fNjiSC14m7q+vhMvfGItnISaJyQT7eBn3gaQtcXoIb37krvfVHe6zMWqYTgW2Ge+7OTrCWHRnzd
	i0d3WCjnpWLlKEp7aDS9S2dQfmEFrI+Vm9uNQK12KJt3YVXg0hP8FY7F0xaczHT7J2gczTY1WCZ
	kL1pWuuRNdIUYca8QaPj0zHoddq6ztmvgHW4pEJwausB9blQP7OpU0KXPZ1nJambWaZixXBaO3I
	q+YCfR6Myupdc9ATPYW0BN8dCPzhZ6hyxRQ7S9Fy7/0zKBDRe+XYS6+loh8dI3NlxfLwEVdOByo
	fDyOBSuicz0AQ9/Il/u3pv/HpwdRPjyd90XQR9CJcVveThBBF5N4IapHERLdjmX60ccwXgF5Axw
	mOGZiXK+Jt9kH2XfGqFVMNEvq9qmXhAO4NN33tkmvR2tURHw9cmQXP1IB9KV3VFBKVYlgIMVoRH
	YyT/I27J4JtM0qjg+EZDV0+/Y+5wRee994nRpOt4ex2UUreh29klcPb3vDtW8xwhVKxORvoKmzg
	xsAbFMo8z59PNBEC9j9LwpJm/2spLyoSoXyIza23bnx1MXOixh5dCMSg6MM8T7yGQHeEzOb8kp8
	ilJCTDRg6+TdLwdXJCOj4VC/QB0hIVOshS2Yq4isz/eH7jDBOmf2hgbJhig==
X-Received: by 2002:a05:6808:1905:b0:4d6:90f3:74b2 with SMTP id 5614622812f47-5899e1b9d54mr24851770b6e.50.1798833903333;
        Fri, 01 Jan 2027 12:05:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 08/21] io_uring: defer request file release for task completions
Date: Fri,  1 Jan 2027 20:04:33 +0000
Message-ID: <20270101200446.2885154-9-axboe@kernel.dk>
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

From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Commit d8d90e5c1d36b6f92921781642adf3e9986d152a upstream.

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Keep the synchronous release for SQPOLL, where deferred task work would
delay the release until after the completion is visible to userspace.
For task submitters use deferred fput in the completion flush paths so
->release runs after uring_lock is dropped.

Fixes: aa001b5a2660 ("io_uring: put request files before posting the completions")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Link: https://patch.msgid.link/179807563564.84257.4255806979003968176@mail.gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.4 doesn't have the single-pass flush for a lockless CQ, so
there's only the one put to change]
---
 io_uring/io_uring.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e14b69e09d65..9122e4d1c82d 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1251,10 +1251,13 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	struct io_submit_state *state = &ctx->submit_state;
 	struct io_wq_work_node *node;
 	bool drain_done = false;
+	bool sync_fput = !!(ctx->flags & IORING_SETUP_SQPOLL);
 
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
+	 * Drop the files before the CQEs are posted.  SQPOLL needs the
+	 * release done before the completion becomes visible, but for task
+	 * submitters defer it so a blocking ->release (e.g. FUSE writeback)
+	 * runs after uring_lock is dropped.  Not for requests that are
 	 * requeued or still referenced, those aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
@@ -1262,7 +1265,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 					    comp_list);
 
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, sync_fput);
 	}
 
 	__io_cq_lock(ctx);
-- 
2.55.0

