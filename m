Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833921;
	b=2FWwvs90j8RCy9+97St/2tYEG6sSAjs6UCD1Iy7Qvk0MPUSMi+8mu4ResrjzaqaXhv6W
	 ciwA7Cin7LEOtFej9iRQQh7fAOIK3EBrRzrdnmWDCxcxmnXtBLk53xp0F5qUgUw1wifaD
	 xWCIbpNxkfZ0nyAbkw55j5+9vu8sjfhbL9o3I2XRhm+WxX2S9HIf4Yi88Dxb8hRSI4vAf
	 eCXXyMAG6Ujt5rfp9g2oSRsb5qwSpllNlDFGiLY33OGrpCGikGd62B1DGV9C3+zYTDWTL
	 O0Weym0pqGtVF285CGJsTI4K93Qd2jrbLxHyxoCOWiZBbsZmjd6uIQJqc4WIhzEONtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bR4MrZTnC/+z9mVVPpzkSd8PRmAGzliI4QFPuukkefc=;
	b=AZUiQvG5e1bx16J/oI+mx1Y9XFBC8GrY6srAag0wSPH5BhFCLwww7L2E3jNd6shYJEVD
	 ePz8sRlnuycOkBTfZb/QmRRZw+UG3o9hG49uGbYJs3VGuc8wM+dSMF5tObVcs7A4/gmC8
	 ic/+OB0ASIseg23IIwqiHGOmmRLoq4Tjy2GDTNJ4ANcFNDAwnOdXcG5yH+k8YmLHp+WHd
	 kGtNmIZlcKmEsx/t7cgULVNjyC2WuA7dKjC1tiVWJgxnq/XWMmRP6/phFYOMszqnMikk2
	 9l98JG9w/djAOyId0RZtWRFcB+IUPiDuinHrwQZxf9NlI2Knn+t1czakigfPZ9OsiSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KQ3kK7pr;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FC5606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KQ3kK7pr
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4b190cdc9feso5164303b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833920; x=1799438720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bR4MrZTnC/+z9mVVPpzkSd8PRmAGzliI4QFPuukkefc=;
        b=KQ3kK7pr49tFUV9mrFDH1tM9Qz/thVo0pe0fW7B0AS0rMXFCUUxsnkTXtgMenoaEEB
         9QpUPLroXOJnIdYiIJMfA+7iGFASoUJXIDB72DYQKJW2fzuT11+yZhWCkewmnA3Ga8Ym
         wNWReW0lENjpsJk954DYRuFU8ZJ1vTtAOeItOtFRVmumR4OyfzSbszxfv25LbQJBeBK5
         q8keAbPCDqOXeoR0HfCl02gbqo+q1gnvridAjkJaKPtj8iYgA4FX5gYyvDW5HHNS5QVX
         phGOj+gyniUUsmEidPNyhoNS0JIgnvscbVG3efHIJpYKwdYgmMXlo1SWU7gO791oBQxv
         5MgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833920; x=1799438720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bR4MrZTnC/+z9mVVPpzkSd8PRmAGzliI4QFPuukkefc=;
        b=Ti/VAhyixfM+PWHaFXwDSnpkZ3mjAu+ZDeEVJ7afgUVfPdnl016YwUEbrhST8ANeS+
         U1Am8J8+9XsMbPrgY/ELN3XMpKxLiBefkRPgJD8eLtAAY9emRiMehvpOP8sbTr96rkPF
         K47UG8SXIMtfUHxFzRuf24ReXcAsVaP+zZ+laQ8D1wXgzNyHyuI11AH3Z5jXvxKCkznt
         HIMTgM/i2vnazrandSaHnwo2uupP+uhzuzktmfE2bpqMqLJVlfMjU1i3s+RZp5WDmEVQ
         khe9Fs87qky06/dadS8rAdWfWXBeh6Tg/UrfMisNwb9Z1+jcoK1eV1PavJu8qXDamPfd
         Hoag==
X-Gm-Message-State: AB4q+uEHvcaLzLLonvBG3chMl5NMpL4vXknWuHM44YmsWBXc+Ez9vEZ2
	uQE9Xttd8pynJUBL1k5tjGbpyUWj5yjRHPqy97fLUKLXTKESKYhs0a9HhnfL7/yq4zA=
X-Gm-Gg: AZFdTZfUzq31TaWZl1hKlWcM3Qvn4QnEXX4G/s4tdqByMRteuiMciEQg1L7mhfGZqlT
	Lv/Q5SYsCz29zGhti3waLtdlMYKSlAaS15IpifXbYaAadM9TBqA8wkZhPnWME8UM2612wnC0pq/
	1n9vK2GGOxTrFT+fLg/U818UoWDUM2GMINufXkni/6mW2ywLAHdFuqrvSNGBTR6OBnMRBbITCij
	bo3mST59B2WzK6xJOFZLZh2S6Uk8xruleyegHVWWtYKWocgB/T9zVrk8rB+nW/u6euPvyt4dB7M
	MpvHCBMxbm9dN3mnV/QLYe8lw/zztSHxDGQQuptYiWh+qnCCgbfkRPH3rVIuub/jt+L/ZHNDgYZ
	Yu1JhceqoE/SfcQ5cUkoLxaJq9chhhD57zaVTStmvYglCULnRoiYMBPweN8WjSZMWnYO0INcWFP
	P0cfISoAUr21845KJR69zXyhQzBkz3M5SN9CBM8T9vdnf5Sbm0GPNdIzNGcrjdcaEm3RUjBQXjN
	rirHWkaRLa0r56cO4t1mXIhmagUJuATQKdSZdO2/WcGQ88FRPMf0GtrHLT39+WF3tT6M1iCmAQi
	NEtK0Phdy2PlVEFrvulsuQc/MTiYS4g9Q39+JIHhqu8tDK5W9Ydb7Kjp4xZZPyKAuOg81bhMxBK
	8W/pmteHuRuTOWfR6K10YReonUU+QoTglZ2w9sonwd6jposszvLtURlvDqw==
X-Received: by 2002:a05:6808:4f5f:b0:576:4595:9837 with SMTP id 5614622812f47-589a376b40cmr28135840b6e.46.1798833919801;
        Fri, 01 Jan 2027 12:05:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 18/21] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:04:43 +0000
Message-ID: <20270101200446.2885154-19-axboe@kernel.dk>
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
index d60aa5b558dc..53866b3d3b93 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1668,6 +1668,18 @@ void io_wq_submit_work(struct io_wq_work *work)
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

