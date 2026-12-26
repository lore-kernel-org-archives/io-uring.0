Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256589;
	b=mjFbpwg1zPCOUWSrjgQkWGPEqX6wv0GIKuqVUe2gEihCE8S1EAVUr+bX6hDFKDI9DruS
	 RVRZfp+hXqGUXkNgZyFqzPhF/SDsxcvblOs1EP+JiPIvK/3+G9ffiN3tBnFJCpaMj2B5B
	 UTke5MpLKIwrFzRg8NpE2zgpgD4S5ZlOxdwJkUJcQ/bZogY+K/KfIGom13AAwQE1kALJF
	 qw2yE/ceM/LXu2bV5meNqYdZLCgR6+NDWjySIJ0SVCI26rW1OEiAwXsSwD99UHe2mzM8H
	 Q4BfKrHZIjlQFkoqJ5y7HteqtcYGva14gt9xnEyNqgzo841E8ZMSZCw2iDnHCrOUQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wtTrueR6c2lFZIL83tv1DXWaVFpDSZBEPnPHwDSkxQY=;
	b=UG7wg6MW9Qwb6kOLgUSeK744VKOlwVuvW6elMrVWFYLy50PsLXvmZa0XtPn9JAaaSrLO
	 tV3qWyYVPTqrNSYUURCeRBr8hoZtec46pTzb5GMZ5KEQAx4O59MgBDUFPybvQvwBeUzNM
	 i+As42cLMyZTW5A3YqIoOlENASwR+s7+VUMgXDTd58qjpQGGtyHsJFFaH3ddhAPrGni0n
	 SrXSLfh/4zgwF4RMUOxvHVUsQgXhyienGo203LHR6FtqjKtGAzT7Mpa0F/4zSEJMPJD9M
	 ukA9mTv4fDau3B12J7W13F+Guz6bKuuSvBE49TIHOShozpT4HwpRbsR7I73w2HQH+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s8hMhv3l;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197D8606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s8hMhv3l
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86653b3fa1aso1419617a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256587; x=1798861387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtTrueR6c2lFZIL83tv1DXWaVFpDSZBEPnPHwDSkxQY=;
        b=s8hMhv3lEoHwHxV/doFF5qeiMjV/Q+jDDXTh2XWCmMWZmgYgCEaVwMqLw9tLrmuiyR
         n6ZmdgLAlEKZqMuqK4jGz8OfceUtN+WFtax+FEl9B310498FdMOBF0GCKe0y5GomkAfj
         KgbDeKw7zUzJ3LK8zzgmRci4751IXG2giWacA+/LoN/Hdiarp7DIeTtVritKZZD5l5N1
         zLCxPOy4SHMj2cwXa6a84hDIZu3kb4QZadn5byUziaS0HULcrgjHwC0VSVsfAE/peE4S
         0EF3eP68W68kCyATEEx/6Gem1HSEG5o2esqdAzRTzVniYSLXw837KwemPlFAhWYJ4FH/
         uqEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256587; x=1798861387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wtTrueR6c2lFZIL83tv1DXWaVFpDSZBEPnPHwDSkxQY=;
        b=IAbcuqABBNSRgPuR27bY+5vqrSQe0Rt7qfBVpgm9/2mueCUJUJK7/S9SSXhDTnjli3
         rrZzbQPfD4Pt8k6X6pKoXNa/gfNQfhE8A46FTnWA4qcLWxQ/x4q/2TD+Wx4JSgCgqqeO
         73zPIOBqhfiMFTFXNk0g3TfGf3RH7JBuhUiMOmgNVEUcNYL0kFnm8E7N2CFmW5qnpxrw
         iWQlnhKADAAAyV/1JXuOKwpYnjDM9mC2iMa3wNybMiNycQhBp5Aim7qp1hLiJCW4Ne2m
         a2Lzg5C2u9s4pLQF5Ovb6WDaHYyuNEHnRGVFafiEfFaTOkgNdGYsvBGMCTQfTTBDSp6N
         VI0w==
