Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254896;
	b=F3wBrgoff4Qy896v9H829WXvugNamHjiLkJ5rI5JTu4Uytv2WJBotVgQDOVgbca7+31k
	 vKhF+Tyl6u/JUN/DgH7asm+BsbXGbKKA66WS7ir2nRJiwYhcMNmIXbdQAsXuv8JLoLFrf
	 GsK9g1GrTS883+fZ/etimFwrvCasE2Ln/BLYBJe02QY8Uu8dxNHHGY5DkeWQzGbSmCPpq
	 CsMhT63b65dqgs3ncBsZiYkCAu8lUSdtKe5HHpZoTBXFwhx+ZPPXgpsHhCx3ogeCRPAYe
	 30ZBbCo+3AwiTLEb/cYZHsploSi4PBQEldOfedYmnKBgVL2wn8Z3kJUyKqBt4lvXz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z5tJnPuBbwGYnzQpiMsg48crPTkZtAaoIMx6rlB4Bgg=;
	b=TcUcrHWItkKqAv4zVgLRkZYSVmr/b8tPCrpn5aPxvl4A+/E3+OMm0TLB2YK1wv9Z63iJ
	 BeIP0cdwdR8Lctx50ay6XyPs/zQtlC/xNZRSnrDxcMXn+QrJnDsQiCk3BcEjYjN8nH8fF
	 e/kjESfmbRo+hJ0jnb0+z5Mxbl3SU9Rf4Vc1BXBCI/skK4EqjJbkUQJNAyeBsr9Wt2Wkn
	 vXVKr1qdamBCXtpVgQuv2UviDwLGazduEG6PMsDZJDg+4qbdzAI80Gjja70UjYdvvsDCh
	 9gRB6SPGLkrTR9pXGmPn+ApDGEubDajp8UlHUTeZo1+qX3kTwmO8nKykLFavVgu6amg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UfycC6tP;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8D3606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UfycC6tP
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864d8135184so2274802a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254895; x=1798859695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5tJnPuBbwGYnzQpiMsg48crPTkZtAaoIMx6rlB4Bgg=;
        b=UfycC6tPUTSdnyiDU6h48T5ariPV790uBFmMHwp5V/nj8uhyhaR9uwacLtfIrqGkDa
         qC72Hc7S4oHUtkebGt6VYbP7CoSo3WtKNQPXIft5BMP1q7nlwF7ftP1eeyBoY2PXCXlF
         jxuraSyRcmLkJzfsbjlfAmw84aLjSNJsuOScelALzNXGg6UpYe6oYhRVuo6mBGwMlXdW
         8+iUCS5XwRhH9KbJa/2KqsS4WK2mHR/UsZo5dtKMLtR2aGt17/jhrb59hWMD634qI0cb
         j4FAXGEAEg6RALl2cZqbpz52GuNHb7vhXgOrjjsO61dSoLcNg1x03Bj9bOpH7KlXZVyx
         7FTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254895; x=1798859695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5tJnPuBbwGYnzQpiMsg48crPTkZtAaoIMx6rlB4Bgg=;
        b=sH9IzAEFC+bfN8TnDr1ov/PCCa20mwsX6XiScN9ZWE7JpJ+CcMMlUuNLcaxqof8eX9
         I0+7wNHPrRpgRUus/Jt+mET0eosV0x95/RbmQeHf4x4C9+q2MUF+TPPDBSfC/CVqPdIc
         +DthSLzXTDzI/fAwpaRm2oJ7OPjEl48LATkTrpy4JbyCy9DbBu2M6vhfWp/0UHky+iPz
         qLBL90KzonQA11eRDBLa2wiYUexS3tngkmCzFtPnw4Ue6/jV1BrPIYE5tuwG50J2h0HB
         YNpl9wQqyv0tn5xPlCGZLrFGmB3L0tKpyc+KUw37gNELYGDijZNIHpGEYVXSPOBwzbqw
         +F/A==
X-Gm-Message-State: AB4q+uHtX4FqJ4MCLfHPm6N3kQ+JbUeV0R6w3EPeNIiwj+ypFO1t9MOG
	6jmBWJH3GTJ+HSCNPDZwovfmgeGqc6cCRTMqIevsdYRY4oGgO0FQ8w2ngM+akhUS8J0=
X-Gm-Gg: AZFdTZc5ZA84nWuLLOcHhD+qc7ZJJS1xLey1uR/ckN64hQFctSdoXWBkJPX9lsbN5Js
	XhQy2ui90skBi2w8Sn5l1qthbGLJ3gwoPTbN3MZO5jOsYPM9as8RNWcV0Z6q81x5gK2ziUs3vJG
	Gi9nPEClut0fq07Fnc9vdc2AC33nMi87nKOklUdTbshtCLeeUqJ1UQZYStp2cxj3y1a1YSlmlg5
	A5nLub9x5UTinFZTWyHmeEmd7ddhH0wM5hqNh656HiKA4HNDGfYmLnpngOuscxcUt/UomsHWCTP
	RIsvmr8wzm4ESJXFds5cKt916ExEdkPzIN5n8gxXzMODzJ7CfCeed05wrXxIEQzlnbpzQ9Dph5x
	wJbwrjqJkPme51IXj5wK1oOPGxJehvGvbl4p76zDW3OayPPxEJyseEMh7AnKLoztGjlHdYFzxXY
	0TClEdIXOq47wOfEdIvibiYMGDUSXo7zDZJTVfuh9PQa60w0b6FUqBdoBLJNpEdz+qDMuo4E3Xx
	JNBFPNKZctutCspahAK/F1kLoGAWzbEtIpcdtOsm5NuFxAHALCPVorqytgKaKV/U9M/VEJX4+3+
	xdEhk303IZ9zkvq5A1xaRHC5ilrUUeyYs8gOgsH+iGeuTz9hYbdQWZhU8DINTHHBu03Ye6yDJEs
	Rt3WnNVFFd+KMR88k8RaHwgB1ZIzMJd1P6SfKQXiusIjo6vMsr7Dp7WiNsA==
X-Received: by 2002:a05:6830:310f:b0:866:8a69:a746 with SMTP id 46e09a7af769-8668a69aa2amr11420259a34.14.1798254894762;
        Fri, 25 Dec 2026 19:14:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 09/21] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:14:21 +0000
Message-ID: <20261226031434.3144574-10-axboe@kernel.dk>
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
index 54c1b328a89d..65a72a1e067e 100644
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
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id,
 		     unsigned int mode)
 {
@@ -138,8 +132,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -210,7 +203,7 @@ __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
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

