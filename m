Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833767;
	b=DEH0r4NSBSrGkVGHF6sT/kdEIVfAqZJTGFleuXlQLlk0KsOT8UGK8aHLBC8riuUh8q+I
	 lmR8al2ff4Svih8/kmYQdHrqvAqj2KagZooADLKjByopnW9sKyUvoRDye2on+vEfEpa/w
	 HEqeBz4xAJNvSAN1ps1QjAJEdOMxR+oC5i6ZUxmON5FBdepPiVSmptl8N3TZOVv6CCiwv
	 lmzr6c5TEpZB1+xQIOuQdnMCJNJ3YFG07xcSUQ/Yy/2gkpeO5dTRzPULBRMyO3Tp95fJX
	 pKJKr8umhqiwhjbWrN2SKXClGdynIJ3Po/56XfYApn0b7OAJn+I9SxEtWOSU6X0LHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQy+fJzNLiFYt0bWTklAlwiOduNPSWLQia0kEKa8X8k=;
	b=DRSLL9BTra8/6bq5MGHbY/Er5wgSL3+9EaXI5UCRO5DxF1wUvoB3xp5g/F7no7vkkmAH
	 qkC5/9GJnSCVfrodqv7PdrNNihptdaM7623+McGTi4YzXSLSzgP9eHxeHJCXtk9KuBPgu
	 MP8WFKI3utqWpTC0i77bWWR3YGXXHxefFmSWhdMShRV8JsBiljuxtBP9rCiOfft6Mwh35
	 WMzoC6gabbEByPK4rc8LTydlp4/RUbBrj0CTtsF8QF25zkqLMT02WYzIW6Uzq84niClcC
	 bKN+m022nl38zLxET6BAkPFA00lvpqYO3IRlcX/o2S0eCXQZHKifp0hf+E4qiSnBujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WkIO9RI9;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16962606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16962606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WkIO9RI9
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-5222b1b30b6so4760491fac.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833766; x=1799438566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQy+fJzNLiFYt0bWTklAlwiOduNPSWLQia0kEKa8X8k=;
        b=WkIO9RI9DcuA8SdUO6NZYOo4WqGF+1J2xOmKbmdl2S2Wg37ObWbqFCeWVsCshjkkbI
         BQHpzb8V5wt1pjzhC8ne046ohFUd6D926etfB8+S9OOUAkzqCplyFsyzEnnF8pOGyCmb
         X5GMh8Alxv6Mq3YE7PkhPoXt9TlFvZot/Qv/CK6/cWdkTfa/Hkmpl+zQrHm3i5B/OkWB
         Zv/O/FAoBL0SM7SRpsTCt2PJyF7wBY4hufkWqnV6DETWSap4ChXEz1PpI+CS9zkGsbl6
         74uzkz1pHUya/pojRtcE+Llex3RuG9Fa33ZIC4D4meCOEP2aTI4VNgWK2XaPAlqPKHlB
         fnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833766; x=1799438566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQy+fJzNLiFYt0bWTklAlwiOduNPSWLQia0kEKa8X8k=;
        b=GfvROJTCz0r2GbJMPuh5o+PLfzjpMwtPZGhCJXLfVqvTvnCC8II68HcZzSu6CtMvnC
         uiTnl/bwOaYFhhUpEf9RlIpba+nuLXS5+X+hcwDco2QGOmjCSHFgz8jEpC473aD/ugkT
         4YRfJ71QLRH8wmPJntogbpKGr6tECliUbcsR1SoDqikzCtQMZTmIJLIE7bdFQ3f7nfMl
         CIO1Gyuv2XAxr3Uw2qvnapPldGW0KVudlWez9URNLcxOferDtoFMd3q2p4eLuru+J6V4
         1NW4IoAWwey53XhqYg1dmbbDSRL2K7S285cQ14afyZ+pNPdhXuvuDtrHiEdaLsXgFWzE
         df2Q==
X-Gm-Message-State: AB4q+uHt5DJOjIYO7XNbZXdR3FpSMFwYO69nRzvmIjjXcbC3SNDloaub
	Pcy5mB7aWcoh3rJoPFrNpXTYwghlAeVc3KwjxaYmoheyO+hxKUTO9ycDJYM2ZKfzjUZ+69e473S
	sPn+Bviw=
X-Gm-Gg: AZFdTZcnKF8qEiMKVfp2pbbwmVTcEw7tkdngmRTlh0CBtwvPRyduaZ0WS3dlsihbsnp
	yqOuseGB+wTdhqkpUOP5nDeUJ0mZ56Jh38ZAMXlZ2Nq7myzfAXOMaAVER4AhRHNRsCUeUVaLm5e
	GQP7Cl17siE246r/u8u73xC/FjZyNE83QGGZAY6Ll3SIXfDHkNx8YGiD9b10Y7tu7daSVTia88A
	hrSwyv90rZws5ab/984BrkPTWYDVeIQr7hLUAvzJhzy8LU4KKOZ+WvFQcGcueph57+NWlCQJsHf
	rMZB9abo95DEU8FzfH1GN8IqusUYUxAaekagOnacplhxCGh4TUng7wgXJ9mdOhYlw3FjAM7Upht
	Qo9MkK1nPYj3i5Rq/Su10gWc/N+xflObc6LANwFs9jNxvJdlh6zFuTyksWvlhJHNb8afZy2nXEA
	LwNrF4q4mekrvo7S8SodnKewidQaUGSIJwhPwLqin+etwWdAWiGOBaVaqdT7EEAKvJPAo18z85f
	8OkLvmnP8319RcRseQiuRGaUX/UhuYILI/LiD0cbp+2RDLK2ayR9AuTy7Q4fAQlZrP806BSK+tS
	13sKF0fbX/jTqJL5FqIDVOp79s293v6eFaUL0U4DbaI7TM8PDRLiGqZ96kv2cIOPBQlPmLO5Ztq
	OB+LAwyWVDg60HLIoEh6Mx1j5OvjEZNWAlFwCSgQt5nBaiYo+2TJVtj+e/A==
X-Received: by 2002:a05:687c:4291:20b0:51b:3201:976b with SMTP id 586e51a60fabf-51b3201ec73mr16815406fac.7.1798833766050;
        Fri, 01 Jan 2027 12:02:46 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 4/9] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:02:30 +0000
Message-ID: <20270101200235.2868480-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
[axboe: 6.1 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 4175e71fca99..a4e90ac75df5 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -238,6 +238,19 @@ enum {
 	IOU_POLL_REISSUE = 3,
 };
 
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
@@ -295,8 +308,12 @@ static int io_poll_check_events(struct io_kiocb *req, bool *locked)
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

