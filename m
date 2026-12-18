Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613107;
	b=ikIlOmdULVVfTerac0LpjhRlujdhngO5AxHFCQeArJ9KQaJfUkcrJesKDcaeHiJG+tvv
	 nejr5ahrt5XJ7jqd8/7ePbWGcdPFwU6n+bAlNGfZWLYv/MTjJfjfYeSdHLFujB8CB5g2I
	 yL6z5b1+Qwfg+7rNBgU/GUSnehB8kpoPw8j/Gm6N0uicgyjWWu4uYX6YwXX3m5TVe9Lu0
	 qkR2VJ2uwleU2M6cFYETQLah4zAx3+M+xr9jCqe0Ylz5qBaUPXYtlm1SqqLI3GFoRXikI
	 tIdbp2b+hvuDGjf/lsZVTA8mxdsSogWOrtuvGlavnPxfxmz99mCNBrP8vqypTjFVz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wzUNVUk0JC4b6o+TdD7iKxt0XzJPftzCuZXz8WE5LZk=;
	b=Pu2a3rsRJzdksiC5OZFhDG4NmNdq8dE8I42VnauU+75gWY2CxHqE/oQp0AjX7DkKKMU2
	 69uHI334MsW2ITAJqZ3j+iNbxGvPQIBlNIiE4fBo2u6SUGLTohSCx4B0vbcNU/fjW4ydy
	 NGkptlGg6OXqJUOjhik+3NN6Pas/g74sV3aCjpKgfWhrjGmfOTRhIcVP9dFbVetrKebYs
	 7B7IBIaaitMt7oKMB3cRV4+qjRVYRvi1WForb/DLxTnYQHiJGwVSFzgE4AgA5ZBRL6uOs
	 vHu8zumtQJFWGjrky4TovwU15L+FG72ECRL38m68OUUfeLHp4o5MPqIwFv3FenEvSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nayOF+nD;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEFA606A687
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEFA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nayOF+nD
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-563a0462094so1127834b6e.1
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613105; x=1798217905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzUNVUk0JC4b6o+TdD7iKxt0XzJPftzCuZXz8WE5LZk=;
        b=nayOF+nD1S1XSMeEVZ/udeZmDiikHsUrX3GUIaQoOY4pCozZmFTiP08pWqFOr9fuKg
         V0kCJM//E1EiKWKG4/NxjZKafbU0hYt10HbSnk8E0YZFXdvwBeW1yh479P0cWk1w90HF
         lYe73XxN4Qq4LzjjlKEdAIpGWvx+h04yMeE88109Ko+g3AH894qW+U5fUyB/yaeHv0l7
         gvGBIBB429WWmFIRFRG4IEMgwOH5Zym2Js3fApK07pAf5AC4N75uNi538zo5q624klz3
         26AHt8Ee+KLeOftASeYh1Ia70Tb1sKJg2HVr0fHnH3+mq8zNJbHEc3nyJd7T+PsmgqIt
         vMCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613105; x=1798217905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzUNVUk0JC4b6o+TdD7iKxt0XzJPftzCuZXz8WE5LZk=;
        b=DqZ0Mgywg5hSauRDy3IxQiKskHgPMcRyiludpOei4zQTUuC30JNYO/YpDFA48POn/F
         d80nUfSsFYp1WnVux7bBiKaddHHL96cXYYWh3oh48amB72V8KJsN+ZyHU0TpQz2JneD2
         AKOwRvkMuNNFYaCXBezkfq76+bk+vAidmVB3YMGaDL6WRGgFTQZhHOtUyoGmqpg2Pewg
         zyc94M5HBBhhBDD0g8oT7lPxKspmlxlErG6Is/LfplRi/4W3rD29iLrh7fyJyEz/fP9X
         CcqjXX9i/U9ePk4VthejUj2Liw3DubAV8HZXz+oZ2wy8uMZCi4IA9GwoPUPCj7fo4xIR
         NqbQ==
X-Gm-Message-State: AB4q+uGFPiLLy4nPpojgDQFzkr8eQ/dwPXr6Z//Vo5/b2rrTZK9mjESv
	HbexzB1qm1XHhf8rOHtDcU+MVrC/K3558RXjUYJZP7o0A3KzAS3xqg66tPQB464Jzw+fJUHPjW9
	wCZI1hLI=
X-Gm-Gg: AZFdTZetb2+lDV67+8ZgQDHhpynyyozj7QpJ82gsYsoQahNUG3F50mR9SPXH3jnpd2c
	AsrPZE5p6TlQgrZU5caLmbELorcxqq3RLj77IOHmb3asyqKq0dTt9H8btuk+WNviw2U0A+6AgHZ
	kE1dA04V/ZzzxjpoPDf/qwjtgOvWqNiyHLB5iz9wiwwuFJyYDizSdE23zmn5yRhTyufebabA2P6
	k+AIgK7mvBPUjJFzrQWDZjkCSYcHs2ppC6iP6ie23ISg+Edb1ZjuKGb2Gnna7AZrrexQLhJsP0o
	d06uSL1NqOcqwd+VsrnXMUUQnvAe65bWEW3b003ECaT3eA+YoYJ6zUkdNvUpLkNpNpSKVWE149u
	fi6eFh8WC2FIabEX4KaW6eq3FM6CjA9RJ/xbflfzygs/FyvFwkn3pmBLlmIXKRD34PatYxGiHXn
	aIG5tWOVxAz2/PRge+4g9FEVYJEhiIm6pA9gbYYA1FioOVshJ2VJw9xV6YS+LOymgrH71nHGCLl
	t+EZh3iVeWk+zR+zEP4YqL0MMOzGl/o8Nd/qI0LveVhiqFwwZqJ9iDOf/b1a1TARgcsIAHAKoG5
	jRseG4mvhRtL4CejBVT2vgF359eH2WU8v5qi5P5kqbUEUf0j5p+xaevYHcgFct/x9ehisqxUkQX
	6m10UQquVIu48npWk9I9MSkxwehEFGeDWQ71awPt/xFzX/OzClElB6KYaUQ==
