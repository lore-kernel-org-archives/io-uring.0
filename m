Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254912;
	b=xwxgl6pkuyyqq+cGLoYsstHcpwMT6yriH7/qacVQECyoqX2pOtELdl7pNZcuYYiDX5Ba
	 G60X4UhvElHTJU323sux9aKNpknn3O0nkpOA/SmraB1OaW0Y37A/gO0dcJzkRgTNGPnH4
	 qRrutKg2cmQdfCm05TPGQXARdjIEYi9kQG54PzMM2IqdKhpvMI/dYe45DgVJIqrNzv6k1
	 0r5t3TARWEu5VA5iktHZLhlP91l8Geqoa2TIjGkYSqpb4q3NKw+xSI6/pZMerHM0VLOjh
	 Lrp2HnZCTl0C9mIqmmJYOwLURgfXdNcAo3t5x3Mi7+f7YXryYMV9CCJD60xe+wEcpiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RazveM4GPwe1rfvm315KZO+dKQE6plmZFl7dh9xv9RE=;
	b=KSyrcfBsdqgNnWXi8iF2OZyQiBCCPiwVnYmalFrVjSVVU7U/65vXqq/QknVY8z7cxkIb
	 euNmImuq/69A8NgCtvdF+1X1SUT4qRt5oB/fyjDyOBFhJAZY09Bdf09HkMQa/0Gbbhfi+
	 lr/QdwtIyEcikgBCE6xqWJlwTPRFQpEk/HVqfMTnw31HGTypB6KasJ8Tel3qna8RXbgqN
	 Dsx49bquO7OxAVRZa8pDgaur6+hMDiFb3RnqO4qjkkzFWHKrwYF+IcRbS68VsDRSGi8Ck
	 lwo47gqicL6Wlb8BC5G3XpQH4rMNcah3A5b8cAkO3JWfgS7zwYQw66RWIY1jO2HIGFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yjwdVPTR;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D620606A337
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D620606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yjwdVPTR
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8665653f0b6so2667674a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254911; x=1798859711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RazveM4GPwe1rfvm315KZO+dKQE6plmZFl7dh9xv9RE=;
        b=yjwdVPTRSo+R8S6VB+Zi6zDrRyMetlgZA7yjkKmRR3zfz5pwpAMU1hh56bLRU/ctcQ
         wskJKogb8lzez90N7kbNLIWkokLMGMexbcE/C0A8a8c4ZkZZhMSEGQ9mW1sgv/pzZLWV
         3xm3dhDPRhOzEw13xJxQX2J9hBlA/Wo8ugyOKqFUNXm8ZrBH7ZkSJAxo6i/LhJOylPpy
         GTWDXEuDdJ9DA8ex0327YlGaaQFyK6dN6Ujen5T0WKVOG3vF/dxs55qO6qs9IrQ59a9o
         oUQ8w74tBX238EYH0bonJsKTElNHeHAV42oA1YuJyCU6VNfDWf1DzVqrkG3fQncyXXXI
         Rm6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254911; x=1798859711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RazveM4GPwe1rfvm315KZO+dKQE6plmZFl7dh9xv9RE=;
        b=KrmoB+k/VxPExMGH7/qr7F8HoFB8y9cRJK5+ZvvnUxJLoGChzox0hvg7Wu/gSJKd1p
         g6HBq0JpB7JfLiOPy56AWrj3aB/S0QaXBMtIX+ZWyaDI2y4EsXGeLhcIgQkfGJlAp70G
         4zfxnZowkuu9A0PGXD4Y5qhZOr37huXeYJnbuhkhSHapVQNlgnE5hF5G5PDjLPg43BmN
         R7exoa0p7tnVaZtoOZaZW/zSk71LPPn00w6ZcABoA/bNZLJtb6wJ7eoPAjbP27JZFMbm
         FwjVbyeoqp0pK4t/Qp9lUVwXFh3M6zicTNh+us/GB4f3KpGHTv3W4CynQlmZqVeM7fUj
         wIAQ==
X-Gm-Message-State: AB4q+uE1qU7agCZcL01FmmhY3fE+C4TSSTYb3pQS58a036KIM2tjXMGa
	dkNyeSjz4foysLmUIWQRHxf71Bzx9VM7YRuxio2P1yLadV8CPb0UaWQ8N0K37mX9s+K4KD8oFZz
	rgjCVK0A=
X-Gm-Gg: AZFdTZdC5eVWnjEBIk3g0Zda0J6Udtr2AVRPjAAcH1NtkwUvMKbfejEhi80rV5qPy+X
	oPr5MAtqvpNim9LbshOEw/lQ1pTBtmXDEmYXa5yV0EsW+ljdD1yQveF6n9yRo+1STDdm1Qd6eHd
	pL1mgKkQfTZ+BuiPv0nL6lJj6Jbky05xxPbYGaetAr3M5bTb5QTBn/lCfBXegspTqlxmT7Ghjrh
	ao/5SfKxkHWYBXB3/BoeGR/alDKn5mDgEXATKLIF2MKPC3JKU0EEH4cJ00kWvgxVDHX5743wfxq
	SFTIYHy0wrTjPb9WjhDcfWq+nrfiMKWxEqkLat3AdI0tGLglsScvauTymY54D0IVnE7WIXW1VhZ
	eDcdFoDTiwns8vGvvkO9oPfpbN76AwC5DEWWJCO44qu2A7SkJoanuYRhsdH/yBynwdrsEZF7PFa
	ozeC+lvNzLLCmWRI/OR+dI51xHsqMZ/wwrHC6a08OfPE1oDBGmqoDmAV4ydeT534s/1GGa45yBj
	CHoT8SGPQfMXZQRcF4kzshYl+vhgXHgLQ2rRd9RQPNRAY4QuWeZVRroA2Ymd015c2DwI7BpuMVZ
	x1t4+B78VeK8dPOZYf8SBeB/2wT06PZosNkpMzJccMCWv7xGdn5T/XRapEiiG1DxcC/sKKkbpXX
	9gf0YkaBiM3gL2GvqOujcjrNyNUYFssJtq+mAcSA5mdftcCj1oEQAk1ZfAA==
X-Received: by 2002:a05:6830:82f6:b0:867:fa0b:9b2f with SMTP id 46e09a7af769-867fa0b9c4emr1022078a34.22.1798254911380;
        Fri, 25 Dec 2026 19:15:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 19/21] io_uring/wait: clamp min_events as unsigned
Date: Sat, 26 Dec 2026 03:14:31 +0000
Message-ID: <20261226031434.3144574-20-axboe@kernel.dk>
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
index fb1c082993a7..074cdf073ca7 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -204,7 +204,7 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
  * Wait until events become available, if we don't already have some. The
  * application must reap them itself, as they reside on the shared cq ring.
  */
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   struct ext_arg *ext_arg)
 {
 	struct io_wait_queue iowq;
@@ -212,7 +212,7 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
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

