Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254938;
	b=juw2qgax9ViK7sG6GHpGd8Y+XzssZOX6SZTnOHoL5jI8MP4/cu19Adf/PoIn8lI48Fkl
	 +78EkVYCef8KjXzllUxrGJoJFysrm7EHLkn+emawaQnXRV4PqxeQl+riFmzJJscaGsmLu
	 zn5dxb9+e+1KS63dwXqtddEEZkDbhaLlTY52C+Rewmzw+O7xyTWgyxKUba34XWsdEquDo
	 5sSJFAPU08OEZjeeuAYDpCsPyiRRBXMBgK2GXip7aHyzEz+gIMIyCB9vBAmCRfIdnnScH
	 0N3fjjYBObQUalf6QpttSBiQCNdvvBseyhzOSdGKr1DYB5uTpZaYr1C5Dqr5DsHpVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1cDpWGE8o5PGL90z8x8ei6Bi3lluDZGOiNRHdlOEMdY=;
	b=FTuvlnpaOaJ7fWntj4U7fqe6yZQGPDAdNv1n8HAOgnLe6CkqzVIOyhrgJbWxjg8KGIOp
	 hUeHgnu66p1K2lrWAcFBwoeeT5IrjTx7Frxw0fk6dojBuhgSUwVc8KK0OzOfgYrLbODqd
	 iU27/EsdfjIMm0uJQUR5siyFhbWnacqduHqw6HXEMLsdfaOUWTiRwZMD68jJXa8DXNqVb
	 Dc2vT+lMyXXadbMpqD7/6dIxNRzPxjPypnFA2LA6/dr3f+BuOppi+Mg+Qq0PtfOAkMRGb
	 rlAaRnEG1Qf9v7lanhXfGzjTnY+X8J/B+cLlpdyeFx4SNG53LXnx6yjRvK8mEXajSCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=C30SzxJX;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E99B606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E99B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=C30SzxJX
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8654b652538so2621302a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254937; x=1798859737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cDpWGE8o5PGL90z8x8ei6Bi3lluDZGOiNRHdlOEMdY=;
        b=C30SzxJXSTvsWW6cvl+/sYPybomhj/UFtO1FRt3AZoqTUZ7Ksry0ZegilQyn05ZOg1
         xG0Vf52PFFhyViVrAR+lUQgfRfuhqI/70B+YnzAa6rKn/7/7FMcldSfbPpNS3uTJEne4
         iPfvpDYZ2ePNPZp4+/aL1QCRUPgDOKAQdMdBGAnH2cW0FsVxfnzDsjzpflkvDwj8UyQN
         CQ8PCTtQh4Er1PL0gboeJeK+7hBJ7hXsu93okSj1IBt5TbFp2m6b/kNswXvqpjUjjXq5
         TCzvm3502GmcuvOhl4dM2IRbPf91WMMi8VXbQ8fWFJTOMrCw5qFBzxFop2cdTwRwntPo
         0gyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254937; x=1798859737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1cDpWGE8o5PGL90z8x8ei6Bi3lluDZGOiNRHdlOEMdY=;
        b=w7mMgR7TCgNOFnU8dvtifP5+kPmwwN2meVm/rqHjSa9ylNjhSePmBd1EddtlNWhZqr
         aBrXSJKKq0bXUTCjYJazrnJPxJLG8zQ/AVnk1s3tqD0LVtud5XzA8X2No7hHT8ntr6L1
         S/sLEf9J6ZK9xgEydu4ZUr2X4x0bjAcsu6Ngz4BbnlsLGBSf+qm9MCbeULJ9YOZtQqVE
         1sRClXWdPGjprg/GwD8ZS4ZJtD8+l0zXFr8jJcG/4FHb1wVmCPkPPsuuG85iEWzw0B5e
         VYOjQaXZ3bAtx1HNCNYLulm/HLWNs/z1GI9JVmt12OW+XS56acG8jVpFGk0/N3BkfqnF
         ZjYg==
X-Gm-Message-State: AB4q+uGmixvaRi+eg6SArue4N9tbkm+SJM26HtH6a7Q8tlFHGJ1ojjuU
	8zCJTFCBehonkBYMQsp/BKiV6B2bwRF9SioDnzUQm3xKR9VnlN5ekTLf5ilsdm/Upy31Pb/3SG8
	DJ2Q4YFo=
