Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512277;
	b=yievD3lDVxnWo6gf4HrDKku3mH3r5+XZunCU87f/7zsIxvNRzVKTddkDkhAfXLVX+41o
	 LwjfGXbsfLjyHFiS4wjpeCoznOgXIcCMeMzfly4FCZ/NtV+9A4i8ECKhlz2vWWKaF7S9r
	 BoD+EWjn03UZkvre3DCn0PeHayr/xxEjvYqv+3/uYaCMQXBweNiodO3Z4yyDEzZQPct43
	 StKUdIvnbBP1gUlz7do/6G+2mAgcoFwFom3jh14mxWAdTTFMWM1x2+EUS+inV0ajkL18e
	 rzbyqMQF7WocL93wup8E4rWbw37t6RxIHCryBEVi9Jc1DfX2VQCUwMzH7L/dWBU9LtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DmiAVdiLRdqwGzsP7E52+pX1E9Sri7M3/TYLQ2RxGHE=;
	b=EkB9zk1VzeUVjFuk4ucckPMxWaZZK4FIXfM1Pj94lfheMQY9iJlGXpFcHhhVdP1sxuNU
	 xdA7JeBWS2+qiNMsGmpnMi8hMzIFRakjZES6TVFz626g/dBsc1QXpurD1O1J1+/mJCR6G
	 B3LBEkeiIgMkl+U/65bjI8YMvp1oliCOPjxBIAXMPrlrQ4MGE1heRrUVnM5aqk+MqsWK0
	 BZxMQui8asbpy4PkTT60smM1W0yqMy9JjKlPiR+WEUiHqrQCj0ZUXccZZ7qdviTTjWiPb
	 Sa556OWvyD9D3jAF0e4KuqoHkrij4Dfzt4/XC6JcL5j9mflsgrtEWy1eUtLl1F3n8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Q8Xn0PIq;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D0F606A31F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Q8Xn0PIq
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3244619a34.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512276; x=1797117076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DmiAVdiLRdqwGzsP7E52+pX1E9Sri7M3/TYLQ2RxGHE=;
        b=Q8Xn0PIq65tT8ox93jI1oNCE5jGE7S2WtTNCiPhdOvEgq0D0LDKQtFbHubbPezAW5H
         zSfkbe3rm0dIxb4FOKDIyKVFhAoikIO0+41vtY629qVK7FfLrt5SQrQgEQA82E2gqq0M
         0X2eT4WSmCA2O3z+bfOaY/3vbgX9TLRju+7wF6KmKVHwq4oZ+IfBpjWwy8bgoygvPEev
         j9vRjB2paftYnDEhkwlNch78Ct89k+b8cV57InzbTH826U2wZNeXYGtlzp1XVD9k3gKJ
         jiV7rluc2naOkj2x7wyRfx0YoFRXIECXzfB262U3ved7ejcHB4gw/kDa8znT2U3rayex
         8SbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512276; x=1797117076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DmiAVdiLRdqwGzsP7E52+pX1E9Sri7M3/TYLQ2RxGHE=;
        b=m/sLJ+MM14slBgzB6/zruvV2QJWts3yExzqvkXteWdgVgvsW58xL1besPK+IPNYx7+
         41iTll/SOasax97QhgfGmSYnrajZFHIqlCLiB2I76AvCfdaYvI1HkDmAjkH3J0RsvlsM
         Ln2bvtuP8yNdKrINFh6zKI/wlb7PM/mOyMCC9yGidg81NCesi9Z9BebFfg1UAS09hW9e
         WJg8m+vu1dgNTBs+bueKFCiga3AODa3z7biJt27uH1q7u+47nUL6YNbkUztTeV3FSY8M
         H2v7aii3Kf7KDhWFXQ6tAaqpejwX1w9ephxfzMJPiblU0lbwe/Jappd5n6rD29Qnxl0o
         zf9Q==
X-Gm-Message-State: APuU4Z95fBOL6K7KYBvHR1HRVuTp5V7R5FyuO5QrRO2iCB4R6vo/FwEv
	k/1e4KMS1MOYr14lC3eZNxgPEEXg4G2H2bVC4TVPTj2z6weCS7nGLOcTWk2Ak2TEYyptnhjcczn
	BCSdIRKo=
