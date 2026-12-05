Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512375;
	b=WGmYYKy0jv59HxZtkbH7ev/HroP3vgjwLbzbsgIMflVQQQTeK5j6mr5z0iDBAxXl4nVU
	 qVAdbwIyOpq4LQXFZsZBsVZ7d3CYJKA4KDWroXSGD56GpZ7/T55R7BXiUU/bmpxHu0zl0
	 LtKLlkoiAejuxawO9pj9yLN0U8dq+vTNhrVwgEEz4gpZ2yLhPktLpq1xKd7hX9oAP974I
	 25SXJCgKeO7897N0SoNISfkuS4YFsyE6O1fVCLkiL7Nl7vVEwe7WxKTk1Pwt2GV09Pmb9
	 TYN3aQh4SnFVjiWOzhUoQL1NbyqV1W3TzcrKKMA7stmXUhNioaCMYSF4PZMZtCoZyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IuXxb1ayUVJzO9a7jCQIDdyGv8bSNxfryuQa6vlLdN8=;
	b=n+BGB+ZVjB9IqTX4xZP8nACadLjHnG9NtnKsLHkbVLewKOx/Nx8tDSRYMYkcZj94Dg4J
	 88FyxK3waQ5QHfUIKwOrNPDlbuop2CnXpvOugrqSJnLRtRX5JUwztJsmKWOpa6WlStElU
	 ELiX+FqUq7uWeLt0IbWHRvDZgfJv2djsrzD02AArBqrwDstRjcp401iNDfTx8Cm/vwSz6
	 izIfTMmaEAG+oETxAIcwMiVXXr694Qb7Cm/+VLRhcNvzopOYHIADf9BW8C83dg81Mszc+
	 A7y+Hw0LcRECMzUL0pQh1NcN++ShJGBswJMgQiHfL63+UnIM/hCgmQeeCeS7rT2rK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GoGkdHN7;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37764606A333
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37764606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GoGkdHN7
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b9c2e78aso1164203a34.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512374; x=1797117174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IuXxb1ayUVJzO9a7jCQIDdyGv8bSNxfryuQa6vlLdN8=;
        b=GoGkdHN75zG9QKO/hfG50aJQDLgIivneqmhHM2Jm2bhhx+/I0dUx8MCUV8UvdDQsCM
         taRn4GFpJ3SG7/IuJouX7Nffy27dTMwBLGLU8YuJGg7D02Kb6ihTRESNmo/W8/ZQWUv8
         5txQ6k1Oyw/19Vt8D1dY7xYDZlvpHEDh+5XghYflHu0notFLx8bYCEmJHbGUKZ5I+hDm
         dBqhT9vCZu1yJKn3F+aTuhvv6/ArNnYVvxD6UIN3xR/ZP1fTbykbfoQtEkUSDWjzzYmW
         SZpdvIM263CLgjS+TgXT2QuC0dknBoFXjGdtKwVBNLCiyToafMiWoKKtF0KVEOGkyW78
         zWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512374; x=1797117174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IuXxb1ayUVJzO9a7jCQIDdyGv8bSNxfryuQa6vlLdN8=;
        b=zCmrHaIRf5WXlm6bNbdmtmMktAXE0bDuEJCFu7/MkFFCe4f9bcov7ZGu174Er2d90a
         K5r+JCowKig2rVza3uphjpyYzHsPO3ApnXBqkn5eVnDofqjH3Z5DUCKPQfwWWtFMvjPf
         icAXf/oOYinVUrBLrV2pQEJ3rAKD+h2/5+k+Y5GkS4JtKd0j/sJ3jQ+Hbc3T+0tLSkfA
         3CFjUrHez5NGiJoOURWE4NfackH8ThXr58axn9dKeGGVcEuleg/D6kvQa1/j7QL24m0B
         P9NnFHFwoDGLDi28pOM9suAelK9inNDUQKB0BnO7+hZWyNcam8N6BmIvvrejxharyqZj
         06qw==
X-Gm-Message-State: APuU4Z8PGFIqiJD+5nkivNspnS5hTFt0GZq8d00F129v6rk4Oizhtn/u
	1PidqHinTJ8LP+CH8wwCCwF9H99qrJUwqNrvjBS2YQxaUF8QoZUNogWPfzGJJzt5kvs=
X-Gm-Gg: AZFdTZcRe+w+iwO3Df6VYvEKXdPguufhTJK4r8I8QHA/20FKzra+N6P5fZqAkkmU41C
	wfsPvgLIOFkrYTFdRBtPyn5hqeF4NSuliNOT0vbyiZacKwvuW61zIetMRNJLGUMFXG+pmzzuf9q
	1o03OlZuWiKcljjGSChvjAFO3zdynfxrEkBZr2RiTi3iH1kwERNTnxuK9aITZHemgS4SOlCImuw
	19IOcOHXXwrNvKgcqNfpsjuaVXUjP70nGXNiwdU5EsNeH/7gK6cdD0f7SVQlBo4V0B3+JBxEJjr
	67uXw/37Tw2kB1eR0qRH+cre/VIPznCOzpMnLQeWDXuu8raIyC3A+V3R8diRy99n7+hGONefT3W
	OOb0azfM0gyEwsLfpp91QoRpaYn4SpAPC7jxNmDYszfnBfxmSS7rA5/EMTQ3hYRcC5Aqqv+CwSx
	eOlEIoYfJRpxBRyZBHwsCFO7uwuPLqO77Fi9HQwK8w3WrtWbMKfh3+QFd0ywsb+5vQmp7xIXu43
	80fp6pmfSWKrDriAQhkJMEBtsrYvcEUnjY2AZ5Ngd9hvy9lnmouBvKiBpIzFWVBCQbeOnF+ktpw
	W1CzbK47QgX+HuA6QE5xD0GDSpdbZEtDAlG38wkecfiposGdfkb3mUjltg4+CjAcSt0lEXCv0Ao
	xIoUuYVkUeBg/UCyj5ud8HPT77/LQ4OfA2Fbz
X-Received: by 2002:a05:6830:25d6:b0:844:a8bf:7dc7 with SMTP id 46e09a7af769-863f89d129bmr7257945a34.17.1796512374200;
        Sat, 05 Dec 2026 15:12:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 11/13] io_uring_poll: kill the no longer necessary barrier after poll_wait()
Date: Sat,  5 Dec 2026 23:12:31 +0000
Message-ID: <20261205231233.4140988-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

From: Oleg Nesterov <oleg@redhat.com>

Commit 4e15fa8305deecdf20233558ed9f7a8a62b708fd upstream.

Now that poll_wait() provides a full barrier we can remove smp_rmb() from
io_uring_poll().

In fact I don't think smp_rmb() was correct, it can't serialize LOADs and
STOREs.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/r/20250107162730.GA18940@redhat.com
Signed-off-by: Christian Brauner <brauner@kernel.org>
---
 io_uring/io_uring.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 7a05875d2b7d..11f7679eba60 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3202,13 +3202,12 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 
 	if (unlikely(!ctx->poll_activated))
 		io_activate_pollwq(ctx);
-
-	poll_wait(file, &ctx->poll_wq, wait);
 	/*
-	 * synchronizes with barrier from wq_has_sleeper call in
-	 * io_commit_cqring
+	 * provides mb() which pairs with barrier from wq_has_sleeper
+	 * call in io_commit_cqring
 	 */
-	smp_rmb();
+	poll_wait(file, &ctx->poll_wq, wait);
+
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
 
-- 
2.55.0