X-Gm-Message-State: AB4q+uF+dTZq577Kv8M35/WAxeDr+tdTugCylmXBVQ82kbR3rl6EK46g
	PtEG6YSMf5ci6hOZdwHwpAeDviYdEEXcH/oFknGPDi2/aqk8lGjCWOfbzL3IXDZMmPk=
X-Gm-Gg: AZFdTZeD97rD/Vp4/nNQOmN8QL5M6si0gPlLgB9sp/64nZ+UUG0Z4OmXG/8LJJ+pGWN
	aWGwzsqD5htFIvM2mF6PhjAnfrcAYbPpWQVj+v8IXd4qM1IGmtpcNpZCFMqDI/R9TZj37Mo5Fv+
	Q1mXS8vbWj/wGXJrxueK1u9++evij59CNO5AGbuvPnQW8rV1uP9WK+7jpFwfsE9+qaQMAYZOlsw
	dOm7HwLQXK3PTp4Ui0+idu3uYb0zbLkkZ3pa6Yd/N3glELeF6IxuMUfHlnBZJZv3yShOmEcXWfH
	OoGHYLx4u6eguVv3lWr5vvNM+bougiGP7aIv1vwDBOYnmy4tH2dmYxEypRlX5gwecJMVwea9Gnk
	U8H1LuVumgZX4QDFjaOCge6yzTC1KjTAeC+/lajSpE7MdKvMc+NpZbr4cJ6+NndTGkJkb0Mmxuv
	ftUGZsZKi6H5nP41xgwMzUAk81vym4N/el5UY5nagx5e/v3yDy7bABSnSyNWwsfDn5IuVo7vxzs
	OLhxLMPjflvjrZGGun1vjF6SD5TqN2SpXy8/Jb32n84KKSr2liZ836UvGQduhDzuTBCQxhYVcRm
	1J415ubKbF6XLRGZnM1ewfb8UN8aPJAkXO+uS9rqaWIFgXJuY+nn5BJX51lla93Dpjeg+FNS+3l
	paKXguLqNrgpW+tCwPumpSFivo6FfwV5t71mOkESfhvemyZ/DSPij5VR6XnY=
X-Received: by 2002:a05:6820:6ac3:b0:734:fbc3:57d3 with SMTP id 006d021491bc7-73ac658263bmr11532306eaf.53.1798256587141;
        Fri, 25 Dec 2026 19:43:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 17/24] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Sat, 26 Dec 2026 03:42:24 +0000
Message-ID: <20261226034232.3326424-18-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 9a5e16fbd705578606d123f576ac8e5c9731594d upstream.

A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
requeue the request once the cap is reached. Without bundles, the
request keeps retrying while the socket has data, up to
MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
four TCP sockets with data queued, each socket gets 33792 bytes in a
row before the next one gets any.

Count what the invocation has received on the non-bundle path and set
the flag once that reaches sqe->len; one receive fills one buffer, which
may be smaller than sqe->len. Also clear the flag when an invocation
starts, as io_recv_finish() leaves it set when the cap is reached just
as the socket runs empty.

Fixes: 6a8afb9fff64 ("io_uring/net: allow multishot receive per-invocation cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207063659.2460527-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 0500e324360e..2ae1e6590b94 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1242,6 +1242,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	sock = sock_from_file(req->file);
@@ -1256,6 +1257,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
 		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
 					(u64)(uintptr_t)sr->buf, sr->len,
@@ -1328,6 +1332,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	else
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
+	/* a non-bundle receive fills one buffer, which may be below the cap */
+	if (sr->mshot_len && ret > 0 && !(sr->flags & IORING_RECVSEND_BUNDLE)) {
+		mshot_bytes += ret;
+		if (mshot_bytes >= sr->mshot_len)
+			sr->flags |= IORING_RECV_MSHOT_CAP;
+	}
+
 	sel.val = ret;
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;
-- 
2.55.0

