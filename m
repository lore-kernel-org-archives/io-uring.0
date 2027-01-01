Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833788;
	b=ga3jAxNygXQIeJ3iw3xK1jw4xluOY9WG0jyWExESm4MtzqlmOG0JMDmhee0dVgHNj8UM
	 K5mIAtAHI3rNbAFrgJ2wU8uWS0gyXNokyg4o8T6Kpd3Kp1Pmh4VYW60m/Azk5sRnFMVZV
	 Apax5r1ZYkUbub8x9qsxablcUXQGp6jKzmczIfNZOjvLLeNlOtUlVpFuLKFJhvbhZO6JE
	 iMvW6P1bfVHD+MvQkg8TKcCEDN1J8uojGcfZoZcqAPLOWjyA586QfW4D7CS/hHRz3fZtI
	 DUQgZdPfjJWX7gtqhKxol5PNZy/TM7RGdrP5ibEj7XmplU5qfNJCwbAxLSQ1bbwRt7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fiEehcyA313XC9mMz+YU/OGtnl2gCDR8Uxoteicb++o=;
	b=m2VGnk6VZNeJhyt7VsxgkH/7G7ygnKd5MU+8G9wB6PYz2YmNedii0/5pFnpKj5eXT3VJ
	 OpNQYKC/c1ph9NBsT6EQrREoIuE67plktq6WHjfrFoj96YDjLTEl/gFBLw8fZmfsXzWZ2
	 UdRGheOEtcszEk2VaKiZj/BPgusSbA6yLnuwf9Wh0AX+/7ITJ2ygMHx1BA+OPrVbSklZg
	 wom6OR5pfLFJIXKP7dVDMwpjvRg71LvNtHZi1ceHEgSd5lfjHQrinVWmstcVvhKY3SaX7
	 ltfe/ipETu0+/kVHjXeBonlqjWb797EUxEGakPV4ivdm1IQfxTxGfa+DTXLwpNpyVQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xAP1RwNr;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD666606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD666606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xAP1RwNr
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866d2f23036so5092156a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833787; x=1799438587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiEehcyA313XC9mMz+YU/OGtnl2gCDR8Uxoteicb++o=;
        b=xAP1RwNrELna5N+Fm3xJeNcJ44KbBm7/NR9O76iJNx55xyWGLuReYm8F3hSdcWeOM9
         s0xzl31er2xrxbpjhtp1ebL/73qofHWqXdQGvDcVJNjCYBRXUqzWM7XVgx+5CHXDODLa
         pQFWdsbN+XxlOvaTTUf/le1nXhGsOBKSiGB2g0wqiwrzMH7ph6cmg15eQyGK+LJ/nwIm
         8VW3mz+UC0dkdgzbYSLUNHA+YDSQAKqtdqTLV43v7WlfN9LpZe2qXybwLPcA+TD4tpq4
         ZYarhxq0DtplvyzDsup1lhbdc9V+9P/D4MkPQTyPHc3wzQJolO/MM7iU8Tb9BtQNwCfY
         P79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833787; x=1799438587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fiEehcyA313XC9mMz+YU/OGtnl2gCDR8Uxoteicb++o=;
        b=QQz5CuvW4bz6yPzkgV3iAPKS7EhAWFc2HOPj/HyAHJ/5JGNETnYo+Hs64g5Grhn3gn
         8OER4DqwPj6iHWfD3yf0xvO3Hpgshlol5k71UjgRqQh7BkI/y6Eh/AhPwuabSK0S3hHn
         i711wP3BH1PirIsAMu/ZzqSd2zpSNM93MkPRPDZYy377CSDbLc6AOkzhzd+NXN/i7imd
         8vhI8ZbCi5H05DVi+N8qluzMugsHJ1sYIYIcXPNjXcx26cvidUWAOhyEO2KLV2DSOOka
         ZAzOv52ZyTFE4ff8IYnGosBSOA5OGgSGMATUwWcc5N5ZYR+3cc1phgmOMB75h+v8y+g1
         g9/g==
X-Gm-Message-State: AB4q+uF05RxDWwIKKh9EImozK33MCDSJAwOTm7MfKrLFHvyJ9goRTuOD
	NJ6prSW36K+1807VsmUN19Pp9YJVdxYHMP43Q1nCgqDVyPLfMpi0XJiRImGuR6Yzw0Q=
X-Gm-Gg: AZFdTZe4kA0lb90zVunbdweMb5Re3e7ipmn2uwbh5wQ+C1mGOXlzaxaqCz6bvP9jsP3
	ZITOz/Y8cdK2JGKPIzeNynwyA3HfsT0ROY1fpq1z2dRtlwaDBcH96K6xgkThimzOU95dyxfwxog
	ekNFU/yHYFJnMyQc9FxQ9bWrCoMyI1dyUoDIyN2nl6qaRSfhFqaDzWxLqprm2scg821Kvwx7H/x
	N4yPi7j3Dq4Q6sWkKoAKwdpJp61Qub06MCN1Vm2qD/+nDtOVcrKW1GF6AbDY4xbcocy6am8ooIO
	0Nl2/2uRU+dGcCPg5VQxJLGYMGLTGb52jAZhc+fahjo9ZEFsvaF7tw3Btoikqk2Dbfxb9kHvwqU
	pWVR31w+VRvb43OApZH3nKVZR4WeX69DHIwvAThHgnZolJY5xz+x/FolNqsdB/EBCapFStLIltR
	fBkSSjxItF/1LIpGlRim82UbJEz6lmSA93qQBYe5c2LuuI5Sy6WWFh6nCgcIDgqpesqOZhykZiA
	8bYz3zcG2qiKUuUvE0E6J0LCW+GHbCcQX/yu8yLIVdHLaolq53GNFq7GebBfO3JnEq+VnFgXBwX
	n6Un07i6QPjRACBAKr+aoEs6n3s6ye12E1n2gQWB+KwePNU0bIf8IF+IbPL6aPUsPQNUDnNOtoH
	9ZcmFpraPayXKwg7mLq9MIh+0kvOByhVwAuC3MGSqRoLMba99LBtcK1i2AQ==
X-Received: by 2002:a05:6830:440a:b0:862:af88:e9bb with SMTP id 46e09a7af769-8667b123ec4mr22580227a34.1.1798833786727;
        Fri, 01 Jan 2027 12:03:06 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 04/10] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:02:51 +0000
Message-ID: <20270101200257.2871077-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index f83d1ea76c8a..d89a4074535d 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -485,8 +485,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

