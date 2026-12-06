Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549685;
	b=vS5oPnnr9W4qeIULdMEhw5G9mgqFC7EnUIbnkuFkTwjyE1p54ZuY1BKievhoxlHp7NTr
	 XQSMKgFVNh+t+bVA59RbqPVKYMMLJ5xUT5T55H4/fBQX2o5bEZF+kmxZVWWNvoT4n19Qx
	 rq6QoiDYRCM0Ps56yrfe2iApocjg53sHDojDEy4CcMuA5FlLzY15s15bT3dDV6jrbTv9u
	 R/OtIyLruIo9CLG/cAMWvrhM/ik0rcpsrxtllMVjwlNgvDocB6vMdmCVtXKSZKTh1S5Un
	 yxLYpaa3V6QWo68K1GckHprLfueUzKUKdqx1Es2BUKDMWcBU3MGclxJJQBU3RYjbDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0DfRx+l6wLgjwktG4+cvWD6+Ccu7eM9Ij8RMeYdIr/0=;
	b=Qu6LzRM4D61TAfUqMwYm9/IurmOBs8zgByeZyJVcjnbLLARjuJUHOVy+CDO5KIwSzozR
	 1b6bJ0C2rnlsWbIfRB6agJyOyWB88MVUYb/xk0h+xnDR4I+suIUqJa+pI0JR98Q+1CpjB
	 1BZNkfRIeoERjlfyaviLlYYM/iy8632qk2UFnYa2H9zXfA53xi/L53xQMo3Ez0+2aXwEw
	 F+JZgXo808WabjMQJDS/2soODPX8eIEkLYLCZ0HVR88GJ76YGjBd9ElMw/5OKEAJEfBn2
	 hYcLl8sf2I7DdAj8RyJqL/AS7jMfuTBaB4mSGkexlCi87EzFjBC2dKx2iWawSozUDRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k95JoU0N;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7663606A682
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 09:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7663606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k95JoU0N
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1555427eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 01:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549684; x=1797154484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DfRx+l6wLgjwktG4+cvWD6+Ccu7eM9Ij8RMeYdIr/0=;
        b=k95JoU0Nw2n0gqoObkOo59LoEzp+pIQQpzEUuHcBLq72XAX6U1SyuW0OqUN1HlUf/T
         ADAGvOrfdh+rHRHi4mkpqb+FEOR8/Up8M5c7ec1qjF+red5mS1CSBHLMdvd8kmESNKNj
         tUEMUMCLWkhCn2cCOIFI5at/MrnHK7aqIn4Su5w4DJORkG+j09EUFus0zANmQdrBs6QA
         AcFmGObOP5WTEAGNo0DOuPI3tocGFt+5HHveXJuykQWPGqQHD+KU6nCx6eHqFX2fys5x
         EFipH8bh56PH2xJNthNjpKEcx0wcCLx+AcI4QXoMakhWIuWuUJJwpEJJ5nWiJWobkqPY
         5+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549684; x=1797154484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DfRx+l6wLgjwktG4+cvWD6+Ccu7eM9Ij8RMeYdIr/0=;
        b=Dj6JmEyAszys40wltU/NnMJW5WRUEFV6KCr527l1EdF2MFYV5hedz1hGYfNgdCIF4x
         kqVA4vD1HLjtskk+rZ/sVwDt8+20DwDFSpc8amQxwZISKXtxYQPiTpHNLDRrZ+64WLf6
         2lZOywAVHfR1yCbGcbSo9/lny0vr4ICuwZ871E4uTKIz5elfgVhWKHHnEQHJxvEl/r7G
         w7vZbTBXck+3Q5g2H1nnqM21hgmvZiRjfufKkXRsp0Ghf9iNEMVbyCXBHYTsP54cyYqp
         GLG6bsU8kPKVA2SdpHT9dbG01jLoa7S4hoopHNhr1PWjhB1y2lrw2hDNiM8jNtt4WL4t
         /4OA==
X-Forwarded-Encrypted: i=1; AL+hErHNmjrlwsK4NPJcFtdLFb1XmG8IPlSnCU0mnl3mwnxo/Xz4VM3XIgn8dpRbJ5K52YF3O8AcSubvFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+qUVBUzZRdYw8DxnEF6LfXF4PA3FLGyzB+XxlO4EIfliAidbD
	D0uJjONqwxTRV/OMqWFNefXtpfeKZdNA5aiS5Q4FNNYyi2AhOuG1aXhG