X-Gm-Gg: AZFdTZdTe60dgpIE3H7BRTajVosXRyirBpOyveWYkM7/v/xfrZOEI2LGq4FFzipFuCu
	sVNYuItCDZLZkRCcg4S4W1rBeDO8t93qvVm2xA51eVceE7O6KDV2SUp6UWrQxWg0+I6Kr0ny1nU
	dTQoNiCeTrqj+UnLfLuZ6DuYRfjBi/p6hFN8/lx5s/iwpj0TQWyJz+NaKSS5ddfphZ5pZHxevVG
	VvTCnYxUr0uP+W0w8kyuxMtcR95Wn2elqDDsRwxaqK+RUyjf39ttH7oPsG1/H+qHo8Yhyq5rL8B
	B72NGYgUxCPJUkf/iMyMgN5OfcPBu8f5F4GkwpJdrDOaVPObS/zyhZKlezUGS3VvEQTUXR2krL0
	KbY5va6c+xHji6zQ55GoVpPWOzQsbtqwpzRSJXFjGozLlNYl2xT0CPCcYk8EcZIALMhfKIfPV7t
	xI4rS0lefwca9BujhVu+ANXKneKmbjB6AJ8LvTV7aRnoKVftZE61e0RYzsOcfb66gdckYqcescX
	kFKJgtO4dc+QU2C7IOBON1P+7ODHk9GuJJpzuBxy0dU/Xk6HV9cYHjNRpzGL09mTE9UlGiGznGC
	X3WP4Voyq0KI7B/JxcsMpws45XKqfSlSq1DTVXKs2EbrfS2TO6Jh1OCQd+muaMnxMKcfUmcnzWR
	74isT2/OnKddekAudWCVN09lmbYBOjJBFkUAuUzh+N16ergRWWYIG9sFJUA==
X-Received: by 2002:a05:6808:2389:b0:586:9258:74e5 with SMTP id 5614622812f47-5899d8b531amr11250276b6e.56.1798254937406;
        Fri, 25 Dec 2026 19:15:37 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 06/17] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:15:08 +0000
Message-ID: <20261226031519.3145372-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

From: Jingyi Sun <1045704958@qq.com>

Commit 2428ce5997072fa7161ca4176c4d87dee1dc7cdf upstream.

In io_uring/napi.c, net_to_ktime() converts the unsigned long value
returned by busy_loop_current_time() back into a ktime_t via:

    return ns_to_ktime(t << 10);

On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
(~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
absolute 64-bit deadline:

    iowq->napi_busy_poll_end = ktime_add(now, iowq->napi_busy_poll_dt);

Because ktime_t is 64-bit, whenever `now + napi_busy_poll_dt` crosses
the 2^32 ns boundary, `napi_busy_poll_end` exceeds 0xfffffc00 while
net_to_ktime(busy_loop_current_time()) can never exceed 0xfffffc00.
As a result, io_napi_busy_loop_timeout() permanently returns false,
causing io_napi_blocking_busy_loop() to spin indefinitely inside its
RCU read-side critical section until a signal or work arrives.

Even with a 64-bit cast `(u64)t << 10`, busy_loop_current_time() itself
truncates to 32-bit unsigned long and would still wrap every ~73 minutes
on 32-bit kernels. Since net_to_ktime() is now only called on
busy_loop_current_time() (which derives from ktime_get_ns()), remove
net_to_ktime() and call ktime_get() directly.

Verified on QEMU ARM32 (multi_v7): across the 4.29s boundary
(t_before=0x3fff00 -> now=4294705152 ns, dt=200000 ns,
end=4294905152 ns), net_to_ktime(0x400100) wrapped to 262144 ns with
ktime_after() == 0; with ktime_get(), io_napi_busy_loop_timeout()
reliably expires past 4.29s and matches ARM64.

Fixes: 342b2e395d5f ("io_uring/napi: use ktime in busy polling")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Link: https://patch.msgid.link/tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/napi.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/io_uring/napi.c b/io_uring/napi.c
index 46f5854f05ef..fc3b0d5d260e 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -32,12 +32,6 @@ static struct io_napi_entry *io_napi_hash_find(struct hlist_head *hash_list,
 	return NULL;
 }
 
-static inline ktime_t net_to_ktime(unsigned long t)
-{
-	/* napi approximating usecs, reverse busy_loop_current_time */
-	return ns_to_ktime(t << 10);
-}
-
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id)
 {
 	struct hlist_head *hash_list;
@@ -132,8 +126,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -199,7 +192,7 @@ __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
 static void io_napi_blocking_busy_loop(struct io_ring_ctx *ctx,
 				       struct io_wait_queue *iowq)
 {
-	ktime_t now = net_to_ktime(busy_loop_current_time());
+	ktime_t now = ktime_get();
 	bool (*loop_end)(void *, unsigned long) = NULL;
 	void *loop_end_arg = NULL;
 	bool is_stale = false;
-- 
2.55.0

