Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833846;
	b=RcXkS/dsESNnh8aYxdSYPIcSr6jZS/32w//0eN3ytuawOysNRuE5TepfPUkVirhIu5B9
	 +Lc5t/Rv5LCr65CiL7Rxt9dTWki7d3szDQwi8NXdJ1pctlDHt+MMOBqcyNJ8Ap2PwSPod
	 85ptlEXRRVyEo/b1dIuwCcEIItcvKWpX9d8BuA8l8CpzOIShp0za6x12iXov/ytP3bg+F
	 Fh6yN8JNa+MyX+er0t6bcSCxpjZhTFkAOWj6XheAIfveYN96df6ylL34HBzzEbY4MnPfM
	 h2vBY45ggfvnDudFNFcQ69WPz3OnEh7G8le1wyeGVyFVRPyvvVLjSdWWom6cp6fBuKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jj4OXegpgsdhLF3XYGFGKFhHMjeNJbyAPmgGupZA/To=;
	b=IParmhMl2yqJK2SdeJdomTL6Aqt2iS9xkSIgZMKkRb/acwaIwdDgxXrbGju+9izOAC6Y
	 zgN6eMYzQ5+oCj35eC/HD8fJISu17hiChovT98uQZMLAJIqKcFI/lriDBLy0T6vF+iEWJ
	 OD7DMG5S4eaLjEJisUM1QCP7eU312wizjGFe6AU9jxDTiRPVP9t/IKJZOVERc6PUF7ZRp
	 MqccjL9RVojAnT37nn9ug2mk8Mv4a5Auxz9Xz8MJBNNEFr33SYRrelcw89Ysmv31mO4q9
	 5BK1zGdbcIFT25/AMpZCdrA/8YppdQQyrvzKtULqiTDRMTMteWU2mN7hBR/tUrHOg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XFFdcq2f;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09E1606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09E1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XFFdcq2f
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-52255c64a19so4910054fac.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833845; x=1799438645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4OXegpgsdhLF3XYGFGKFhHMjeNJbyAPmgGupZA/To=;
        b=XFFdcq2ffq9uDEJBCdsIZbmWKJ0+C/YNodu058bCWqrnfTPUNcWbHZw8R/DPeT0n4I
         22GjlWxWtk72vhM6icmDytSfLgecP7s6eJ3yjc7oafWMubC/At+TEpXGIKVBjk/qIKl/
         PumAsYL8OoNlSChOhv3eyPimMi22EOa1tlXAxAKO0huTnGXnJmQ8RAVPfrkgAmWy+xh5
         b6oZNNJSE4TwZsEMzCHky3Xdgk11ejZ0syt3WDtIJJeNpYQw54sARqrzqkFJIHoluiF2
         /GMQ28EBQmZBJqZZU8mMkov1K4ZlkkYDJKw6UPsdF97v0GySKez54GdtNLkBuTMt0tmo
         FF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833845; x=1799438645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jj4OXegpgsdhLF3XYGFGKFhHMjeNJbyAPmgGupZA/To=;
        b=doj9/vPwjbiqjGqunETNyH9Fg2m9DCLXSVyPJQg69kc0q/QDG2nETH9KDKyGtmZIVY
         3CC3nSgDzKGSxuKBqdm3d/29nbhcKzA9lVwqCnGzLMz0r27ZU2Y+cViqNA0o9RirK7L2
         i6LEaO0xeblHPG6+1VU/CLFzEhnmpaNI9MU3/zmjJCaOfq0lT6HnW0ueR5gBCJVX43WO
         K+il+hjWRfunxN0HWjnHU3lmyr8nbkL4V7lvDMT0UAALmxytDFTipqhNZqCj1+w6HKKR
         uQM9x277S05+2cOoHJPHxGHrppDM5ztaBtw7jcscMr1abNnhmjVpcktfCqL+J/fChpom
         uI6g==
X-Gm-Message-State: AB4q+uFX8zjkh1uP6YgyIa5Ah2L1181u7MKRnNJYZ0ONq3BRXwkPQPFW
	/eSc5YlTG5fBcfmA1eRN5G40ewUtkG4CHoLM9PiF3FtqaKQsZomyUE9IMeL19vbHm8w=
X-Gm-Gg: AZFdTZdy9rvHF5X1oL9+78JpO5Iud9RdQC4cJAvI/VLylsQrfIYTMq0HIhOTRtmH3nd
	J5c8Y7QXd9WZCUF3bdCfar3Hd1LE3TT1CdefL20WKgxeCKyw3YOeFrebA8uD36ELTRy2wOtzDy4
	G42urOgFCqz5PAog9ZyRAfGahJ5l6VOKTJ9V/5uL7fbd4a2nwqYZKWrLA4Uw5NbA6rM2dhzZSgi
	KB5q4ASJTkqd6XbQrS9vOxqigoMuaUdlNtmXZu+uegoQ4Nl5PQK/id8ZtwARk5rEz/U03lIW8BR
	LXur5fGinucsJ6SCJfB02WvOB5N/Unr6zFkRCpx+Kje4Mji8UCAZVWeqbgIL9uJnRgyH8FHg5Tb
	vmGQ8zIp9WbNTxDTPjHpq9vF6iuvBV0PhBE9gu0ni/HZ7JQbdbn2kI8eaY1nGJUWZ9jC6/Tmhlm
	lgDTR6EmNGAjMrRzOZA0F2kitRWGqSWL3CrSA+AVrDktqqxuPiEULDefFH96Mw9iiNp1o5iTMcH
	qwaNPs1jPHWwUeJ6+ULozQYEOhhfHXKINwor138alBiWPgsO7cljTLYeg1NJe5vCg2ulSYS6PpN
	YOIcZo25jebbecSYMsVx0EWwRzDSFWSp/d3qyxrjY4IIcJv4QMrcSzhEUs7vX8hiU3TzSflPrQh
	jMc5zKzdmhbtdZsFJ+Q7KB/dUSuvVa5ZbgbyDmkY6NNq8KVnL7WbCQF8R5g==
X-Received: by 2002:a05:6871:2ec6:b0:4a6:a925:e13 with SMTP id 586e51a60fabf-51a76637b9bmr29464518fac.14.1798833844671;
        Fri, 01 Jan 2027 12:04:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 11/13] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:03:38 +0000
Message-ID: <20270101200340.2877106-12-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 79a107c702d0..82929ba7bcb1 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -313,7 +313,7 @@ static int io_sq_thread(void *data)
 	struct llist_node *retry_list = NULL;
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN] = {};
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

