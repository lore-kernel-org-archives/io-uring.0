Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581526;
	b=KoNi9RM2GOnlqyH4kMDz4Yf9l2x6R7qJvuxUcixQOsJLVpHcdIfwqoVIU8SgtqNRt3QI
	 coE97885BtawRJvk/fjjcDQfoGlY3I1ltdxvnlnYx9FOtJTuIc39pOUuG3Zzc8X8bXjXt
	 yr6eEUYCkhfDK0pNJpPJNhfaruW4Y0QKQAFf5O9igVzsy96LvqytPz5Dhcj2VH9VJGK6G
	 8N0ZCSyvRd6DX7Ads915fvw0qQemRXI1vgTEOyZ/SUsUAQMY/3jvq31nU30e6c9qo1MIY
	 qqGDDdAEobltRS1vdwp68DBhkDkhsBaX93dP2ZB0FQmPELIUhhpoj+MjyAXKj8TYz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=OqHVhi+u5IDR2jv8mycrBqHqbhAWlRGwpL++Nwk6N5E=;
	b=Aoy0As175q7RCc855F/mFxQuwdn+qmdHL/HpTxb/T0E+NSrwAykEeHfnzLJ8t8ulH7nI
	 dIZr325agzqNHvKk6xkxlzW6iwsG5E5DgYUWbSczjPC0Wyw0msEqPir3HpRtHaWMsPimK
	 6dc/hoOAIzXnzY5GYJjGldJmLwU3/0lfIHoChdsfr+N4L07WqSIThoeYHXjZlOeb5dajN
	 j+pq7clCZdqR3kypK7TOgbmFdLDMAmJmEzKB05rbBp4hEApgiYxHeQVS3PAysK9DepRvF
	 FItH7jJHowXLiDymBkvq+4Imb8I28geiMbD7tyT9hGdB8kF15e0/tynXMBxHScSkRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cKELMpKP;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D312606A335
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 21:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D312606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cKELMpKP
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso14610383eec.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798581524; x=1799186324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OqHVhi+u5IDR2jv8mycrBqHqbhAWlRGwpL++Nwk6N5E=;
        b=cKELMpKPMaUYwRnwxEiQhgb7S78Wayh+7M8a6yt1g+gvB2M5ugvnrlZZ0fVDUGqtu1
         C8JhuREFVvzPPlPbuUrNtV6HtyouRc5VoRnlTOVQQPJAj2+ACcfgryZ8es+/Xc8xu3KB
         bhOLplY8ToSe+Bi7MIETqUlNxgR+PzWX+opnqlC4QO7ERHg3ZYrYPqXvYxis4gRG0Wgc
         5ToYnxzFUy79IrHVNBqLNzii4/PRy0nG5H0eQrNLamLrbJAeWiGEU42JdOOzBfOCpBLz
         zBi1eHri+uxN6ZaGe8J7yjYWq9vgfhTtlBGbL+iJxdYZbrmqMI0+t2+EgP9NttU4Z92T
         TU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581524; x=1799186324;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqHVhi+u5IDR2jv8mycrBqHqbhAWlRGwpL++Nwk6N5E=;
        b=mMeOKfN6maplWGkRsMiB93yhdWq08bKZimV9aJGU4Gt83LAg/MrnYTpQCixlIJdjaF
         xEdPOwfLoiKzT14nRqOooMkxt3AaCWe4Pj0YUyrYBotWrRtqU2mRq6D42ErxxoJzXeDk
         s0CLrykYmL11X2IxOsq4ozLgZkh5ca0+s0xL79GxN4MT2+zGEhVr9F3N3ANhbJ1asCXu
         6k+82k85f1C17hLf6W922loTvsS1teFzoteqTKOTTmEhAZUPdQnolfedcG2aCjOKCNs5
         Y1tWM9za12hj/yAAAmfH6ioYJsoxwO5+WeTumnyn1Ro3+e0Ge1BUAkFayG/gh4iF8NV2
         uXcA==
