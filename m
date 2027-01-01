Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833871;
	b=tBT5ORrBYzMnoK/q47T9uYQVj7YZn62SKODbnbHGlgyPb1k/9Zv7F24kmkiUvklgwYOO
	 h6Bu0lQsqDFKuEIqbVORJDqRoplF4h7IXeyGahx+WmrvdyO+FPPgOzh7ZZHa2Yrt+XPUt
	 mWUzzIoPxcx/IwP7M1VG9ZhKkukyDEX38l6YlSaj0QjJAXnu8SyGztnUZEd8B8SMmz15w
	 kTu1aZI/yLyEhzlI+FSw3lNh1zQtmyTeaC2FR18p0blJAc+l/YQmU/U0GBla8GmqgslFb
	 KPU35ZfzGm2WWRJYYHFCf7ZStOKTZYOCE7kRYPLzDYROQV+ih7kkGuczKiqjRdidYOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lcngGmIvRIH2pvmfJbNAdXutxDa5Igr1pA4ntGSJkCg=;
	b=emoslTiQk7P6G3qTNndmzPlLRMW9xylZnthWHqSz4qf3P2oGKXJZSdzQPqqkExuLWLH7
	 gaaKdY2PrrblEB5JhD/3cIvzCFpQKJqvvP+A4wrGBODGT+k+Ozml2HmPC9D2QgHuEDpEO
	 nCCa3HF5vsXJeyV1F830+xaIiGRV1jhKIpUG6H/jLQtG09Sr+z72OjzvC27MaKVNAaUsZ
	 UsrvWIfQKmI07zLIQt7wqszxZY00h3By8yXDxAvxmGFNT1luXZLMlc52zYLZD8TXyWmsE
	 FMHDQVkaC6iCvubcNGjC9xZ8PifBW4clpyuj3TcC+soBEK9WF59M4HiZC5KhWVKmhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=h462Gi9o;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE031606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE031606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=h462Gi9o
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-868a694e321so232213a34.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833870; x=1799438670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcngGmIvRIH2pvmfJbNAdXutxDa5Igr1pA4ntGSJkCg=;
        b=h462Gi9ofvyuZj662TWxhHd16gv9vG8ngo3K0mH+NQ9/OF2cfwy0QGXLbICX3kqTxP
         5rXQ7+0XOM2UfhGIAiNbtshocO/mJiI0h+1pd8LGcjcWZ2cbUop4fifOcKaS6B5hBUc4
         Nxqx5LJnXUZruw7NIOIZmlEWzmML4JXmlDxNj+TjSvX9zsU5jdbfHJ7gNGCGESMBsjFk
         EIgUSStAP8ywwtVtkF1NGG2yi5DL+27Q0JiqeqeGuj9eOKe/TyEGgqIxsBR+fDy76H9K
         faVMswEt+SuuZHlu+tqOsRnkasPmARq1fcHQ5kGKpoOZUqmeLTMGvu9Rbz9eR0GfACsz
         85cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833870; x=1799438670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lcngGmIvRIH2pvmfJbNAdXutxDa5Igr1pA4ntGSJkCg=;
        b=wzDhSEXaVTPh1ZEzBZisxtlVCvcjoSoGhxseOtFHMlw7CJOhNv00aw71bDKPxpdML+
         j+ewGugY0NdlzZ6mz0qFpJMHeoTZXiVy/E9nmWiBmn7kUcNMDXK0MYW/2Z26RvKOeg8O
         WqhsRxNhuXFckgQwBgGliEIXVHseur1SMf0VYXEkWMTu4O42J+kFguWO0akncaRhHELx
         NzNuLBHseu6hz4kJK5o+VGaQi+Doe+HmRBYIoRysLokb/faGwBKgKtrokKxgkkJlJKQG
         4aoFHM+eGFffrqw4ewTD+mqXbqpoN4aXcuentG20UNGma8Wp9HUQ0aF8RDdO8JrCHmqJ
         jOhw==
X-Gm-Message-State: AB4q+uGdh1c+E7y4xGhS8L4wyxW5V1N3ZmkgESPyumEGvFyDxXCZvgwI
	JPiasjTKG4IyJtKgLF66U+inOLrmAYq0kJJedNQSNFTsEAVCY7t/l7K9gqEkudM+qAo=
X-Gm-Gg: AZFdTZc97mrYWD6sBxtQtkkPtGVTbZb/8AWm/Y1AdHUHyEXmmFk5ZhKv/UqyAKMjZwu
	3k1aJ0YSkfhmVWZ48cKdKYAzp6Jva5tVdC+X2Gjxu1I6I4XS8jpJHvZE398ZJKp668U1DnVlP6m
	ccTESla5aEC7TSmiGZ7+CeiF9H5rhMKZemUFGDnzCsKKOeH9mqEA1m2VvecEC4uMrwlQjY5n6Jl
	JrhzjZBoJJKWQXAZzUAr9sAgYocZUOcfJDIQgiS3oDhfp+Log6yEy7rRvIms8PPA6aCTOVyM86M
	1xVm67lDsGvU7NLiNzCEcMD9gJRkLYB/2+oSm9juGXzocPRLe0Nk7cZs+hhVi8OSiWshk6rlz9S
	GN1XAutK7XETc4v51otQCIFXMpiUNQWA9ptokNlvAcmn0Udxe+YGl5j7u2OBkL6QWsqHFjLGj6X
	BTVLp6n74i49n3IbVZad9QT+FaZpG7JXCzvsv2tlX6KpKQ/lPUmgoc58mZNKsQTvguvw5UsIQfY
	ZeFjqI8T2SzPVy54g/JSE4dQ5j+SYPKb5AyUefSRFks2dm6II9al+/BOQgE4SMUTxWueu4sflgl
	iVHodGoMvLFOV5k+ij/loEi5vyYFguwrdqWXAAqUOSz9ytTmNuPp/oayzrwlqqB1K1JhlcstDVM
	8zo2e+HcoDGIodeajcCJeYsuARX4XxqEVMHXaw6f86gtXGpR1j4zp4voH8g==
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr28136209a34.8.1798833869996;
        Fri, 01 Jan 2027 12:04:29 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 10/18] io_uring/timeout: avoid double list scan in io_timeout_update()
Date: Fri,  1 Jan 2027 20:04:02 +0000
Message-ID: <20270101200410.2880912-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Cao Kai <ck@hitmux.com>

Commit f9572951d50937b191e9652a0dc603f8bcb47212 upstream.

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
Link: https://patch.msgid.link/20261226130103.486775-2-ck@hitmux.com
Fixes: b088ae34d4da ("io_uring/timeout: no ABS update of multishot timeouts")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/timeout.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index cdc41634c324..9bf1d0af23a4 100644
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
2.55.0

