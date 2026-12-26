Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256594;
	b=1l+l84TKsP4REZ6+sEVMtS7OZxHqZEOT+AQxdP1YC7vD3Jjh+iqcc1C0fNE6sgh2ZwOf
	 N9mHPmvp68OcsVAoa9q2/raE0QZdjeOTTFKDJ4OpWrDPyg4jLYhZrX3aqklSjvyT1Kizo
	 yxipZAUVORFvb6kbWY99pD8Fsi7823KM8YTwsfpuW50nosrrZy72fWr+7WLnm0SZOt8bl
	 SVrZMJxsHCT/Retfqv5hQSxKjTc0IW4HVwqb/8GdOW0bxWtTt3MgxJD83XG+jfNoFbz6h
	 kwRD7RGSBgrelIoCVJWNGnZsxZstYUOaMIkhXCnOKHIRmVb6cri0JbfGtsUDo3N3HQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HnlpbWZKF3PmKH2zigntrj5Mj8lMwywSuO4XrV86Fbo=;
	b=O2rZoIHBjdb6plE7PPy4aZXiKOkMMU8R1XHQiLWYKYabNDAYYw6Pn+8xmNhaH5wdTdtq
	 uCR/n2oTbNxNLjynghLW9Vw4smqBYQq7w8rD7sUArUYMwQdIfRsRzDmp3hx+VWvuoqYM8
	 sZmDzJdd3GF3gp1gVDqbxUgFCRVgwcpwv/8pG5p1/r5yYDBUuR5NYEAmrN5k/4ZOrdCla
	 PGgbF7+5m3MjcqmiuR+rqw1+UvVytoIL629HneGdBzcDVofE59jiFxtMz/MX0FR5L6s4A
	 DejJ+xEDS4NHYOnC01kqnldIbLCi4kVtFTbr66V5ytkVIEJx4fx/H7EFQIEVo7KDjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FYtnfpWB;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A72A606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A72A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FYtnfpWB
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86672d0adb5so2479981a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256592; x=1798861392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnlpbWZKF3PmKH2zigntrj5Mj8lMwywSuO4XrV86Fbo=;
        b=FYtnfpWBM3+AKl8VDIpIOaIjDc1Yd8So0WlDc8yoL4IX84UheACPWduRiL8Xv3Jfm/
         gvNWnsAKvpBC1krERRRHP9/Vztve029lsf/fBDJ03Yz0uSqChzH5jIoMFAOBB4qpOlZL
         7S0GztZh2fndQjAGFl8/iG8Gm3Rf3UWPzutEEs4vPqhJQLqbgpBwcZAzfI4v+2H3f4VZ
         16oTfvLbDxCKo+XZ5w8AhdoZ4yHygXxpEWTN6DFSB+Ibd1N3RvHRBoaOkFfsLQaGHpL2
         VRs6dE6oOP3jCjF5RY1yZCzVp7u1EGGMX2UP8WwNelYajVB7iIZyoABt3O7pdB5mEhhF
         QDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256592; x=1798861392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnlpbWZKF3PmKH2zigntrj5Mj8lMwywSuO4XrV86Fbo=;
        b=PkgCbwnBIg5d6EgBKYIMlrbPE6gBC97SFYoInvwSqCNN5tg5DzktT3oY+OWUHknGZJ
         w/AR0MS7yLn2zZrnr4LmKehmJz6RcoiguVavg7EIBezYZOlVSxTH44HIcKyjKkwjslUG
         uRXTNx150iLk4ovNnppgSTXeSjvw2SiEhEMZC2lr76JbOzArgv31Ju03uBqYMTtVw6yh
         bOl3uuWmKj0cOJH3jM0hGudq+HlMl7Y6ehp2fRzoMW45OFr0QoHbAz5uaKU1pHFrvGzB
         jZgmh9Hx0UE6LRwattoTSNIMzOwLiiMMjfLENG52pK5EBGYeUsKmO643QbSSRSsEIfta
         DiFA==
X-Gm-Message-State: AB4q+uFfhJL3oP6SCspaAYsfygR9EvVvH1zw6lDsku5JJlpkrpic2jiQ
	5Rb/eNjy9cK0wYzLWUv+3TBW8oRTKrov4Jg8ayj9Q3ZZN6N0NJ1TTkKCyPLV+jpOdvo=
