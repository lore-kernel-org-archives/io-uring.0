Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833869;
	b=1AFK1Xd6HXwCgpS746ni+81ENohSC39N3Ma0sVIsr3VSVMd45dKygpnCDfMf9eQQwmpH
	 4C6z3rjha8QkK0MY4e45R7wjp6Tnq2/vRbp5UZbJF94ILRWYBcGSE223V5ZjcbwbNa9kN
	 8o8+oXBjwFqq0NdR7rAfwgtK4N/9QG1sJyMSYTNeOvJRTGi8DizX3SwlPzOJESHBVUUL1
	 0lw02RkWt5bqJCMVDFOGYq5hLz1CXBkyH0nvfgfTZ+9Y23G6o/LHBcNKpG6Y8V4vfhg7b
	 aOPtdK7lgq/n+5XlUPlG0Rw2alO0R8a2Pr/VguP1zQww5iqAUarJ9x74nUtHEHfJc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qg62jVhkyxCxKX3uFAv6DTJu5JC8+4ej+L+GrbhN3Xo=;
	b=BMxmX/pd/KoVImc+g1ijnTQb/mYnoBIi91nM5yDnQZdyGP4JGxoCauvONuuzZAECWok6
	 ie+q25ubh7iivoZwHTQOFnnx78wApaJn3v2L8pTwMC/1OCXGEd2Y9iXpTN3XohvZiAiv6
	 ROJ1LmIi4PNef0+8sURwhm06J4HGAqGf6JcJPc2btRK02OHojPbD8/Iye7c5RykD0/QiX
	 T65Rwk1JqoqHhs7IrhdAbr2TJwqavRbZgfpGQDUEpMKnWUKsLRvzRnKOasIm/iosb71Wy
	 BAlaNw57bc6QlBx3JUodaE5cX7AOmlRFOG9l++Dff8dNCeQe6sC3QOlHvzGsi1FicdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yMbY4s7+;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B388606A685
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B388606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yMbY4s7+
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-732d3364b75so5050211eaf.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833868; x=1799438668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qg62jVhkyxCxKX3uFAv6DTJu5JC8+4ej+L+GrbhN3Xo=;
        b=yMbY4s7+dOyIUg6o9jRb/q9c7wxTLYwp06w8mYREN6VkjpYy8NAjF3Fl6REzj2w7Oj
         r3uxJ02poudCOZPCE70EtndRoVoIJ6zoz7rhai1pM5J5PG+AXOMF5BmNdjZDSJ3BFaht
         7ZT90OeRaZxafHj0QVzuMEWu6H5sQ71GEnN19UfruJyviDp/Tvus7qK42F9gwrXjdKIP
         E3Ukmttn5MC6BSxR938HWwQieUXdlcmdGrGhqXoiKVXuY8xLkQmjIP5UroU2lYDZ92pd
         rAwipkVZnqKIpGyxm5CUdfhHYAHcpo5TUMrJEuda8qajcDNZ4k0/2RzeH+WMERDRQzfY
         uS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833868; x=1799438668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qg62jVhkyxCxKX3uFAv6DTJu5JC8+4ej+L+GrbhN3Xo=;
        b=Z2SKYbCSY8AYTmhERIBM8AcFdDRImbelZp2hrp1WyzBBAzwnwNnuxwRGaxgoYeWzNz
         /dSzS8aBcFzTllrOZmSSrxWgUPkv+ocmRTTh5ObEsngt4mImkaA5vXSQeby2a2TUEmzM
         qJOfaeTsisC5R9T+pnxTuouh0VyAYe8puRGBqsmN5vvkb237siTkvscrk9I/ZTv6ouBH
         zY45Gq6GvhalOXxbumv5NtsekBnrUiZ+v+St00aghPrEIYltblPSV9jnxxKa1YS0CflU
         dGZFyZAvOpZa+P9ThULztMJO9pOmeb0tYdYJgb7G8TIucrvMfF+Bc+OMOjRnBRh9iawW
         u9bA==
X-Gm-Message-State: AB4q+uH3ux4odj14hy4otIcDL1wjBvcEMEWSCwGHRvDnsQf6nQA/qmcq
	Bw2pEcT4RonvNATYdUCLPu0sxevWeHBQw6Q3OCO8n26zfY7WtT/J7HIoHQhgJPTKTzLUEuf4f4R
	zUjeo7Gw=
X-Gm-Gg: AZFdTZdZZwVeJMHBpeJDNAYLzWWjoFvddteJqDDbSPyzJUfz4SOg1plVvbKtQ0FYQoG
	q/4pB9mzSJ/2HHZqZTXlW4XpJ7NvpS+buD+PPZv/IldDGOezTu5pxmDh11L8F2DTYYjsZTn7Xd1
	mHRT2+DAJdxj1viJhmrdACiPBtOlA8Z4KnkwVgNDJVLBopDaxxmBTLIcwfIc95ajRBrz+g/JEbL
	0eCuzbRxmX7Awf8Kc+Lhy9N+9awab08VmdjcIoLTgdbelyVBC3xp0eoKU0SXI/TWIsJsUTpTceC
	SGXmv0J84A9DoNjdZLBWNDkyBMGqs2A2Mp+sBMObM13dGFzy3qoIF6PrnfdTY7gQld24Y/vEcG6
	N04h2guRjch6eEjU9jZqJB2PrF+W/Mvf7QruADYgKS1FAJ2RYB2nDHfLHf5KGTka+YDZZdcV9OB
	3fZBo1k9SAq2qwz7KYP61kma8hGuDIqDQwrSHtwaUHwe36MoMSGP8dJUF+8y4783twFbTHzQwTQ
	6RAxWFlRVG/WA7QPWOXjdqce4pOE5pptpSBFEhJoDdnwyGnU0gqpC/0xJbbvZqDs79dgvt25lE8
	5xoYpzJh4hOVn6sFq6JL4YI0wuiYveUzyIg+Mte5VpOK8zE9uhFAAt+tjrBH3eQ3+09ODnCcdIX
	slMZBth4foO4h4ZTAjKC7UpkeG1CvVYnBLU8Ir5Jo/JDJ3cC4pyJ7FLQ+IQ==
X-Received: by 2002:a05:6820:c2c6:20b0:727:f320:2104 with SMTP id 006d021491bc7-73ac45c5cdfmr17471197eaf.28.1798833868305;
        Fri, 01 Jan 2027 12:04:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 09/18] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri,  1 Jan 2027 20:04:01 +0000
Message-ID: <20270101200410.2880912-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244 upstream.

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
Link: https://patch.msgid.link/20261225032131.1539912-1-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3cde25ac500c..c8b01eb2e338 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -805,8 +805,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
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
-- 
2.55.0