X-Gm-Gg: AZFdTZfYp9IGzG7m20ayElLOWL+BTHarcFu8AnbXgONP7XjhFf5ZJ9QQpj6ZYuZscRD
	7tKDlC43eUpr/Kjigf3wlJHRnnnEZ8ZQk57JZi5t/5lW7IgYxXmRosHQldiryNXsdhErntI3d9D
	eQ93h4UElP/XTRgPNZY+5ECSjoRYILg9rJMwQl40serl/j5vHUQcOWcYhGfZN5Dle6aU3IEvmVA
	UICAT5gqAy3OvcovWcUUragLWhcvaZ649BxIlhUZiW9V9I8FDj2E5ud3aDn3bXE/wX81B6Z9fqk
	K6Nt9IgdT7pWiOxMUa/Jzr/V+STs86NCoCQzofs00Y6S7Jpca3T9VoLbfk2bnoOvUr7+TEnxy79
	sOjaQXhrcfq+fD242S/y2KFJfvmw9/F7WYShQZgof8+PyfScxQ16Jtf2+kBJTBD3r/mzBUQ37Ke
	wivgiOZ3N79gQd98SHxWdPTmREz8R/shLjsQRFncW3HviKqMbQTW6ZHTQIO8HeKEw4kt0gv36JK
	sMWT2Fa8+CSAKFaGOotDUgp/XsS4kw10Lsfj77pPQ+4A4ftLeBkqDK08KthuuZNSZf3R8bfLpXP
	HAnRxMzy517HtPnkmp433TU8cKBqFxVrrmC5Jpv95tBAxhve5jdlCr6VDTIt4Al05g==
X-Received: by 2002:a05:7300:ff42:b0:377:678:2309 with SMTP id 5a478bee46e88-387521142a7mr6762033eec.15.1796549683685;
        Sun, 06 Dec 2026 01:34:43 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm27279908eec.6.2026.12.06.01.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:34:43 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Mehtab Zafar <hello@mzfr.me>,
	io-uring@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/rw: update the file position when an IO completes asynchronously
Date: Sun,  6 Dec 2026 09:34:38 +0000
Message-ID: <20261206093438.2059689-1-hang.zhengyang1010@gmail.com>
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

A read or write with an offset of -1 uses and advances the file
position, but kiocb_done() only writes ->ki_pos back to ->f_pos when the
IO completes inline. If ->read_iter() or ->write_iter() returns
-EIOCBQUEUED and the IO completes through ->ki_complete(), as O_DIRECT
on block devices and iomap filesystems can, ->f_pos is never updated.
Eight 4K O_DIRECT reads at offset -1 on ext4, issued one at a time, all
return the first block, and the file position stays at 0.

Write ->f_pos when the request completes, in io_req_rw_complete() and
when iopoll reaps it, not in ->ki_complete(), which can run in interrupt
context. As in kiocb_done(), a failed IO doesn't update it. A request
that will be reissued skips it, as the reissue writes it. So does a
completion run by a kthread, which only happens when the task or ring is
going away; io_uring must not touch files from kthread context [1].

Like kiocb_done(), this doesn't take f_pos_lock. Requests that complete
through ->ki_complete() now overwrite an lseek(2) done while they are in
flight.

Found, fixed and tested by Claude Code, I handled the review process.

Link: https://lore.kernel.org/all/CAHk-=wijcZGxrw8+aukW-m2YRGn5AUWfZsPSscez7w7_EqfuGQ@mail.gmail.com/ [1]
Fixes: ba04291eb66e ("io_uring: allow use of offset == -1 to mean file position")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on for-7.5/io_uring in a KVM guest with three cases at offset -1:
eight 4K reads issued one at a time, the same reads as one linked chain,
and eight 4K writes issued one at a time. Each case ran with O_DIRECT on
ext4, on a loop device and on null_blk, with IOPOLL on null_blk with and
without IOSQE_ASYNC, and without O_DIRECT on 9p mounted without a cache.
On ext4 and 9p they also ran with IOSQE_ASYNC, and some with
DEFER_TASKRUN or with a short read at EOF. Without the patch all 32 runs
read or write the wrong blocks and leave the file position at 0. With it
all 32 pass. Buffered IO on tmpfs and ext4 completes inline and passes
either way. liburing's fpos.t fails on 9p without the patch ("f_pos
incorrect, expected 14336 have 0") and passes with it. iopoll.t,
read-write.t and fpos.t pass on ext4 on null_blk with poll queues, and
the full liburing suite shows no new failures. Not tested: an IO that
fails after -EIOCBQUEUED, a reissue, an iopoll request that completes
inline, SQPOLL, and completions that run in a kthread.

