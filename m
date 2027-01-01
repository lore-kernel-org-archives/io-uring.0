Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833916;
	b=NfqJpF1Y+KjpZerYtaK2gvrgJ4pl6v68FUgqniqYUyAN2AM7gi+W3yEhqU2gGqxlw1Xm
	 1QGm50orATDXIGjEPoPCxVyzmH9BY7VYWJiB2svviBg39PnpEaSxzWFEUIbKFtoAS8+BM
	 QEvA1Y8SBkT5sC4KNf7kNo7mCKZZ2K+yI2yygzXJbPQf+cJpl9ZFqjH7+E0cHZCZn0alh
	 GSg5P0iqT0C7cvCh2k5L1QAZqZtUNw0BQ/0qJG7w9JcL3ZGDF/vb10/z+e78bLGaXGDxl
	 xeYgi4JfB76Dx/bxRxqBtVsVFCVurAE7hET+GMKpRr51M1Va+ZoEFKcRiI9OheuUtSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MrSFXzLl6vcLnvSRIA7g4zPZF+LnrNNqbTDTMr28uec=;
	b=y3M642svwqcg2LUhMR+PTzzNvIo4Ww8yDbP2EzYOfdoS/CCGN4kAyWdpC8LkBfstBYeQ
	 npwNKHuVXyc+oWDV5jhv5B98tjDnuto5NE5cvjpFRoG6gmN8REPA4kLgxvUkTQzoZOjHh
	 AAGCchx46tKq87VC6Q6gVUK1SLvf3XZ2HyuBBFbeFQVxroVZo1/SthDbrHcRYfMQRqH9P
	 y1cC8FUM+kTl8M1eNCS+SRnKqDqMsgbTYzrzROy1uqwRClZK6xnqhBEpcpUOye4nRg/+M
	 lClhrsM53tPx7GdKgljAVJVsXEpnpyinT+vKHTptGIDw7wXH3sMJ8S1ZSqJGEtChbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OtJljpBn;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1405606A684
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1405606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OtJljpBn
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8685a472b9bso3108890a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833914; x=1799438714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrSFXzLl6vcLnvSRIA7g4zPZF+LnrNNqbTDTMr28uec=;
        b=OtJljpBn4fdDBqnHoeI5yQiOwFw4jv4FOjoQN0ctIVkK1mfgW3MM0JDHG5uyKNEhMz
         m76yeYewtxIUnGOVN1xX0AL3LFWFZUMROTS62pK0h+8bFvW74txQXx42ZbG4k288qvxS
         6HB9k3j0j2S+P+smb4tLGf0Wkkhe5C9uMD+9z/5lj6r/gcF2jP3P6XA82kZrc5vuiCBh
         rtmYNxbfoiWguMzNLPkKfz3AMR+FPrsUq1Wu2GGH3J8GC4G6znB+E5OfbGOedtqunmJb
         jLSlnRAHN7id6rSMyS/2OVJrpLq2aNtHKpBLJr56eDDkBZJiqvkBf36ACKhrCnLBq4th
         Syyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833914; x=1799438714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrSFXzLl6vcLnvSRIA7g4zPZF+LnrNNqbTDTMr28uec=;
        b=NMf717W+1wR60tsJg+xQHharUJWnxfAOCjN56boIgYoLGp83fNBC8ePphcjWm1N0yL
         6mdc8fHscvaY0cawZtXYabMm646gFMazMFVdLl9Dili/mzPvkBnIMhVkHr5AKjWogaeI
         Oj+OQ4hLqlNBXPMOlTSH5FocIOWTPEL/tfxc7TBkcswdZc2HKp5PCX2pWGrU9o2sjwLm
         TkzCHJD9cNFRMh/dP/zA3YTujF5wmdNgs8tz1xz6xJSPHbSmj4kbNSjZFUa36kxdi/PZ
         I16UdnszpWKohsJdVVrwg3S7j6CxF8bDA+801iQiYg+wZjGeKCobYmv71p1Xex2evYEo
         CK6A==
X-Gm-Message-State: AB4q+uGE3h2Tdwb7g3bF1muTJDb7ZfXsHCLKtUslujH2nTTlu8v0FqQg
	co0ZEJUnYW4XV/IRYdLFPTMwbd6+Gi2y/E08/Dhq6yA2cGpSkXSIt1lbXhkpENHwSDPs++r3W0e
	0qV4pmo8=
X-Gm-Gg: AZFdTZc+0RAMY4pqvlevTk9WqVo/FkGjAeICy/9+70HQHM4IxDhPxxmNW72FZjMbRWx
	k0zpPTFLzhn3j6YYA1gi6CGt4GL6ToT+qFZIHUb8jvano8Xsp/qct5EqQvsu8JR3ESjw0pupUDJ
	sPbdnjaqvnc5b54Im/OxZ7pq/ZKhZe52FR2rkahj2A831kfrruPubsISqXgEywMim3tjqWSTkwP
	ieft0SMeMBhq1Ee00M7TLirMdO+/NB1fEND74TNqDEGVBHvQjo26yUH22dMTGBaiw6nynk80Iue
	Q1yh+ZsH7gmBXSb4o+C9QkdJV6/AOsSo0G9MENjXcmA924I2UGwSqJKWp8gSNroqRZpreE50alx
	qbd8zEhMmeaCrN6Ck6YF8Wx+vQ2J5Ig5JzSjAUg7z/5fTqWb2GF5filC6wArQBjVqa6tAvmdbMg
	4TOe6e+BIOKHRJ6zyuR0mGLwOLgKjjTlPNIfAfXV9QFbvmx9c9SK06ViDGGQTXfGv/hMbD88wTV
	P2CD17irW5NgrTtPg2hHFLytF2LGC7Fdw23IWKRrgm2+tU/YG02MiIh0FExbrqVqAwUK5QqGS+E
	H11iInviC4JNkKrfWqUGQnndzNGN2iaIuQ9frQeA967B6XFBS8KYfMNV6+9C5PFmpHbH0/l6HPf
	bl7xgRuE93oE1jcvkqNmwoCqmhfHQw8k/0xvp6mM024vYAu8RhjwuqaOI7uarV8OaFlu9nonbFM
	sqc80=
X-Received: by 2002:a05:6808:3c47:b0:586:d51f:2ddb with SMTP id 5614622812f47-589a334e49cmr29007596b6e.42.1798833914675;
        Fri, 01 Jan 2027 12:05:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 15/21] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:04:40 +0000
Message-ID: <20270101200446.2885154-16-axboe@kernel.dk>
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
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 829c95ccf714..1cf51577d226 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -241,6 +241,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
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
@@ -303,8 +316,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

