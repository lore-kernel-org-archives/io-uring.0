Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254951;
	b=hH2hGXHFc+P7+U7bRZLTKMbSC5EktbvmJ/gsxsWVPvEEVgFXEowt6NrtZk8lOAgFSLxq
	 RC2hXkPGaiu2Q6VolwDswYDtixxxVEkF71CFAx24RCvgGPR8KhlN8AAvU8eq/BqjCcuNO
	 3MpRjq1D7esVBkE/HKC0NwbJKmle9IPb7FBvZX8x76O6mM6xuF863MlVq4qB0y+cnPnlA
	 zhBKaS8aSxlYtRZxhx88suy57kdzwg2aQv//TgcLGzz8c5Qx5oYxXB94ue2F2NB8VqrEW
	 PfLzfXok4M5VdRWlnm4FuKBL5mq1KRPZUqDqaLXXrgLcV0BoKVt8dWSrYWFQBbvf+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/OoVm3XnJ3sqkjP2JX3hIcJ0+DoQ1maWQbdr1D2vPiE=;
	b=LJFetnGH7xwUHIbMCiRcdEVygpyU6FEKEINFbTDeeFqpht2EZZdg/FMLJN5r5neZh+w+
	 eCWvsGzTc9A2Xv9p4KtDQPiaqKNXeEX+NonysSQ2yZn+RRyCajJhbP1GL2iuI6RKw+KJJ
	 Qa/6P+FaSbYN8wxFj15l5VSag6ZDXpf7erG+6bKLcO2iTLvfRRw2eIhhVnE1gMYy07kOx
	 Iucn0y6+LC8kzqhuc04Eql7AZH2Aa4MPEG/H972f4svUoqcJXAkAZcc7b2YWcv0H8Pfb2
	 3mA8IUxUDARwbabzWMf5iXIjI0GcluVRzqbEDChNbJQwtPf7ntGxhvTCecFd0nOaqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TBiiYSDV;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D11606A321
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D11606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TBiiYSDV
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-513bdb69fa2so2705204fac.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254950; x=1798859750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OoVm3XnJ3sqkjP2JX3hIcJ0+DoQ1maWQbdr1D2vPiE=;
        b=TBiiYSDVVS0f6WSeYUiAx5RsmAybYBKQ4qnaGIEhF8ZQjG2/XNujHS6iwdzakZXawO
         BZpfi1kUqhuSCC2g1DTLGZtRRYBQjVhOO5icOboNjKZwm5CiBszsL9UlIn93jDu31UDt
         AWezuvPruuaCcXWVOI+o96nQM7AuiyZhD7MA6CD+4+zrXujvCcwAp6MM72E5rDf5q/vO
         zXXJGTeMFCsWzoth8b12brqHW/JPYJxSoiVetCIFC8WQna8P0loiotv/fzb61y0zHBVd
         YEwg66vLxRcr7830IwVKt2MxZwS9gJv1p9tVEScmXXv2EPw+reBNJ+jj8IqdwkXORI2+
         mVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254950; x=1798859750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OoVm3XnJ3sqkjP2JX3hIcJ0+DoQ1maWQbdr1D2vPiE=;
        b=rHJlQ1slrPWu4Bo111Yd8Pc8UBzFMUYFfCVTrc0kaZ96Lm82VIbs/oHGnFpK4VbeNJ
         /Nk8ggx9HnHArYCfz48dX8Y058RXpqQmjAk6DRxjGovOzeS3Al7zTSfSryivMEhTVwx7
         QKqrs5JYOJOXhHlnI0McgmjBsirzqk57doEfwhBjVEr5wzgSXnxykp8N83+Ge930vWIW
         vdt80Sdkf00Uuc33+vj56k8/TFD6P7DbrePgzSEqv3lhfNbNQA8ikBsYTzG/oZ5Rfyd1
         TFpZvS9GySiySqGDN7nSwcaRQUrkIs59/av713vPi8n6nLmpU1Et2CUlNblbqRJjD4yn
         upBQ==
X-Gm-Message-State: AB4q+uG3KCcPJdKe/Nuq8LWMGCUDM31qMc/B7UXTXZrRwoGmGQI/xAUm
	57w495sFw+shd33Tu86hv5ZNeSYpV3Tks06obG/qjhGjajrYNta0bGVgHKKni+b0r0PMKWebvtM
	dRdXB5Mc=
X-Gm-Gg: AZFdTZfOJ8Qg7sYT1WhzWmejGxQuP8np3P81gy+l0c5nYgmBSo1qmA7FSJ0HcXbi4NQ
	YzcT9swOhqfyC5uFoEUIUGJv1NAvHYwNgT1qZsn9c1r2gBhxokjzFqh6ca2B4hxordKPWQMtSr8
	DVVRC2hamTxId6+EdM0IOM5cVTVPOkKOC92EDB2jkN6TeF/nT4sy2/dt6Qs+b5fMJLDr/YJnYSA
	1MZOy7qNuVdmu/NMZtzuhKYt9NkZgTst5xn4eP132iIFD/cEohj7NiL7N1TSBDAdIYP2FxQKWet
	1dC32aeoD2QUgREobZgHkq3EtSJjVeGpqoaopNDp0WhQyfSvC2GtJO1gaXtHJerR4VfRnNiBtrh
	py7ZSjSaH7bfArWetvilKWwrPPdVZjoAPknNhebg8bFRTA/eKhAy+dA0SwM2B6+kBBF1UIP85PX
	gZ7iwb/tCI4mbEHhHOGtyqKgf0JYvn6cM3iywwBUbfXnbNcU4A9bO1kaX84cY/IUhTm9c1MNI48
	t76X5ir6RWImv4dXguRXssBQR1MARQ1qgK3nhBuBcuJSzcLWI1HgV/poe41aQNUgwPCh54LdVoa
	ZVRx0+UhhMgFuHrdAxDRbEfxFxtESk/9fgPOIe75ZW6hyf8zUphtWVRPawbJf+wxhfAR9+QM1ar
	lXtGUA9o0LxCYRCh6L44PqmzfKX/esDblCcdmpHib8wtvGoqsKVLPk4OnBQ==
X-Received: by 2002:a05:6871:5305:b0:49b:a468:6415 with SMTP id 586e51a60fabf-51a7731fb0dmr11394593fac.22.1798254949836;
        Fri, 25 Dec 2026 19:15:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 11/17] io_uring: flush deferred completions in io_req_post_cqe32()
Date: Sat, 26 Dec 2026 03:15:13 +0000
Message-ID: <20261226031519.3145372-12-axboe@kernel.dk>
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
index 55e9c5eb9791..679b244f50c2 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1034,6 +1034,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
2.55.0

