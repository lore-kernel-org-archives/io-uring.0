Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613111;
	b=3GhfpPD3fn3p3idLumb5LX8W4RvIkbCsQYs9EfvR1H+zPq0uWZtBWC1d5Q5+p7RZnlq5
	 8IVsUr/0ch3+6w9EiLoCGGGW0tOH4xQPMigfAYFvsYZMe58zaBiqqDmD90ilt4wr9FBh3
	 lLqa5VV4WW0N02YW+DODcY0LrMsZbcj/Qgb7fvqtCkb232u8MY5yCzBMpFdp8sXqf0ffJ
	 5IfxmIDt0zMnSSWAoBDN8pqZR6UyCV+SqOdxd+27ifMji1A34gy63Ys10tu4qVdxbLaqh
	 xA4Z5RsE+AkX8tSN/o5jlv8m+c5Eq/0qnQRXMIolUB7Qvu1A/z1QjxJ/KULKsrxdsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NiosGxGlCCoQY/vL00uDH+66z6/wFnn2w2ZJ0ws/5l0=;
	b=SJRFGCLvpOR7sL4hXwEG/TV4Q53ystcZ7undfARgas4YUs4F7fRg7a+XMg8XsCLJiqnB
	 HL6PWeTcEizTx0CKASRxs3o++RCM9QrxVtBkRrcENbEcDK+BJ1BM17lg7pmG9pQ0nLH+z
	 sKxKj66sd6knzxXI5h30YOPnrga+ZVj0VLpS0fIxrsICVVxAD11dKVRJQTeE0EP5EMAa/
	 /Wr3oygU5mVfuSpkQh9Jtv8WDjJyzxIaXV96DZipVt0n7tvW6bLfII3FW6XRyCAi7MyPP
	 IEu5JFYmO/0qAwQJ58vk6GU0QVE0p74VM1PF/IYSFKMlW6PyEKSaLqsUCFhYhFGaGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tk1JZO7X;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553D3606A333
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553D3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tk1JZO7X
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8643d4fae53so839113a34.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613109; x=1798217909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiosGxGlCCoQY/vL00uDH+66z6/wFnn2w2ZJ0ws/5l0=;
        b=Tk1JZO7XB3UC1o1wzy5wx/sh+nRIGXc7Ka9ysIw7z6VLi75diryaYIGFA+eIZywjTI
         w8RDAF/km7HbM+gwWcfxHahX1tsdCsHGj7VNQ6TCSyIvTIoZyzaXsnVq7zxsm+NlUIy8
         Unii0TULUHTImkfh31kn/a9PqmPRuK+5K79yZGIy0EZ70udXvujmbOwMxUlDfjci8si3
         itSBYdjKRKCt3jsSC/Is8fXqEJx6RDhZ/O2BVbIRRq3obi7pFRjpqMDFB54pDLH8IoOI
         s4TXfZ8V6nQrRJsLlcf9MMGUZCPRmhFvjF0KFFGWzVeZHJnk0VzggnDljtWyGqJ2ZD1B
         EaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613109; x=1798217909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NiosGxGlCCoQY/vL00uDH+66z6/wFnn2w2ZJ0ws/5l0=;
        b=PF8NFwftiZ7Eq/BePZC/Pq7XTyxCE6eNS2HDvKPJ4WCB7RxltIWVGr9YpA3BbJUp6q
         k1yZokhLIKEQ/h26UDW4oENpu1/4krjFh+qigChz9i0GXpaStxsTLdAf542OazLVFrLY
         6bK201Hm9wDh3AhUTUYl0l7iTiUnh13cNv8eKDR7W+aeitFTdpeiaExJBDTfiacGzGca
         9D1s09oWqYMREP03kuwBDsqzePPLWTBKsFBFtqstVl6/dcXSz1JjE9gtezSwRKoxltMc
         +Am+EWRHMd7WTlNwv9kw9xOZThkzqvZ39TXR1KatBr11eKufqWSDDyn2NUW//BdAscE+
         oUWg==
X-Gm-Message-State: AB4q+uHZRP/TSVQ2LF0D8gIHgsjcjJA6G0SYd5/VUOoUmPMExPEQjNK7
	x9Zi0JxVGLGcKvh3JNqkLiIVObHSOjjDnVlIRNzkH8n02eSxxpfemw6YsdHTEh2q9/U=
X-Gm-Gg: AZFdTZc5BpHyjIUXC4O88R1F8Ym8UZi5wfvkoHkUgMk4rj32SghOaWLgngUfh2COrXY
	EFvQwQkTB2YqKLOOc+HkjisWQLWTknvZ3ApTdsAtgWZMPMV6rxyMdp8A9oZIlQPNacyQP40ZX9K
	QM84qzEnUU95pZb+iiq9vkIvus2TCIPRMiKWIrkXvqRLcBmxdHhAAPOKveu6Q+ej61poMSDS/Py
	z3cIdufuncwxARowIiAIRxqzm4fdhO4y5GXSE+06ctOD7lcNs5MbLvqHrFEw5lDltf4xFXHCpdi
	XqwNVtjfsuiJC2IYFdCyzm2Y6GhvoodD6SnJAeU2LyeHWZKi9ztLMsvtH7+s9zx+9PCz+iuqKrE
	cp/zTukeqiH9Ebo2y7OJ/L0/GMpv9a8qAmYK7waGBVjPiJxom2jC4bjlJ7E++QjMzHaNQngfTIX
	OB8jIM5RVAXDnr5xfpHFVYUYHfTKBPbRPOr1km+CG6bq9xRiRACCA0rRrbXb94HN/sH25JTg4xd
	0u6kipFU279uOXTOBShAF68jz7nfCK/RHoP7EhadpTBp+1fPIrnkgqmdXbV15aymguEphZO61Lx
	1GtxkdNYMHR2PCSKn3zUqOKcsLArKRNi/4ULsRY5filmeQZtR/Fri0ttXdgkKbs4EW7pr9cCHML
	I/6XYv3NLcYNTVMJPItZtfEiGBg9EwO6rfNU4G7pco/4nEHmGgjP14ZAzxQ==
X-Received: by 2002:a05:6808:15a4:b0:4d6:90f3:74b1 with SMTP id 5614622812f47-58272143ec5mr4438043b6e.49.1797613109282;
        Fri, 18 Dec 2026 08:58:29 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 3/7] io_uring: fix free entry check for 32b CQEs on CQE32 rings
Date: Fri, 18 Dec 2026 16:58:17 +0000
Message-ID: <20261218165821.1683067-4-axboe@kernel.dk>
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

Commit ab5853c068b1d654d7c4a535417ca3eb3e67403b upstream.

On CQE32 rings, len is in units of 32b CQEs when io_cqe_cache_refill()
checks for free entries, so requiring cqe32 + 1 of them means insisting
on 2 free CQEs where 1 is enough, and a ring with a single free entry
needlessly goes to overflow.

Check for a free CQE directly in that case, and keep the cqe32 + 1 check
for CQE_MIXED where the units are 16b.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 93eaa2e5df15..433826cb048a 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -881,12 +881,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	free = ctx->cq_entries - io_cqring_queued(ctx);
 	/* we need a contiguous range, limit based on the current array offset */
 	len = min(free, ctx->cq_entries - off);
-	if (len < (cqe32 + 1))
-		return false;
-
 	if (ctx->flags & IORING_SETUP_CQE32) {
+		if (!len)
+			return false;
 		off <<= 1;
 		len <<= 1;
+	} else if (len < (cqe32 + 1)) {
+		return false;
 	}
 
 	ctx->cqe_cached = &rings->cqes[off];
-- 
2.55.0

