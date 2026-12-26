Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254906;
	b=jNhzi5tQduQxVdiZlamkwXUU5zLfqRYWlw0LadOX16y0HfnNIVnPsp2io9BFdqbuhadR
	 9xXijG0i8DMwRsIRKAFrcomX7Wrdf0fGsHxdhYUmlddJ4pB7sUg3FqOAfcS3X8hmni7wC
	 8OcVsrz2kWx0z+UsHyY6LW6fuABc6S/FqT3akIuKxWdlmJpSfMr13Gv/VJvcJ3pdQVhSb
	 dx8/KYTOf1wqPfbhjywufRPtenjlevlM54/vpAjwTM7HLwqMvS059mmYj7ZXQo+Ru5oxc
	 lJuKmuaUjFDokMabbU+0GaNbCIvw8FLE/aXVX9obU1QHycUNQu3i5CLykooPfSHIFGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C6L2+6mF07OrL7itgJKtbOYK1mK0Fn2bQOr2nd6ZYME=;
	b=ZBO/qN6SVYr+WZGjcl9PxzFa1Djdlt2UTJsb0VaZXMifE4n6XJOFulINiYYugKeD87hx
	 ek1+EYHt8tCH982yh2FvoPywbIaqiNQ2hmExP66IZd84QcW2dmEGfM9H3se9f77whaetD
	 LO/n1aSKqGH3i/SnzkZFWve343zMMxeo7WHJ69syoPQFpSrEjdPQXdKwyWATIIF5iACiz
	 zObd6x9+iLWsX9W2WMAemT2RlJGQY/Nfu9NWYqK9xovyeNfhTyQ8+CTewGCK5x/P4xrns
	 P9mPCREeEW3wrdx7OsvyBgoVkP+Guop90u2h8aUA/cEqnoOuy3YJ+Yz1HVA4vKUA65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wnWGcBg9;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED0B606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wnWGcBg9
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866bd3192b2so768228a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254905; x=1798859705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6L2+6mF07OrL7itgJKtbOYK1mK0Fn2bQOr2nd6ZYME=;
        b=wnWGcBg9Dr37TWEYRzkO5h6tgyaHznQBEpCSjSHpnCksQwqSg1XLOabzgycEAGSa60
         C/6dqLcYOpzO/yk3PKMNHpjDyirfNun3tHRjOvWLBxwnuWmVaM6N7gkwf7Y41/Z9yM+e
         dxfkR1cZicoS5t6soUF64KSrPvE/FL3OlPc9/APdfAZ6a4XVtQ5tFLDfXNQIJT0l3+1X
         8y8XpQ7FLICchYCGSACk/yErZdWjQCGi5sbDRK9KI2PptmDG15TJ5qAWRYBDjK0EbAhX
         YYsbJKsq1n4UDxjnCkXwP9klWBBxfCzmtj6jNnhp5vNwSyFcxdfsFp1B+KlCbTfu+WfL
         ++pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254905; x=1798859705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C6L2+6mF07OrL7itgJKtbOYK1mK0Fn2bQOr2nd6ZYME=;
        b=iGTBD8aokIvgFf5nmzVy/gMK8p2I8Qsy0x2OM48WQx+w1EkYYQnPqOKzUKd7uI8zm/
         cw3BKAyHVHEw5NVLJc/jxEAuNom4Kg8Act/yXI2dQng9f4Xxhf3sgNNDCBCavnqdsszm
         8VWCDBS94YF+LNLrjVAF0S3RQLY0VgWxXa3QXE92SeHXx2U70FOhugj8pS4HobZIxcSy
         wuU39rNrjRlAhqfwJUdb/zGfOyammlcuI0mXA2VHuoEfXxuGsa9GOQ4mU1bUTBpkAQri
         nEQ5L3MuGfwMAhGtbYa117IK5mJ9UE+w8DvwtLgkwGHnnjqxgnZT+SYfSR9Vp4DnjP6J
         sGIA==
X-Gm-Message-State: AB4q+uE2xBw987dujcNbqfllSakCWi7e8PuDkJ8VnoytUVbe9yEVeSU9
	BeTNk/sVeagCsH9XbqGtmtbPpXRf0v04XuiCwGTJ1WTslFW7VNxSyX5tlysMOlCMGSk=
X-Gm-Gg: AZFdTZcv6ptSkanATmLUGiZKYAa6+Rbwb1UekHGO4NDAaGU8vb5/EZwBDn7NA13W9qf
	g7v9g4GV+93DyHXettx33JZ/nBdlH619u4JWvQjfkSGR57DUOnvayPdRRIy04H/fu0ex0DwKjXk
	aSS6yxmty3iS810voSDrkhz0/qIiY2bJmea62gfhtMJzS38g7jdj9Ec2tTnjqd1FFF7zNjw7zL3
	zFGGbZaD+QMkmrOI0dE17wTikroQZ8gxwPU/xMU36C/5gAp6jbrabT3h7iGg4xrj++CzKfxD9kz
	mxoA28JhypIXb5Q8easy5Oi/k7rHWFRjwBvXRGYsXwi1MZS5V86cq+2/+Koc0AguUtnu9ZaR7bC
	dtuUnqcbanATu02OJnMwpPr1pncPgF5rVzfZgUGgMa1y6NEKGK+z8ddX0p2FhiiDhQUarOArGQY
	AD6z6GHN7KXo8m2bWiAxq6Odx9RC8GojxJ5+z6ZZvLeaJT+oW8ZPUEsnrbtr97DmlMFN5slxjZS
	OfHeFMGV4JAiCNmMUEZadaUOV4Dfq6y706XoXw6U+/8MTsFAiQUCv3Ioq3ITtWDlyMJhpr0j/n5
	8mBGC+F9Cg35iZfVmK2D3NpPkcvdLVX5+iBaaHEslaFe6qAbdXhGz9ZBm1VfGaGy61Vk+Wgc3Je
	uKSONOZvhO5pjOZLKeAjfTDBL+n/3tGhFAoPshRzUeTiJoND4M1bqAC1GtQ==
X-Received: by 2002:a05:6830:4388:b0:866:5662:43e5 with SMTP id 46e09a7af769-8668403a184mr11195562a34.18.1798254904933;
        Fri, 25 Dec 2026 19:15:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 15/21] io_uring: flush deferred completions in io_req_post_cqe32()
Date: Sat, 26 Dec 2026 03:14:27 +0000
Message-ID: <20261226031434.3144574-16-axboe@kernel.dk>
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

Commit 90101b16b003beeddf4376b6453660b834656513 upstream.

Unlike io_req_post_cqe(), io_req_post_cqe32() does not flush
ctx->submit_state.compl_reqs before posting an auxiliary 32-byte CQE.
If earlier deferred completions are queued on compl_reqs during the same
task_work run, CQEs posted through io_req_post_cqe32() (and
io_req_post_cqe32_overflow()) can overtake them and be observed out of
order.

Flush ctx->submit_state.compl_reqs before posting, matching
io_req_post_cqe().

Fixes: ac479eac22e8 ("io_uring: add mshot helper for posting CQE32")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index f5e5bc4409a2..180f61938769 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -966,6 +966,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
2.55.0

