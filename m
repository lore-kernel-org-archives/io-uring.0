Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833857;
	b=iL1kFoBmFc5XjN9t5pxNF2Vr7sxNGp2LGj0Z1I3EGL0NkmgUv7lhn5kRZjBrRinI3K51
	 NqFlbeMYVSnD/FA+ZQ4NW6RNCIxTDzevILQuTRQTVG0Xk0YmawgOHrAmp4LUq5U0MPAf0
	 Mnsk7eLCYDctwulwP3jLiJMiKVpShSX1nra8bD1tj+zoBoLdyfUquMUhWhUGCefwWm/DW
	 UWMC+y1ePOS3OCfBfRqggSrWq7qjmG32bsqVHmLBq1fOwADX1w+WUXvk1BQVB2cdU2N4P
	 JANBwY+fh+6kzoRks7dztGmpzyne4F8BBuwlOqV31nERXNXVnsm4h3QMyecpixbKhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iPbdLEQrfnRgUtXj/vO8Nyn4nqUWfCLV9gOeLJUD84Y=;
	b=zbbj7MW0UqzZBhXWt2YrK2r/jcF3Tlk9WqVAvG1JdT6to3ku+HZJ1YqO//nlQUT6ownu
	 yVeo9p6tEjST0sZOYiKNt0NCHAVU/MBk3JA0eYZf8FFGFP8wdIOrlTUxC4+VFNK78kTlg
	 ThLlwpw47UiIHzzxHMWs4NnDoXypqBmuIkqJYgRrB92K2/sDn3puPHilLppV1Yp7CWBes
	 jMwYhWEDeAXmuCkj9gU3ntkbbV9ayL6fonm1svpZAkxn6Vjt+6pnHRx1UuYOWgIdbc7JK
	 8orcj/DYtNoa+BJd0FAh3gv6u43Djui7MmC5OjZcro17YpzDNTqP2nnzR8W4gfow2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Puz661Bf;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3E5606A687
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF3E5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Puz661Bf
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6df5e315bd1so10760789eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833856; x=1799438656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPbdLEQrfnRgUtXj/vO8Nyn4nqUWfCLV9gOeLJUD84Y=;
        b=Puz661BfbKT8itXLZiDY85evRKE6+hFzkLSkLL5VVvvBfaNfvXMsrQBM4ps6HGz6Bg
         DXMAN0j4UvLEVG8ErPgO5vnyewzwbKvZuInfhWaLRjDLpPS7bT7/ADLSKg0ElIn3ZXZV
         3Ed/yoghSevCE39pDCjdBfWFlglureQJuoNOC/4uvAg1Y6PNcikZy6b2/j3QUTVFTKJZ
         CR2Y1MGcW95xnNjM6zrpcbI29Hb3ZW3t0orcozl5lvB9DLdLmP76Rhwjw5iSDZ0b0qod
         pQSGNRwUk5+d7RA5pvwUZWjmE41wfbNr5CXkiRtpi3m/aReiqztp+kxm3B12NJy7jJyL
         dTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833856; x=1799438656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iPbdLEQrfnRgUtXj/vO8Nyn4nqUWfCLV9gOeLJUD84Y=;
        b=IdP3+DoFaNjLcYpsv9e5t3/j9s8/drW/QdYl4nMo2n+Mu+KhFegQeWCaOroN9Fw1Ro
         zipDGOKRY0QO8dHfPJeMWJxkOqCTcr+RUNQvFJVhvubbWQQSnnnl957GXXTyrmoviqh1
         eAwdrGrF/guYj0lCG35KweI3qyHsRQiJX8N4CB9n9zwT4xEoYAl3GZ1OIudMKv9q3Aj7
         iGLKOzMEFviKZU4TFf4YIGuOh0jZ6pzA+FqECHtX8P/ZYoiv2DJB1xCdc1NCwn2tAt5e
         FuaweRLlbckK432K7cnQ72PS/UPjwP2HYMzWOSck5At8mSz5WYKKBE3RDHFZzR8o/Pyb
         Iptg==
X-Gm-Message-State: AB4q+uHV8IF0ET26n4T51XsdG83XYrNi1jEg85nQFnUWkSlhvDd2zhre
	hBXayFCTL1tJUFs9kfPekx5zRNBpdIodirDEH8YlJNsaw8MgtrlQs1reKk1JxvdsYFE=
X-Gm-Gg: AZFdTZcgnk9lOdd8tKv/lZbFblqDZPj9sYAE841LEda0qL/V9fn3qJQwsAP9uLpOUpF
	RmNcKnukhRNuJVzVtzY8TSPueNvQQDDE4BEQKtHUshUtco4dy40T6DEOWfo8I3dY5fOh25DroHi
	MqCnaMf2rZ7FLaXvBWpa6auS/6z66B4uWkTJhorDjkMnfPNNJ6TITXrlMm63thmpqHNO/ze0i5q
	zm6bnrttPaJLFjnnUJlzMVxk98j2fI/muJ84PAA3T+MDkFxwgXNEBLmkTeABI+DZxnHvFPV7uQw
	ATdvSfee07Zu1tioP4hFgNXX35euCaqKkluJuGpGrzQikg7i+4w1VLySDTwArtWN/DMhubLDIXQ
	exWz7DLMw0rRJpamKpUWIsxcmvzUP5FJg3mtGG4SWTi+ruZ2XdlGp/lQdsRgAGvareubvB0zXl5
	M6hNk0aMUbvN0wbicc/VHQqfgYMD4hCM8KHaMZuqbAinGJeue65kcnPH74323Z+A7lBnK5ttU/C
	fyPMI7i9gLegtOPBXG3kfgIprlispWepK1vlAw+Mm0Ajx0XMNC86MB0fgFhzpGXMxAdZEENHySm
	EofxZV6EZSQUCPfgcl9SgcGxBPG8/O75Xo4WN1Zjeij0qXvFJLjvGpHWmTr9cXObbFZOGDo3bHh
	KRNWtzv8uaHCtwb0cl1nbZCh4ol8Hzz1CAA3MkFOT9g2GBxISUEGg7df8LdSL1G3fFoGd8XZttY
	Y0QMIz
X-Received: by 2002:a05:6820:1347:b0:714:6714:59ff with SMTP id 006d021491bc7-73abd9e101cmr26523959eaf.13.1798833855924;
        Fri, 01 Jan 2027 12:04:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 02/18] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:03:54 +0000
Message-ID: <20270101200410.2880912-3-axboe@kernel.dk>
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
[axboe: 7.3 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 06c5b27d1594..9bbe9becaa23 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -621,6 +621,7 @@ enum {
 	REQ_F_IMPORT_BUFFER_BIT,
 	REQ_F_SQE_COPIED_BIT,
 	REQ_F_IOPOLL_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -716,6 +717,8 @@ enum {
 	REQ_F_SQE_COPIED	= IO_REQ_FLAG(REQ_F_SQE_COPIED_BIT),
 	/* request must be iopolled to completion (set in ->issue()) */
 	REQ_F_IOPOLL		= IO_REQ_FLAG(REQ_F_IOPOLL_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 33622554b1a7..14f7357a480e 100644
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
index fc1800c7097b..bf7a23726d4f 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -743,7 +743,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
-- 
2.55.0

