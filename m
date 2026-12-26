Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290082;
	b=kakgT0+K0vf7ZpFtr76MoJ/h5HFSZWYyPVijITfPaG1kr6KlL9Y6GaaQuhYcZ1hZg59I
	 cmyYVQtes28VFtLy5RbG9QGkF27hSuwnKStF7F7U6jxGJVri/PVwsg0CsIBE9xpq/U0lO
	 o8zN7RkG2xCqizN2E5zzBCHSf+5Zd8zTCWytClvr/eTP2VdH0PzPpekEfStHC0g7NcBG3
	 JXwxh3FJfG1VxfJjq1dNbAMot93PwkvFeysTsrQRE+hbPTHEfbs+y3ok2GGGS0944vJXu
	 sSAZLeaLt4a6p4+zdNdnf7dpiLCiMQVlXiQjLbWHxCICfawFlSaClzpRi7HFQxF5JVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290082;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0noYHwRHKQUbMfVPEh9C+LGipR1HUuLqwSp4LG8cvsY=;
	b=sk2v0WYwSZgJ5rpO/0uE95jUAdA4cIFLsVlyFWkemx6nyrl7NejCtvn8tCL9wnbgJ+oA
	 oGz13wDBMmFv+iXqysEL/Ofu7DYGHWCSwsRRNyaPRU1lQ76w/6jGfTX7PQzK3u3fcyH+h
	 iErJGpKqcT8/c2PzMM9nB8YOhrK3l/Fx1g3Vp1mg7CUZaUfHT9AslXXZM1EOeanwEkf4t
	 6bm3a+VoV+T5EOL835T7eKR2mDvxt/VnBR6V/rI28oxrZqa9YnDPdv51nZeplA8jTasdq
	 j/TZlhuTUclEcYXTut+4DJ4nm7yd7B84QBGMe5HI0lrhcmXR8CkalfFPOTxFnvwkejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=dZ2dJbZN;
	arc=none smtp.remote-ip=115.124.28.204
Received: from out28-204.mail.aliyun.com (out28-204.mail.aliyun.com [115.124.28.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09567606A31A;
	Sat, 26 Dec 2026 13:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09567606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=dZ2dJbZN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798290073; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0noYHwRHKQUbMfVPEh9C+LGipR1HUuLqwSp4LG8cvsY=;
	b=dZ2dJbZNWDuaUwNMH3mZq2vTCwpwSaUyJr/xTce8g0If7eQJ/ZuyQcPwlspWZKHmv760S+QA8i/83XxoohpTjh1P6aIC5H/v0F72XqzYMRINlghHEuroh3Nyt+QVXg5DqVQp3TcchqriWrO509IYCBPS5r0mQcxuheVfSeQGdNqzCz+wvigzb5HAFNxgQgWKmJ1eIEJUpRWrdXm43mo8fLmUsAJz+KlesF4nr9doesI+HTDkuWhFq0unwaycWycEX1UeSKdS8q1R2So0sABCMCjST0pEehHBqr5Fsrrou4Gos6/x1A3WaJ1j26178QMkEBrfbePdVmeaczQ7tMChow==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436785|-1;BR=01201311R851S28rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00203909-0.000188547-0.997772;FP=13426792521078035671|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=ck@hitmux.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kWbegOx_1798290071;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kWbegOx_1798290071 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 26 Dec 2026 21:01:12 +0800
From: Cao Kai <ck@hitmux.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] io_uring/timeout: avoid double list scan in io_timeout_update()
Date: Sat, 26 Dec 2026 21:01:01 +0800
Message-ID: <20261226130103.486775-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226130103.486775-1-ck@hitmux.com>
References: <20261226130103.486775-1-ck@hitmux.com>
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

io_timeout_update() first locates the target request via
io_timeout_find(), validates the update flags, and then calls
io_timeout_extract() while still holding ctx->timeout_lock. Since
io_timeout_extract() invokes io_timeout_find() a second time before
cancelling the hrtimer and unlinking the entry, every timeout update
performs two O(N) traversals of the timeout list under the
IRQ-disabled raw spinlock.

Because ctx->timeout_lock is held continuously, cancel the hrtimer
directly on the already located request and move it to the tail with
list_move_tail(). Also defer computing io_kiocb_to_cmd(req, ...) until
after req has been checked for NULL and timer cancellation succeeds.

Verified with custom timeout/update functional tests, a cross-CPU
update/cancel race test exercising -EALREADY, and liburing timeout
regression tests (8/8 passing). In a 4-vCPU KVM VM pinned to CPU 0
(warmup + 11 runs, updating the tail entry among N armed timeouts):

  batch=1:   N=256:   4.64 us ->  2.38 us (-48.6%)
             N=4096: 155.0 us -> 77.3 us  (-50.1%)
  batch=16:  N=256:   3.96 us ->  2.22 us (-43.9%)
             N=1024: 23.3 us  -> 12.0 us  (-48.3%)
             N=4096: 120.2 us -> 67.6 us  (-43.8%)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 io_uring/timeout.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 46c01704b..6584ac14a 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -496,7 +496,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 {
 	struct io_cancel_data cd = { .ctx = ctx, .data = user_data, };
 	struct io_kiocb *req = io_timeout_find(ctx, &cd);
-	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
+	struct io_timeout *timeout;
 	struct io_timeout_data *data;
 
 	if (!req)
@@ -507,9 +507,10 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 	if ((data->flags & IORING_TIMEOUT_MULTISHOT) && mode == HRTIMER_MODE_ABS)
 		return -EINVAL;
 
-	req = io_timeout_extract(ctx, &cd);
-	if (IS_ERR(req))
-		return PTR_ERR(req);
+	if (hrtimer_try_to_cancel(&data->timer) == -1)
+		return -EALREADY;
+
+	timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	/* for a multishot request this isn't a sequence, keep the repeats */
 	if (!(data->flags & IORING_TIMEOUT_MULTISHOT))
 		timeout->off = 0; /* noseq */
@@ -517,7 +518,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_add_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
-- 
2.47.3

