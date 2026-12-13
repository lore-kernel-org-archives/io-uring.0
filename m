Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199427;
	b=o0Xm0EKtkaxRLAumsZJXXTQyw7bnOzzl6UKOfLPM8/Txet4amPCv05d6pSwwSjsv/naR
	 UN/HMWnlH+s7aU2krw+3H60teUzEQC2F6x5DI1glxLAk5stIzh9GKcKcFCihnCteXIU0I
	 U3yb8rmszLCDyZFxuIh7QdNOl409ZUrW8I1zaObZtg8yY+uhNzJ2Hj8rAeOM+uymsapcX
	 WSd0aTiFK+MXv/IK+UDvZjbhncoW/QirQFKI3tUElZZ+TfQc7AJsdwo5MJf93o+YAwkcR
	 SYCPgNBhqKh5oYf9vEU+8DWUh1Nu0eILcAH64MTB6xMu7+bsUgizdowCDLjPk3zb+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nvYNYTles6QpjJ8mRAe18vUxHQrHdNAaYAye8WvbGbg=;
	b=OEYAV2/FpDiVVEzUQ8aa5FPZcDzS1brhQ0pU+0SKHG9X/XIhigSOhC3Ve0qDRULvGeil
	 PFl25ZFMPS7jGUoRuYc0kv6CAYDtlGpXuR/jbs6p/K2Z8wCafAMRfJ8ROv1bAsSv1zL81
	 5bkOigbmDojDLtzoRt49/Qjezy64BklgpkrwJYvPNntKrMwxYWzY1fP+9eT9Bje0d3HQr
	 ikvWTLiy5PZC5PKGh7XfTE/xf7gbLxQFx3XgpDiiPKqWlIijaUe90xzM2V3QRhLL9Z7yk
	 PwDA5zbAHDmUpfRj6RunSOnpM0o74OacRUDah9Q0oN/GIA6HxmZVgDRfW/upR0wWjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fFBuNIRk;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C05606A33A
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C05606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fFBuNIRk
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57728d859e9so1730764b6e.1
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199426; x=1797804226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nvYNYTles6QpjJ8mRAe18vUxHQrHdNAaYAye8WvbGbg=;
        b=fFBuNIRkHRwkYAQ/wS73wd2T9XIP6WIu7XQAZvtDN8euZZlO3xacEF/XfczaRq53xb
         ZnOSIZgtTSLHbvvfGgFKHKrfitW0WofDyI0b2E1g8Hmp1ZqM9rOrWwi+nCgk1VRuQn+y
         1d4Wob+dyet1D6F3+jemfBkvrGb5bjJd+hAdd7URBrUJ8T1xaYaadOBu8SYmgAeJbhjv
         VwNvP2RGX6UInMxPMCVID5l/+FLqQm/TJ0HACJF2/bB+eFSR+Wa7hXpVumflnIBlQp36
         Q9KTrO7cGk07vQc//Kui+DiZFV79HFicoM9mYW/brGn3PTla5Je275NCFkgNSU5j9j0U
         fNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199426; x=1797804226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvYNYTles6QpjJ8mRAe18vUxHQrHdNAaYAye8WvbGbg=;
        b=UMACy+yM5Ya3VSafxRKLT8yaNNB1UfNg1FF9WOXlpDo5hQFYt6P8M/sgB5f76eQfPH
         rbpF7RKQflkoRy8yFYu5Z+yI8SucBkucUBCLlbDkjnbuEz1pvNvuuDW7ObmMN9qiJ6y0
         9cYE7QiQ2un1BgykKpjaM3DBSC1yvhJOKIXxznlb2uDQLgK3rqQsaM3CPFqybFiwpECU
         K2eDLJZLqxuE7E4zgU8UZZdyDWmFyS70Yuo6mhCUAVIsPu88jAi+WiyKQmq/bhyQO0NL
         xKVJZVDKM3LR81fF6fmdcaWpoGaHFdlvuWejB/8cXoV7Rfe2F/8AASOP5229SHmmK18d
         81hA==
X-Gm-Message-State: APuU4Z+3jEPsEcgpsl/wu5m9/gRJNDqeYspAhZJ2htsgaJDziLYJgXrK
	1V91wtIPBf4lxpoliStZ0HEj2P1MtLLiIso7uKuPfqjYV0jBmoanRGDoBjUWK2yALcc=
