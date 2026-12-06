Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530868;
	b=ACav2U1YsD1CBSo8oT3xi9gkyF4jaqyiqygntYzwr7dWgR6yo8c2xVG356gXpUMkUvcF
	 MnczWRK+ke/qaqjJn7sW8UjTOS56dQV1sQVCqpNwG0wfMp0rC9l9nx3Q0+cCgP+Pb446z
	 /fbzPUp58fpLRXiEVp18d7wIwZljiGg4bSz5GShi/H/ZWjHEvIQO4xkoYVzuAmFtcnIi+
	 O/z83BechrCI+nITVZsw0v886SFfkP69sZ97gn+4ldEcVDetp9OHZxac6HF2NyMWDxNor
	 EOBxCPL6beShwR1Lqq8jMkf9glO8yqdjLhBEIHWwxMOGyY6Be6GffqZBsAJTZwW6IFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
	b=lpZovMLzXr6mY01e6K4WZVrBX+M/9liZ+JLfHz6/Uu3BoLzu+ioKaYJmXCrfrhVHvy68
	 o7dZ8I0U4V4ziyEyhJ0NHCP7RXzU7dOtr0/lE48upknsel1PmFtLkIavUa27KlvpJzijm
	 g1JVhnr0GStZVDp+Rud6GGM3Xii33xPFwgRwe+yd5pHm8gBWohgsPi+dNAC1DYariv/60
	 Sb8iWCbjbOjB6VetC2656CjIhRRHd9kQm1wjgEcTpP4aaBe5Ihqfd4g49TNqy1qGdFghM
	 tTWc2z+BIKRxHqxxPXflRmLzUFi8Vbh6B8FHXC4OLdOIWc22UbCqSySRS3OeBIGm8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3CNwk4t;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD53606A322
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 04:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3CNwk4t
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1708979c88.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 20:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530867; x=1797135667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
        b=s3CNwk4tB0M0Sg1FwSM1Sv86QnROmUgESCpiXKVNxG6ounP4EB0fIpIJ+S0FPulzxl
         b/htb84/Nzvvgz7cSyfrtZxKLjuvxK75+idlw7KLVMhtC4bPlhuO0jYh1WGH3Zer+OWS
         otIwl8dcpIfWFw2F5p/jMyURJKp9EIF9ufZ593dfJb8DmxlfTe42zMCly3OUj/syXhv9
         XIanGHzHJizBTkhq/Nlue3tuocJPmYa863jszEn+iap3szUEGIr1CNUOzx0MVkCJIGYh
         SQHPnPZmsAT0g05cD90hCmuj9I0ZLdQyoFHBk2xyjZAorbkLNNlxIjxVkeIpX1KE2JRj
         9LYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530867; x=1797135667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
        b=YEO+cL6lPwBOOG7t1fFeIAAhDXO42Y3ePTw8VjkxMfXjlOBZtsicGhriwwIK9xIe7D
         yQSdFJ794psF4ym8d8SUel8lnMT1Z61J5w8v4EAwtF5aZcYcCUgAUfZePFUbLZmomjdK
         s6GWOs/1k2vdlvlxDyZhyMFRAUSnrMVTqH+UXkR7D/VjXaN1fT3fFw4ytL/cqwQ5JhLv
         aO3mrJw6+2XaQzE0edMOfOlEiYIHI9efDsq9jMsG5NBN4zNzjfF6XsXZqI86lFhUE9iC
         4DnDwDHCc00QrdqfF6XF5XZwLPy4692zKr2pckL53cdvxuPs72+KRMmpiar79tBdkKpb
         9t0Q==
X-Forwarded-Encrypted: i=1; AL+hErF+rHYk2fq28gGiXCBo3+V0pyUHWsJayog0hiHKJaz8twmXqU9KxQslyya8FCRRSMq+XrEwD4fDfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrfMRtvxs2/Lf3fQd9vv6ctyoOWKqQYE/Pmijf5fcAjtMqU6Jz
	t+4pxD0oaFT/9md7JO2eE/XX/LYjDd6ti1xrWJ0zw7f0hh32S1lLEnDG
X-Gm-Gg: AZFdTZdCFFzEQml52EwWMIJvOS7ub9gGB42PqNi0LCKMqd14P0cYu23IaaLQ941pPJj
	VGU5+FuZyUUUZ9D7ctTzS8eQHIocIuP21B6TovBscNvMEztf/pmAnzJiWybcueGvLA3Ho1sxRkW
	i9C7ounBbJwjVR2RIOLe16GqtsstSZ8chubmx7nXA/hhwsgrTc4C1qlbl0gCSeF4VQfEHQFpv03
	v62/8nPiJ0DsNiMhw+B7v6mHYaAG8A0unFe/bgmSGYbIi8e8/Ga6LOi88whJ6N0jxe5KDbJ2Mmn
	rChgdLV5mkGXDEyxYJV2OCvyQ36+fiK58jV39b9WhSPojpQ4rL0IBYRlMQcapzbBLGzM9LUL1+K
	SobsRecuzueNySbtKDZn2u4i2kP1n0K52bH7mseA+wgtoZl/pMIcu2EJauqyrQWtEQI4slaxf6H
	LhORUo3dWStEVz5MZoezWvnRYr7XCsLX74v6ga4VhSmt2VvSzugCMLsFNJrr341/QB8Bu8ocvfi
	RmHI1+jVoNzTiB+m7RVWG6DB0khK+KaUOym14WoRCex5ST5gAqpamke9aPoz/vxZsuUkhdxqPNU
	B9wJ0TekbopbkoRaoyb25HpcYjZNf0/Y05hos+Ewm1avXLO5a7qKsGqhU5X/Qlm8Vg==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr6718536eec.39.1796530866997;
        Sat, 05 Dec 2026 20:21:06 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm25908248eec.12.2026.12.05.20.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:06 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sun,  6 Dec 2026 04:21:01 +0000
Message-ID: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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
---
Tested on io_uring-7.4 in a KVM guest, with a FUTEX_WAITV linked to a
NOP, then a cancel of the wait and a wake of its futex in one submit:
the wait posts 0 and the NOP -ECANCELED without this patch, in 5 of 5
runs, and both post 0 with it. A cancel without a wake still cancels
the NOP. The full liburing suite shows no new failures against the
unpatched kernel. I'll send a liburing test separately.

6.12.y and 6.18.y have 9a7cbe50dd95 but not 7faaa6812aba, so a wakeup
there doesn't mark the futex and they aren't affected; 7.3.7 has both
(from reading the code; I haven't tested 7.3.7).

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

base-commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b
-- 
2.53.0

