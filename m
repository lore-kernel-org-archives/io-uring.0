Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833919;
	b=bNGX/THS3rmy/1OM0BxscLcMkRkutcqmFfEsrUIMlQQB7udzatDbh2oHYyDlOm5rCS2N
	 qfqxe+gFLScvD/DhEhm8cJmHGE6vHJSjC2TrMMVsnt9OQwssgbcc8K/72xwV4A1Ek2x0H
	 LDDruncNbyGVJYBpmyVflYoeIuIleb7b4kDWw/Yu12AySuelA2a3efIhTjS9fv0ulaS2q
	 ygucG76HCjhLCwE9R0BYettJsibIyggg9p9HecM3wePPzEvArW3J1aERrad4c/wbb4Nke
	 X8IA43n3upz6bmkYiyNkpE+rObARdvv8We2WyRc0MsEWLJ/zdJcTVo4xjzMpVQjOhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UQswnnV7IydouDLPlujjwo3eZK2Xb7Cl+ahyqYjkaU=;
	b=xt7AowuEaXtIep/OHCwKaGGEvHUXi/VInGAZ3qOEdTlAfKvMxzwV8jtBrokLkDSB1EYf
	 sds/D8k+KlQ7NnvtgUsmxt0tAECY3rIwDz1UK/jo83DOMg89wIqZqVHvYiPvBottDNTLy
	 XKllnFvkj2E6IBZx/uJ2zyJmvKz6kUhEmooh9SVqXIWODxVtnXinfti+LHN4L6kJ2NXf6
	 qZpS4N/m7QV5UVDWa0+YwoG0qBJmgE/v3KgzRQRsn3muY5FUYuGeBKCLAenZXyiG6MThp
	 XpX71zYFthhOoS7qb2ufgG3WU5WVOG6zku9K1dXvXB5Uq2fHBtjFhMOci6DmnfivJPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OkZ25s3h;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA43606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OkZ25s3h
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so10761564eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833918; x=1799438718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UQswnnV7IydouDLPlujjwo3eZK2Xb7Cl+ahyqYjkaU=;
        b=OkZ25s3h+VFkLYCICS3P21QIENZW6RxKXk8IvvnEjwKmSJzD+Xoiwk/SnsqUPG7iWP
         JzmtTod4XsRlPnNwMU+lcxyjG8B8xy2hgK8p8DkpZGfFC0AgwZVGs9NG/0jL8oibjGSk
         q2KPfcJ1+I81/28pzt9Sz2fmtHDzNEQeAVF/HFHuurxNCi+Tae+OAJL38WQ39A0O653W
         9zWWorPq6/rIvI+PCyJ24B/OvBWNCGjFF2pIVHuUmfp/ME/fPWPOzu16k9NP86mrPxFR
         4CNmXxV5qKrvpbyXO8MzvlPJFPBadh1vh2to65ZUufXYcqE/IcK7luEtdACux9tz6df5
         ZJZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833918; x=1799438718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UQswnnV7IydouDLPlujjwo3eZK2Xb7Cl+ahyqYjkaU=;
        b=baWp2UWD2XFA6fMys6WAIJq4MCXSpnxXDLSMRMvSERtoYTxhcPW9qSKvxhHMNVwTOc
         J2J6TEUq44SR+vZldyVuxOI1OXbNWdXdbqFKEZD6lnXRXnPI7pVXo7ZjwNTdzWK9e1wQ
         h5Npg/6ISz+8jCAr1WHHsVZ0RlCBQ0b6bDeEqcQWO3Lw/rtkeeD65Toreavmci2/hySS
         gcB1eCYCLKqzzbv/MkEsX0JX9ObAgApS0RDAj/D+xyxYlKmL2ixcD9f5FhU0aXqNlKRs
         xEQz70uJwx0ArQCI4A/OgZOsRWZx9M2Wjgsfet4W6n6gJJP76OVWKYDOFoCkIylxLKig
         npxQ==
X-Gm-Message-State: AB4q+uGrdgrsRuqhpz3JwMlxk/gMU3XW/YTWTSqQsLhqE7VgdetCecbB
	q7z8Fo2ivYmzcoMeB8OHNfsxHBDVIcYkm4DWQkUsX8aX/SWtTTHwqiCs/F72wxpfMxY=
