Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833893;
	b=qb8vv5V+otY1wLM01kwpOujAzdMfiBdgt1fVXZxBimmvTt1mXFuDyVya9eIQrhWubNob
	 Q6mAJyS0RMZESpWfgwEF+dRBKWVfNr8ZCpw+kRDSXgnc6cGC+NaLXAufOZSYXpxyIPJvt
	 B/EF/pIfN8OCWDRqLI5tn6ZUIjlM8zLFI7i2FBsEGQZKneTN6MgSqCdkVy/NNlTdsOrst
	 cXGL1gHdfSVeDRUSdhgpYjHys6WfprTLiYIOFF3nLEBsyWAhCjeL4kNQU6o/dW+uq9SrQ
	 PzPrdOSzM7aMEAEqepj6H4wUaJyor9MkhlWbQS4D9IyqMKwvsoatBMHY1sjEto1fzKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EKt5oFH4uWiqVQnrBuSMKUWeUWABqlMi5R+IDfCwqek=;
	b=h+wL04vR9iw0t/cAFZf2rggfYg+4szPGdcfZMW1NAOasmyzb0n8fyh+odOvVLIVb7+Wr
	 wZ4w9c5G+S4gxWlF6O5r3bCJVOm8lzdogImweEHLpjQfwTAoEpL2Qi97WbpZhpZsxaX6K
	 PjWaJ/KEEZa/ZghVNUR6Y0gkgTvxmDiVIFByMt8W1I8JuvZ/09Y7LE3aIbMtFCWCnjpLG
	 Mfw+sR5kkjEEa6Z6JPbhR1nUbsRcGk+mokIFWbTFu11Ovsfz2G0jWNVKxtAkksJitLCL7
	 CFRcwQU0YwzfuNbe5E4SkB2G7z7z64JB/GSCwcvXuWaLmqgETGisScthap98G9xH1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BAfCsu8s;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F04606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F04606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BAfCsu8s
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53dbe9b8d6eso6314312b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833892; x=1799438692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKt5oFH4uWiqVQnrBuSMKUWeUWABqlMi5R+IDfCwqek=;
        b=BAfCsu8sptkzBhTNZ6KVIAaGFyCPGKlQjlfzkseftD5S7I+n917JxDtd9Dqy+5lNs0
         uYUlMiXE90qFVZIkai4JSp6oxzf0jkBvkQXp237z9C2gINnIkTQhJWtWQEoH7RYk1s5v
         LzL3aENkpX235FmAMOOkO0UBqisFl7rzMY0DCoLutxr+PXioTdt+/ttYDkyHOSM3yzXb
         NyCL9vfR2cfFcGIz2tbzp6RPdvkIKCg/UOqSTqtrk3xuB1eVOWjCxuBtKQwbodhLWYon
         xucK12oWb4pehpg2UrdRV7iUhN78Th82U+GHOcssRnMbLwt70Mbz/qifuQuljs92XCAK
         Ab8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833892; x=1799438692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKt5oFH4uWiqVQnrBuSMKUWeUWABqlMi5R+IDfCwqek=;
        b=D3eSctdjOZ0VWXHZEccd1YX3MPjXo+2ASrOOdz5U8FUYmhrvW8HIyG6kK+2EVK1qHQ
         wxdPL+eqIlVopKns82otzCznpE78/qrZcFXVVqDTqBEFPyalLGuMbN2FElOlftXxj3VH
         cbIKR60rxDGbJK7BkUzbz4z1aNEYLwfSpfZw0p1odrKf5MhitqIBpnTsnuZ7VoAj6bIx
         oR+cHtZtJ+z0rC6kKmj2L45k+OgEb77pi8YxY3fDLNga2teCBx0D7s8tFfPhEVSG7Tii
         gKx4tniF6qHFnSt8wmJ5uBVcJ35m24vAoiT5IXejGxZsWZ8w2+WaZNwlyW+TwX2bSF6G
         4aNw==
X-Gm-Message-State: AB4q+uFeRa6qP7uX+RzIxGLe2h3MTR4CC5iVjQvp/p4unh7ONAjwJD2W
	/PCJjpC5EMLVj+x1QWUtHybtGeR9Qfg1gQ5punLUjsz8vQ4ZQp+pLNVVKgbghamzTUPao8JKdR6
	YMV1OUxo=
