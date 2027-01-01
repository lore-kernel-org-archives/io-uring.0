Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833834;
	b=G1mKfdxxvJCtev3QSGnGYLarIFnaxaYdlm4u9XSgDiu4+9K3bMwLgHV5xOj+0nU6PbNQ
	 zpV1FRn4YG/n9LtHE3LDaes1YX1vNuuXXDFsNTBxBJzl/ueaMkpoiw5TaHJT8CvgrATnk
	 cn/H9s8puyG22iheBWLFcAv5Cf4oF9iVqTcYbnrtWX7Bmo7ZMoLdSAac3dhBNaNJOl86q
	 a8QiHDkObZZLP1UUZXQboJahF/5jyVEIk+JDkLD5zBlITlKG22oC7iGq8m1jXrhHPisoc
	 y8i5bqFJV4f3EEgcuefn9vOyhsj5+v5nogMOVtbM+zC22/+jVVKiC8r1HH7ASR723pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qg9Pa+Xu4tKlW/WIy+0TTXLR/0B4XS40Sq896hH1VjI=;
	b=iTlzdeSFWOxMMQmEcqXs1lmhfAvZ50v1cJCzhc0fyJid7RWc5nHC2oDeOWUxqkqlUwfe
	 Igx8h83xyadr3EWjIk3Q+07USzV7iNfvSLoy7q50sI3CDsveQr14qbzis2tANKBH0VqxG
	 2LlIuPIjYBC2r5DcHj1LIfH9XO+E30l4QaQ3/b0L9EDVWD+8FKgUjoh5gJvh29ieZ0J0R
	 vCdlxqAXhXkYdy0tQw2yG31+zQaPh94b1pMVhCiefLFdii5kmSu4pXhirdNQWL52NI7DC
	 wwnF+rcbaWqyR431lvbS4pToFX4x+X8bOM9vTViXKuWDZdKIH/x80DC0u21P6hOCNOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iwyzQuF0;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79499606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79499606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iwyzQuF0
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-49429181ce9so5404496fac.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833833; x=1799438633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qg9Pa+Xu4tKlW/WIy+0TTXLR/0B4XS40Sq896hH1VjI=;
        b=iwyzQuF0MBAI06k5SL5OpJyknsI9ewHYpC7jKOQLziHpc2oJoeKkJTKlh7HDHY8SNL
         5OG3aYgP3lMIijkFYzsIGoy5RJTkd1NMHV2qggek6JeB4ECdLScWIirgbJS70VbzioGM
         Zx9BqA99hgQyjge3ckzipB4xZir0ceFxAT5Tqx89AjtttNYMVjO10tbRZBUGaiSNug50
         I4gqkpCdVfdptbS1X+jTmTcWYtEHnHcnaF1f3rjtIeFwnkSynijp8bY8fbpBiOzRcW7C
         lSnMdC5FjeuaNWUANQeMmCxtF8Kq+PdeXbBrxW/kbt23NxSajFCAj92t/Ck3Pm1r4RFF
         9wHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833833; x=1799438633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qg9Pa+Xu4tKlW/WIy+0TTXLR/0B4XS40Sq896hH1VjI=;
        b=iiC0esRQ1cQSPHKTOq0AI/UpU6uGM3RAPqVU2pS0UjhHCM/13+QOI9MnP1mwwsNRLO
         +KCTG+g0aDakYIqmt+IS2AMzSwl0iMSBYgaTrQDUZadKNHyNe0Kc12fczMs8L2kgZcS6
         F0ZqhdDwJQDkjyY+jb1f9f/GKJMvU1LzWgECG73IWIezZT9S+gglyGvTuzs6uEpezBQM
         bjaC5JYvW9qIVPzT12ncQjc5rrTk9SwK+/LjnvRqq82CLq9c/9je5vQAjmrPjpLVnual
         gqtbKf+WL8d2QuwWwJ1nDAFAjLaFAucWW1l6djYK6qqJyCZ9znQ0vDvehVNF1USo9pLE
         xkOA==
X-Gm-Message-State: AB4q+uH/S+X0nkTonQETadxX6VmMbQwonpKXDQ1joXBRGiYVg8rDJOWh
	G/MHE9++SjSGY6sQf8mdkF27BcFoAJBfgg8mA4fPvwnF7Omh8XKUOpIH3yVTIuv2toQV7sRGZnQ
	o/A06A5Y=
