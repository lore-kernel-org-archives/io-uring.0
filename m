Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833909;
	b=fOfGvGGvpB4X4UFPRCSUH074sEDUlkN0mk217N1nIjRXMw1LFPlGqtkkG/KXnu76DHXM
	 F0PFX1l5sy5LHQxhj9HVoOYafQEhmKqSoVqC8+iFSFAuQtfJCKA0DlnhXEsj14723hbWZ
	 lW35lcpEsCMTwUYiuK2/2eW6S8w89GRCF/BaOHyZbHHJRukGD0xmkP0Z005FhW+GtGTEn
	 xdvLra19HO1hOvLrBsqNM+IsVym4VkvetlQGxklZ39c2L2wOslohlgY/9JIXpu3EI5ghu
	 ai58jEohegYqDOQrSucIgWGJxjD/jXnmAYjKN9Hcai8kNOEoFzD2mtKD4Cbz2L/xx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ick7F81Z1Rku/uUfvacngQDnYVBMpqwTIOlrNYpXqZk=;
	b=tKgS0uoNXs+qx2DHqqLIWe44+4rmCN6NOST0asptmMHGhw5dmgHO23lG/8yaCt8uN2JB
	 l0iJ7hOGv0PB8EKJFXW9mOJ34sANFW/aTVlan4kG5CuQ6lrUNoxerPKXkbw90ZV+efmdo
	 mHNECnvtCWbWl2AH14LtJIBHfeWtP33VMrMLGUhJywOfhoXn+0ucI5fVQRFb5B9hXjpvr
	 ZWNsqFvbK5N4R3rlh6MA3fbgge2EU7udfiWgAoVRed+zoQnpAW26NpBDfXTo6nQfEAo1W
	 wyhUk7kWnYH0SDR7jQYExlwXStK/I7ZFd24kAiKAde5FsRXfHS+ze3Epl4ftMDI11Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=x9PHR95R;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F117606A684
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F117606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=x9PHR95R
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8686f509cc1so1888602a34.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833908; x=1799438708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ick7F81Z1Rku/uUfvacngQDnYVBMpqwTIOlrNYpXqZk=;
        b=x9PHR95ReGftYO7wmA8UgGvq06wpQzZKVoG7GjI9OJ1g+J6ritNI4VjYVcvqEr/oKY
         ZnSkDOClp8p4YPrq+vcShNPVuM09cSaWs6IUwIxlDP+qGoP8bKUtip0xGsmD1AcCcDYK
         H4E4eYPuXeCyiTGdysP5R+4ITXa2SVUmlIMBi7uR29RhAt7qI/70mryXY9arR/p/RzRT
         ay2K6j/7W5EL1iXCU/r57Eyyye9cR5szSFAeI1MD1uBV3fcl/o4ccvu9s7guq1r0dMty
         1Q/GKogCrkA/zwUCK+0/lKifwWK16UfKPWzhoyiul3VZOgCOHb90U+SxHqjsX3SWjz8s
         qscA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833908; x=1799438708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ick7F81Z1Rku/uUfvacngQDnYVBMpqwTIOlrNYpXqZk=;
        b=BVPbB9rnWp7PLHYOZ/as8qMN8Byty2K4Kvsjn59qugB7n4EgRdOOX3PCmK6ChUltsN
         qnhbpaRlEsrQCv4j31IWejWRya8xOOvk7ScDZ79Ox+WkQ7o8h9fq6ZGEAdmTR62i/cE6
         RgDbpZEBsSkq2ONxXV0N16v5SOP4uYwgB645bUc9YOi9Zxncvg+CkcF2Ty51UBvjNw2R
         Vs+HW8/jwMSG9+CRIHUcd5K0ZD9zCc038N4+g7lnLVn0vjB/Id8KGHnZAp3ux8Xu57Lr
         IhwjF3kWv4SarsaLfZM97t0M66vlstX12XNNRau0isXv0E2XcBHvyI6Pa8+zocEBA1M7
         eh/w==
X-Gm-Message-State: AB4q+uGz+tx8xwKl49akn5sedWYscQwxVHyHv27xo6FQchS2Cp0ILFBb
	eJl1HoW4NdvZhdC9O5ufl/2rxM9cl8UUbFx3W//DXmHmpMDYL2Cbx8bvWLGMujOxu/E=
X-Gm-Gg: AZFdTZcw5b8H4g+wxxCrILy8CMjoNpv8WGQsdZjXHF9iULSXoiLLcDOrSKng3osHLpl
	h+9uKCHgCKtXy7Mr3JBQb56l8q9/6zgaVa9zwBHW/BllR/Jf9HVUNN5PSbYuaOtKJsO/8uR9Noj
	5sWStgZbLKjBgQQilfDxDL0Lz8qWONsUqPfw+VJagZ432PYqejGNExeM2YrXLhqMdJfRBwMJbaA
	POzyt8eFYcrBSTr4ZTzdd2HdOz29PltbqHlIf+mkva/k5wVtfHRyOZta2kSJemE6nuoeawAZe12
	e0PhV6xVH+86iX4MVWHNPT0nJ2xdOyF0urpJKADJsLLENxMfRYt6klyoxdX9PguMKfrQwncnhoL
	M/TTcfzN+wDF49KfUtSU3mk1MWNhZ68Ue6o2LJhGAl6HofSpxpOtQANzWnBY99R562BK82hcpV7
	qEhc3fsceKIgNf1xDKSPrJ81+o5KW7UZqPV2XcBrHXHL0bDCRsn4OpB/NbduhaE/ZvAmthzc7LL
	ion1ISk47QFOSl6biYVS9nO5cc457NQ4wxVJPyGaiGJ8W8/jdh+dogI3IO9Vi52dZHxU6zTVpHS
	yXJ0pdOM5/T7DPbEl0ZGsG4v/n3RBFnuBtZLuz9FghM04Hl/eKDFplIrVJy16BXsYx8C9A2Afso
	0n0ltpsKJdAJbMGgW1Oqa5OCYz5ybXxHlUjdi0FPe28W3f2gbOM8U8FDRIg==
X-Received: by 2002:a05:6808:4f6b:b0:585:f66b:4d5 with SMTP id 5614622812f47-5899ebd3b06mr26094694b6e.63.1798833908085;
        Fri, 01 Jan 2027 12:05:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:07 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 11/21] io_uring/timeout: post the CQE before starting the next link
Date: Fri,  1 Jan 2027 20:04:36 +0000
Message-ID: <20270101200446.2885154-12-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit d59d080b706162750e685b1c94bbedec2396fed7 upstream.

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
Link: https://patch.msgid.link/20261225032131.1539912-2-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/timeout.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 46c01704b58f..e9890d81db19 100644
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
2.55.0

