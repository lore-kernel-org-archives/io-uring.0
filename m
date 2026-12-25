Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168899;
	b=2vs+PdqPA4+pJlfWarPOace+cpXrqxjkWjA0ik/ErQj93ML44IffYjiUcoa3PecvzQRn
	 NEAyqI+T4cBELis5oOCeLwwTMms6UXZawHZ5j/tPFsVaPurMv+I/VOUtdcA5Ik+pFtgL7
	 JKV80PC/sKMbbVKh6M4xDY14qELrd4PLoRRhjD9t7SUn7cH6wxcWddLHtwbQEKI+Xrgu+
	 ND0AKp8LKyaEkAZC+A2tYxyV1EKJ2h3xEKo05PBFi6es9FYia/wek+9pbSdi8iQ3vft3l
	 b1dUaFYDpt9wR43hvd6werkDyow7ks2ttcyeFn5T9wEPSCzAG8fcXJdIWLtqWVWeAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zYUfwFvKQ+P6ro2GNqfSKbtBl9ZtX3PEhaQxXw0fNw0=;
	b=E9+bOuATHdVPthaendyFDGYI6I8ht8XxZ/WoMZiENGI5IviEtRpGLjRW1+O2tf3Q3POw
	 wqzw320h4J00cdYsTeEaiMuw8+noPs3U35yR4EWkCoLt7JTekf7eGdmmu8XIcCxAVlpqC
	 tUlHNE1/hZKSUA+WbuffRtG6vtfYP9jH+boQ09LJkjDFEek6r+Pzvh7pi57WQ/ySI2gEJ
	 XsJumSIOp51QpoTtcdx5d8Gf7HR0vKpFLonhnt+CLmhrGAVKriXk9PdhCP0rhz+n09wBb
	 xu4cdkh6KcRZzDdTeUovTFweW7QuYsVUfgmSxb6luC4YvZB0yBcSk1RorbV//Ls+4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=KUQpVYjk;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6236606A31F
	for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 03:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6236606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=KUQpVYjk
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso5351286eec.0
        for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 19:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798168898; x=1798773698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zYUfwFvKQ+P6ro2GNqfSKbtBl9ZtX3PEhaQxXw0fNw0=;
        b=KUQpVYjkDOwJtcXP0ndmkGayD7yNHSgSljwsBKngEkHg4qOJbaVGu9Sh326rl26KA2
         daogmohGGlpRrWerFgYcXgDpKEwgvMc6TA8Pz+O568KOCnheg/J1h5COhpqi7TCPbgkn
         gDypbFesXNM/U18yzPB+Ki+Lz/35h7X5iZ3kY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168898; x=1798773698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYUfwFvKQ+P6ro2GNqfSKbtBl9ZtX3PEhaQxXw0fNw0=;
        b=PWa34cmu/xpxQNmadoWe6ouNek+tF7Uvjz8i27zDH7BzyhWuTIypGagngRk35Mp10e
         KNBYd8bc1T8EUVkI0ZqSN6yFj/oL7kKm2XEDOe8yIa5/EGjS3ajXFWFNyuUueYcBXuos
         W1dhtkGhxp157Ktpc7neYhnzxlueFLxx0Rru1IBH3WKwPS2M1/I1dNrlmfFRJOJ0/Ry/
         u9jpsE1oIZCCW2mOilVaoomjq/Rdr+vOLEZ+gfNSEw1kgHkypa+fGhen1sHrz5AbjqlT
         MJIr4W1hyLrbIex70fhqZi/rjnWGH+rUERU/DnV6L5EYqltM9bVzdUp77vP0TfU4nPQh
         zmAA==
X-Forwarded-Encrypted: i=1; AL+hErFUxO3d9FuBtaNZu+lCG0idwLbc6o8aea6CKNLNUGobXxUyvRay1+OLe8nZ40wZ938K9Oqjix2Srg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1xPvAxnlli+YUjV9KEiZnw2Wd5SjFivyD3m75/cepJvRGtF5U
	6I7QoxxMicK81fj7gmeM6Zw8RCwz7kUml15ZB/pN2W+Um9zNos0j/EAHxMEGE1aJtCQ=
