Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833826;
	b=ARnoNMQ6vcQVVQhAgSJPPC6jUDRtehk5HSQwSfLxyxCwaM8ZqOAVCFvQ8Xk8JQwmCLLv
	 uVEWp0KO3Iu7OSg2q6wRAMgx/JAW1DMmcXpF05VtUXJwnD8mvz8e320MllQ1Kw7QCbFii
	 AasGhJ7dJ1PdK1ZUuvclMtPwkDbplF1FaGT4eFMd1tEgmNI1ZygeIa+L1J9GHOCFXYgQs
	 wHN66qucLWkC+vjSHTWLUz3HrRYJToD49ozG2+fRJUQgoj4FUSBRPJ1m+gVksGL3eyGDQ
	 syf5ep3Aco6SRAx4TdvCPcIsplyDB0QnmZhZ6ryyEJC4xCUPYkUh2cNouDPSVUwnqIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TdRZ0Dn2qNRajliI4HuBNmo3EeKfh5R6lGj4dM9wu60=;
	b=qkIdTqsz/b0+F+qQw2yiV4PTkgbaIGUg2wKwr5hGp3FiEnDr2ZJcCEiWJNlOf+7WZm+U
	 zKjis3FsiUNGrZAPcXmSVyXsPNAu9H24vYwW4IPt3AaTFXMfoTaQqKSwgHxASJgEPcDZt
	 3Yq0wcHaTwqJm/z48Ugl8d8z2sqjik96vcclDSC9q3peZclRUdO5BhjNm8IUa+F6Hj5Sk
	 2HYfmM/MKnhqhVy3dzDIZbS9CbUu9sXy/ZoZvVgVB5xcJjpQ3RWnQMkjNj6w/wOdQCgmx
	 g337pZvFd82YBxPTTa9AQrzHx75S1hJRN/5kj7Z8Y5facQkGl5jmFHaeWrgGwmEVpWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mjd4zNQ9;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3206606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3206606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mjd4zNQ9
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-731aea7597eso6959221eaf.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833825; x=1799438625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdRZ0Dn2qNRajliI4HuBNmo3EeKfh5R6lGj4dM9wu60=;
        b=mjd4zNQ9yW0iAIq1OZ6x/+ocLJ2nh5ekx08WPmh6uyi2kuigQoUAlF3sKZg1EcGT5E
         5sJJZI0lJQCyBHqXJgW7Gp3s2kLCS8lutdQEpisRnZ6nrVIUk6cjQeoh6y35OMEbWJ+v
         98L1BuzScUp0JnCZsQSHvZfNnrTpUHx+ZcTsnEncju/Zc6KOaa7FHQzK9DtT4YC4KE7o
         C6C26e/gAMH9IfNDzaLfNgRWnpNqgsiA6n+O2QcNIlaqOHg4ch3sWa/KFn2O7iP2HWQD
         WsR3jorpgWUkXIaGt2jbUJjTonVnom6gYBtU6Dm0PmIHilsRnrIgPjuypzJGdxsY7cGd
         NwhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833825; x=1799438625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdRZ0Dn2qNRajliI4HuBNmo3EeKfh5R6lGj4dM9wu60=;
        b=ErcAfbGDPBqOazohIZ0CHsjOk6t6qBCeGjuJhFkHGmWaafXoGv6O48EvVQTJbl1EOs
         i6qz4fKHjunXVpGWk04Pgk9XiMCBZXLrcJUg/uhG+cbirWe6wiwbDxUiBHl0OJTQ7PY3
         bWSrLhNauwxu34PKfYeUzGlwHtON28HsMz3eOR9OOd45eR2eloJs6IZgpXoQaxOGJKDY
         m/cnJGaCsXbwcGllAi1aF08/y8TWKIO/9HmxJBgKPj6rQ2hwcgtLQi5Epcp9ynj/ohgT
         E9BShjyKC4VmOQX7bJ/MUX7wx1000FXcVyYhHpE3FoVy5qr4j0z8kuNDDsTigXwgD5B+
         S7Sg==
X-Gm-Message-State: AB4q+uHEl1JhCKRsWcdP1fnOZWB4EBpfeo8hQctyZlXse3+jiWllAaoo
	an6j2Xal6eAOVCF2O7Bk1LRRIogmycyXIlCn6ztekRUuUPdtdrKFI91w7IItiyBg0fuyG5n9IBx
	HjIR94wc=
X-Gm-Gg: AZFdTZea65SNcnJgd+j7Cy2YVYJkdyh3mc1YNmUl7BIofFq5sQWWKJRlVSnzynJ/X9W
	PMKaUUu5ZhotlSlQTCVsPnsaUGTO+rnDCoEHb5ky4ru4peBgYTQxu93t3+x4ZpAS/ebGyOF7RDh
	1u67gvWLER/rTbYNpTZidtDdY8Jim2lf7Cyu+jSKLkaiuYt0gTMb3HTCyULEGmGKVfi7QGGU1M9
	gCwN2XJs/rWIPpfZOxOyuAX2ugcKGMzuCWFQa/NAelgeHSPvcy+ur0xv5NZKIjPzdxDNs8cJLZJ
	YtMY87FMo0kbaCoEJ+wWVu4EDwuEsNTXPmunY8/cFT4qWalI1t91QLZyXxRmLjiddLcvVaGe5Y5
	asNLlMe0QnD/vpqoHV4Id6a9XTCuy+VIHaVCEt4gbH4LZT14pgYvjyyuc+qZ51o3xou6oUnl+7u
	pmlACjg+upvT5Sc8bOTjhCzTY3Ly8uRWCCk/6cLgEXP+J0kEKGnGHlAQkGdOvkx/iBgS7AR0fMt
	q/hXidbxjUk5Irg+YfRuEu5Ei14RycwMqdshG19gvGuXYP5PDw+Mz4N+qlyyj/k1ugxd395gvZg
	3/RDlqQ60yn3Ai+54CQjwloFeSKfTucX0djgt0dHxQ2X5YyN2gm+88tCbQp2qtqUez2UFQhVgT2
	sVr2u3pWvDSKd+R708gGnGd4KL1aS9qZgOBxl3tdCDappafN7LYU2Yg2CQA==
X-Received: by 2002:a05:6820:80c5:b0:74c:8ab0:fc8b with SMTP id 006d021491bc7-74c8ab0ff3emr12327805eaf.16.1798833824771;
        Fri, 01 Jan 2027 12:03:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 01/13] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:03:28 +0000
Message-ID: <20270101200340.2877106-2-axboe@kernel.dk>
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
[axboe: 6.18 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index a866cbb92620..b2b0e67f1aa2 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -546,6 +546,7 @@ enum {
 	REQ_F_HAS_METADATA_BIT,
 	REQ_F_IMPORT_BUFFER_BIT,
 	REQ_F_SQE_COPIED_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -639,6 +640,8 @@ enum {
 	REQ_F_IMPORT_BUFFER	= IO_REQ_FLAG(REQ_F_IMPORT_BUFFER_BIT),
 	/* ->sqe_copy() has been called, if necessary */
 	REQ_F_SQE_COPIED	= IO_REQ_FLAG(REQ_F_SQE_COPIED_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 090b9d52fcda..fc1585e4d6ef 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1928,6 +1928,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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
index 2594c1f04e70..8be915a49f6a 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -740,7 +740,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
-- 
2.55.0

