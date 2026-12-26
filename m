Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256575;
	b=c8/eJBti1YkpAsW/dlhmfvGq5IKlWArTsrsQ6ffowgwur0XCsCa/+Xh1bZMqvBlwI9SN
	 3yMKg41uJHPntnaLJcGmJrnLSTUYiSbusj7AoLOnQQ+KtKIW8WDoPiy2YijDJHlosBZCm
	 ao4oyqZFKRrRGuFqPzPOrYm4tF++RafvSRwR7R6/mn3fm/wMjbMqqrsT1FN+8cwYGzwZU
	 YVJJ70YDn3zYkwLjz/v8r7JmbwXD6cUk/3MiAoHrcvLUWjUZicm2nYc2iWNEKUuMy1lnj
	 cFj0j4yTyylVzzBPif7ByHIrCRF3T1ChXNNg4CyjQLIWFllhrZA4p306c6fwBZUDV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLsynrasagu08/CdQcat63zSEcgwgBZJ8JNO0xDPZOE=;
	b=VAhSq57tkbLvclBs6rF6pZ9yUao8fOpEtMCYWlQmyPQpiIT/NavjLREBFcZxO0PCibRL
	 YQaoiwcWcueTALeDS+04smt3Y5XQcGDSzf1WwjS7o/hD9TOrExE3tfMjYs/oUM6OE1n68
	 ul4rifyRamwV+Ub3hfSK1ol6F+wlJzp26TCcvgQUGvGs8haWxttnMxtH6AW3V8w5KGCPw
	 QE4DA43texs9ySAgpVCWCl7hwIbSxfmWeeZhWj3yfJYeOCv3iBnnVCHR+LJdxKxPxRSKM
	 ppU7LiIll/mFqKn3YpOxfpUMSYPHa9ziSSo9TF0ZYhOgMvLJww52hWyktcto61c4ZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="y4FsF/f1";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62B9606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=y4FsF/f1
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8661bde0190so2694705a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256574; x=1798861374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLsynrasagu08/CdQcat63zSEcgwgBZJ8JNO0xDPZOE=;
        b=y4FsF/f1glevkinxGHoMMDFnAuH8U251lmb85cOFNzLa+ulT8Qc4wrM/teQob++Zul
         0poemnC1xyHkmbgvKVj6J2hqBNmlilt7p3uzY9fu8A4azWoXPR5K2at+gHoupx1k0kUa
         VSszWDTap6YymOrfBxLXxyiZ2FMCnyMncqDlhxsV5BYT+tN9tNQt8DZhQ0MvudesXyFd
         avMTfVQdowfqRMmkPT0p5MhJgzDnbZl0N2jCHlQY6OCxP0wZwVcL9CAC0Hr8EK/2iWig
         XOJn9c2oq4YK8FXbeHCdtphno9nYzIIrJBcpj9ps0ACMFEKsKfsoEiO8f2EjD84W7JPq
         NIQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256574; x=1798861374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLsynrasagu08/CdQcat63zSEcgwgBZJ8JNO0xDPZOE=;
        b=fgd8wUzJwjo+50vq80Jb4Fdt0tnh250dcRai2n31udjLP5qWzAlSohkw0KjMo22nS1
         uKuD+G41stn5NWBjwkVh7n0G8dRa+LNhidGSk39n78mCHjzZEF/O4FB5f8zKrzLlvpsH
         8os5giNS7jdmCUl86y7DXhMJHLzFBOZV9UXP5T38zf+KBtYiZeRuJ4qhemhqB5gXvY+H
         cYSVyS6APSeNXsspOgwK3kZzyJGKj4yjcOsGqH/B/29quJzmmQjmDMzpsj0jn0sreexP
         a1knlUzRy5V+vGUdWHNbbCUeZr4wU+6PsxYjvgYiKSEq+0tsnDXHt5mbxVwud9WIZQcT
         3bHQ==
X-Gm-Message-State: AB4q+uE1K0qyuwKEFxx+8sRBIGdp1kPI9AMi/yRKtoNmwe5O0e16diBm
	bMv4OZ3PxWs9WIDJnKsib7gf526ihpeSqgOnW8P6vjigGtbOfNGTpCCbAVsy3gPO/Jk9cax3VUw
	yUODLlDc=
X-Gm-Gg: AZFdTZe5VAlsAY+aeVkg49fBueIotjB3rV+UAyoCFAs72jPxQ89FfTObfcQ+T35Hb7Y
	ggMRhg/OMX3q9+vZuvxAxg8IoUs20W2GpKaR8N29BXO6U4ltt1rBha58nUrcn75dAmLTCotxLki
	FYjVUJH4a8+fYyj8ANRyJlLvTbEqmBm7egLvldNGZYApdNYuQNXVNtGQI7nY21eIg1f6dmC5OnA
	p8QmDkdju0bJjTHt7l31tiYpiVsxebCiN8I2wx8IzKAYEMQ8Bc5i8NmTAxSnKvpuqx6b8RD5v2c
	5JEXbBP/o10a0GtaghbWmULqnsTU8PWx+vj5vfjstWBEbolARdkmC9MzbqK6yfIQh6FzdC7SBnV
	YvA8YvHzKj5X/CwiGDqj97JWU3NYtbnhLUhcYMIf9CLGEqJ7UL00cmMmp8QMmgA9XdbkTm7BztW
	uBxljMPmvdIHEbOKy2Ulcc4HyvuAWgBmx6XlJqVa0TGMKKVT4S3p4ZN8IVmK2/2tzqFnQKritE8
	2mOyWoa/Yhp8kTnh2JvAaR8Va9peezDYZc42nhgORAj+SouM37iHeNFwiPGsGNxrx+IqpTuzqGe
	4d2qpQauXHn+slBFU9JRN5EQYNgFotq8BicECA23EnCywxoSs1y0p7k0eOmvrr8JTXqjeScIs2z
	u82IL1xhFToHCzmuSIilK3l/IMA6Ce2fu4vJcMJPYLIlUfLpBTn6WSf+WH9UBeIY2718Dm797uP
	9gNt4=
X-Received: by 2002:a05:6830:4c0e:b0:862:c685:84b9 with SMTP id 46e09a7af769-86683fe3f95mr11248398a34.10.1798256573780;
        Fri, 25 Dec 2026 19:42:53 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 10/24] io_uring/cancel: skip SQPOLL in group-exit scan
Date: Sat, 26 Dec 2026 03:42:17 +0000
Message-ID: <20261226034232.3326424-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Zhao Gongyi <zhaogongyi@bytedance.com>

Commit 67597874f25097d8e22263205f0d10f168fc5511 upstream.

On group exit, tctx_inflight_exit() calls io_timeouts_armed() for every
ring the task touched. This takes ->uring_lock and can wait behind a
busy SQPOLL thread even though that thread owns the ring's requests.

Skip SQPOLL rings, as io_uring_cancel_generic() already does for tasks
other than the SQPOLL thread.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Link: https://patch.msgid.link/20261210160535.54513-3-zhaogongyi@bytedance.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e6be39161fbe..e96facaae369 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -621,6 +621,9 @@ static s64 tctx_inflight_exit(struct io_uring_task *tctx)
 
 	inflight = tctx_inflight(tctx, false);
 	xa_for_each(&tctx->xa, index, node) {
+		/* the sqpoll thread cancels its own requests */
+		if (node->ctx->sq_data)
+			continue;
 		/* unlocked read is fine, the caller re-evaluates until done */
 		inflight -= data_race(node->ctx->nr_notifs);
 		/* takes ->uring_lock, we hold nothing on the group exit path */
-- 
2.55.0

