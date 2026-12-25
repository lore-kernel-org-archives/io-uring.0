Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168900;
	b=A1hG9mKEpZnnuLugZtpimNIQKtlDuBrlyA76jSJ2dr/xnBExvBmDBU5u+sx2m+hqjuUk
	 RWM1e1s3PHwjLB/MefHOd1NXimSYS1a8TLv8YZscyjymlh8wk2WWy2XnfyJYaDK2RJLJs
	 z8tTpjNGNDVulK6v421qX2U6lEMjBvR9shOcHWblmZTiufXo51yR3A8kjadBrVQEpybNy
	 aC3hH5mDPrWWy+64q39gYSyfqOibartXnuseApjL4tLAAj3Yh/yYn45cHwrhPnaUGtMAg
	 sn5v1gjABgPNnq9l5D+AcMqIXBRPhD3iMRPdbtuCf1wydo3d9evMIi3QE+0cGB/JQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vAMcr88mLia33LlHhPVbo1xawdoKrVPXWRL9TXb8kg=;
	b=m0Co5C97bjbd/yrXUymCkoBXboCMH+knNP7Rfw9GiAQ6dEjZ+WMYAX8EX2LnQqUshKcZ
	 fC/bVn5XKSLozlVPrnjRXrB9IN0vBf/9hMZKk/fpka8j8BwPdk7rV/CnUyKUUYAsDKb0J
	 gArZ8Y44AQB/DatgD5LywsMyNO8YUFLrkhVijByI7C73oD0SkJA/nBnOZy9C9nbBqYlln
	 +YmNDZPkIeqW9sVzXphYkZat+wok5RBrdmqzwFdcklBpy/QcfzMV3Ua+tm5JsgyXVFR6N
	 0653TzjOp6FZF365Qd5OOBBF0SicYRKGZR+hMmTfhQ1xjFe8OJGqF0FloElMg4NKk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Y0iZXJm3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89282606A31F
	for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 03:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89282606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Y0iZXJm3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso6658300eec.1
        for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 19:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798168900; x=1798773700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vAMcr88mLia33LlHhPVbo1xawdoKrVPXWRL9TXb8kg=;
        b=Y0iZXJm31qncLtXSPEtcAdYKnqvzlXOUaupSsMUdfJ6LGtriJSj7B4o28zBSD977+S
         KbmCzIei84TEqTx0mNWXiXY1xRU8P8UkT0pNwabK8phqp+V0Dc7+yYvpGS8mHvvsNbiX
         L3FhvDbjfdUJ1PtCIKYOtSqwTNdK65+9FJKbg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168900; x=1798773700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vAMcr88mLia33LlHhPVbo1xawdoKrVPXWRL9TXb8kg=;
        b=hQyvdKrzy8xQFcQ00P+83rpbNJokjBKd2KzS1ZPu46AUjSHDJufJp7+350XlO8vyNs
         u7gt2eDSgBQmCheuwmMMMApabvruylIuYGrv7IHc9YJYjCaTvNwc47JYe4MUvTHDlhiN
         Suoge54CYleMF+yyKWsPU0Lq0+h8YzZaRWGXTAnqobk/fMYV03Qqps/62gL1GWIAp6i6
         QyqnzYFe5WDt0by59ITWnozZG69MefZRnCh5hm7jM8zhRK4B7i8h6JwYMBuDFQ9oir64
         khX12T+jRntfU/hEpWIYgXDlXt/Wyx8fo6q0uhVqHeFh7AGp5uAELvMjQZoBsLP+6Fll
         hRfQ==
X-Forwarded-Encrypted: i=1; AL+hErEXVxxbQ8C3MEuDxIKvlPvUKSQRSgc75hS4b06Qo+5Z2rAcI+4cVa4PSWW/rnqEbuMzH1wA1tqd8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHx74xt+KyivyeLKGPfkYgK73kSr6Z0UjAWa2CsIbvkVBKR/M3w
	1ZsbuNM6PIyOwEuWhZwsWeWTUPlzZyODSKkQ/i1W0Mm8ir/OjmQ+bfhCXaxgGHZEGFk=