X-Gm-Message-State: AB4q+uELpe137t/9UwSAgQS4p80SLwp5Gg/C0PWxTgbVpqox52FIcSAv
	g8Zrh+Fcq5mAEsjFpg82UBPHfZxMjPUtpsBIgevmpdxVzZrkEKqBSO1VhnVXoOuJsPx1Y89Ag9v
	p9NQTMgc=
X-Gm-Gg: AZFdTZf0PJmmJnB+1nkJ/Csvsq2gpACUAVADBU6SXZ4JN30+kVob7SpwgxfGe2Ip+ot
	11Dlwf1QjVM22IdFoOwVr6IVC7CkNIFJQJh3b1RmgddhbcBUoP464Vpnjh6mT5QTClEfG4i2u8p
	ueOVEwfjDF+LNE/Jg16URyRe2yRuCC9NfhMzc6oxFizRjjUUyuk0IFpxDMDZOpmsOtKwYLKc9xm
	Rl6gjNUdZ5gtOML85NxE6IKfXMXjy6dhUi8Op/ZYvR6PslObnmuMhv167HcarboG78cxqij0/Of
	5KTYTkerrENE32uGTlfW5D5ZcD8rtbBc3BAFaGyoz5xoWNp2LZVPjad9R9GwehSkt4DvQRs0/8Z
	mTCN8sarzqiRvLerW+WqaQIOCCDzfWb9BWQ2bknRDmqghZI8AUAITD7ti0pWQoGRROrwt+K3AwO
	HPivf93Vo5XqPwKXsTU6vO7D26pDl+sdggPdI2JidiGJcj5C/7P/skaCzuV2ZEkU12327V+pS6X
	D7b8E6EIm6opwII5luoA5K5KnkooPK5YMlmTKAz84clv9rXjt5RJyh77vuGHuMUM8gbDsaN1iAn
	LCYzGGQmHmH+e9wIG6jqnz7HtHxnym3UOhJAM8X1rmcECEDAKSyOdYIXAWQgOaDZ9Uj1pzVIG6f
	eyf0PBbeNWd0Xg2cwCmDgYUF+zFiSdVNd4sMu/SS0eXEbV8SNe3vIiZYH8lFrGy7TvBO84eESxg
	==
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr38447275eec.13.1798581524422;
        Tue, 29 Dec 2026 13:58:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm60056717eec.8.2026.12.29.13.58.43
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:58:43 -0800 (PST)
Message-ID: <ad4ae5f2-6047-46d0-a729-c95989676b01@kernel.dk>
Date: Tue, 29 Dec 2026 14:58:43 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring: keep the file of a polled request until ->fail()
 has run
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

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

Really a v2 of:

https://lore.kernel.org/io-uring/52cbdafe-76c0-4594-9cc4-4b87acaea65f@kernel.dk/

as I ended up not liking the previous approach that much.

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d710c2232f2c..6857632efdae 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1136,6 +1136,8 @@ static void io_req_task_cancel(struct io_tw_req tw_req, io_tw_token_t tw)
 
 	io_tw_lock(req->ctx, tw);
 	io_req_defer_failed(req, req->cqe.res);
+	/* io-wq may still hold a request ref, don't leave the file to the flush */
+	io_req_put_file(req, req->ctx->flags & IORING_SETUP_SQPOLL);
 }
 
 void io_req_task_submit(struct io_tw_req tw_req, io_tw_token_t tw)
@@ -1670,6 +1672,17 @@ void io_wq_free_work(struct io_wq_work *work)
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
@@ -1688,8 +1701,7 @@ void io_wq_submit_work(struct io_wq_work *work)
 	/* either cancelled or io-wq is dying, so don't touch tctx->iowq */
 	if (atomic_read(&work->flags) & IO_WQ_WORK_CANCEL) {
 fail:
-		io_req_put_file(req, false);
-		io_req_task_queue_fail(req, err);
+		io_wq_fail_req(req, err, false);
 		return;
 	}
 	if (!io_assign_file(req, def, issue_flags)) {
@@ -1764,10 +1776,8 @@ void io_wq_submit_work(struct io_wq_work *work)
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
Jens Axboe