X-Gm-Gg: AZFdTZdcLH4tbv2YZI23jaIRTXrXHb0jjPmelcNNvVtDAMZbtKqUKsTV0RkBmdM6htZ
	RmH3w3LXgTiM9sJKGujNJenBk+sE/Vz/q5a0Tz6Pl3e/bavUOSPSZUkPkhNVGh1xmZt7fBVsepI
	4Qx3ICaDsnc1ioTJaNN+aRAW7eJ670nTfxMrtUgST6gVU5A452MeUW5uOk1O62UwU8SJGsI0XvZ
	NNH5loiWqRaCawxzDgn+E64W0VAaijksoN93TXhn3wElUBQ2wD0YGLl9ADbA2QtvNuIu+OXmv4+
	8JkXOGFfJYx322oK1JvZ9ZZdAmzdw/sopUH+vy0wJt/RqIz6aGU8iaFhho1udxN6dYrWdCBxlYS
	49WLTmu/KwCjb+45+z2ejdjRrNPN4iDLPKZ64lr58YQK1BcxMSVE8OfI+CFLdHDUoN095drFRFN
	5Jc5Hg216ZK9h0wzoZtLa1ZXXKdUEB7Y6olFHQoaoqgJLxSkFgIVkJ68l0X0hNcmZf7K0f7HBfF
	ZjhHsMLmLYu86B1s2tAPotun/yHbmrmcqYRA5qcZ0MyZmFEQ8RCtIfy7al3FnaQhILl7UZMO9mG
	DNDTj6avueKKuAmiiQg8D8BRFxWoZSMcROpab9QN+6qDDGXWDXz94It/0XADKB6Wr30EHffJ2Zy
	YA5fr4vQJDw8fpgIftwHAgFZjy72rOUoIV+cHKViFB3yrPJZ/+u0Tsm+6fg==
X-Received: by 2002:a05:6808:c12e:b0:564:57c3:2b28 with SMTP id 5614622812f47-589a271ceb9mr19152854b6e.8.1798833891956;
        Fri, 01 Jan 2027 12:04:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 02/21] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:04:27 +0000
Message-ID: <20270101200446.2885154-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

Commit 94fccc794e9c9f14f4cb94902726f579bed336cc upstream.

IORING_OP_CONNECT on a blocking AF_UNIX stream socket gets -EAGAIN from
the nonblocking attempt when the listener's backlog is full. The request
then arms a poll for EPOLLOUT, but an unconnected stream socket reports
EPOLLOUT right away, before the backlog drains. So the poll is ready as
soon as it is armed, the request is retried from task_work, fails with
-EAGAIN again, and so on until the apoll retry limit is hit. Only then
is it punted to io-wq, where the connect sleeps until the listener
accepts.

Commit 71537ed81110 ("io_uring/net: don't retry a non-blocking connect()
that fails with -EAGAIN") handled O_NONBLOCK sockets, by completing the
request. A blocking socket has to wait instead, and the poll can't tell
for how long. Add REQ_F_NO_APOLL, which makes io_arm_poll_handler()
return IO_APOLL_ABORTED, and set it for this case. The request then goes
to io-wq at once, which is where it ended up anyway, and a cancelation
finds it there. -EINPROGRESS and the one -ECONNABORTED retry still use
poll.

Closes: https://github.com/axboe/liburing/issues/1706
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.4 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 0c5ae489eb0f..07a06484dfa5 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -625,6 +625,7 @@ enum {
 	REQ_F_SQE_COPIED_BIT,
 	REQ_F_IOPOLL_BIT,
 	REQ_F_DMABUF_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -722,6 +723,8 @@ enum {
 	REQ_F_IOPOLL		= IO_REQ_FLAG(REQ_F_IOPOLL_BIT),
 	/* there is a dma map attached to request that needs to be dropped */
 	REQ_F_DMABUF		= IO_REQ_FLAG(REQ_F_DMABUF_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 0eecfcc57341..cb1b7fa39127 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 			 * with -EAGAIN, like connect(2) does.
 			 */
 			goto out;
+		} else {
+			/*
+			 * Go straight to io-wq and have connect sleep, rather
+			 * than bounce N times. This keeps it discoverable too.
+			 */
+			req->flags |= REQ_F_NO_APOLL;
 		}
 		return -EAGAIN;
 	}
diff --git a/io_uring/poll.c b/io_uring/poll.c
index 67bf39575238..84a103e8dada 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -741,7 +741,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
-- 
2.55.0

