Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833914;
	b=a98sEl61deq80jvet9pjrrqdQrB1SuUSvo/dF4j90yL3YNqvRvMyPusmkNzH7OoegixD
	 v3VJsHGo+s5c9txwwSAZOR2+x+0h7brRjPYZin5gJeVlQ9UedA1yDCPnlJCYr0SAua2Xp
	 Xq9sstuEZLPZ4HQMIPLepXSuYq1VlANuKsHZrWryTa8m7V7/Pj69XZZXPqqXU60AqUvAP
	 w0go3LGe0sPG8qNh5lecUK5XYxtMY0xdWxiZPuI7LtQWPdPT9JCsD5k8ejSEJBwKKyX7o
	 5dyfevtl2AKLJ2l0mrS85/19m6sMmgu6oENIz2NdSWNoZkJil2Bw2BX60ZItpmM06BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drYAO9jj3h2TMMUksY5PD1HdMVtjcQDBa3HrvBaeJDc=;
	b=vqVb7o0tFMD2Ns51ie8OgE0gjcsAVBSfHuDYCGAlVe611UfNwXKFNtrXasvYua5bE8Xz
	 F0UZZU23UEBcyJaIiu/mkeDT51wK/kopWaCOHxhe3XT9YEeOJvL/E9W6640p/usXjLUZv
	 uUubCSvdqIZDB/y6pu5ERT6mlvLmowR/FILqnlwdPC4HGxQrj+72pEJ1TAvMy+NvoFbw+
	 lEAS0ccI01BRqq/uTmonVJL2iW6C/i49ujf72oKwkB+sF696bxUIx9vzpcShIFpL8rY6K
	 3mXXVo7tSdgYix0YAX/hEG9L57I5P55sdbk8U2fnL5LmoEM6HVaDRxWlQde5ZKLOAfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HFYgDN3I;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B05606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B05606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HFYgDN3I
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-868794f0d31so1818342a34.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833913; x=1799438713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drYAO9jj3h2TMMUksY5PD1HdMVtjcQDBa3HrvBaeJDc=;
        b=HFYgDN3Ih5zX5FroTDfojTTwRQYkNYMdMi0545hzdlVz2F1Md+bxYMoYwVeygMNqFW
         jaAwOwLSSwLFeWKiBcNo81Dz8gABcBuK8v8d7oEwcfmPrSF7MpJqXNmUWZcjYj0x/3ts
         MBrRnlO50jxi6rSCRNgZqsQTF/MMTx7WgMbXBRxhKEQ6hzF6FXtepYuXi5kjUSq2NUji
         sFfrXlP6ybCOtQb/DrrTRlgYkg2osmgOTiEwjsj6r97Y/pWf/otSr2vNwN/XiIT6zEpm
         7gLWoO88FJygr02Q1l25eCirjaaQ35/yjPVwcGzW1iR2T5jzOYF69ShUcx/P9ZTycC8s
         2jgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833913; x=1799438713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drYAO9jj3h2TMMUksY5PD1HdMVtjcQDBa3HrvBaeJDc=;
        b=MxsDWbWgHC2iauzXH2q2kHqyiJne6q+ECR8w3k6WjuXksM+zdh0MUDYx0oNv2Ukq97
         Biw+LPCWRi+65RxK9zXKgFjNq05O7to0h3XCp3KWi7rPEowOvUx6krmMUoiaNdrZf686
         IaXwY87jLdNxxg95aDhulTLJD/XClZUQhGKzKXQodZD1LRDXbFu1rILqZa8od9/a/kLl
         ghH9jLIV+b7iRXDqrcmdqf5W8lhV10jwqqUUe6JE8+Zf5dzrJPs+QDEZJcIW8hQRwvLy
         jEDWUMfzfFIlCACy12GQubcXaT5Q/7DTQ9/cJ5OAJBRuJIe9MCRGkirNIz1gedFrTAbD
         yNcA==
X-Gm-Message-State: AB4q+uGbG64hRNmNOL/VprjqH6Op387tQ+w0+nRHT9Wq/kjV6XLw+W5M
	Py6tPGbjCxIES8rAzP+X76nNZ/S96ie0rDJBy/YRV2m+ZxSqyGkvuqWE8ja4tSzSwO9pwWjk4Os
	TXWj4vtU=
X-Gm-Gg: AZFdTZcMfeUTu4VAm0MTJ+OjTLC9oZYM3HUi3+TExZzsbrzVrkDaX85ep5kseHbBEVJ
	iantt2gSYVPfM8ozuDcuFDXdFhc/fK24Z6nKkultzylzonM+RrtkP4j1xWq6zILoARRYBtp+ur0
	T6UnmFkH57AvNLwHSrytFaa1qGVFzyKdZzRYwV5hcVccmLLNPMc/9zRnBhWJCd38EhYVpEmKmz/
	rtXV5DG89yjvF/7brlzX7NqqAwyDCmGH0B6yNMiY4w8T28lnSGo/TQnhPvJrrStUefZOjODs9a+
	ht9mEiJXA0UKgJyP/2sBp5AnjwWtbyaG91GGYTUuc37jclihJ0efTOis5q0Xi1ZoXj1Kq67KqCK
	eXnasHEyLegTcX5WMA3IJE7YpH/OlzEEKCKmBr/V2AyWg9jMKTalpH1VsIq8FGCSlBEA8iJzP4J
	TIryXLiI3SHrwmDmlxtApY4C1KWWcuKr6Ps2F1CdJD91cSJqR7gq4I2gwsx4HtBzdyADsUw24/e
	rjYnZp7drLfETLppFahAgRWwIglI7rp07QyDePAIYglNfIJuGaraLQlUtj4nTkPkm3Q3CYvFR+w
	1Qyh7rbpVIF20ybfcdX2jaBoOvyKeJ9ubgvgMfqBMfqQHK1ESwIIQR7+WpjGAdp8kjdA/9801wo
	egVlmza87x7Y7vQTeY/6Oo9gmgqJmkgW1Is0HqAA//RvxQ914D2HxUP61dw==
X-Received: by 2002:a05:6808:470b:b0:57f:862a:d1a4 with SMTP id 5614622812f47-5899d3b259amr26698524b6e.46.1798833912931;
        Fri, 01 Jan 2027 12:05:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 14/21] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:04:39 +0000
Message-ID: <20270101200446.2885154-15-axboe@kernel.dk>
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

Commit a5734129720c2af321ead3eb5e8f06c61ca1d1a7 upstream.

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT.

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index a7415ba2d24b..bdaf19adbee2 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -429,7 +429,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		req->flags |= REQ_F_MULTISHOT;
@@ -863,7 +864,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

