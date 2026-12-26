Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254953;
	b=erwi34zfee22cNRdz7mE5CYtOwYfjPxN4CVTEEdfMHT6Mjfxm4rzYNoeUomsSSJ5Defj
	 fAbAu3byRDqi1RsL/DxKykAIrgbVyBs4/TQY8QCpXG3rNWAVjhDFYGTiPv74C8jrFSaZJ
	 zyg1O7c6cOVvqDOjXM39GnelJAMon9fEvByF7y78YlkzW6jb2QZ+2dDt7BErIwhmVMpL8
	 DNltKnWb6iWQuYRjgy7vZccttl3lfg9MVX95M5zbEDlaaF6g27pWzoimuqlJLmotO+ESN
	 stV+KjnAV1Vdf5t/2T3QKzLJuxSQ+NCJNyhefvqAXQXmMwy38yG6ljZr3+2xdecaFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nQMRBxFiZG0OD+hjE6n2DB53XhSmIVWxBHVPL49FASw=;
	b=OX4yVdMeH1SoYRlXdx0tBzwK/R9QYzPj4JqgPC+9e/JpR2BWn4kI96k7b/DoFmpohiLF
	 BcWKN8ZlpqBNczhEkQKeDtJAYOFE9LeY55vSC/bpzMQWPaAdyx+rUnDNexJHhl2UuYaQB
	 K5cfLPOX+feSJoHeHtED5qkPP4s1BqoqI0Zq7qc5ApnGZffBJZ4VdbOVKwk6QxllfR/1i
	 uunfQvP3tLXLHXe9gshqxKm8yuGaFnUvxSPYMWNIRBSs0VDJu4706fx8F4uzcHIu0ynZI
	 k5cSgoiI0mdzMSejIwJ7n1JJB8+pGGa+ujdUIorpPjYw65zpT6WVx5zUqiFML6fZr5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mtky8BVc;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5D5606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mtky8BVc
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-523fa40cc10so1051086fac.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254952; x=1798859752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQMRBxFiZG0OD+hjE6n2DB53XhSmIVWxBHVPL49FASw=;
        b=mtky8BVcKUlEGwQFWyygaQdxHgnoLtQf/5LTNc+nDTuWupX+cKDNdojRngBq1xgYno
         QzdvOhyEw/ybElrmzXgWzkVZ4eNOacTGrXzWtmpVy0E5r5TwiH/1G33+ugo4YE59dJcB
         MEk9ZGlNt8bFDppvaoW8y9OPX6yR5fnr8mc8YAgOCWrnsMIoQXjCz2o42DwgqW2NaUWC
         rrTdbneSRn8m6jb6bfW/9JvZ2Mbz513QYA6xhA47PFNrY885bCZEdxParLQ2fvpAzqdB
         HT+0vGrzMd8+ssIcn604O/c/vQXMO6wxnPPSCtqatSY3BTQ25ZpdaqB1smKpScqGS4yw
         vEag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254952; x=1798859752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nQMRBxFiZG0OD+hjE6n2DB53XhSmIVWxBHVPL49FASw=;
        b=Lgd0AZGBdZfht12Ce/3vUV7jW8mFd5FmN/fwrg/EwXKWXKjV9nKGicQ574Aw/K4mQ9
         9I+hRRB1W1D4Zc6WHG7SlK8ei4bqIMNiepKEAhHmCm2D54INasbnKDMEG9U3BV8lsNja
         myL9eoKqqAgfYqWfewuAaJ4wrdfbEUV9UBCQ1zqJBkho+er5+fkDm/JlxSVYCsw8PPOl
         4adDfsE1dnlaeVeAHiOdKNOWuVwwFofUqwoO/PxxNx2y5I1jAQMmfeB6SEVGun4p6ss0
         qLxHAZbmmF6NkkTf5RQr2SF83zEAF0I2DDsK/vGb4NBDVGJKbiApk3l9DkJEf6QX6aIT
         2AfQ==
X-Gm-Message-State: AB4q+uExgO3QH5jWS7GNxC5L9ogOwv+j+VK7sAgbniBNkgHyVmYCN6nH
	XELPLmwQrPomFEvzxVayt66giDmJXi/yMbOAbfUVmP9h5UW3Y2MD0C/tjWoZUYVf/oo=
X-Gm-Gg: AZFdTZff/66So9sZhQjRWgtfV12irMa4UW4I1iO92I2N0tTyKI5eAaoUhgnkzAAJqqZ
	B5KjFVdDG7UlDKaatMx5l2BIW6/6xb0zDdP8VuGUxd8F8t/YensFUIJNBIRF/T+51aojYM2kpMs
	f8YQwxWtpiYSUDRNGUdbOlVWDkkM3Wu9FQwRc7Zz7LmoTP2zvdh0zrVdlW2jPvKflzcrmhgqP2y
	I9Me6ArjeXjSJs7EGriLo9mrRB+u1ZXadjxDbj83BDrAHm/tjfm+MspUVeW0AWjxqK5i98ADy92
	x7oTdXb/5jKpF8BWFx9aHC1gSLpkyCTloXkgAtmDLHwB1c+u6G7snBwpw12w87Q8clt6vZfB01V
	l2wH8lvHiTZF6TEkocznl95WGTijJHQuSr6Zjku9qhjVRim3JdhLIKHScEEw7xXwWx3WmqfHdOZ
	/97rTtvAaBl9d1y9+pXHrJ1eV2Rj1FT+Q546OUvQd9uswFc67qwGVyySbIXaIyqwssfT8Kzzoz0
	5W/hiH6IXotDsYb2TdoFZwX6uxsMTwLv0tVVzeHSNb6W6SQul2xuWWsUCOjx2EbBZ7z79fKg5Gc
	BXZ7WwWsSryfxSG3IoaSMIjOHTR4XV3bL2KqVWYukAjwYiT8VNBXDFLCEm6QeFIsg1Y9BY8M/a5
	VTVBhSVNn5UqrrwhLSyZAlhqTxilnNtjk+5whT/JL5L7sb0Kth83ihmEARQ==
X-Received: by 2002:a05:6871:5305:b0:485:d1ab:793e with SMTP id 586e51a60fabf-51a7702c97dmr10974328fac.31.1798254952349;
        Fri, 25 Dec 2026 19:15:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 12/17] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Sat, 26 Dec 2026 03:15:14 +0000
Message-ID: <20261226031519.3145372-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 7ea1d6242d95..0dfb17f2a8da 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1240,6 +1240,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	if (!(req->flags & REQ_F_POLLED) &&
@@ -1254,6 +1255,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 retry_multishot:
 	sel.buf_list = NULL;
 	len = sr->len;
@@ -1314,6 +1318,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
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

