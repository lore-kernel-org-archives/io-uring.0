Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885759;
	b=dIm+up1Rm4EKRDEup34QPX9cnF3rvOajAqTQX9O/NxSUBK/piJmZEQgaHATC0H4xIQHj
	 DnLF2hGH+lrlFyWu5h1ZsEp3+6fujZN5SpZbFAHUd6SLfJu+iQB6/wnN95Ftr+46ChMwA
	 3hzWfZuBn06ZO0EU5ShCz3eM/t/pKlbwi7ychgfGoWTZSxJYU2FMuw7G2/VWLboAc9L+D
	 61WlqNZf+HgJb4Z7pYMzv0O0x1/BqBlMCzx2cSW3FIRjZwVEoLx+G0PggwsvI5HVMnMHS
	 UOnarOvUccPDc4FxBxBZfxeDkt19jC07A15Whxn41rufz96S9WYLRG0HIIvMQDAR9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WLPkvJCzVuRWhtc/AewdI6+zU0pZcFW3AqtsMw5pUno=;
	b=Xq/6kPCIbMA0d/D/yRtmys35CBZ7VOxpFpqY3+Wv1JcJFP500JbiDOQeQqpS6Zvw6vng
	 EZpSsDmH5QInHfO94x2CG5S4/p9vptGpmBT3rR6iBGjp7KTgvZ2nMXHF9kSc0xM/2dCoo
	 d1vwtqxeKRedUI7rrMoOKdXKxNetTKM8ygRQ5R8PFe8kchd27iqwtxwDqYvdLJ2WSYt42
	 uND1eBxnSMpChB/szwrtGXDT7WFOD0SOjTAFw62tRVQxaewyva2THY8KLaZ+lYi6peT6N
	 6nh8rin2vUKjRj+dvON0xsU3QaEUOqvT3tJUoVO6/f4wvsUheWypgIrTor4QLj7GguQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgP1iUAv;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2EC606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 10:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgP1iUAv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5703317f8f.2
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 02:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885757; x=1799490557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLPkvJCzVuRWhtc/AewdI6+zU0pZcFW3AqtsMw5pUno=;
        b=wgP1iUAv+ULptY45IeIE49X9R4dkRFrNldqMUOaJt31FVLqXiArr2mV54bhsCuW5dh
         4UxfyLv/Nw0eU7qSBY2e5qS0wSIu55pLE4C4C2HAnqilL65mfEmV6yRH59S6HqoiwG/S
         6chjsC/7I4sKXN2Epl1uioyWfvmlC7AsFK24yhwflVAeV5Rk/5nkqlUua/svaIX4vaf4
         60dgAJP5qwbItz2UXtERD+hqOHRnhj9Dk7tDEQXWXUpfcgWixuq/8XRpJobED5l4liaB
         PSNPeTRwmAelUCmbGk4/cK4LeI9YTgOawZU2bNrBMJGyNMhd8zl8jVI5Z9CSzayRbefM
         DcEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885757; x=1799490557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLPkvJCzVuRWhtc/AewdI6+zU0pZcFW3AqtsMw5pUno=;
        b=fu/VatF1A/oZjvjxrJaIVkSCNNjS8yKREbsqfjqN5NmnwYLLm1WdraezuqMaXWnCrZ
         LFH9Y4fTh400bxzUFGWHxUk2t0nJSXEPxp3x772ZyK/3sSRPOK3CmpzGRr3lllCX9w7Z
         Hf+w6JEns3QxRL25QrnwO1GghD/U/gadrVzswL2OArvvRM9ZNx5E265voi+WbFYhYqxJ
         ZnXF4izlvGgYr6aAwVpc9gkdzylv7/6lvjO45gu3DKRZcDvICQjxFLkV3oPIGwI8/8JX
         rqI/tbWui4IHXMDNDwJaBX0pRSg42Bl+KSyKUlo6oOyDrzsxR9qIPMfB38EDHm8qIyVZ
         840g==
X-Gm-Message-State: AB4q+uGv8Hu/CJp5RA6NGtoxEn5+xfoyz7ceGuUnMIymdEGXEvqP/cof
	3R8fqZ6D0WQ/9TL/Uc7XIo0Sqe3Y2sJko0FqWNF52zXz7zRoX3bQZX4N
