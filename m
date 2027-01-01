Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833789;
	b=LcZqF8te1Xzz0xe1knmz3smhFLADGkd1mMplrCROIIzSuLMzjkSaDOhosZbtpDvFypGf
	 DivA1dAQVteSmRBbNqrGLye/RpcAQHFMf8EKla0GsiL9JHXaehIiEPAlyw2pRUpIxu7Ay
	 UbuMnQQogM7+xVkbb3EIBazjcOcCQRAUOZ443kaPWeyUybME7KbVI3XExwO/IfyKt5NhD
	 +wfCghsdp+vWBrHWJZnyzKm54EzMZ5CJQDHU3Nn8jX43Mlwc0F5tdUNIgRukf1hgqn3dd
	 NxPggBBgucbya4qI850VNzwoRD8i/LdoI7i0kLTUarIQOIcCuxXVqU4yM8/An7Ez9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KqXdO9plgU4ZWNzAtl+bgT0ZQ/aazyR/M/g9/UZJxA4=;
	b=FROw2R2B0CKhbIKUjyQ/0/0W+EuENiNEGJil9945ZD2uTbMhkxwF9P7P2NQEs36qTzwE
	 3aetjpUMVc3IwO2CZUW1Y3l43WZwZSBlo0Lyn9TWMFEfXuGIQHKbAnrG3A1XOu+Jo5TOo
	 /a8A63y9/MWh+emioxsXC5T03CEihJPh+vsV/d8ml/VEjtGFlfvsTNDeV1UoOSdMEmyw/
	 Ss/N4OWOS/S6/BtJrQKylLzfq0N1T9EHK9UCkYZltsugLrDMyHH+LR7BnWhvU8FafDtft
	 +iW5Tzec6s8a4Swu6yQ0mXwyJi6wM0cAUzRutuOa6Uxe0BoAqQbzVSu5mVnwAfAjyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q5yDBGJm;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC7C606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q5yDBGJm
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86653b3fa1aso3291259a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833788; x=1799438588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqXdO9plgU4ZWNzAtl+bgT0ZQ/aazyR/M/g9/UZJxA4=;
        b=q5yDBGJmWrJxuCHcx2gPWyqqcQTB0CaPojD77IzHeT4++if0kZz4fcAHyDhmWz3vyQ
         UY3QNvSU9dav18cr+nBf+YtGDDB9pHH4BlxSaIx/Oe7WNqwMaq2xJ5y+EEjiQdFrUXjE
         WtKUVAwT1SFaEa2zaJr75IKKw0KhL+f92fN1nQkp0tuiQwnacI5C7iVqbeu96yvL425O
         lEhQRBiuANM+vuZVizVLK2A0KKt6QE7G2n86/ffCdpv6VyuJ2tqttaIEg+cXjkShAAJ9
         UJhPz9utBuWco0CNGm/kKQQjgM4pzDIJ+oDFt1/9xpgDRthx9bzF/VlDIcFmZZEx97Mg
         +t9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833788; x=1799438588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KqXdO9plgU4ZWNzAtl+bgT0ZQ/aazyR/M/g9/UZJxA4=;
        b=S+NG3AbROmzGRyvhsENQMwbelYpASXsxnT5GA+AYJRP2TQ8tPZeXPrbh4WJrr0WCU6
         e7Z2rQRmpk1IDRKXsKbs42NxxJWQP1IFMQVvLqQO1b+gen7n/ZJddxTriJwQsrOrxaro
         OxByXpNyMJKqOnXvq355x/Eul9nA697GUHy7Qkihz8/KUSa9awSgCg/WjfS0cRv568tu
         MXGRu2SSQQLxdRxTYsm4rTQ5KN5mgWECkhvP5pM2FBN/3wHF/JT1tVIoxnIkNUtPEMbM
         LTOXnX0g9rUaUIQvax5AzdsRM8qrPRGdASdf9Cld50cplARn1HepixHZVcNUte2V/Fut
         Bqhw==
X-Gm-Message-State: AB4q+uFb0dubSJixM6fRG9yo4M27EYEuYpAG8UMY1utRl4Mf8qct+BU2
	/FQMOBJ5zc4MaxOz2i11uzlpRofKbsyt/6T/arWMcdy0coGhtduooUy1AcKiZ3+pTzo=
X-Gm-Gg: AZFdTZeQLK2I5o0R3lhkro9YcPOz/Zf/6s36f2FOBVoVtVqwwo353ZxFoJ4rNMKrP62
	8VuE+98Xt/ovWgqwEPlGC8KsSt5Od4RqDAc/BCLIsN5hmqhhlitdV04rCp+xIPFLiV97BwuiqPm
	w9b/gAkVrjTLjkcJeaw3pfJRgcY4xYmq9/FZ9DB5mnFIOCfYI1MlB7eyuidqq91OM6e0Fzc3Kbm
	v9qzsHGN2g8nGRj0p1X+hYfyiUXihTZ5eNWrPq5/Xtzt2DDapw1R5rUrbsX0WIvuYRgbkk+2CE5
	2UYWDzd3HiJiZwOXuSb9eJBicp20zZBZsTOk1zeuGBhVpS7yMm2E49WzLt4MEr22BJYPJ5BxhiY
	jZsg3DQT63YVkIJR0wRzZAkDNPClaZ2kXn41vnK5McVHTVhqgMCyPGZd4riKNcz9v0GQ/GIqn6r
	t0pp4EJExblRzcn4pAiIqNCXeK/vO0d1J52DzN857aPKDIre2FaK1luXX2oXr8SEIjnLc9BQQem
	mGiC9g3uU/sCqMRngtTdw/PtuOfHZfc+2gypXj0PRnAN3DBpL8DKASw5nfs5MvpBqc+wX9mMzTC
	jLfDYoqy5x5eAcx1xC1ba+Wd067H5+DhVvVvW+8BnTqau722PXbWp9qhOMPQpmBzU6CQBYy/9vs
	m7w5iizT7XOJcjIfsH0/MWauM+k7jM6eRW5wTbEoDV4gQaxM3n5SKtss65w==
X-Received: by 2002:a05:6820:c746:b0:71b:85a5:c1cf with SMTP id 006d021491bc7-73ac40f9fffmr19147368eaf.26.1798833788289;
        Fri, 01 Jan 2027 12:03:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:07 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 05/10] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:02:52 +0000
Message-ID: <20270101200257.2871077-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index d89a4074535d..399ef0c5a0a7 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -258,6 +258,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -317,8 +330,12 @@ static int io_poll_check_events(struct io_kiocb *req, struct io_tw_state *ts)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(req->apoll_events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(req->apoll_events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