X-Gm-Gg: AZFdTZcEjl29CPH4t96ZxpR4GYhxGbswIGi9WnNmafxltL7Q607CJ39LMIEZRNF4GGX
	CIbQGwt38m+7G2vx8PZTGu6jPDGSMLK/CDgQcmkL57TcIFaSJWW4jNnrvDVKKhdm7r2ElLSc9f6
	9hH7Z3tJjLLPhQUWsG+VaV0ErhBioiYPHzmhdVlTbwv/XjfJ8mcKUTw8t2ZcRZNcUefhTmrntGd
	KKks7cT+3yFTp6HfhnI32PdmSZcbNHUDQ2jdUSmWPK8JVw/fMsHcXUsBUF0gvqTWa8zW0e67RZj
	CLuue9TuWAmt9yqr4P6tzuDisUmaUK227F1A2r7DL7HGeeUKp9ohlWfDZlUiKh4Ju6f9+C2odXT
	RCA1fRodk8Z9JLTa6h2levYcnDxw1BOH7XaUWp+jJPXqoer5lW8Zjrx+mx7q3btQvJ8vkQbM7t6
	UZZSuBQbizF/SC22mjbqUr7asLfE0PINwMVcOWVHLTRv14UfAW/u9CKzNvEgKyX85dmzEiPcvHG
	jBrP4WJvN2PtIK9H7yrQH3HmuBvjim5Vq4XnzfeyViRyQE8Psg5aezWz5n0AlWxI9kFFt75euc8
	Mgt7WpDHE+8Cht4NYfOoDLppKskyOLi7ldwTBxfDZOUA34SUuyhmKprPtblKJKu89plP9pcBAHf
	PtCLeKJA6wLLu4Y8qaJ2dD/p16Uv94jRVi99i
X-Received: by 2002:a05:6808:c3ea:b0:533:87ee:d131 with SMTP id 5614622812f47-57fedc15859mr5563994b6e.25.1797199425946;
        Sun, 13 Dec 2026 14:03:45 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 2/3] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Sun, 13 Dec 2026 22:03:40 +0000
Message-ID: <20261213220341.2620734-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220341.2620734-1-axboe@kernel.dk>
References: <20261213220341.2620734-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

Commit 493c207696962f0914aadeaf14ae6e423f34bfce upstream.

A bundle preview can reach the published tail without consuming all of
its buffers. A short receive into an incremental buffer can leave that
same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
without IORING_CQE_F_MORE. A short receive can also leave unused
ordinary ring entries from a multi-entry preview.

Validate the empty hint against the committed head before ending a
bundled receive. Keep the ring check in kbuf and leave buffer
consumption and the other receive completion paths unchanged. An empty
hint left by an -EAGAIN attempt also no longer ends the request after
the application adds buffers.

This affects single-shot bundles too: with 8192 bytes queued and one 64
KiB incremental buffer, a receive with len 4096 now returns 8192 instead
of stopping at 4096. With len 2048 and a 6144-byte multishot limit, the
first two completions keep MORE and the third is terminal, instead of
requiring a new SQE for each completion.

Commit 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties
the buffer ring") also made these bounded receives end early, so this is
in part a v7.4-rc1 regression. Real exhaustion and other terminal
conditions still end the request. No CPU or latency improvement is
claimed.

Tested the bounded cases in QEMU with the liburing-based
recv-bundle-exhaustion.c reproducer. Bundle/incremental testing was also
performed in QEMU on master and for-next.

Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.h | 12 ++++++++++++
 io_uring/net.c  |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/io_uring/kbuf.h b/io_uring/kbuf.h
index d1d00e040dfe..2ecd6443f26c 100644
--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -96,6 +96,18 @@ bool io_kbuf_commit(struct io_kiocb *req,
 struct io_mapped_region *io_pbuf_get_region(struct io_ring_ctx *ctx,
 					    unsigned int bgid);
 
+/* Validate a selection's empty hint after committing the consumed buffers. */
+static inline bool io_kbuf_is_empty(struct io_kiocb *req,
+				    struct io_buffer_list *bl)
+{
+	if (!(req->flags & REQ_F_BL_EMPTY))
+		return false;
+	if (!bl || !(bl->flags & IOBL_BUF_RING))
+		return true;
+	/* Paired with the producer's release-store of the tail. */
+	return bl->head == smp_load_acquire(&bl->buf_ring->tail);
+}
+
 static inline bool io_kbuf_recycle_ring(struct io_kiocb *req,
 					struct io_buffer_list *bl)
 {
diff --git a/io_uring/net.c b/io_uring/net.c
index 476ae9b38b63..3336b3a08501 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -901,7 +901,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		if (sr->mshot_len && sel->val >= sr->mshot_len)
 			sr->flags |= IORING_RECV_MSHOT_CAP;
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and
-- 
2.55.0

