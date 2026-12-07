Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679196;
	b=jBXhZkosVxVXrfOg5mPA8Y1S5YCicARL8meO85JD39Vm0X4cfYSLHhflOm5qVW3JXNUN
	 6UxnI5foS0DakQvf7q0zx9zRLzqdwO9du4CJa+1kVnviUTpd3UgBl09Lk6y32BWVQZsXH
	 jFWMVADFleDge7VfV18ZUFR0tN1xqy8Tj8bazPMmNUpl7stHprlJMVc37udj57liWg9Fy
	 irKxhuQnfsdQ2gkWrFo1PFaPHlN75yYQAhPohD7fe7jYPq2ouddM9TvHi2Z332XnSO2dH
	 SjvAI5DBwk/OkVDpN3BxQPBWR8+FyhnKnAXCUA5v4+1/LYqPkRNQSQvw0ZoUEsbnVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tkxzpQvUS8WjOv34E8BlD/g5n3W93xj8UWqwZ9vDBaw=;
	b=OF25hVyMkvwNZaRbLkwNO9iKMBHUJ6J0yID0jtBL6nNRoaRQoJL87CnzSRj3Xeqcmg5I
	 lknE9IIR2Z90XohbQBgzJiGZjCvWijrits4MwGriOmokO/ulWj4Ph2jfsCfUE9pLRC1Jz
	 L/1OCYdRd8iuAArU8iUBB5MhF8LFYAi7fQ9ldky8GhkOamcpIx9FHsii6f6rL+12olkfP
	 Z2nnKWhR71LmEGU2Eg2YeSvlxANtWHgmP6ZmuA+oCYqihOxqhqBxmFxro9vr5jhil/S0S
	 JTdUQCHEAnbaqD4Ys/GW04bUDx/1yQIf1+IKqvDiaoXY/v2fuLAwQiiIoZmu+4Rqryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RawmKHFV;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0B3606A31C
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 21:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0B3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RawmKHFV
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so4014596c88.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 13:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679195; x=1797283995; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tkxzpQvUS8WjOv34E8BlD/g5n3W93xj8UWqwZ9vDBaw=;
        b=RawmKHFV/UoRxD+Yl6OS8E+3AMdt75kcs7KcsM/nGUq7BCS3Ky43IzgQznjLCDQjw5
         zlk7E6Gy1IeM4xonmaXKheQm0GZGTO3HvNcAHGrK33rmVKUaZJ17mRgEHVTS36NSRkMX
         jEV8hBACn/PwF8QN8W5LcbRxukiwx4LQkIzxmNnfIYO1x5MYwv7PMD1h4VK+6l2s5aMw
         p3pWpxZaIAalOjc38QAlkp6WCUkqZsuWVS5YIIPgwc5JvhzkvpS8zlOSHCSJFCw2YhIU
         hShvsHVNXH//gCvPVA6ceRUY0aY361awdAi7h85NULkUXyznbVPAmhXRfYni67w+M2XH
         l1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679195; x=1797283995;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tkxzpQvUS8WjOv34E8BlD/g5n3W93xj8UWqwZ9vDBaw=;
        b=SJBgjMEgCYmZUHyVRvrPS6rETNGEDN0BqGevMxXaI9ZIj7voFwjMKiQF6uutZbE0V/
         CtRxVGqK0JC62CFmCGkZ4AuGrGqvEqeeLRBDTprW7oYw10vmmdirDnLoMcIudD3Xe7Zq
         IbbEFBi6ZGdEcwOnl9k6aScbuGjql3/tTheZv9/rcglT6lYYYOekeQTzxrUyENuXGidc
         szKpOvLopxav5qWpIzKVGY4cpLQNvvjSS1vdfXHvfEbudpFYHMn2JdE/FEpY71tJP8FA
         HX+C3lZDRh32lhQIzAQCZaQkCEMoZeZhb6DGV3XVi7KR2MDN4nNEoFgU9Sbe4et1yxKK
         lM7g==
X-Gm-Message-State: APuU4Z9RxVkZyed1jVVVhnWGKy4WZlG+sfZChrBhERZcLM/peLa81uUc
	hIFz47oY3t+qc8Ai7z3GccVGbxcg+d7BpKHFYA5FhUEl88Ii9R7E7ZZWvmoJmnkXihk=
X-Gm-Gg: AZFdTZcJUFcxQBkyr1gmwFffFhPhXsYDOPljWzQPwLRoUHudTrbwnRyQgo6aUHkvwRv
	GQU2JAh2Si7Hbz0LtqpYGEO3r1f8eg1CfrNFCFZPPo5Sg4eIRSWtQpCiuSHXp1RQ2oiG2bW8UW+
	pnk1BNuoUuh8yfCoaiVATbL+VIkYR0FoNuz4jaHTC2ONIEB69+f0c2oUiNTneFunFymJvC2iB2i
	F2N7CcvRhcp6kT4/ZSCAB71Al3clHpFrPLEfD0RpTCJrWVzlgqiZibl0YJLwg9gaQgg/F1fdZwL
	pOA7z6nXC7wHVo2uHQRUWO4UNVVn0efOFAc1Ce5aFfrrBv44eoDE3V+UPrWBR6bov7JBZyZ6MbD
	qxAVrClGTs6BCPeApSAyDZkxXqZ4AjlS07VOxFK7EDaT+bM1rbeWpKYjbFa8DSSIXnspWbb1VZA
	F1uddh2chLzaXH842OxujSd2uxCnqe0r9OesfqMzrh/zUPSzEiJDKMkC8UeLPpsoauSRnHOKeIz
	iYCLS7bdmso/z+kPO3IHHQqgH/P1GxPPCkBCQUyYpP4KHXVG6oeSESwyLtIlUj8GZ+Bkv0LszyW
	CJBINCAZktTBRNIQMKvPKIRNO5T5hJ2sVPsZ1lgw17iTge8CStf+PPPGAYsGcmhS1GtgVToG8jk
	Vw5v6rmA6IRBUSMuY1wSMZAVaKhDH3Nun1NOszVOwHEU9zvnO
