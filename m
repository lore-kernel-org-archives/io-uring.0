Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833843;
	b=3Kcwvj+Rpw47k5smQJEKF1yFn9XjGT69awOO6qixKvkUpRgvtmcWk8dJe7s5dj61w3i9
	 y46NXb6gmS1s0AJAAM7pBpKhBipVCBNtJJkIH45mmwK2aMZ+O0ea5KHlYWLsmwLtmJRZ3
	 6Rsmx255RF/OvCTJLKv9QRzIQBAeNVU5iNM63gXhU7QkS7m9fij2CQJ4Pm5QnSxin9ccj
	 GsJpqi/8wuX+f+NK0+JD/+w7lX/0M+kp4NI4yTa2f9Gg17EVKojodP+nVVBN9kw8fI3AD
	 FiYidf1eKeKY4ya6d7O3CNOuTIWjMKRCqQGzU7/tLIcaXnxPG3a6q+MzvIk1VM+DZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FC1sFOMdh07yscXF5HghOAhj5I+YszkhsWO5E9Lx8Yk=;
	b=JlJJ5fkLMZAlafZfXWWGWr6OmbRpr/vEdGO7SmO8eFxvfi/X3Hio/7eMnA70hvjiYy3u
	 aNq6I03D+O7y0CFOlb7hpCh5CSGkpHUDi2PhX6cM1W+PGzu5YSRW0S1jJqW1ADNMa/19Q
	 BZOjFmLtQn7gUzeF1jctgFOHtk+IDd/caq5+c/sB6KNYGZtQf/gjCSDEqzSKe6ygbuXvd
	 QHhG56MINfNDwKyDlLJK3q861FkU2rvTkiFjw4gDOq37n9Qo8feMuhcYp2IHMxxlBm2JW
	 jDESULHJLKScFZRZk39+nmJP5l5VFcWwKbylzYWW4TFOra3zmKY4k4Kgk8HFb8nJmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drpJ6aPE;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8349E606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8349E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drpJ6aPE
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-75badb9eb0fso1536632eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833842; x=1799438642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FC1sFOMdh07yscXF5HghOAhj5I+YszkhsWO5E9Lx8Yk=;
        b=drpJ6aPEhcavoRMcWWldiLWZTdO5+UnSGp8W9HrUYLrKHIZ8cpSsS4At9jIh5HmsU0
         gXOwnvmOAjxMopeKyc/Z/IuAH5jC4yLZjbsuvukKbCQKioP0shY3kq8fcXrKi0tfbxH1
         xKyXXmPKy/HK6Bi18TxiXL9Th828PniEcIH6u31jU/4jpNvD5LcHz8QqO6CxIrsWzVMh
         YSvl7sBD5OV07hVwwt4JckSfwGLDby9qrtKGnRiYY79sseC6uKXjlGVpK/9CUY0zlA0q
         KieiFmOLIkiLsgzzkq57gqBZc7djAACIOJvN/c/2/xeDKRxTPWS/YFmNKEw01FrNlntP
         iz/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833842; x=1799438642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FC1sFOMdh07yscXF5HghOAhj5I+YszkhsWO5E9Lx8Yk=;
        b=XwGKazR06ya4o3TzdBlt9u1HU4OPaxJGp+VjO0GyQzatJp2iU6dkRPs3m/CuhRi8yt
         1L64KHioQDrFJ4y1Oouhq3IqGJgjUelzqHSl70VDh7rOwAq3cZo3YZF+OYhnnpdDDY60
         YppRaY6ThZMsfjpk7RI/nabzvafTnuiD9CF3ZhjhtdBI1ltibNSqiDASHAA4kQMdiUZO
         lwdZEMKIhBke2oiFzMvixEmGfgq5kXOEwobHuVeg03LAgTnaeBaJ3t1maxyZGLk7eZEa
         MfYSmGny1PPAmzc6wyWKJl99yMP6F/hKmfouYvLkKVZzgbDfJc7LSHCrZFiFajZXpFM8
         3BLQ==
X-Gm-Message-State: AB4q+uGFyU9jPicwxU7OgnhyO8oimFPJBIXCD7FIqdRG8HB2hz4RC4j9
	aJc2l+zisAsA/dLvZyPhSmvigJFNhLJLwxvFovtTfzD6frCT40jllTbVBVQ8y5v/LnXaVszN0oh
	pzLOASYI=
X-Gm-Gg: AZFdTZe4+oy6VkO2kScY5XY2swa2zx60LRx9IneC7upAXhsftS+hsIQPsqlhZ3eO+R4
	ynSeudjZPPMcmdA+d+pN/+ORKuSTfVSRnYfmX7UP0E4Vpo+0keE0iBgjkYBbfIwXLo9UMLlurML
	m//gn47k20b4yLOzJOZIu4tuYdLcq8C66rlLhzA7B7UNHwlrHYT8+W0z9J8abkUPcaPg0TJxM0h
	RckpxOHV46m4HVZBIBtKtulaLQC1Sy4PnJ0/SZWP1YFAS09fdHEQjfzGgBgax0YuMjmElxgqYmi
	mAx/046VQzj0JVHgdONlJupgaQ+IM3CS83pyQIs+ThgnzdtLgS0mLxg+zLpcqbqFRqdnkvosSfS
	Nk7449EXdkWPv8/luR3X8q9NPGgf3yTAsqV/B8sujXQoTMVgpcrcNhwKKrAUU8Fre3XJG/8w940
	AI80VSYNWKbA9keIHGqhLMDrmNtiwAOIiVP46hzBnRbajl89aijeTKKAgMF0Grur/avwp71/h0m
	CUYOxUaCVFfTsq9zD2S3iQtpEdVhSxQl5ancTTOl8NSzlEQjHf4q0Oih3pCJBHvmEodBPIkkFrg
	HzsZ1UZCvu0mJ3P6Zliw14ma+R7R7s/xT7EqJiZHw64oAXyPCobLQk+nApD/eNjABiNTn0qidE/
	pjoPxMM8iHrZa8tDNtmYAbA4k+OPqVQKmGXP9BYEEy+EyHZxulNXOplVKZg==
X-Received: by 2002:a05:6820:2a3:b0:71b:c097:e22a with SMTP id 006d021491bc7-73ac997e6b1mr19735688eaf.87.1798833842452;
        Fri, 01 Jan 2027 12:04:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 10/13] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:03:37 +0000
Message-ID: <20270101200340.2877106-11-axboe@kernel.dk>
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
---
 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 885452c9c695..be59c956a089 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2095,6 +2095,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to __io_issue_sqe(). Start a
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