X-Gm-Gg: AZFdTZdjyEbaN2J644vPGi3ToppvDe5zpXbJMC5pXol12cavRJep+9TMH+XxIKLGVIr
	TX513X6l8oGyi63UfkUCdGCZePBo1As6N1fQzVtw07hAWsGKvSUMRsd0MY7Q+/RCwwS2aAPj8W/
	RbJrdhHF4eh23f3NCvFLjShm7l7hc7uWP7kbfy6QOXusYZjeScnAqHcQ3GUqUSr8+pIwzZXUjMI
	f8fDwr31/zbxh6DljOvJfJRgzf+086cvhr4GyQLNSnJRYLUZ20eslOSD/WhI9KfEURmIz9oc4jJ
	PNq/3HUlpe96jEG7jAuJDmSY7Lo8pYsKTZyPe+OYfQYSFmBcHPbftwNDlDXM7Qd3v2uMG6Z9HLi
	FmnKuD745MAhG3HGXRId14tvd3rKQ/hwpYReEvWPkx57qTxSYVHxXoRqqhZREZ4EhIwVOU03XpO
	uFg26gWadacoQUYE2+XunkIH7oABGz1ow+RYSDnGbmYwGxDNXYoCkJ4w26itgOG4wx63Zkri+o3
	AbGezL8AMbvcj6F8lPvTSxCPHSb/hjUn5D9wBSepqux6ZbKyy58T/idb2CUVZJu9XEQK3DRS3u+
	cbKUDIwGdwQw5jjF8l6ineSUlPhJF2PAtNM33KB3ZWI2hgplAPiTUHMWIBzDAbN/AcrOn7cbZGl
	fg1cu18ik7vdvC0cpnFqLbs6xQ2A/s7XE6VJbfgUtYkJ/cI39RbPszbhqVfk=
X-Received: by 2002:a05:6808:1a24:b0:59a:1f2f:4e8b with SMTP id 5614622812f47-59a1f2f536cmr4036054b6e.8.1798833918129;
        Fri, 01 Jan 2027 12:05:18 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 17/21] io_uring: keep the file of a polled request until ->fail() has run
Date: Fri,  1 Jan 2027 20:04:42 +0000
Message-ID: <20270101200446.2885154-18-axboe@kernel.dk>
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

Commit 5b2b39db53f1f7446dee2ad8d5d454d6d2ec5154 upstream.

syzbot reports a NULL pointer dereference in sock_from_file(), called
from io_accept_fail(). If a request fails in io-wq, then
io_wq_submit_work() puts the file and clears req->file before it queues
the task_work that fails the request. io_accept_fail() runs from that
task_work, and needs the file to find the waitqueue to wake.

Don't put the file in io-wq if the request has been polled, and have
io_req_task_cancel() put it after ->fail() has been called.

Reported-by: syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b3423bc.00b9346b.be1cf.076b.GAE@google.com/
Fixes: e53149d85385 ("io_uring/net: pass on the wakeup when a polled accept fails")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index baf46db4247e..d60aa5b558dc 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1137,6 +1137,8 @@ static void io_req_task_cancel(struct io_tw_req tw_req, io_tw_token_t tw)
 
 	io_tw_lock(req->ctx, tw);
 	io_req_defer_failed(req, req->cqe.res);
+	/* io-wq may still hold a request ref, don't leave the file to the flush */
+	io_req_put_file(req, req->ctx->flags & IORING_SETUP_SQPOLL);
 }
 
 void io_req_task_submit(struct io_tw_req tw_req, io_tw_token_t tw)
@@ -1629,6 +1631,17 @@ void io_wq_free_work(struct io_wq_work *work)
 	io_free_req(container_of(work, struct io_kiocb, work));
 }
 
+/*
+ * Drop the file before the failure is posted, to keep the behavior consistent
+ * between io-wq and normaly submit.
+ */
+static void io_wq_fail_req(struct io_kiocb *req, int ret, bool sync)
+{
+	if (!(req->flags & REQ_F_POLLED))
+		io_req_put_file(req, sync);
+	io_req_task_queue_fail(req, ret);
+}
+
 void io_wq_submit_work(struct io_wq_work *work)
 {
 	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
@@ -1646,8 +1659,7 @@ void io_wq_submit_work(struct io_wq_work *work)
 	/* either cancelled or io-wq is dying, so don't touch tctx->iowq */
 	if (atomic_read(&work->flags) & IO_WQ_WORK_CANCEL) {
 fail:
-		io_req_put_file(req, false);
-		io_req_task_queue_fail(req, err);
+		io_wq_fail_req(req, err, false);
 		return;
 	}
 	if (!io_assign_file(req, def, issue_flags)) {
@@ -1722,10 +1734,8 @@ void io_wq_submit_work(struct io_wq_work *work)
 	} while (1);
 
 	/* avoid locking problems by failing it from a clean context */
-	if (ret) {
-		io_req_put_file(req, true);
-		io_req_task_queue_fail(req, ret);
-	}
+	if (ret)
+		io_wq_fail_req(req, ret, true);
 }
 
 inline struct file *io_file_get_fixed(struct io_kiocb *req, int fd,
-- 
2.55.0