X-Gm-Gg: AZFdTZeLzIp54ApPKn/gism5Udg94HNhH6VANgkzVln/HPepHFTEhI725t12NC7HIXh
	vRG7uhfyII/Y2N3YVsIGnTYBONIpSmcDQrvVPKY3gU/JTUlwySdSkQJ+FQMxP3t0VyGTM2+dpsm
	drG6t6bIxxj7uzHnqm1zil2eq6NR8QxLJ2sfcML30pM2GHubyQZahwM+YQxMj32svXxeeeVY0/j
	5YV7E6xAx2C4+xQ4LlmjV7TmVaRP14+hqq4LM3bk6edzOh2dkHjlLbt+JuGbe7bSHxhm89qEgyC
	gg2Iz7pOJqM4tNmuIMoGx9Un+pr7svdahRc6WrzypWD2gC8a4dThTEsqrb8IoIU+dQK1EX/Ti8a
	G0ejt/j29BEmuqAySfuvPmixtJnVlQanheHfkj6mnX9D34ZizlJ7dgzjcz26uJcjTqE46WKEG27
	LLAG+p1dUQWB7rwhPwo9LxuVjvGNDH+LRqA/vyh9Ksz78FkADYibJAf0pYyEoSHBjCa1NG9kaY1
	06LooNoNRYzIroFSzkPcQzyLoGkwrHAHOmdXzZOoBPnWtW7Qqf+SHXnJr9HGnYIMIXh0NSi+1uW
	gNAvAJguXDU8KpgOYLP1VipeJSVYWYq5ZMLvIltqBGg/vd2CulRp8zZCxkaLQCa5Ks9l0Y6ew1Q
	ohrVyB6dWeS8O57ZjyXw3FOoyJyikUB/EBzicUnaoEvBcrdDHt3bCLOovrLc5C6I5EmKNFTVDN8
	Y/xw0=
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id 46e09a7af769-8668402647dmr11754773a34.5.1798256592375;
        Fri, 25 Dec 2026 19:43:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 20/24] io_uring/wait: clamp min_events as unsigned
Date: Sat, 26 Dec 2026 03:42:27 +0000
Message-ID: <20261226034232.3326424-21-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Yichong Chen <chenyichong@uniontech.com>

Commit dfc777925f1ce3d1e990c5da2ec6f214426c87af upstream.

io_cqring_wait() clamps min_events with min_t(int, ...), but
io_uring_enter() passes the u32 min_complete straight in. Anything above
INT_MAX is negative by then, so the clamp is a no-op and
io_should_wake() reads cq.tail + min_events as a positive distance from
cq.tail. The wait returns 0 with no events available instead of blocking
for the clamped count; min_complete = 0xffffffff returns immediately,
while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
as io_iopoll_check() already does.

Fixes: 816619782bdc ("io_uring: move min_events sanitisation")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Link: https://patch.msgid.link/20261124055416.1641002-1-chenyichong@uniontech.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/wait.c | 4 ++--
 io_uring/wait.h | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/io_uring/wait.c b/io_uring/wait.c
index 367d49d631ec..c038b1c186b2 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -212,7 +212,7 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
  * Wait until events become available, if we don't already have some. The
  * application must reap them itself, as they reside on the shared cq ring.
  */
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg)
 {
 	struct io_wait_queue iowq;
@@ -220,7 +220,7 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	ktime_t start_time;
 	int ret, nr_wait;
 
-	min_events = min_t(int, min_events, ctx->cq_entries);
+	min_events = min(min_events, ctx->cq_entries);
 
 	if (!io_allowed_run_tw(ctx))
 		return -EEXIST;
diff --git a/io_uring/wait.h b/io_uring/wait.h
index eb5ae8a6fc94..07e1e9ea03cd 100644
--- a/io_uring/wait.h
+++ b/io_uring/wait.h
@@ -38,7 +38,7 @@ struct ext_arg {
 	bool iowait;
 };
 
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg);
 int io_run_task_work_sig(struct io_ring_ctx *ctx);
 void io_cqring_do_overflow_flush(struct io_ring_ctx *ctx);
-- 
2.55.0

