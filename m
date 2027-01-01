Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833910;
	b=d7U4uKlQWIjfZoLnZclhs4cAuUl0tZX1qmOxuLk3iU0VBS174dPm2ESHfxRUWusx2+eE
	 CJdT/p0Xn4iNDYl+wyCpO6Ux+Q18NNBgmu0NZlH89Pec2kUb8D+WsL+i8DmIvFaLki+iN
	 IIAJgRuZMKvQYtRZS70xkscFrC7CHa0F7a0fzlUypSJsmplRvAIIRTqacve7agtOzs3E0
	 raywD/Cl+wbOjkwacUSD4w6jA4MKc4Zjz0H2niRoqPbsUgTVlegIGSSaeYvgXlUKTWi26
	 rKqFQDzVPPhnFbyA2iDXr5f/0TB5vKQ8hlMtVWaAXSgvADNK8C6bTEpUtMcYBDj7Nwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdXPpFNn5zgNoobxXARfOXUAi708MuVo+lVuvh/H8uU=;
	b=cK9A8xJf57SRAd0Q3e+om+J195O4zzOHLszITmPK8VPLVCwDoI1euaKZQnGt7TbnWR31
	 fT9OJbeXl0nuyuqMeFLSILk0bb+2Z1qq/N5MZ602oAK7C9F06f3WP/EwzTSUVSuhBhy/4
	 ojdySTaLTME12i2TW91NKCIFvpbHhPHatu2tx5pREabWMrn2k5DgDT8qoBXSyvydE8alM
	 KieF9jF4EwBK8tvgFNLmf23OzHRX9GCG++eBrx7YAfc+2ES63MZdqeTD0aKEZnKHdnd8t
	 n2LgLFpZsz/dvz7ZLjLZy6vudvvakcd+ZdwiBPpGcWq/g95eBhjsz4s3HPGolKNuOyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SUnftw5U;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B22606A686
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B22606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SUnftw5U
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57ed36fe509so4699952b6e.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833909; x=1799438709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdXPpFNn5zgNoobxXARfOXUAi708MuVo+lVuvh/H8uU=;
        b=SUnftw5UhdjjebX7cvSjprXLnJHNfr/6M6nMsp0w5rFQCIxnTCkzKQ/khtjiM5mOlD
         TLCCXlN8fvLMj/RhTd5aFcsvONQhEzVWAJKYIy3FJbDgtEtFf98V9fPZjpTSF88WebVq
         d1zHKMRKUxIG3qrJHk5s1nEj9xsHyP4zXh3jPHvHGv5BBykH4FhRhB2ce1bI1O6KgxeG
         XEzXm5OHfEMDBkjHxwVQL+EU7edjddBbuoTKcz/VBcjXecoV3rWyrzQrVfoAiDWehxoS
         ZGOfxJiuPTRrQmDT9OcwXSQKLllixallmPcUgiD+JPWgOp++yQhXHIXWT7REPKwOLKNW
         RCxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833909; x=1799438709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdXPpFNn5zgNoobxXARfOXUAi708MuVo+lVuvh/H8uU=;
        b=YxZtvnpbIl5pLO7XHUeYlMeDd4Dra6jPxsMLdVFPRte3QKgYMDLny6MRaBVNDfG9D/
         wZYJDKXCf5Uyf3eppQm57Osa+BvWNcl51XjBVRKUrVeAOO/ttAk1tEP5jfTJh5DboZkT
         DJXicY3TBCwAeheOLIIzs+XK1rK2qWlTP2Nur6wurwXjLPjeUvpX/kES842WSCnIHGjB
         Ak0Z+N9kA9OvsBpsJmfxGqrPBEu12XMSmcu1bFO4Y7hG1BXguGlBoxrvI7mKO5Zlrh/F
         eKtCPu65XYTCSSGffumC3ccya/2NuIrOzGDx90VQKE7SbRGYxwducfjcmRSKAg2mXTFj
         GH7w==
X-Gm-Message-State: AB4q+uHHFhdKLCzuewJcplVLzp40xlFhi5CpLDEkyPj/IFP2oGxQUJgj
	pOywQq21yMzYconJgmiKW8QEYzaSLdjgxcb5ZTNPPJ2HvRhdXUb+jbNiPNqq5ZX8XgM=
X-Gm-Gg: AZFdTZcnXsBDnVXlpHnRoyhbICtW+HNV1cAifQsMrQFKFMbd2ScMo4cUsTjaF94iUyn
	UZck2U6qi80ifKp7YVwLmV6r5oY2aSpbmgXym6+zlsEucsvNf1N/MJFPiYPt93iR+EqpPU+n7Ld
	Cpf3E3LONqRGeDyLI4EmNa0yIrw/62d/U1dxlX5E1k7wIWv4VoaWGp8xBUnKA6hzYcX3JiczHbN
	RTz1zuLD26BV5yMZMLXr3AFyWka/nOyzCx9MvKHeLko7FbNPtd+xU22bxHbAyAE8eV5mRx51zON
	P3ZcRQ8xvl+brGuKk5CCM3CycMtvbBxFukld9D0VyaSeoFjz4bZrX8JIAx6FCZxJhwyxxfeixLb
	w2mz++Zq++BNO/GkI7j0nMhMIPTay/gJ/D6KisdzbZ1wRkyL5lQYcC5NtRUkXDpeQZdO38PgnnF
	si27HoHhWJwHUzLguCHrco6V21nhP+KRr5T+BCRkuyWw6J+IJ+CazGfJiyIZsX6myEIPRPWZNIm
	60/IANlHc1tkpHwhk8t+UoMv1oz95jO3YXrFIiKaKKXqZfpM5wc1ipZoviKD6hgTZ3JIGM3cfus
	+8YXEMuTDdqtYDSDwQaT/0eo/4FwRCEGOfbMiI4nz7F/nIyMBFb62ZU4eWXTxHH1itHEdIVraYA
	6T54kkt0ybUEcDOxG+IhG9QP1Apm4wNdL9c50Bwg8LULgwsAzh+CuHZ1cMQ==
X-Received: by 2002:a05:6808:164c:b0:585:1af5:26f4 with SMTP id 5614622812f47-5899d7b3fe5mr31131131b6e.19.1798833909527;
        Fri, 01 Jan 2027 12:05:09 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 12/21] io_uring/timeout: avoid double list scan in io_timeout_update()
Date: Fri,  1 Jan 2027 20:04:37 +0000
Message-ID: <20270101200446.2885154-13-axboe@kernel.dk>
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
index e9890d81db19..0a2e334541ad 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -502,7 +502,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 {
 	struct io_cancel_data cd = { .ctx = ctx, .data = user_data, };
 	struct io_kiocb *req = io_timeout_find(ctx, &cd);
-	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
+	struct io_timeout *timeout;
 	struct io_timeout_data *data;
 
 	if (!req)
@@ -513,9 +513,10 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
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
@@ -523,7 +524,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_add_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
-- 
2.55.0