X-Gm-Gg: AZFdTZePZFI1tpmfcvG3TFnJbM6QCuF67BSrL9tjDcBt3+mb8o5Q9cgVvIyy6oSpi5B
	UWmtQzgWN3u/DltQBBmYrRadnguRYxkg/JCFvkh2+8iyk06wy2F1OKWByHPWZJil7v/nv6Au7dM
	2KhDlIuAvR3IUu1VHX1o7LVqV8gXfyDApO4z87QwW3/hgcW5vwXbi5q7WgZe2sjoYL8O6IxR94M
	5yF9MGlVDMFhBGkHAiDdGJZdQi83ACPOAyRGqrHvxvLKLfxKDRwENOtsnNoOg8KtSIEsRlib9KU
	kaZYjjz7ijYRenub2rU7SQCCiNrE0Z4fswipK4gz9R9EMGJY+0Tzus5J2mCOHnpM+tOuwwCwqy2
	qXmcUUmULCDKXUhasecJiNuF58MIVEe+C/jF+hYO5czqHTPWEgBQF8fTCfDkBkgKzB3Q9b1kiXJ
	2djDmxBdd0yJy3RM7trme+F9EpH8yvU4qewbJRJFSqJEi4Xcmd/k4CPyCLsXjeQcGpOacEh5KcX
	VZzeRlXc9bK2SBfylymlmoUAMlUqJZ71BCN0zP5OLpuugMMmajw1IOMDaBa/1At6hSEX2uD9SOm
	yjFx+9gyx/UAJzGxY5Z7YwSXlc28Srk2Tov5WZhIH2erUALWVQqS4IWYAyZKzJ+gPAes/A058FU
	tZ/7x5AVZ5v4CP0//D11dyf/MOYiPdIXSUba2L40q3/ppmAkZ5kin1aqdgiwVRimMnagx
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr13656827eec.26.1798168899637;
        Thu, 24 Dec 2026 19:21:39 -0800 (PST)
Received: from smc-tnrt2-11.nest.netbird.furiosa.in ([221.149.27.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm58156275eec.19.2026.12.24.19.21.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:21:39 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jens Axboe <axboe@kernel.dk>
Cc: Hui Peng <benquike@gmail.com>,
	io-uring@vger.kernel.org,
	Sidong Yang <sidong.yang@furiosa.ai>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] io_uring/timeout: post the CQE before starting the next link
Date: Fri, 25 Dec 2026 12:21:31 +0900
Message-ID: <20261225032131.1539912-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
References: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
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

If a linked timeout fires, it takes a reference to the request that it
times out, and holds it until io_req_task_link_timeout() has run. If that
request completes in the meantime, io_req_task_complete() sees the
additional reference and leaves the completion to the last put. For a
linked timeout that is io_put_req(), which starts the next link first and
only then has io_free_req() complete the request.

With a chain of A -> LINK_TIMEOUT -> B, B can hence be issued, and its CQE
posted, before the CQE of A. For NOPs with a timeout that expires while
the completion of A is pending, the CQEs come in as LINK_TIMEOUT, B, A.

io_wq_put_work() deals with the same case by checking REQ_F_CQE_SKIP, which
is set if the CQE has been posted already. Do the same in io_put_req(). If
the CQE is still pending, the next link is started when the request is
freed after posting it.

Fixes: 5530a5102e3c ("io_uring: post io-wq completions from the last request reference")
Cc: stable@vger.kernel.org # 7.4
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 io_uring/timeout.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 8be4627831ed..b5408ba44257 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -88,7 +88,13 @@ static inline bool io_is_timeout_noseq(struct io_kiocb *req)
 static inline void io_put_req(struct io_kiocb *req)
 {
 	if (req_ref_put_and_test(req)) {
-		io_queue_next(req);
+		/*
+		 * Only continue the link from here if the completion has been
+		 * posted. If not, io_free_req() completes the request, and the
+		 * next link follows after the CQE.
+		 */
+		if (req->flags & REQ_F_CQE_SKIP)
+			io_queue_next(req);
 		io_free_req(req);
 	}
 }
-- 
2.43.0

