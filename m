Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833815;
	b=oVf6s68up4GZcy5hqlCRNCXcYYiHdtwTRB+Sr5eWu83R5BoqsbDnkYkDJ0i47oSpkI6d
	 Hq8qUCOTJtC4CMbB2RyIGLt295hLoYpkEdjwmgOQWdF0jlrEGWLe6M+mM4mkNZMfW+ib/
	 Anxpw7gLjPdDrJgiJkxCCYr9CQ7yZ0R0Pa7o4zAwyTqD2TpLvMHyAQ+p8BxsIPUJt7qDd
	 AMfYrGO8MDzMW0uvJL/mj307McJQ2YV8Nt9QSu8bYJZ2wWgZcZF61tKqkg+hH2gMvtXJ8
	 ByCJBBkY3kQ8VFViiMRk8UG4vcDX82Z8/3BSapE+91tf2uA6t5q7XKfS3mKd6zB2YTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NaDlGHeEqGaz+c4INXGIuPwVUH7jd6sPD5Z9XOY4kZg=;
	b=J6qJH7+fftf/wSNxqQp9q7Z6JYHcx5sBEESpiaaPx49QieAtOKPeWe6SLbavHdWAfwli
	 iHPsQVUKvsJjIz6FqGgl56KCay4PQ9TrP2HvUAK7JlYQVlqEsYvcyTrRhBl7JakQba6Bl
	 EKEcwlarZKiEaoZU1Vldv4B0I29DH1IFuoLdSC+hMYKEY0pv3R6/LuteIHc9hYiCwND/D
	 mTEHHj0CC/KqKuxBQ4yQuAodnn2SURneOOccJd3NfUA2APi95L+ccGFGEsG3qXQQJCMtd
	 0Glm69RQfTZQjjgNy5YDnbIqafn3lGTf+KhFqAgbRP9o3WhvDjHztdRj4WJtLVHOHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tztd6f6c;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43A8606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tztd6f6c
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-52573bfc96aso5374436fac.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833814; x=1799438614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaDlGHeEqGaz+c4INXGIuPwVUH7jd6sPD5Z9XOY4kZg=;
        b=Tztd6f6caaFgdlpYE8pPjFSjEbJFWtaaG3FAKOAdg51dh0+VO/Deq00+qRHAJlPuu+
         7PY/HuMvzlYyWdN6JOsq2rXhxQzIctEVdS/jdraB3DmbVWoIxLB0x0I/2pYMs1H4Chiu
         9AcHo65ZWeyZHU0kr+UPuzeJgO6xaPtDU/jerE3lY4pBchr3rbb6NvpE+5Z8my1pgSFN
         8fVfGp9ay1xLbzQ8fRjchY3ObRZ9kQpeMTfS9jvNwVrd/Kw0kzqemxvVSVBCdXjscmLk
         rtlEjgyptd6GfN5FuAe3lDV+KPNe72InLC8tJki8cJyyOqfti7a7sjOyx0+rj+RrKJqX
         q7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833814; x=1799438614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NaDlGHeEqGaz+c4INXGIuPwVUH7jd6sPD5Z9XOY4kZg=;
        b=SKL+xgvOD1tqbLnJNr12EKTQ5Ur67UDXA1TPNZdlA/x6FFvqZSeQ5LXzVYmRwdGG8j
         0IOfouKiz/u6YvNKq20gqeUmy9qs88ighI4V26nWgupGK1yUJlnNyXC1hLQjbaacQG9+
         2KBvxNOjRs+SEp2vRipRwx4/L0GVkVmgB8fW0Xe7C3FsPgTRIVPPaPinQa6Aszm0mAfO
         nO3vdFw41K1JgBGNQbQZ8ljsp6rwV7fCnIcn2u7c0Aw4assAcn8YmHWPBt/4bo0uRkp+
         RDkqImQvTtouTg4XMMI8rmSXLbMsfnQDSDIn54ZvVzhbaQOH/PyNCiMjIP8k5fiaprlp
         meDw==
X-Gm-Message-State: AB4q+uF7999Ha9vsp8SUvW7ujZ2GxJcqtXayihor7KtVu3StccfO8DU7
	ivWUlVli7tDVVVbX9DCl8n+9sfx3yHuv6ME5Qbk9nmOWy2lorATDus+PTk0Sm78/ntfQCSg9Jn6
	6sdGp0is=
X-Gm-Gg: AZFdTZf6MouRpcbpLSrZMbRTKa1x+koyJO90237AJ7fXHtO3qk9hD9AuPTnBBAuz65e
	g2fhvaPIc+MZ9h0EWsgpAiT2eM+GipMYRVKerLwNDIMiKYMRv+TxUPoFC/9GkifsnOzsV23bBnj
	drQExtanspWKGSzgA1q24IomobTsNTFIuO3nx8LEcVN8yThb83y9RRz3EgogLKSizvAke3+O49a
	28nBDAcGbH2ZhjTl29CLjJqA+z6qxb4CDozIuJAd29JqWVCWaTev53teMiS0G/W6QX0Wf8dc43J
	+EqmQ8TM45kXKBFvY4BYOFFpXZrMAxkwfKtlC7226f08+a6EiBMKELikPhd+dvLG6r5puG1+7W9
	AfDRKEtpDy/U2lqCC6zV9tM9/XrLGf79SITlY3fz/JJqggCi7DXOP6Nl96EnSJf/RA8Hbw+DcUt
	/C3VzhP9O5EPVoD9JuU8wB7O8ceWuuiLKxR/M22TfBU5NA2vT9uQCbVRJDroKuaWkQjpiOLR36C
	8xpfD3Qi1RfX2vB6zPG4FKk8wmh795Np9htyOaCfFaRYFNw/g1KAFPofJHmUa1F341R0ANBBApa
	g4Q8XC5tVJOvpDN4ZUdTg/F+8XySHheQOJQZwLG+aun62lJBYf2UpHzXyaUPSj/fwe6sFgbd6yz
	31P7z08wvw9tmkJGWfWvz3aqQ+WuYRqfScoo7S4+2F2KHH6ALLalEQ+FMN2vOe72ZyR7tWO1jPs
	8pfsY=
X-Received: by 2002:a05:6808:3c48:b0:573:8745:a98a with SMTP id 5614622812f47-58929936e0cmr22722658b6e.1.1798833813933;
        Fri, 01 Jan 2027 12:03:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 07/10] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:03:15 +0000
Message-ID: <20270101200318.2874063-8-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit 2604d657a316a4966d12a531133a0dcf69cf87be upstream.

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Tested-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261229184643.98541-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 doesn't have __io_issue_sqe(), the timeout is started from
io_issue_sqe(). Adjust the comment to match]
---
 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index eef5965bf473..e7d98c1069c7 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1873,6 +1873,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to io_issue_sqe(). Start a
+	 * linked timeout before either.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	/*
 	 * If DEFER_TASKRUN is set, it's only allowed to post CQEs from the
 	 * submitter task context. Final request completions are handed to the
-- 
2.55.0

