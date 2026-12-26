Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254936;
	b=Z61/1i3lmqc0Lhl4UTOK22a8IAxLcyvZ31NjNZyH05PLlUwQYtNQGeJdnJUbdVE6GC2g
	 197e7ZoJ9NL8wP1OS0777lMK9Rp6O/v48m33ghbzfb+0l5uVFMn+ttgqdILxE+7hgw0m+
	 nO9CIaeg38UL5P39rHv89enaREB5VpSzfWUJyzkst/TG1//FTtz3aVgIN3Q7OLreTh+SA
	 0+85Kn6++4KEHL+e4Lkv5XGfd+sJonixjv71AWOPBBa0QMVLMVs9cH4nL6dX1+GIgx0GC
	 w0A3WOFObq5whWPtUpAf9CFSNhrKTwxgysqs2X3ub+6b1a44qHnIqcrz+wGW2+tXzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXd6H8q9tjULl8248JBa7FeFyb8JjAfNbMGlzpJgNc4=;
	b=KdsVL6augsAPqsGE1CRw4/u2Quh97D7/2fBT0zU3FG8N+FDE1ytuNW1gt0nHzBTrRolP
	 tsnVJo5hxDDjq+yiP2GIiu6jo0gL5t3CU/9ZYKUudsEeTTVZorWJk0Qu8bm8vTMdf7sO3
	 afAaHVsgqzQQSIdBoAOZu/Z3HBdAQd1EMDubgLL5yKuXFzHx8mYWTFgOyU48hGZrt/kXf
	 8TFYumkk5pEMtIZ7APbNpMi9hdrOdgLg1PqS5/bY7Z9L8Rg9rDfejwhV1o6PmWp1rWcin
	 7+vHupMLYG8pKZo/rvP++Wb0jnLCym0sUAHcU10bAMphwo9db+lyfNigf+uW/VvOVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="LJ4zgAj/";
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D34606A322
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LJ4zgAj/
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5864cc3a8beso2468613b6e.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254935; x=1798859735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXd6H8q9tjULl8248JBa7FeFyb8JjAfNbMGlzpJgNc4=;
        b=LJ4zgAj/f2OiL0XEj1kF993zdaB++GwWJRzxxMiVvmoEaerJwbERA/AUPjtXpp9yXa
         B5PxoVbhS/VOdpNdhYKFAjbGxdS5pt8TiZ71RQN4NT2v0afIARox+1tkcI2sjaXtzdN2
         2W8AMUZm9FVTP/HpyHZUs+bgZjDBPXFEyFVjmGkkzvczXWax01HCOWl5YKPCjU45vBfG
         ZmU20dJKtoKM8adEVRU0ZhpBEV1nOB6COHRMR3nIux2ceqGYnMS6iUb0U3E0PFbr3hVB
         QhBFovAe9Fu/FuAhqJttdzxfLm74uGLaynK46lQIS9DgvMI0t+TcLtPLmfxrzGAA26gD
         3NMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254935; x=1798859735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXd6H8q9tjULl8248JBa7FeFyb8JjAfNbMGlzpJgNc4=;
        b=IWd5E0oMKRRVpcEb7yHWqAKYZ7CD4JxuYx79bESrLLnIs8CiRM0/4Hg6NKJAeVCDRW
         mJ7zlbVfPwnEMVWtHxdFm7IJWvb8Rlo0Six7YS3tcwQQ8a3RRiupkS5LgyJxp1wLl4b4
         LyGiI01tfmj0eABd1EUnWgAe9xAjcusbr2doId52556pFVPrnXjSUmK2v1Zw+ospF7Wv
         EpQzZpZwogv0FnCqDLhqQvQcLES7awZsF+vPImtu/dLYUItKEPbUBKAXZUY0OBPvydJT
         Ma2zWQNlFhNr7N3odTiULYGO0QBCsf3ycnmDacyfI88DZbC3vvzI7IJbL8h4afiyj2LA
         zICQ==
X-Gm-Message-State: AB4q+uGv2DY4jQ2w0gzim26c6A7x/AwWA5axa8juuNfpLXJbRu+DCttA
	026Dl5zrS11Hq77d7hpQ7PtF0ELUfo+nyA/dv+NONaNNayRfG+shNpPjFdEFTRSS7Mk=
X-Gm-Gg: AZFdTZd4jmbPh5bRELGmQca79+ocHcSEfSI4vE4e/6RudlX2jU7M81TTU2+wq6CkKIV
	/Bj7xwqCBsrA5W1JSg8OHR1UNhmJH4KWBeG1FAIGhtdd2OlDz9+iFW9ALtitXB7eAfAAGDpz6T5
	FfhZA5A9w+J+E0hz4vAdAe90EK1xVUdsRvUl2FLeClDcaGnwkCJa5nu9ndCB+v4worrMvSez4cP
	nOuxBPCR/H5+q6sx9P9XCq0gpAmYaSD+FCSpj8oJB8BTbhU2oDN5oedAebAV7zjLX9I9NGaoU2U
	O31QtzHEc1kLc0m55cQORpckAmXvUEPoIORgnN281GEXsH2dCFQDdc7XuRSC/S+FER5YM16PJHP
	2yK3akgM/TinEjwKN9jTRaPvBSXzDH8WaeRg8vFoI9Yn3YfaV4eb/wlxj9Wzwe53czSwKaMkgXn
	AIM52GE4bgmQlQmvlxhJQeND6RfhloRYt8W8BDCD8TlbFAmW3nbUjvYYdOZj1T+WhCUt1ubDH/J
	YhpB/6cEpf7bWR6d3/X/mdFFZHe+nPo0nIY49aJdxdS5DuantpJGLq99DfKjlx6s2y/A+OJ1qw3
	3rb7l3U7ejNOyzgx4NVW/P5TVCk1Uh9sCM8vqA44mWrWHLLW/GsF19x0nZlJ4Ab8aXNgqcr+lye
	7eLOqMwp/VLgxEARntnyMmo9WMdSx52J3XQyV6Pb9AktmaGQyrmylet4AM7nKXEKwhJY+Z8BCAk
	QtlO0=
X-Received: by 2002:a05:6808:15a2:b0:574:f857:6554 with SMTP id 5614622812f47-589a2727e2bmr10701223b6e.12.1798254935122;
        Fri, 25 Dec 2026 19:15:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 05/17] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sat, 26 Dec 2026 03:15:07 +0000
Message-ID: <20261226031519.3145372-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 7b60ba6c09720e1c730f759b46654713fc3091ef upstream.

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206042127.2023162-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index a0be9d52ad0a..7ea1d6242d95 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1209,6 +1209,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)
-- 
2.55.0