X-Received: by 2002:a05:6808:3c47:b0:571:c073:74a1 with SMTP id 5614622812f47-5826ec94056mr4469936b6e.6.1797613105625;
        Fri, 18 Dec 2026 08:58:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 1/7] io_uring: validate user-controlled cq.head in io_cqe_cache_refill()
Date: Fri, 18 Dec 2026 16:58:15 +0000
Message-ID: <20261218165821.1683067-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Zizhi Wo <wozizhi@huawei.com>

Commit f44d38a31f1802b7222adaea9ee69f9d280f698a upstream.

A fuzzing run reproduced an unkillable io_uring task stuck at ~100% CPU:

[root@fedora io_uring_stress]# ps -ef | grep io_uring
root  1240  1  99 13:36 ?  00:01:35 [io_uring_stress] <defunct>

The task loops inside io_cqring_wait() and never returns to userspace,
and SIGKILL has no effect.

This is caused by the CQ ring exposing rings->cq.head to userspace as
writable, while the authoritative tail lives in kernel-private
ctx->cached_cq_tail. io_cqe_cache_refill() computes free space as an
unsigned subtraction:

    free = ctx->cq_entries - min(tail - head, ctx->cq_entries);

If userspace keeps head within [0, tail], the subtraction is well
defined and min() just acts as a defensive clamp. But if userspace
advances head past tail, (tail - head) wraps to a huge value, free
becomes 0, and io_cqe_cache_refill() fails. The CQE is pushed onto the
overflow list and IO_CHECK_CQ_OVERFLOW_BIT is set.

The wait loop in io_cqring_wait() relies on an invariant: refill() only
fails when the CQ is *physically* full, in which case rings->cq.tail has
been advanced to iowq->cq_tail and io_should_wake() returns true. The
tampered head breaks this: refill() fails while the ring is not full, no
OCQE is copied in, rings->cq.tail never catches up, io_should_wake()
stays false, and io_cqring_wait_schedule() keeps returning early because
IO_CHECK_CQ_OVERFLOW_BIT is still set. The result is a tight retry loop
that never returns to userspace.

Introduce io_cqring_queued() as the single point that converts the
(tail, head) pair into a trustworthy queued count. Since the real
head/tail distance is bounded by cq_entries (far below 2^31), a signed
comparison reliably detects userspace moving head past tail; in that
case treat the queue as empty so callers see the full cache as free and
forward progress is preserved.

Suggested-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
Link: https://patch.msgid.link/20260514021847.4062782-1-wozizhi@huaweicloud.com
[axboe: fixup commit message, kill 'queued' var, and keep it all in
io_uring.c]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 2a8fb7a43c80..da1e0a241052 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -809,13 +809,27 @@ static struct io_overflow_cqe *io_alloc_ocqe(struct io_ring_ctx *ctx,
 	return ocqe;
 }
 
+/*
+ * Compute queued CQEs for free-space calculation, clamped to cq_entries.
+ */
+static unsigned int io_cqring_queued(struct io_ring_ctx *ctx)
+{
+	struct io_rings *rings = io_get_rings(ctx);
+	int diff;
+
+	diff = (int)(ctx->cached_cq_tail - READ_ONCE(rings->cq.head));
+	if (diff >= 0)
+		return min((unsigned int)diff, ctx->cq_entries);
+	return 0;
+}
+
 /*
  * Fill an empty dummy CQE, in case alignment is off for posting a 32b CQE
  * because the ring is a single 16b entry away from wrapping.
  */
 static bool io_fill_nop_cqe(struct io_ring_ctx *ctx, unsigned int off)
 {
-	if (__io_cqring_events(ctx) < ctx->cq_entries) {
+	if (io_cqring_queued(ctx) < ctx->cq_entries) {
 		struct io_uring_cqe *cqe = &ctx->rings->cqes[off];
 
 		cqe->user_data = 0;
@@ -836,7 +850,7 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 {
 	struct io_rings *rings = ctx->rings;
 	unsigned int off = ctx->cached_cq_tail & (ctx->cq_entries - 1);
-	unsigned int free, queued, len;
+	unsigned int free, len;
 
 	/*
 	 * Posting into the CQ when there are pending overflowed CQEs may break
@@ -863,9 +877,7 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 		off = 0;
 	}
 
-	/* userspace may cheat modifying the tail, be safe and do min */
-	queued = min(__io_cqring_events(ctx), ctx->cq_entries);
-	free = ctx->cq_entries - queued;
+	free = ctx->cq_entries - io_cqring_queued(ctx);
 	/* we need a contiguous range, limit based on the current array offset */
 	len = min(free, ctx->cq_entries - off);
 	if (len < (cqe32 + 1))
-- 
2.55.0

