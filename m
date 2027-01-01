Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833903;
	b=JKvTKPtFGYovJf+oB6MYxyLXYpAVJWhF2qFf/teyf2OXYX1IWWT3TWcLGqaurqcL0Wja
	 rrWXz9QNgek1Womh3brFoQuIhBlW3gs22YqWF4wQz1jqkv6LYpAEAvXA2Q6Wzx5BEM71X
	 xksvJkhyDISJn9zCzrVg5Wc2SV3DsLg+JD02gXXJOycpzndicAU3jRbBj/CNQJp7ISvxK
	 p3KjcCgW+3IbqutfookWFlalTMzIUNi0Ta7JRxqDZj3HgElLUvk30Mv/4+D8KPgsYW+ZP
	 F35rxN7GLMecjkpll2Jh8yOPZhNB2LNf4RDrN6FuQkXtIlljnwftlC3NVzGWp+fYAaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+mWafkwjpPQTeWi/wBkHhc0b94R0oc2Xzecv0QyRnA=;
	b=fVKLkwN4jvLo56aXO8ri9GBT4jz7VgzfDk4+IpswJixoN/YDNuLkmi3I5aYtKKzKZhxT
	 RzKtH3xYLyfIMEI7sg7ZCYha/f18O5OyBogb/gQhiJ5dRTKxQ2fUbO/u2FoHGzd/2ihfQ
	 Qwf0QdnF641y7p5GT7aRh1uw6F0SlDEaY1E2DLN/V+GHE8BYfi/qeosIZWocJISyg1Mr9
	 92+1AVb6jM/se629nednDgXCTO1OuQXzuyuqLzvGuob3tMCwGNXTsOK90LiSkq7n5T5ms
	 qzc1UUJQJQ8UVLdjQ3LZSZE+Ru9iB2VM5TaFl9VQ21IJLOpM/7s2yaH35Bs7UwfRsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L+QGdmSy;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAC8606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L+QGdmSy
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866ca02f9f2so4299911a34.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833901; x=1799438701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+mWafkwjpPQTeWi/wBkHhc0b94R0oc2Xzecv0QyRnA=;
        b=L+QGdmSyXpK+WBS+ze1DcA7W21QZResONeFR/TfaUF92Gsmbkv8WSGjNtkCbPkik8+
         539VLcyRP5oONrnQU9IeK3fJhWIsIfvcKirpZ8G970jE1MBpiB+/Y+LnrsACS+p1xjXF
         YtqbRC+rzQSughgrAVWkkMYgpgMSMTjh+97JdJTnZN9KJZG7ApVUGDIO15VAO4NvrjfX
         jpT2F/OkAR6Se/o0gq3+kBGMbNZjUfuoIb+uCzuPPvkL3pc+czfKoHz4y8+gi6bK/5Np
         qrqjPePU83V2Dwj/OVFsi8SyucAg/DspudMGbY6rIGfRoEeGRXz01ChzBlJTaZowBjt8
         bDdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833901; x=1799438701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+mWafkwjpPQTeWi/wBkHhc0b94R0oc2Xzecv0QyRnA=;
        b=w+Vf+SLs4b4PQYJsnyQwhfFmid0+6CtyOWjb0bLPvZy16KuZ0+nxmehZU29R+032wU
         XySAs0GV6OV01dAyTZ/z1s1rHyYvee1279+qDmnNQdb1Pf6A5m9TKnzRXl1Qecip2yJW
         811TBnbs9s7YLVJHATY2HyjrlZ5xiWam7CZHcL1CKHwVeoIyfsQQ3PaHkCsA0cRUKWyb
         j8O3y3+jnDAnCiflT6xmL/3IJWYlefxsmeI6dHqWIwDyLuu7W3649ynFRoTxpO0vfcTE
         SDnjyja39oSeD8BIbX/25C5pId2MX4vXbyIwaUnbg1wjwMUAPUVjd/OioGbnl1aoONiX
         Vlkg==
X-Gm-Message-State: AB4q+uGJ0yc/TmSx+zhlPfo4FfGCuK03uw/zATKfFILSIgPgId3ngI6T
	CKhffauQHdwaP1y4L4F5NPt/NvpAh5yc1GFLKnSZPdXiPayjqspHiGPcHM0VIGXJHeQO+A+Wu48
	tlIvCV0Q=
X-Gm-Gg: AZFdTZeHVuEp8l9Qn2t8n7m9jJKQIl/4ipt8dshiTmIe5xZzJTuVQadzjXBwR8NXcfl
	8L8weVCLuRJqmlAm/0wnB/9XR/r/LN3SXMosI9C49uomsA7JfdhurpOgOb5jlGqZ22ah5/hseRL
	LkWT/utIucW2QnygD6vT/thAOBiuavGltd0J2J/SDMPvA7B4vamZHimhHVlpSX8L2dgExbyk1MN
	URDAxklGmrP2gOQTI/D6uvz1gBFuDEkmaE4J6QcJReTZxMKSbKb9C4L9yCsJ8lDS6zbdKH2UBSe
	xj0FSps805x5WxxN+9KXYnnPuia3ZwhMVU8CXHNtjLw3cVCEUQYTmdCwTo1iZ7nnJ5G4AxCvS2z
	RP2TLnx5GvF5OE/06hCuvjilXRKW5esZWnC0lwytWbNcQDQZlhmzznE2nPooKN/5ev/xODjUCEm
	daOzAAihSB769yTwOwye6O8J/yC83j5Z1a+Kbmtwh9P9ADVuOYq2mEWzV+eS7mU8HFiLkAqp2Ip
	yWcddKUt5K1dw/1fsjM8PGF6+vlrltm9cG1lFgTSVz0BYvUY+GIXMhEw+Rg8ynJzlpTeawkoP/s
	Oj81IR4WUeChB8dHnEl9MSs10m2Mr/8DBVFQHldmMUTwEqk0oDjud1SKCtI/1UvFbO24vyijId8
	2Vtb2+pv3UTnfeIRnpVOifCy9ZZoGwFIzb+htLNsaqXVEz4ONHCovLMDJ+g==
X-Received: by 2002:a05:6808:640e:b0:564:3fe1:2f9a with SMTP id 5614622812f47-589a2d37fd5mr19791860b6e.17.1798833901362;
        Fri, 01 Jan 2027 12:05:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 07/21] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:04:32 +0000
Message-ID: <20270101200446.2885154-8-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 84a103e8dada..829c95ccf714 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -453,8 +453,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