X-Gm-Gg: AZFdTZeJotU2Z+pdWEzfXe6ci++LhbYC0vtU2XhCaFsNAcWoX2dSZU6QCVnAbB0uLE3
	uCYpy/t+iuLlNKxm0obvdqLdXLzgu38l/FZRT1fGdzLwS/29Rm2YIXm0W2g5B1l8DWCOgNCGufb
	+dX4qxIldqLK70XOz35TyKm/CmXcS/wR7RAI2BR6XE28cIdjjrp7uCHjOQtnKtqan33vIW0ZKEL
	pesYBdwThqYRGRzE2ieqsiLKSsJtAahByFsYoVFAeDfUBnviXLkeLLDjzq48/qboN83qPJ2ggKa
	Ie5/JewCpocRDWasE4G/J4w62KqP4pk4movLDD75+0xCWUg1nsVqSl9FykFuY9OTdTbnWLdqAcO
	0Css+klNCgFuM/+uMWysrNhGRLMcZvZDw0ZVvvps89B90ypZedHcbA4uLmPGRUUtDwBukfSQ9gD
	IL1+N7HwPmXRTTAGg30lVRwMD+AWQdG3khC7Mb9I3qsnLI4aWwV8Vwl7A6UpYVN1rydnmJkKBEn
	KIAraPXm11+5cfUFvhbTWA+XMG1Ad8ghKXjdWSkE721+tezqPoT0EAELh8rQIFXTZVTS2DbnSWt
	lcUtJHotJXS3ltoK8RBZfMTJuBPDteAdOocdB1g43pmOFoxYOehbbT0IuKfcA6y55iz2YLG+AXO
	ILp/G2qoEGa50y94+fWm+t72nVymTAwJP0K0AxzLwac9/pDOcADAx/d1T0YpE+7QqZlNuS3pUza
	ZaJ8J3eA==
X-Received: by 2002:a05:6000:288b:b0:4f1:382e:8708 with SMTP id ffacd0b85a97d-4f1382e8a30mr48617202f8f.51.1798885757245;
        Sat, 02 Jan 2027 02:29:17 -0800 (PST)
Received: from adethya-Blade-17-2022-RZ09-0423 (cpc88293-woki8-2-0-cust111.6-2.cable.virginm.net. [82.2.64.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm84610222f8f.50.2027.01.02.02.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:29:16 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org
Subject: [PATCH] io_uring/waitid: ignore dead children when checking for none left
Date: Sat,  2 Jan 2027 10:29:08 +0000
Message-ID: <20270102102343.c67fd714a085-1-adet383@gmail.com>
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

A multishot waitid with P_ALL terminates with -ECHILD once the task has
no children left. Other than on the first run and after an overflow, it
decides that with io_waitid_no_children(), which only checks whether
->children and ->ptraced are empty.

A child that is autoreaped (SIGCHLD ignored), or reaped by a wait() in
another thread, is marked EXIT_DEAD but stays listed until
release_task(). If the task_work for its exit runs in between, there is
nothing to reap, the list is not empty and the request stays armed.
release_task() does not wake ->wait_chldexit, hence -ECHILD is never
posted, and a task waiting for it blocks until something else ends the
wait, such as a signal, a timeout or a cancel.

Skip EXIT_DEAD tasks in that check, as wait_consider_task() does. Such a
task can't be waited on again, so there is nothing to stay armed for, and
a child that exits after the check wakes the request as usual. A zombie
still counts, so without WEXITED the limitation that is documented above
the function remains.

Found by LLM-assisted static review and reproduced in QEMU, both with
SIGCHLD ignored and with another thread reaping the child.

Fixes: b07f7d8440c7 ("io_uring/waitid: add multishot support")
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
Tested on axboe/io_uring-7.5 (7608734c1361) in QEMU without KVM, 4 CPUs, as
root: the reproducer before and after, plus checks for live, stopped and
traced children. liburing's tests, real hardware, an unprivileged user and
SA_NOCLDWAIT were not run. A reproducer is available on request.

 io_uring/waitid.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 6c442139fc27..4884eb4f6967 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -647,6 +647,7 @@ static int io_waitid_mshot_pid(struct io_kiocb *req, struct pid *pid, int *res,
 static bool io_waitid_no_children(struct wait_opts *wo)
 {
 	struct task_struct *tsk = current;
+	struct task_struct *p;
 	bool ret = true;
 
 	if (wo->wo_type < PIDTYPE_MAX)
@@ -654,13 +655,26 @@ static bool io_waitid_no_children(struct wait_opts *wo)
 
 	read_lock(&tasklist_lock);
 	do {
-		if (!list_empty(&tsk->children) || !list_empty(&tsk->ptraced)) {
-			ret = false;
-			break;
+		/*
+		 * A dead child stays listed until release_task(), which wakes
+		 * nobody. Skip it, like __do_wait() does.
+		 */
+		list_for_each_entry(p, &tsk->children, sibling) {
+			if (READ_ONCE(p->exit_state) != EXIT_DEAD) {
+				ret = false;
+				goto unlock;
+			}
+		}
+		list_for_each_entry(p, &tsk->ptraced, ptrace_entry) {
+			if (READ_ONCE(p->exit_state) != EXIT_DEAD) {
+				ret = false;
+				goto unlock;
+			}
 		}
 		if (wo->wo_flags & __WNOTHREAD)
 			break;
 	} while_each_thread(current, tsk);
+unlock:
 	read_unlock(&tasklist_lock);
 	return ret;
 }
-- 
2.43.0