X-Received: by 2002:a05:701a:cc87:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5d7104e86mr11014387c88.26.1796679194953;
        Mon, 07 Dec 2026 13:33:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm42109057c88.8.2026.12.07.13.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:14 -0700
Subject: [PATCH] io_uring/rw: hand IO on files without iter ops straight to
 io-wq
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-nowait-io_uring-v1-1-b5c04815fcf0@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAIBRA0a3EGyeYQb+tRITZ014DDe0H0d6zG
 p7BvRcE9IQBmuQCjzsFcjYiSxNQk7QGGY3RILgoMsFLZt0haWXk+s2TNWzIFS8kVlxXNcRq8aj
 p/I5t9ztsw4xqfTdw3w/h9rEQcwAAAA==
X-Change-ID: 20261207-nowait-io_uring-b3c06ae80f89
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

A file without ->read_iter or ->write_iter is read or written through
loop_rw_iter(), which refuses IOCB_NOWAIT unless the file is O_NONBLOCK.
For a pollable file, io_file_supports_nowait() still allows the
nonblocking attempt once poll says the file is ready. The attempt fails
with -EAGAIN, poll gets armed and fires right away, and that repeats
until APOLL_MAX_RETRY runs out and the request goes to io-wq anyway. A
blocking read of an inotify fd with an event pending takes 128
task_work runs before it gets there.

Check for that first and mark the request REQ_F_NO_APOLL, so
io_arm_poll_handler() doesn't arm poll for it and the request goes to
io-wq directly. That also covers files with FMODE_NOWAIT where only one
direction is iter based, eventfd writes being one of them.

Cc: io-uring@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 include/linux/io_uring_types.h |  3 +++
 io_uring/poll.c                |  3 +++
 io_uring/rw.c                  | 20 +++++++++++++++++---
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 7a835113eac3..42ddb83530a6 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -624,6 +624,7 @@ enum {
 	REQ_F_SQE_COPIED_BIT,
 	REQ_F_IOPOLL_BIT,
 	REQ_F_DMABUF_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -721,6 +722,8 @@ enum {
 	REQ_F_IOPOLL		= IO_REQ_FLAG(REQ_F_IOPOLL_BIT),
 	/* there is a dma map attached to request that needs to be dropped */
 	REQ_F_DMABUF		= IO_REQ_FLAG(REQ_F_DMABUF_BIT),
+	/* don't arm async poll, the request can only make progress from io-wq */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/poll.c b/io_uring/poll.c
index 67bf39575238..df73fa6f7c55 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -743,6 +743,9 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 		return IO_APOLL_ABORTED;
 	if (!io_file_can_poll(req))
 		return IO_APOLL_ABORTED;
+	/* readiness doesn't help this request, see io_file_supports_nowait() */
+	if (req->flags & REQ_F_NO_APOLL)
+		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
 		/* urgent data is an event for a reader only */
diff --git a/io_uring/rw.c b/io_uring/rw.c
index cf20597ba6a8..cfdff8284319 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -36,8 +36,22 @@ struct io_rw {
 	rwf_t				flags;
 };
 
-static bool io_file_supports_nowait(struct io_kiocb *req, __poll_t mask)
+static bool io_file_supports_nowait(struct io_kiocb *req, int ddir,
+				    __poll_t mask)
 {
+	const struct file_operations *fops = req->file->f_op;
+
+	/*
+	 * Without ->read_iter or ->write_iter, the IO goes through
+	 * loop_rw_iter(), which can't do a nonblocking attempt unless the
+	 * file is O_NONBLOCK. The file being ready doesn't change that, so
+	 * don't arm poll for it either, have io-wq do it right away.
+	 */
+	if (!(ddir == READ ? fops->read_iter : fops->write_iter) &&
+	    !(req->file->f_flags & O_NONBLOCK)) {
+		req->flags |= REQ_F_NO_APOLL;
+		return false;
+	}
 	/* If FMODE_NOWAIT is set for a file, we're golden */
 	if (req->flags & REQ_F_SUPPORT_NOWAIT)
 		return true;
@@ -923,7 +937,7 @@ static int __io_read(struct io_kiocb *req, struct io_br_sel *sel,
 
 	if (force_nonblock) {
 		/* If the file doesn't support async, just async punt */
-		if (unlikely(!io_file_supports_nowait(req, EPOLLIN)))
+		if (unlikely(!io_file_supports_nowait(req, READ, EPOLLIN)))
 			return -EAGAIN;
 		kiocb->ki_flags |= IOCB_NOWAIT;
 	} else {
@@ -1136,7 +1150,7 @@ int io_write(struct io_kiocb *req, unsigned int issue_flags)
 
 	if (force_nonblock) {
 		/* If the file doesn't support async, just async punt */
-		if (unlikely(!io_file_supports_nowait(req, EPOLLOUT)))
+		if (unlikely(!io_file_supports_nowait(req, WRITE, EPOLLOUT)))
 			goto ret_eagain;
 
 		/* Check if we can support NOWAIT. */

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-io_uring-b3c06ae80f89

Best regards,
--  
Jens Axboe

