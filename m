Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254910;
	b=ipOnbHxQrF7X8BX5D6vV5r5cmDiQtf5lew+qPcA4SLQV2p9QcG6GC+AlH6T+SRihV8qH
	 oAOF85XApx+k/lg3r6NCs2lxbKz64tEZhzpv2VNU2eWr3PXaDVPM5AO4f19xKlFltydoT
	 0/IY7gNiJz4j0w02QxBJ9R/tZB28mw5+AOhgUm4GE7T7NGur2/+rPdo6n1fslPP3EgTf1
	 k1lWL/5VhkekVAJ4lU3sXvS0HwEenlf9OGf8xGLovqsJsKV4S//LHVWMCPtdkgdqhABGv
	 +LecoL71xjS6gAbo9ARk54oPG0Q9+LeRAG4D7zbPcgos8LbvYR52Ja15H4XZ++omvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+24nFVSm6PQso0s6G8lJVFkK+UTFO8MvzB5Em96Wxw=;
	b=ZdXgqvpBNX9KHd/oMKF3/YGHZnNsrnN4EhNaucg7lgiwjhpQFLFTkjvYntig/9BaG8K+
	 sAqRxZIBGjnO1fyh0L5LdKDSw+59rp+nFcLYJFEQDyMVIA+vw9LuuRr330pcREZbccFKe
	 105/kNp23nKKgblE1LZ+4kjouzM0yRsYFiUv3GjkZeO8AgWo2BI48wIxNJkYvM4fUT38h
	 PY/AIYcj90GxUyRAJUWuQO4IyYJfZTU/swMCFq86MuWUyaGQUDKzYk4NvysGHE80YDpJG
	 EYqmS50Sg/qI/AjNxHa4twZdOazerjnKggK/OhEqNGqXvHgux4RbYvIYSet5sxsSNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FKsBtgeH;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FDF606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FDF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FKsBtgeH
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866744e30b7so2385891a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254909; x=1798859709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+24nFVSm6PQso0s6G8lJVFkK+UTFO8MvzB5Em96Wxw=;
        b=FKsBtgeH+0JfkVrWomWCoUNFcpajyi1W4/HXqccY352wBospzfC73zRRiGVgG0gZms
         C2XN/JFwrYv6J3v3rMXl4eVP8VLzY6cH31WdtJ5uVyyXznQNyU3DrXnPue1WlYgxAowf
         arryt7sRn+s5siFnTG25kj+6MbpEiQmERWP+drkk15t4IXmVTWiIkvbhXlelzCBEeEJQ
         85AdPiXz5PKMQoNCAx1ifvguVgTtOTFLs8OPb/bmHUYlJcQGdzSFJ1GKKUqYGdTzs/PI
         0qiy87HOZPNIJl83Wsl4cyc9rrjtcRWK7ZszL3qcOaTA5ezPZUMIWhK1Qr+BGAo7C6ya
         eU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254909; x=1798859709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+24nFVSm6PQso0s6G8lJVFkK+UTFO8MvzB5Em96Wxw=;
        b=sukvK1ar0bKh7w4j9HoC/hPvF4RiTZHrYRoIlpo8PcxNTF4WMjNah8GhO5z/dt5F84
         Bh754OgVK99ZFq/TacJvUDtFF9GSzRZUmfP8XzU1+qfGRKPxrrSiHrJzl2/lQlv8+sk8
         RxC/W5OQr8lmS4UrwXeZVRpZa+DtcytKQcbQ+DQxIRFidqUibwqCLEuJQctvE/mLPI/A
         v4yF1SB30D0mEUqa84F2kt7AYbyj6JNlS9bhGIu8poxyF83mDjN9s6Oy0r9uQxRf4dSL
         u+Ry65+JccW+cMPWly0GHqqUiWOgcJSkaiw1GWK2F0LetW1BuswTKzEvUv7zT87TByKv
         FZ1w==
X-Gm-Message-State: AB4q+uEBW+9FZpTq6HfgihqXOBeGUl/GyR1yUiZ9dczQiK/8Uy3ZbTyY
	3N0SZ4GBF/jTQcYZgAQvoAm/LpoYtvigaZHqPvj0hUtANawwsozfEPS3tC2ftlwrm8qjCpfMkKI
	PsTiduu4=
