Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254914;
	b=wIcz8JEtXmoJau3NmKdszH0LMYx+JxgCT/XYZg1/IOOhjuXoN6HD4AyfBKxqrRFt6hCF
	 /bZ30xQdUCs5y56jCDSHZRtXb4ol9tqBfOVZI2ZJpuy99xVBJz50yT4fSfplRditbdtD1
	 zQNvAEpOR8BP3ELVGq7PAYfpy2jxmdr+HIUWtQzcI4w5XwOhVpxyPjdk2yp/WbAevWHtD
	 wPF4kL4BtlJaMUXLY6nbU368WHRUFInrwNmOP3Tk3lemWpSPFmFaOhMqTuGd+51aDcmnv
	 TflPKRQLExmcZetYq1Qn190HqP7lJ3s0fpdE+5afzzglaWZJwSGkH0264bOAMbaS8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6WdryvrbK4O24UPB00zmIjzZKciumnm5HmAIBaNwfZQ=;
	b=k7mtbEvOJqSJVabmrnZDU9293pNZgMr9/dKgSUvWuToR5nZtcEgsqghl+yRK8+KKr2zf
	 +UIfh9erqH1peVYVhAmgk8sugt5o+Ef9eZy43Rsx03lx72Jyk3vLuqX4bnxW6GVpIEPGo
	 Hpp+HfwR9wxsNu5R1KKT5g90FQiC3EK9o9ePPywfgQZkinu+3YqPv8gYDP6ZseH1w3BQ8
	 Padly9Y6Ol7p6VnRYxFIIZsFavd+wMixSVbTMIijgg1N+7aNb2cfIxCNtXvdzJMdlvC+w
	 TyViELjQaJOK0x9gpPWtDpFMH2UcKpZ2EztOhs6Yy6/2bBnCYBSAxVbhatO0jG2rY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CI90NnHZ;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A007606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A007606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CI90NnHZ
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86621a2b4b8so1812863a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254913; x=1798859713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WdryvrbK4O24UPB00zmIjzZKciumnm5HmAIBaNwfZQ=;
        b=CI90NnHZ3gvJ38W28DuMi+gqpygRR1phUpaj05FkmcSJGEE8I8ehCrtpMlZmbsMQtc
         biSTsUNb3TWvL+i+86b1LJlf1vpVtW3FAC+30/Aqd2tmlXFZO1F3Fa3DXEmSHKpflMdC
         6uJwPC0c7AYA8OtCMf2AqgbJCwaYu3sBLABla0NYMRkjghKvQprtc+uO0CCMX6p8t0qT
         iZwP7MqMNiFdIObszLIh8lV0y35rynkzCl/OCSyPzHKaAK7/aziKkSJw0hejtA6PaklA
         CKVB2mRfVwa0akn7ICl2R4Nb8cCIaE4ALAfJ4kmzOMOG8Xqeg79TPro5/hfOXGxQ0nLl
         cDRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254913; x=1798859713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WdryvrbK4O24UPB00zmIjzZKciumnm5HmAIBaNwfZQ=;
        b=y2r51WuwrNNU2wXR0ircWK+IMmcJR1t1BalfbBwNfbgzzSD43MAwM7U9ZPXwEyNwvS
         hZBw2KacgGp9xQvIotYZAMyHthi2Zy8pnxuNZCesB6DTyJf4nbYQRe7wXvbZDY8kDKIL
         sD4iR8Y012smw/59OGEa4gqe5GGV+hlRrVtecIJvjSj713OqGjrXSud41lbZHmsBAe6x
         ndMIAlUaHV+EfYMFbuoEf1vAGwcpaVmPleNZQ4C4eUe1kU18Xrjd/JbOKnHXuXSY4DcA
         3yc/+s4dTlSrzEL5exU8/GFVqeUES3A9Ew93a6xvKA+ZJan0CK+x6lKlNy76gix0760G
         WnzQ==
X-Gm-Message-State: AB4q+uEd8LF3zxkNscP7JviZpjPqJo52QcW5ala2VU/dNTF+fBqspdI+
	ef8y8Zyki0/aWoiNDCLAw7kcSNxrMslpTNZD/AmMCBpUOrXlrgLg6zmPYIxDBNK+AtAmssztHyQ
	urIjILws=
X-Gm-Gg: AZFdTZdtPzXeBQqDdV3n04WreJo1mm1rZhRMGHv06OEgzSBCfiPdEMxEA2afVguwLIo
	w5OMbkfgR0nv1R7EpZh+v/smcV+BrcaW0Q2v4e+vSjYDsuE7oMjkOxgSwCgBjU/ETmHiG2S39j2
	ipjLddJJKVQTtTccu5BafYV+MkfM0k9k1uRBw8JWgOTdrotREGPNCOVKB6vcF4rJR/SFNsSIXoJ
	4LzGz7kV5iYxS+mhUrC4BiwxxVIJjYcS30YeW4cb2YJcAT6zp6gL4tXdLeKnNAm0VhOkisZNnf6
	IqTFUPj+OPtiyLbVqY3Qd0f104BbPYTQjs8iFqQaUY0ZesGAAxyyivIUXsetfppIvBLIHfXDpDV
	wzIrn0DxHrmcKcvc84u5x9ypyoh3Lke1xt3FcSQM929RNuw2wDWwlGIf5URlLLw5EoaGpVX70hq
	/VDYkADqvHHZZ9Glk4BCfiKDCETSTM0RlgMw22nx0qJ3Fm4dBnEfFzuijK+MCEavG/JGRyjWG83
	DePp8dWpZOjt01SB19evQXBaN8VjA3v4fFRAxanFqo1Y5sboe3KH8xgieER9JTCUS9gMkyfyFMM
	+hYE6TPykIFVsEmE8YxzmAyo+i9tZR2jwD1OBkGDRM6kjiZHSHNPhxnBxMItF/PnKO5Dgx8IVhz
	PqGRYzURHPh6c+z1amX6w9ra4DjoAuSBQEFd/lLMLLZKagf/ijs/lfgmfFQ==
X-Received: by 2002:a05:6830:440a:b0:866:7aea:1403 with SMTP id 46e09a7af769-86683f46b1cmr11474153a34.3.1798254913151;
        Fri, 25 Dec 2026 19:15:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 20/21] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:14:32 +0000
Message-ID: <20261226031434.3144574-21-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 5299a723753f..a418e47e93e9 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -524,7 +524,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