Mehtab Zafar's "io_uring/rw: complete partial writes from io-wq" [2]
changes io_complete_rw() and io_complete_rw_iopoll() too, so the two
patches conflict. Its io_commit_partial_pos() checks REQ_F_CUR_POS, so
when they are combined it has to run before io_rw_drop_pos(). I can
rebase on it if it goes in first.

The patch applies to 7.4-rc and 7.3.y but doesn't build there without
io_req_clear_flags() (3e5dd5a14521).

[2] https://lore.kernel.org/io-uring/20261128133400.62759-1-hello@mzfr.me/

 io_uring/rw.c | 40 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 3ecb842147a4..cba1e896ea92 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -551,6 +551,34 @@ static void __io_complete_rw_common(struct io_kiocb *req, long res)
 	}
 }
 
+/*
+ * ->ki_pos can't be trusted if ->{read,write}_iter() failed, see
+ * kiocb_done(). Don't let a failed request update the file position.
+ */
+static inline void io_rw_drop_pos(struct io_kiocb *req, long res)
+{
+	if (unlikely(res < 0) && !(req->flags & REQ_F_REISSUE))
+		io_req_clear_flags(req, REQ_F_CUR_POS);
+}
+
+/*
+ * An IO that used and must advance the file position completed
+ * asynchronously, update ->f_pos like kiocb_done() does for inline
+ * completions. Not from a kthread: the file position must not be touched
+ * from kthread context, and a kthread only completes requests of a task or
+ * ring that is going away.
+ */
+static inline void io_rw_update_pos(struct io_kiocb *req)
+{
+	struct io_rw *rw = io_kiocb_to_cmd(req, struct io_rw);
+
+	if ((req->flags & (REQ_F_CUR_POS | REQ_F_REISSUE)) != REQ_F_CUR_POS)
+		return;
+	if (current->flags & PF_KTHREAD)
+		return;
+	req->file->f_pos = rw->kiocb.ki_pos;
+}
+
 static inline int io_fixup_rw_res(struct io_kiocb *req, long res)
 {
 	struct io_async_rw *io = req->async_data;
@@ -570,6 +598,7 @@ void io_req_rw_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 	struct io_kiocb *req = tw_req.req;
 
 	io_req_io_notify(req);
+	io_rw_update_pos(req);
 
 	if (req->flags & (REQ_F_BUFFER_SELECTED|REQ_F_BUFFER_RING))
 		req->cqe.flags |= io_put_kbuf(req, max(req->cqe.res, 0), NULL);
@@ -590,6 +619,7 @@ static void io_complete_rw(struct kiocb *kiocb, long res)
 		io_req_end_write(req);
 
 	__io_complete_rw_common(req, res);
+	io_rw_drop_pos(req, res);
 	io_req_set_res(req, io_fixup_rw_res(req, res), 0);
 	req->io_task_work.func = io_req_rw_complete;
 	__io_req_task_work_add(req, IOU_F_TWQ_LAZY_WAKE);
@@ -610,6 +640,7 @@ static void io_complete_rw_iopoll(struct kiocb *kiocb, long res)
 		req_set_fail(req);
 		req->cqe.res = final_res;
 	}
+	io_rw_drop_pos(req, res);
 
 	/* order with io_iopoll_complete() checking ->iopoll_completed */
 	smp_store_release(&req->iopoll_completed, 1);
@@ -639,8 +670,11 @@ static int kiocb_done(struct io_kiocb *req, ssize_t ret,
 	struct io_rw *rw = io_kiocb_to_cmd(req, struct io_rw);
 	unsigned final_ret = io_fixup_rw_res(req, ret);
 
-	if (ret >= 0 && req->flags & REQ_F_CUR_POS)
+	if (ret >= 0 && req->flags & REQ_F_CUR_POS) {
 		req->file->f_pos = rw->kiocb.ki_pos;
+		/* don't write it again when an iopoll request is reaped */
+		io_req_clear_flags(req, REQ_F_CUR_POS);
+	}
 	if (ret >= 0 && !(req->flags & REQ_F_IOPOLL)) {
 		u32 cflags = 0;
 
@@ -1377,8 +1411,10 @@ int io_do_iopoll(struct io_ring_ctx *ctx, bool force_nonspin)
 		wq_list_add_tail(&req->comp_list, &ctx->submit_state.compl_reqs);
 		nr_events++;
 		req->cqe.flags |= io_put_kbuf(req, max(req->cqe.res, 0), NULL);
-		if (!io_is_uring_cmd(req))
+		if (!io_is_uring_cmd(req)) {
+			io_rw_update_pos(req);
 			io_req_rw_cleanup(req, 0);
+		}
 	}
 	if (nr_events)
 		__io_submit_flush_completions(ctx);

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