X-Gm-Gg: AZFdTZeUh9FoRnQLhoNPkAv6ggQ30Ep2bSrsrvcPgLuucHZAmgkqATnIQsSKmiWj6RJ
	1KLqTkrCdxSuRET73H1W8HJELFif3bwZNOeEZttilTOxJHqUAQNgtYkRGB0iSkJ2Oa6vS07K7Es
	5SOz8+VV6d7ddkXIZ13xHsa2ATg/qOvtPcdqmvt0wPe4ltnxovsqrrDVcfiVJF+kVRV+uIKYkXn
	CuR7yhoWG/0fcwBRwaCr/EuUv8iPq6Uy4P0z/JMDcKESf6cLK8cevEb2flecw7I5k8xUu1tY/42
	wj9nXFkfOitXCzuSojw8UHN3cJikWY0n1SROo1n7edMkhJ1hlJm/tQ/AkmnoV0z382wM0JNo/mF
	mtyrkVemj/AyIyoIrzPy4mRbKpbPCC+DbIcHoX/+OXQiXuBiL1WyYCYBZ7GmkdNuAeY8DgYjlmn
	dnJ/Mi0bvZ2CVrkztOOop/HPLGmrSWr7Aty84XGm2HLn3xGoG6giUkrl6iA5X+ErZFsqgyqbRii
	oNxnFLRcE8P1NynUby5kqJR+iSWgCKJfBDxq55E3c3PlhU7SopOqmrjehEdHvLky8r+MYscabp+
	nGzgpTc0ZInppu+78LwZsIJAHdsEJAEU+Mfo8ZuVdppgQsT+PitoWkNhPIyvtRJRm2SpnqxfM8I
	NtR4lPzY7JO17bG7GG9NvVOi25Af7xFYA+2kS33QQWB+B8IwpxuaL5Nh9ijCreZGnSobK
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38b27837dc3mr16431981eec.27.1798168897795;
        Thu, 24 Dec 2026 19:21:37 -0800 (PST)
Received: from smc-tnrt2-11.nest.netbird.furiosa.in ([221.149.27.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm58156275eec.19.2026.12.24.19.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:21:37 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jens Axboe <axboe@kernel.dk>
Cc: Hui Peng <benquike@gmail.com>,
	io-uring@vger.kernel.org,
	Sidong Yang <sidong.yang@furiosa.ai>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri, 25 Dec 2026 12:21:30 +0900
Message-ID: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.43.0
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

A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
is posted there first. Since commit 4f3c75125533 ("io_uring: check for
room before posting the dummy skip CQE") that is only done if 3 entries
are free, one for the dummy CQE and two for the 32b CQE.

A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
at the second entry, the check fails no matter how much the application
reaps. The CQE goes to the overflow list and is never flushed. As pending
overflows force later CQEs to overflow too, no completion is ever posted
to that ring again.

Cap the number of entries needed at the size of the ring. With 2 entries,
the dummy CQE is posted once the ring is empty, and the 32b CQE follows
from the overflow list after the application has reaped that. Larger rings
are not affected.

Fixes: 4f3c75125533 ("io_uring: check for room before posting the dummy skip CQE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b385b2a..d1e2c149ad53 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -804,8 +804,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
-		/* one for the dummy CQE, two for the 32b CQE itself */
-		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+		/*
+		 * One for the dummy CQE, two for the 32b CQE itself. A ring
+		 * with only two entries never has that many, it has to post
+		 * the dummy CQE first and get to the 32b CQE later.
+		 */
+		if (ctx->cq_entries - io_cqring_queued(ctx) <
+		    min(3U, ctx->cq_entries))
 			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;

base-commit: e7b9098db8b18fb4371855c8917f11a6a042a2d6
-- 
2.43.0

