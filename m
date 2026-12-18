Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613109;
	b=DuaGqpqiFI4U0Q6rIpcWPcgE0C5h0EdTdoJYljsn3s1XV7/Qruy5G+oGfIFJSPPMBXZN
	 fXH5K/3ImZEtMwjqABAnv+W8dxDHePiXlQmXeJ5qzUtNTuGG9Lc9f1BeBuXHmYf55Jcbx
	 zeiN/5tpOnbvma+p/GuJHbVa7iabIQCuWaYhYtFmXr+SWx5Il8/ZUvr2wF9biZNHSHz9Y
	 +SKs+Nn0tg2kpd+zVy2+Qzv+kgHyT/RKICbXEb83L8WIk6SZUIKaE+PHughPkU36BqlKA
	 9MDF1Xr7u35tnKEYpGX3nWnkFEff/w7lolcz9oX4RIxGfhZzbmPEHFj53XOvpcSM4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d3OXiHjpZdyEgp4OJs8oSWGWBLxA43OHfIx5NjnssWg=;
	b=bWzLU3y4QjFEbinaKAi9pVFqUUPnnEkDcdk9oUZy/He6wFeMcsU+UiDIbzzMfkaVFweP
	 5YZF5R3/3Vo0rGRcW5svaSHEutklpv7zmvKk31Axv8Zja2pxBpreRsYTx2w9n7mxSFbIl
	 qmHfsgQwhW8/PJjEVSpKt503HUTL8cfQ/mDsHfy5pQuwFFf5Siv5tEWYAFAC/Idla7ORv
	 SJ17jiHsCzGjKeMEf4MQBB5MGog48HgWxnhbyztsimlSKzrfjUTgviEb0/vQFcTSjXqYR
	 Gz8rTX3nOkoXDw0Wt9p+7AlM+uISMuY0pxt6tW4Cem75E5yHpOHh0gNhN1ISVJyzKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kfpMO+dU;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8643606A333
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8643606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kfpMO+dU
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-58420540a1cso345441b6e.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613108; x=1798217908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3OXiHjpZdyEgp4OJs8oSWGWBLxA43OHfIx5NjnssWg=;
        b=kfpMO+dUPOHzlp4/Vw+6GX9qthkz+Ov3/otsVDSDI/9j1l6FiXEXaKPFOOsFX5HCqT
         Z5zybPkkuTN8a9tfxntK7X2M/6gXgjIA+35QuffmnHvpe+M9aEACu3vBoV8jQo05pN32
         d37m5WjgurqX8jHNbjevHX0rzcLA3GJT7znIhNmXuLSy8L4TwV1qT4ac8Dofo2DUSRt3
         JM7y9tXQlKvtwO/yO8nvTQNVDAYHA4IZHvAjiMzMvMXNOlG+Pxtw5zLQRJlSqhhEHfnI
         CWH4TGCLYRxNgxrRmjHF8vKfWpx14zKEsFxKtA4qoEgCaxNwePi/NYiNTawDia9u45Sy
         u72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613108; x=1798217908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3OXiHjpZdyEgp4OJs8oSWGWBLxA43OHfIx5NjnssWg=;
        b=PVghdO6yBhLYiTKNZm0/awzVrblm9vPy7L3ZGck/BFr3zEz61obC+DhDBdKM/uMh1t
         1B80z0tm3F0luBrkHRYlrNvR7b7HQ523feNUN43YhSE/b5xvVE+NG7UvQPUATNZenQv/
         ioG3nC3ZRGEAO5eFZX9/aG3wMIKxW96ljtzT8h/qnbfJ1VIjC/FG+nOR+UQJYs8PxBVz
         iz5bloUeERdtm6j5NGQUr9SbCggeNllk/uqULOVqST9ZQTseeekT5GokJMdqm5SWTevj
         DYjOf4XWK5iMn+0iMrKjGLpSHoKntxpqAtpYwnp7PzX6EzJiwEcAV8NRTSkYig4IJAuq
         bJMg==
X-Gm-Message-State: AB4q+uFJbaMbfLa990xgYw1ncY6QvVYnptq866Dfs7OjcHevwlQk/J0O
	7NBR56MRLN6AiIagKQ+xIsnJZw0Gxb9uYxd5BKzxWSh71toAcrxbbV7ZDVxBZ6lSv4q/gD5JYNH
	CGANQ/sw=
X-Gm-Gg: AZFdTZdw6a9iiXpfyk05ef1dp1QmHZK62O6OWpvVP8gJUChvtPFZXloh7Hsq5hZ9HCi
	hbUdKIrqVGnzCIKST5H/Q12mkNA0mATFwQdqCWDK+wgipG8lZKBIX6Y0Nmaz0vHYbEIlyPBnJYQ
	KLuNRNUFD8Wsma4UZQIYF9bHDK/53xgQtnftl0wX9yV+ejtepPZuKC/mIRcnbD0ih6M1F01D24F
	W85HMGXg58w8jKSBjY+udr08n5dM3Cb0vXBFabqb9CcQxUAbitcKl9uHD+p1q01Uct1vJyxTj3I
	b+uV7odeQuqcx6IETTYrQaevusuTmitJiqMzburk+T7aB28WfLj8QUqmvgkCyuSgsa2Hx0PMvub
	2psqwpS1iqTxaroq0/ZvFHSW1eliGPAwlx0dj1y4n+PU9Ibyytt8JJdz9rRzuijQoNrLMUy/a5T
	XwpMJCylFq5NM+90iAwUHNJQJW2UFCTIIQGO5N4jDXKTNu+Nuhxalb+JkY5Bzs2C1ZS+XPqPZ8W
	WwYI00d4Uj83P1BSDRYaXers7kVs+3d4PChwzmY4olUyi2APdsR8xKpSiXboYcfvIwudLIGeUcb
	VaoN9VT0/0oAd79UV1dfHg/zuYnA5CO/zWbxlZoLr4T17JCR0+Yas/t914C5hObCx5tzFEw8Pgs
	bEQoAzv5kTHiNHlvz9UKPnlCJPFHXerHm3M13I7JC8Njv6KVETCY5RtOSeQ==
X-Received: by 2002:a05:6808:c1fa:b0:4e5:c2b4:33a4 with SMTP id 5614622812f47-583c0bbc518mr2229350b6e.50.1797613107908;
        Fri, 18 Dec 2026 08:58:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 2/7] io_uring: only post the dummy skip CQE on CQE_MIXED rings
Date: Fri, 18 Dec 2026 16:58:16 +0000
Message-ID: <20261218165821.1683067-3-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit 2107751744287996a9bbcf40b5055a5b7fe30b5c upstream.

io_cqe_cache_refill() posts a dummy skip CQE when a 32b CQE would
straddle the end of the ring, so the real one can start at offset 0. That
only makes sense on CQE_MIXED rings, where slots are 16b and a 32b CQE
needs two of them back to back. On a CQE32 ring every slot is already
32b, but io_fill_cqe_aux32() still passes cqe32 == true, and the dummy
then gets written at cqes[off] rather than cqes[off << 1], inside another
CQE.

Limit the dummy to CQE_MIXED rings.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index da1e0a241052..93eaa2e5df15 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -871,7 +871,8 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 * Post dummy CQE if a 32b CQE is needed and there's only room for a
 	 * 16b CQE before the ring wraps.
 	 */
-	if (cqe32 && off + 1 == ctx->cq_entries) {
+	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
+	    off + 1 == ctx->cq_entries) {
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
-- 
2.55.0

