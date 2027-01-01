Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833879;
	b=2DMtHaZ9nllWWWq0Ik+Q2rjxCD4jiM3jA09KG+0Q1mo0ruZ5WarY+xzc94Ty6YSdfdgm
	 JZYlqRzNUYu24CcuicJSXB2UVBGNGfhQ5f4EqjfuT9NMxhCtMSYmubnOVA8mnUzspgAY9
	 BycV7xnrXXMkiAZzw3VUxV8yDMilMpySpWlsaWJYHT6M4wM4iX5cDU34/XnkPTXzma4mM
	 bORz9CRUt3lW/MnlXOaRLI26M0QacwdGM3YshBUaS9qGWKEF2ooXDHbi6CK2MMKSE+cbT
	 PTaTxQSoxYb9KuvTq2wZ2VKRo19/0EbmaMdoo4x0fhTh6d8XTp5FZ8aMVE/fd0dhF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KCBqdwPdQ8UaHzlLtai4zMjZsKTt9MEecqz5gbDNR64=;
	b=tx7e5+T2BUhB7LMUxh2VB7Jfd0AnQAZ640Oxkba+nJUZjYR/4MfJX4iOK1w2AoQBm/ml
	 zu+xEnnjwTnm/lC8fNjb4cfm0/F+8YhcLe7uAs/eWLOHc/2LY7TmZIgpZDufm2uUvxJpq
	 6jRfvtdPp2QMDZcn7R6y/uiIjhYGYQxU7B7BGWTlH6TWhl0YwWjzM5RZyuQD4gQMnVOQy
	 e2kNssvuGtWQeA8PAGQpd3+5kgGbN9axyVupk7cs2QIPezpVHwLNImSavlpnTODxQLfR1
	 O//VOuCzcxDY0fxUz8etaw1ZLBnqkfzRhlPgd8GhtJgnBcb20ly0ntC0bMt6cZfMKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFtTv0uk;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E85B606A685
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E85B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFtTv0uk
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86653b3fa1aso3291521a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833878; x=1799438678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCBqdwPdQ8UaHzlLtai4zMjZsKTt9MEecqz5gbDNR64=;
        b=YFtTv0ukV7ScF5XWva5WTqCktCJ4/x94vII58cdNwivKEtThqSpZTNbBvMGFrZI6SC
         fJTsfWT2PdszX9GQsa3Te6lfe21iq5zrLsal/Tpr5A8qEM2oXKZyk92hNzqSTRXYVFn7
         Owp8mUAdM0DciH0HXzgNXaenOWMN4tmD90IdPpwoGFpqibnXWqU7EAwbInqZrLj2Dqqq
         0H+A3Jy+P3YRijL0pZHVj4TsBnXt0gp5tzuHQKwRihJxjkmj1Q8dCuFaou7uOYpUjdtB
         SiQtrLG99JDYUZ7CLvueTuw2k8eG/uDrS0v65XRd2a5Z4iQ3WWQwYjvltHMiB+aijZXw
         aV2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833878; x=1799438678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KCBqdwPdQ8UaHzlLtai4zMjZsKTt9MEecqz5gbDNR64=;
        b=SkQ59a5EC4IbjNyzbL/nIG2DmZ/YAxZt+Sx3iq6Q5xI7LVAYJuC3fSX5BOzXRx7QA6
         8nW0rOWRs6vElQkkOIIG9OnBLrR0+TCO8raD938f9IpEU2GI6e9CuKFUhUwT6h9JLSd+
         Kct7hLM9qLOxZJUAy4eL0IuWcXNtnsAqV4e71TWe8OCkJfjV6oCuE3xaD/4NYMbVUNsA
         /y2A+SGkrw3LrnZiu99dpRZGB9cmimX1iTDSnjrVYbq0jvwmfCNiy5tdetERRviov4SV
         ntNe6ZMndqIW0Y9PHkve7A1eN4Cn+l3ouD7xc1Jn4gh8WoOtUMAr4RL5mfJzw9goGWfn
         t1xg==
X-Gm-Message-State: AB4q+uGdw1bwj9haA8Yp83myFmWbsonBp8wenr7vC3iFbVGJGzAxow6Z
	U9cQG4Ja5H/HaVkdpMHrZXywj+6W4x92OhFCiOD/RVZQwmvjOAAOxf3rL4vKtWSUqSQ=
X-Gm-Gg: AZFdTZfylKqau15qDOscIUDXXnjIPbzvhPVaW5pwNv3dlRsdzUphNExF+sr4CLfE/9X
	3mh//MUZ8n04acCMfD8MpO7U0imJH6yD1bjI2lJJ3gUYj++Ai3N1HALXbEMkjqycuv0+i6WWdvn
	0bp/0/FqfrfyOcCc0ze5Pzex4jYg8sMnrvk8gkj3Q78wLEZ3cQ01gIBU26pVWaIVZ/ySA1/fQZh
	Qfm9fFgBr7nptFCEBkQTYqEYzdIyunjm1nKPyjYfTV2u6UM9gTZU+RVx0f2dNZroHY00+vNXzT+
	2jSNOKbfigQn4YCIy5YVXh+EHVxuiWyPUOv8Td8tMUOF3IyMBcGI8/v7/Cl61zS+yfjgzjupVnp
	elUIqjhcYw4XHK3FT87/prvy7gwEF+mpctOmUI8qvMmg1oaLzm/K3xgLNpZCDEwhIjMGfau9dSJ
	/ODuZ7lFA3RQVz7IxHCWiRXxkRFnjmCL/yGD/cJNEfxPmAUunhdkXElx254D85tXBl5+U3D+ChO
	+trnKj9W1zkqpUUYkigh5rpS+CLhBkKDgbRFPzNixHIXZsRK5Q8UvYAMCtMVcqx4dt6vS/Sgf3Z
	rWnZYpoVh4MFgEl0gU5fbP7N2/T8nyvYNsV1vDHrY2KqditcmfT3ITzb4RQo8HgcVqDAGWJbpBk
	u+/QWQfHDPdqs0y4jeBLB9QP4zRojY2pSGvAVrhnkhhdmhjvbfwKXXdArNQ==
X-Received: by 2002:a05:6830:4c01:b0:866:6c79:fb41 with SMTP id 46e09a7af769-86684019d4bmr30759915a34.12.1798833878306;
        Fri, 01 Jan 2027 12:04:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 15/18] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:04:07 +0000
Message-ID: <20270101200410.2880912-16-axboe@kernel.dk>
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
index b712c1fdbbb5..b0b0fd71b6e9 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1611,6 +1611,18 @@ void io_wq_submit_work(struct io_wq_work *work)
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

