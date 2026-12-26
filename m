Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254886;
	b=1H2pdpYdAJJEAvxyQnMf6kboh5HUMp4aaNg4p/ec54jWaa1eslpFEk9GiCNLUYIdQvdY
	 RWsfiM0D5DDhOJVJnlVzaF05foxRSccNsQJmNY28Bswt71qaEy+zoAKVWZ7v/gGFTjXgd
	 yFqhAQRnprYJpEr4y2ZUKOXWbCk5EhkqkMO411MRG2u2oY0+M0RGnIq+/LrOFOWn1iGZ6
	 QmDW/urageFwmSlfIZ2P4lgeZ9ve/8mJCdPfoOpUo1GqOfeLObILKStfrToMrxPBDxIoR
	 +wc2PD9D6QfpxDAQ0ctYE9TjH4AidVOH0VjV82WsPM3uePyczpddnE9hjhisa1uRZcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
	b=uoHpvGkG7C3m7Fr5pIBqginX4OgNulW5OfPGH78/ZVTWlM7gR9f/FcpKYT3U5oJN2UXS
	 lmFlOtfTGq2Y83oeNu9aHXVT3tIogy98I290wd5Z8FkQHcQN8KlIaITy78fENeHXi8R6h
	 4cGa7p+FMuZgiv4BOeSb4nSlE5QgqgI10P7fxfqNZrEtRgc/d+c/zU+ZsJQoehl0D45x+
	 Gj5zj7yAdUVjpb42FPCVQVvpHv4wXO5CZNEVop69g0iFP3I94kJlW3GMu+PvqedgNB0Uf
	 LRrACHRAinTwgaUvqdtcwl0ob2FMHdQnnDJ2YoRTSxRRNalG43Iiyhg7jF4vry2qu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dMV8jlaX;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BE8606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dMV8jlaX
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7206decfbc3so2054191eaf.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254885; x=1798859685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=dMV8jlaX5oO4xmc5YX4GtuT21ObmrDSLpHAYJ+z1QymAbMMFVlZaEyO14sTfUCKbOm
         AhBCCGOqEvSspcetJcjcolpx/N7f32RxMFrLyAKGtGeHeEk88SxOfSlwSAqtr9P+Sp68
         BFurXGMtYdeJoxL0Xp/Y4Su8QIPMBq+GgjqzWetQg/oW4FCP/2+Yi4A9/KVGKQWDaDMs
         qXgeVUBkSDVOh/mA4SYRpdN9LBAff6LtrxUEbjUgzg0zJpebES14+ZCwzX3fjg6aQSIO
         P4+NE7FPfA7d+8WjK6GaPMEUtuCTGxie+WyzGAiQ1EYIY9f+bwVUEMhpoueAiyT6TjlA
         53Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254885; x=1798859685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=FOoTqNgBUvzhq8SCNbth0LvQPC15IlRk2bRwSim5xpStY6ZfuqMBQj4+T3SgiA6a7s
         AOtgxiXvSuA0EmAFw7VfRLznVgv5Tke0t7HQnMybz+yj3mtxMnmnB7ogpGfciKfTBg+c
         mASLBo+jcAkzm/L0LgE9mwaCX95znwzzUovWNezGgrndhVKzIg5rmBRR42OWxM29VkPp
         zfqh0PA65AM6Dx5yqBW7r/wtYe2PP9mbDuB+hbCocTIJkg9cydZtJH+9TFxPxenwQIDb
         XlcPXX/ce6gvyyNnAQQdyCDbT9MsmUTWBjANrcn97NvDMb2S/d/gB70WO5Z/C2Ip/Am/
         /40Q==
X-Gm-Message-State: AB4q+uFsgLqyQkpPMHub7ckAI8lziPxsg/6gglAyMCXe1YDeLVglgKT9
	Xq8tCphWscxbC+0znwzFgzOI7aZSUAOqBOqcjZ2zG8TegTwnIh/2lrtWo7rreY1gt2w=
X-Gm-Gg: AZFdTZcHNLtcOJvfWx2HtPvVkHXI3Xp+nM6WDLLeYPoE2rXwZ5yf4gvRq3Q8dEQn02w
	5NeYqg8P2fHVOvrI17pNub60r3kt/NcQ1Or3v5V6aubeiYecU3KQsf6OJ8GM7juekMjeHAiouAT
	gIBb+wyMfCbRBr/1ZSJEUu1owxG9IkRaZKsH1zGinRxSKSH5fp400NRLu9tcOUXA/qV7C9Eu9NC
	Lb7G6WRerQURszESTqfMUZIYAOfr75BYIPC82I0/J9lfDzcScqUahtkA47ZmUABP8TRXUBkK9kZ
	1+LVD5IE5OpxoB+UnIVZpKekHRNvUq3AQAwTcKh59z+F/VB46K85jNqShvh3+7dfSyl8t6rH+33
	V+nT7yN8LilENvep2xL4hk2gbYtbHQxxSnToPa3rEJHA3uy+Gl95DSUKwPRxEa1kFltFBQ4sK19
	qx3+xAeNNWiKtJbQKV6rFjeob4jUB5f47UG4lNeZ+HODkMJsqTKKQNqDg7isH5sS66mi9NOv2I7
	PNqjoS5ZwFglsO39M7fajOShO3upTYWINGo9/iDXqoYHc/dlYxrRmh96994te9bcfCbTSn9ccJJ
	FQBWgY7HTyIK06bQ2zvYpn98LTqAVFCI/UvI9q7g83giKBaoeFVmS5VjWNteQ2+8BxgpiaJEH91
	0v8U4L6z86dmoPDwgyx+MPvjm+xCdcSGf0DvOHu22ti+zEW5JT7i8rdJKzA==
X-Received: by 2002:a05:6820:83d9:10b0:71d:ff53:212 with SMTP id 006d021491bc7-73ac76d80d2mr7209062eaf.77.1798254884744;
        Fri, 25 Dec 2026 19:14:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 04/21] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:14:16 +0000
Message-ID: <20261226031434.3144574-5-axboe@kernel.dk>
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

Commit 0ec58253028f932b478a218298e02808f5aac8db upstream.

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261206042101.2023015-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..10cd09712b5e 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -47,7 +47,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -107,7 +112,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

