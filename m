Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833804;
	b=n4BfUkmWKSDJns1Zhdze0W/yOcgUeQb2+xiIj035x3Sx0gnx7fV5HoF4H3KnyQ4fwfl3
	 heurQcTwdrdzg9kr2UM2+F/ovpNJvPTVa2t5HKJZcN8qJbkw42BoPb1YF9Mek0kgQuhyD
	 ItqrSyz7FQ6ylcf30m34+czQ4qVTe+YQlqFC5jYIK/OJWsv/FvJfs0nIaIfJZSy1lBQQM
	 iefFeAm8IZMoszdx7KidLa+zr8qM808KVPrKuRcIyWxaKMi05E4qGpECPY3s2e1gbxv9A
	 yfQ3qdF4+MTyKHqxyqV3F8epDUVjGiF4k5xCQbouPWKWGF9fRhd3wfSGhgtyNdOKIrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BdHTbLNqbTkQPLznqYkxRY6l/CwRnvhr9iEZP/VX2k4=;
	b=oeGkowIJmpNNI+gKsFU6xI2o9phwiwfODhCMsAI3VzYCkWwLblnRjvy9jVpygYixWB2A
	 OM5PFPk+tlTzQCSE4hDiBbcN7RhM1xOJyrK7GTyRmLCH9RKtqH6jA8sHQ54fb4ZEnD3NQ
	 VQccYWnfANxk7dothdRdJRdB5wz4JB+LDqNCGpkVUk+UKpNS0C2J4e+tpcS/4pH9r3211
	 JadomdSya3M2snfGE85bmZeySRuJNX66o9GqZ6rjNvPllBZMKONVeQM+Tx6jstP/ZH8mF
	 JdaMG0Al2Ii7OVvKg82ACCOb/ha42JWHv99Y00FzguFrW5/3AbKFUlNpgsQY6wcy/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="WHpLB9+/";
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF65606A689
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF65606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WHpLB9+/
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b28d9537bcso6190330b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833803; x=1799438603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdHTbLNqbTkQPLznqYkxRY6l/CwRnvhr9iEZP/VX2k4=;
        b=WHpLB9+/OjCYhHFbtr5DNDtnTtuQklYrrYJ0mnjAAUIlN4vRoA4kE6L5hQqQxVkZF8
         kG2al2XxiAN2NIVkJ6Bz2ftISHYIc63lFgz+0bge0bn2VbNVpzoPQimyWjN0+MoObLGJ
         n9louDr7j7E+hJu1SNqWsbIwBQ6G/txOb4twCVa79Q17iDp4O1aeoj+hYbcRDn+Cv74V
         owTrAItoVzq9lQwnQPOLh6vPYR/zCKoXjWPe5T/3yDg6DzqzA65Ci1Ag1bWindro/HPa
         Lwx4NNOHKGzUJmUcYfgZYmNqfS8wfWBdXiiu2r6a7i52y+YTcq63/j9dYgRutrybaqBG
         cCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833803; x=1799438603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdHTbLNqbTkQPLznqYkxRY6l/CwRnvhr9iEZP/VX2k4=;
        b=Qq8MaKbhiJxrAC6YPEVW94KOJ1sJFx3kHN5rLERseUybhjButHIY38Bh3bU28LwmCW
         PMBBLRNzXwLQq4Elp5kkeRdYoWSv60CPYc77BEmmDzxRu3II4YojiiV/j8RWmyPh6w7H
         p02lN/qrpx/GadzbcCGdXOT3eoV265E0fLoeFbWH8ark6k8JoE8bX6m2gUBTbeVcSh7d
         n9VqI68WGBS6lrnLYP7DvUq3Jp0nc5jh/gwSt8b/bkZ3uuWleGc9w65xbT6Auv2qp61N
         Z8oDJjRob7G7MNSIkckqvKl8zOl7nktBkoGYummebgtfAwqcZ5hm8bCKiO6D2drHch7u
         Cwqg==
X-Gm-Message-State: AB4q+uFChCl5EKIVo3L0m6WgWuVDmEOfYbbJJI2NnO81w+OkzQHUURAm
	FM32Ci+E74wmbXfNwuv2YNgNv5vlHMt6jiMtPJHW64mSE/DDamYjxtSO3rVr8HPcZbasDLtPXeK
	eMdlzRlQ=
X-Gm-Gg: AZFdTZd5x1WzFORsL5sfvNUumBLArvfPxNCT3WpeP3F6nTRdZDvPrtTIqbeCb67Rof6
	exxYk8wm1vtPj10fZkfy+sX0WDRJTvf/bVedtpM9lRd+q4yv5NRyJqaz+r7xNbksFpI9PaapT+B
	o02Jh04e6FkSEfuD4qcg8uDIzumISVt9MxnbpgKBsNuCjr27K4GBKlMq7O7LX/9Uftz0Q7Bc7Hs
	LQNW0V/48XT/kZLoQk/GDOwM7RIaxX1W0bdWxCY6clPnncGKkZQfoRMI2Ggtr8iwRHrWfw1BDqX
	f5wk69+s/tpXIhpJ66jRUIH5OTHUk0knNlRyG97PS4WKYl2w6sMAONyPLvGgxbUszL6ZRfywuLb
	FMeOjL4BQhAX1ODqJuwywTXVfomg6iO+In4i0TCrxcOUH9gQINL5FAoXwsLz1HTRddcBT5F8Ld/
	Stpb2YjeETVV5UGWB0gXT9/+gFN0nuBh+tD7O3jlcTCt/74Nwowp66fCXFVTPJKjwI4ET0GP+IM
	7VH2g+e4EhOUy4vcClwBa+NXkx8fJGSvGg57e8etZ2yN0aQC2R6LHHRGPcAueVqmeRJWnUIZqZp
	i9p/fsCGFunhwJTBO44Ht0QFCOitxP5HJQ563R5T/qb4ZEtlEljsZIvgMlYhaHSUXTJXI8EOxiq
	NcuGrFLY0x0UdbBYr5DOipZpkKnk7TX600aV6nDgolIWKYX0CHlg7sdi+gQ==
X-Received: by 2002:a05:6808:2389:b0:4b8:46e3:e229 with SMTP id 5614622812f47-589a33439ebmr21608001b6e.21.1798833803111;
        Fri, 01 Jan 2027 12:03:23 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 01/10] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:03:09 +0000
Message-ID: <20270101200318.2874063-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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
[axboe: 6.12 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index b9bcf8ba820b..2986ff12db35 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -487,6 +487,7 @@ enum {
 	REQ_F_BL_NO_RECYCLE_BIT,
 	REQ_F_BUFFERS_COMMIT_BIT,
 	REQ_F_BUF_MORE_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -569,6 +570,8 @@ enum {
 	REQ_F_BUFFERS_COMMIT	= IO_REQ_FLAG(REQ_F_BUFFERS_COMMIT_BIT),
 	/* incremental buffer consumption, more space available */
 	REQ_F_BUF_MORE		= IO_REQ_FLAG(REQ_F_BUF_MORE_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 typedef void (*io_req_tw_func_t)(struct io_kiocb *req, struct io_tw_state *ts);
diff --git a/io_uring/net.c b/io_uring/net.c
index f830a728b6b8..5332a1cc3078 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1858,6 +1858,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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
index c1a9f697a023..379931eb93d9 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -768,7 +768,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 	if (!(req->flags & REQ_F_APOLL_MULTISHOT))
 		mask |= EPOLLONESHOT;
-- 
2.55.0

