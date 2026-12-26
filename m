Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254908;
	b=1iyh9i4Kc50AISBeLUnroFOr4JaSuUIHpyDCowh7gQy/FVNcz5M9SkC3XUJKHUW/L7VH
	 WyTiGB9/PNXIzR3iZXgpZ7NuqeoyaVErhG+zUN49ObqnqFDwlfDYifvIBM8ew7yLoUFNN
	 7aPdgdWY+cBpllYY4FofhLrTqOCX4GLViWy5RqRJ8Vhad8w4F7t5IDE/PoJRzYpkSpI6b
	 M8qTCm6Us0OBpk7cgX8LB3etKSse/bFP/42XMWbG6+ijh0b7xRuMv1uPe/FfIcHxVogoq
	 SUPati8O2twrOs4hJaP2gbS9qBdFuey6e0RY46Snzokb93dRYa6VFn8U93j5Hl53PSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=POCm7txS+eR47I6jue5bERDgsfykygZqgpo1moeNLEc=;
	b=iGOy3L2eusi8+Uc2e3G/ND0JOr2m46oZM21B6EqPgbTQsZ7Y/0GcxbbX9+XzwHl4tLaf
	 CXMe/qBM1AU83UA3HUZJ/6NNvES9PtJxoe2LDq9dwmIHmB8ppNS66Bu6QJPD5FlRg6JLE
	 BcCE/OvVtPxEcgxxLd8RMfmCg8VMwLfz5h01862gPI55U1/IglfNQq0eUsJkRVU7Kvfdr
	 IUW2eCi62EoftGNSXzxeRSF+SRebGlpc2YnVi6AE0/GBzqF1RrQ51ram1Tu/kbUphuolR
	 2mw46Re4RY3sLOqKL0yMIxsQ5SiJSfKP2ooo+fSmi+jly3ZJPNQW0Ni7ZGg3Wzw1xiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="FzPe/R8+";
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE68606A324
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE68606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FzPe/R8+
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8661bde0190so2687494a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254907; x=1798859707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POCm7txS+eR47I6jue5bERDgsfykygZqgpo1moeNLEc=;
        b=FzPe/R8+xjJIcNGg6bKYgCIU3FBu/tUgrl/PGXSNUpgJUd73W7oHZrr6VED6Ujk2h2
         VFOYqAWzSZhFmi73SvdFpFHgaX/ZdNYH2rNriohFDqopslZ5VgtABQ6IvgWMaoOFbde9
         jdsOzEYAfiYj/EoZGeHoAv+7ucqGKgcF8cCRVvDxlBjSFpJZRe4yamNfLeuTSCUXgkT7
         DlSPV+LdRevzNBvuuTIojQ9LrbIg/H8SdUbofIJaRoUe2XaQSq0GvH0T3oY/0KpC0tm6
         1SIk8XGpzuI657PKlIzntpt+Oj1KJGr01zQ/K+M0QJxm0HM3YgB4PuMy5CPInXAzbeJg
         Dsmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254907; x=1798859707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POCm7txS+eR47I6jue5bERDgsfykygZqgpo1moeNLEc=;
        b=z09EL2vIaQKpUvbg8t6RfaOsEFW6OU0rGS6jwPSBqtmDLqCqQnZPtGlccAeH2cW417
         6oGh38WiBpk1BQ70ZkSjPjpxQbqhlKDVBHcy9TBC6VJ1xEjjt/TpJYlyJ+9W0GITm2vJ
         ct62ZfrZt+IegCX8wtKCuAWT88J7vyxinZVqnVkntbpBrjgROyaD18rXIKsh9ZK1cRHA
         WPVrqKUl4JCbo2v54tKnd3u5fezhyNcnjupE64t95eOcE3P3ilnGGRrCgtPHuxnuvwwF
         Y3GZ+MfSAcbhiXNMur0U1GCqeYJEZM5Z58AVzIZfv8fLEA366JGpjOrYNVumBmmCvzXl
         XyVg==
X-Gm-Message-State: AB4q+uFYTt65PnKe9LcHBMhP4lpRSURsMKVNwJQg6ze+/8qaCg0Upz/X
	2kWwXwOCbTQGkL3pJKVxiRbYdhsYP5U5H0I6z57ylsJlLNk7BVT8WlmV4jjtxDfUg6DdygPXnCl
	V6rgbYR0=
X-Gm-Gg: AZFdTZcCegwpBm/S/QKZsdr0IP0NSUmLVvngt/CHFxxnsmY0kkVHHH7ImkmALQX5/92
	9UxPtZ7OFPAOLej3w5nn4LZMWbioUmnht1Nc73dFVELWDzEj6wUWe5BY0eVT/Hw094M/HGeORRG
	brtQXzYEGXSQyolwFIfIOIdf1gWveEKNO2UHf1taUh9FXxZumEOAOUYALcoqGVdnQi+YnFCJU1X
	RLpvalcD3zN3e8fQd3sdtwt6q3jtcOS7Xiq+RyPy04j7sTheHCQf+5XcECpHhrfDldPGMNUdLN1
	fuKYH2hLRdyr6Ixnmu149GsjPJticq8vvUYrj2rOuP6z4y+o2/C1j2SulnkfnkakX2+Zwrl4gSx
	cNLvvEg/qQGt5jaoQCH3sBdeRGNWWNWQYGh9Iw3aU5wH8fXam+7U71pxC0uDMrmzuaOqn7t5zoe
	gdKc4lr25zXtr50AKEL0pJeCLsQNIMzQ0bLB6X4GPZJLhqyMHf7nwnqcMxFw3Bx+wBhBc6H4yOW
	thabvWrQxj3BWLi8G5s59vC1M6TtlFOW9Azh+6+qMHiY3TWG8SAEjxW+SzWbJl2STNLviKWh/x2
	eekZSfKUgSCNNARHAmgjSLw1BOcfRueUSAzSur0wY/zcPmMmmiTWhJEbT3LKR1LTjzS6x045/Af
	vSynPO6ZhxiZsosnL+aqqK/V83Jq6JSiDUnrqceJ57o6lZI7XEdJLzU+l9A==
X-Received: by 2002:a05:6830:7199:b0:866:781b:4816 with SMTP id 46e09a7af769-86683ee3543mr13136568a34.1.1798254907170;
        Fri, 25 Dec 2026 19:15:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 16/21] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Sat, 26 Dec 2026 03:14:28 +0000
Message-ID: <20261226031434.3144574-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
index 7678bc8961df..5299a723753f 100644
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