X-Gm-Gg: AZFdTZeDfNEGbfrLdBPsYi8UVOifog6k27cLx4EW18xB7v5xvtn9NVpEKpSXufOINA0
	TECwh0bXOWx1fHhqUGUQLlNuvZa89AHsv62tlltv7FzjiGqnMMIqOKkIr/GgE+R9Baark5rjfRC
	K0sPNW86DPdChrN3dvboj1x8YFDMv4Vrjn+KR08Xg9veBC15JFH1uFG/Gfr5WNE3tqcYqzYOtlF
	FuDgHbvOJA2HAaE5MeDmAc5VsrowoRJ4lAUEy5pX5yra4YY9nwLYj0HkjHWLxD/G6PqE3AIv8Mv
	apnU02Kjuibh8xdB6JMoYlhkVBeE7mvvF6cz7Orbiy2CiobpJ62xng1lpmWSFmBu1AQnKDPpdYW
	UaCxOkX/AkN903eGRtFoB9Ac647HZmGnmpwHgqUfLV0LvKKKiVlQUstLNOFIr+6w9Q82Cf+YYa5
	wYQ2dmS/x1xUifPg1xygrJB4NY3mY6TuVnTRRi8TU8HlUXuR+0V++heMpFA3oHVU0F6JHndlDGA
	kjheWBBivdKQShlslI7c9JqyW3j7jTXsoWKTJIdRjK0i0X7OE4XA7xkDrjL1QVeev24Di0sNBYc
	f7293bejhI7WMGQBTZCZo5G3nVot1YCD1BC3SGHstt2VU/uRuvvdAW4ozga+nbSTZyY4KWzXNLj
	qfaLzx5WGzz7D6joX72BPvZY/S8kW0R4YB4wV
X-Received: by 2002:a05:6808:13d6:b0:574:93c0:5ae7 with SMTP id 5614622812f47-57f207524abmr5726568b6e.12.1796512275793;
        Sat, 05 Dec 2026 15:11:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 03/15] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Sat,  5 Dec 2026 23:10:55 +0000
Message-ID: <20261205231107.4023506-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit 2f70f2cf62e87b908f301fd78b2d01308cbf2ea4 upstream.

A bundle receive with MSG_WAITALL can hit a NULL pointer dereference in
io_net_kbuf_can_retry(), or share ring provided buffers with another
request of the buffer group, if another reader of the socket takes the
data that the receive is about to append.

The buffer list is only known within the issue that selected from it, so
io_recv() has to commit or recycle ring provided buffers before it
returns IOU_RETRY. On -EAGAIN it calls io_kbuf_recycle(), which does
nothing if REQ_F_BL_NO_RECYCLE is set. A partial transfer sets that flag
for the buffer that holds the data, and nothing ever clears it. That was
fine while only a multishot receive selected more than once, as
multishot excludes MSG_WAITALL. But since commit 7c71a0af81ba
("io_uring/net: improve recv bundles") any bundle receive can put its
buffers and select new ones, and the stale flag covers these too:

    io_recv()                    partial transfer
      io_net_kbuf_recyle()       sets the flag, commits the buffer
      return IOU_RETRY
    io_recv()                    fills the buffer, msg_inq > 1
      io_recv_finish()
        io_put_kbufs()           leaves the flag set
      io_buffers_peek()          sets REQ_F_BUFFERS_COMMIT
      sock_recvmsg()             -EAGAIN, the data is gone
      io_kbuf_recycle()          does nothing
      return IOU_RETRY           buffers mapped, but not committed
    io_recv()                    sel.buf_list is NULL, no selection
      sock_recvmsg()             partial transfer
      io_net_kbuf_can_retry()    reads bl->flags

The fix used here is to clear the flag when the request puts the buffers
that the flag was set for.

Fixes: 7c71a0af81ba ("io_uring/net: improve recv bundles")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 9d6b7c433eea..22c0da122827 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -403,6 +403,9 @@ unsigned int __io_put_kbufs(struct io_kiocb *req, struct io_buffer_list *bl,
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;
-- 
2.55.0