X-Gm-Gg: AZFdTZfCB4vNQP81eubu1mBc/HSH2gA1mFh9f02ko6cxWEmy1FE7h/+tUnYNz8S3MGQ
	WbEVkUKwnvUrZOb2tije8sT6UVdoBxOY9ZxzPswFpcdr5g3cBxok4gGto/NqDgBd/IynLJKav/S
	oA82IgYpwGkuDBkr7tjlsGGZxQtaHuL1Kejg2fzFOx5gRfIn5hqsIr1ZfaG2LyV4LOLrFyXD2jJ
	Wisjs1qm9vI8rARDcn0Ha9K1kljX+Hracdb2EST3wCKcpb5aI6Jyo9bwPwEAXolu4sP2y3nabTD
	k3N+GttDGq9jQ3KWSO0VylExgyPWtRQD0s7TdTsll6kMpPiVcvryt1otCt7SUPPlG318jvvsav5
	99TsS8q+Q6OwZfhruon+k6DuSYId+yCnfCr2X0loNZNpyJe35p9+PIvPW0h81v9PwbmvWaUZrG7
	4b5crnK1AG2UiUbMcrf4gyfwG5OamLDdI1/ZBvcZfHYgH/w7j24p3LyXSdJ7163lHOVxACTfA/F
	RQMsbWRcoifK+qKo6YKlSs2qlZdIY4s91HPcD/OiGwjMItA+B+TRTnh2vsRmV478PhWfE8JIB3s
	h6yU898pE58yhMrrjsIIdDqPanH2Q4dJxWRKRZyw7QN7eY7jfRzJpytA7pJFsgoLr9/wM9fRQxM
	ijkJSIKPnmiP2bRCN4wDa4sfx7vwqKU6WrkaDqe9XjrChyQsTUXEu7xbMFA==
X-Received: by 2002:a05:6830:4407:b0:865:c65:42b5 with SMTP id 46e09a7af769-8668404a145mr11401137a34.27.1798254908790;
        Fri, 25 Dec 2026 19:15:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 17/21] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Date: Sat, 26 Dec 2026 03:14:29 +0000
Message-ID: <20261226031434.3144574-18-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ebb178754d2d0c7dedf06571fd9c1d54f7b43c4d upstream.

When a read or write is reissued, io_free_batch_req() clears
REQ_F_REISSUE and queues the request to io-wq, but leaves
REQ_F_FORCE_ASYNC set. For a request submitted with IOSQE_ASYNC on a
file that implements ->poll(), io_wq_submit_work() then issues it with
IO_URING_F_NONBLOCK again, so the retry that should be blocking is
another nonblocking attempt with IOCB_NOWAIT set. io_rw_should_reissue()
allows a reissue after a nonblocking attempt, so such a request is
still reissued forever when its completion keeps returning -EAGAIN or
-EOPNOTSUPP.

REQ_F_REISSUE means the nonblocking attempt has been made and the
request should now be issued from blocking context. Clear
REQ_F_FORCE_ASYNC together with it, so that io-wq issues the retry
blocking. The request is already being queued to io-wq at this point;
the only other effect is that the retry no longer sets
IO_WQ_WORK_CONCURRENT.

FUSE regular files implement ->poll(). With a FUSE server that has
FUSE_ASYNC_DIO and FOPEN_DIRECT_IO and answers every READ with
-EOPNOTSUPP or -EAGAIN, an IORING_OP_READ with IOSQE_ASYNC is still
reissued until the server stops failing with the previous patch alone.
With both patches it fails after two attempts.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-3-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.3 has no io_free_batch_req() or io_req_clear_flags(), clear
the flag in io_free_batch_list() with a plain mask instead]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 180f61938769..3cde25ac500c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1173,7 +1173,7 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 			if (req->flags & REQ_F_REISSUE) {
 				node = req->comp_list.next;
-				req->flags &= ~REQ_F_REISSUE;
+				req->flags &= ~(REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 				io_queue_iowq(req);
 				continue;
 			}
-- 
2.55.0