X-Gm-Gg: AZFdTZfXuLBOEin25pX3u+axRFJJZTYvwQF364et0f1tRVkhODS1o0s2P9CHpskrYdM
	OPioTXLa9Tl7Uis98VF5CApoQUSzG6S6x9oiwz5DDTC/p+6hsQ/jIwJyg0IXLzQBSfCozSjFS7N
	P8hliIv/vxmd3vJew5oJDr2Vh5cqKXVlSaD8tx4PfjOmbw9Z3FGZP3E/FL9ASGcLWFuOdfM9kfd
	mxMQW9/xCnd5nCLNIkXUakNKxqRf8KFryI6N9RGBzSbMzGSF+Lu/VQRDFKCMz3V+2FrL86ok/bZ
	WOluCxOTIQ+SuoAwX6oBM71beL1g/zEvU67qBDUEk+8tK73zl9OgtWpHFRUy2ipNgHstXAB0Fg5
	Xqlbblm2gFrA3S6rvkNc8fztMrYqZwr1LVQBAdy12uPvl9pQQ6hKqlbkKTEOJmJs8MbXm6EoLD9
	dzd2twhO3mkQK7x0HeVkJWRp8v3lE9K7UB2fyUczzzDyNLmHSerQf6F3z3bH6v290EhXZqmp3h5
	vqtwtIrbQjoQUTz+28GaRit/zFrMdc77drGvAgVT6cnubEOcwZoaR731q9eAuwC1cgbih22YYpE
	1R2pdulCvP3EFfU2gq0lLXKTV4P7zKAICJLvIGV4AXpHzcxZ/OVDOkJ3WJNt6wg8WZ46+j402fn
	OFjR1kxI7WBMcykq0cp3pZFYoFQqzc1oZIvxcBU4Fei1WA+/dTDJCB1brWQ==
X-Received: by 2002:a05:6870:334e:b0:48f:e107:8e48 with SMTP id 586e51a60fabf-51a77c095b5mr30841012fac.41.1798833833549;
        Fri, 01 Jan 2027 12:03:53 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 05/13] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Date: Fri,  1 Jan 2027 20:03:32 +0000
Message-ID: <20270101200340.2877106-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

Commit 6a3c25e545e481f632ea564c2e7a7fb4848e9c8b upstream.

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS lets the sender set
IORING_CQE_F_32 in the CQE posted to the target ring. That's rejected
for a target that has neither IORING_SETUP_CQE32 nor
IORING_SETUP_CQE_MIXED set, but it's passed on as-is to a CQE32 target.

IORING_CQE_F_32 is only meaningful on a CQE_MIXED ring, where it tells
userspace that the CQE takes two CQ ring entries rather than one. On a
CQE32 ring all CQEs are 32b, each takes a single entry, and the kernel
never sets the flag by itself. Userspace that sizes a CQE by the flag,
like io_uring_cqe_nr() in liburing, advances the CQ head by two for
such a CQE. That either skips the next completion or, if it was the
last one posted, leaves the head one entry past the tail.

The CQE posted to a CQE32 ring is a 32b one regardless, so just clear
the flag for a CQE32 target rather than fail the request.

Cc: stable@kernel.org
Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Link: https://github.com/axboe/liburing/pull/1714
Reported-by: Karan Kurani <karankurani3k@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/msg_ring.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index fc75acadbf20..9b3e789aacd7 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -107,11 +107,19 @@ static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
 		return 0;
 
 	*flags = msg->cqe_flags;
-	if ((*flags & IORING_CQE_F_32) &&
-	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
-				   IORING_SETUP_CQE_MIXED)))
+	if (!(*flags & IORING_CQE_F_32))
+		return 0;
+	if (target_ctx->flags & IORING_SETUP_CQE_MIXED)
+		return 0;
+	if (!(target_ctx->flags & IORING_SETUP_CQE32))
 		return -EINVAL;
 
+	/*
+	 * All CQEs are 32b on a CQE32 ring and each takes a single CQ ring
+	 * entry. IORING_CQE_F_32 is only posted to CQE_MIXED rings, where it
+	 * tells userspace that the CQE spans two entries. Don't pass it on.
+	 */
+	*flags &= ~IORING_CQE_F_32;
 	return 0;
 }
 
-- 
2.55.0

