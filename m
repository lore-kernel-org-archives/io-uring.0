Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791811;
	b=4thuJYzAcGdCjaZK/yh0/3SDhPxfaYSWoHvymeXde+5UjlStsKBeYXgkQeaN5cSeoq6q
	 Ia/snx48CRtEwOz/hZqK9/qr18t7izGH/8xK3owUSNb7lkU0rY2WlAnfYyxwvisy7I26T
	 Y29pZXxfHLZs1+pUXaCjDqkdLWpitG6B8tpv6p3zxLUzUeAEZfJO21gaGXl/58AcwPmBg
	 QTzvA/6QUXHlH1c84tzNeOhJ/UKOuOaXgzuLATYBNC5KSugFf066t5aVmVhezd54zkkBx
	 beohTDaBUI8NiQ/C9Q2qUquUx6gp9qV8+a1mDClc9sBR4EwEaQDnMDe4DnMLTiNlv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Zm1SzDeRC7cc7GdyeIqNmI/Jk7/pX7EE3SHjwbUmnVw=;
	b=qVbO/uw4MhYk7zLLK6RVPPT1Ovu6S8smzdC7zkV+/iljTbjJ4ec3SL8m6e2zR+VY1exT
	 TeCKnIa7dgxlp51ZVIDNO1QE+forAOpIorjbLMnIKadYB/cgZBf0M0iW+7DlW2+Z4WyTY
	 IW6Kr1zUjSO575Gx2/2WftcnqM3Ngk17P1V0xqgVvz++N4LR/ERvhFGx0bKHbNIvyld7o
	 GH2ScfCK0ZynP95+rQEU5veMQFG/WDbU1guxuFP+yipLyVSQzNBJOH7bCArN5zgq7hS+Z
	 wZBYnbHW/hym5a1uAxxtO2ObxwQM0bdYuYfXKzZ2gYGLIHGiaNr4fghWUfZ1HEoWvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtOQxEy4;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED80D606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 08:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED80D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtOQxEy4
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f72a5670c5so60567655ad.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 00:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798791810; x=1799396610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zm1SzDeRC7cc7GdyeIqNmI/Jk7/pX7EE3SHjwbUmnVw=;
        b=FtOQxEy4V63gIJ/xo1Mfy6EYXMxCUmXuvCoy8lvhxsRnvm28/POnkj5WcjQzujSGpu
         inlrpo2hZ52d+4TiZob4QfiZKhAkSavQyNoKUosXcS7Ksc9qrh8u6ewofP76szzttOmE
         AasAyj6DdP+cjNbOPGcrcfqSEuIL5mg8kDig9SEqA5wa6FrAV9wMsPyWD3rIwwZGuhQE
         g+oMlGDQnfz8AVVnBTa8chrgmNuqUCqq8ieyM1kflDe8BS2moJFfhmUoUpP0DrJPisWU
         HnCnnjfx6qktrtHEwsMor/ePplsOVSHcD2TGEaZOlR2wFFej/P3VLM11lF74mqVv0gVP
         fFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798791810; x=1799396610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zm1SzDeRC7cc7GdyeIqNmI/Jk7/pX7EE3SHjwbUmnVw=;
        b=jFjiXIj6TftP9zs5TfzLqbQkYCByPvNZEfTfbKt3ev2vVykhyUI1YXCzzLv+4s1Pzs
         t1uXl7Z3aJ5WWt/2tq6xm/kjPImcir+2KIkrIoEOhyOzNigNkRli0HIDnOZ5gFFO+1gJ
         y+sfAGQ72FRHn7NROKoBlLQEtQgfc111NnKNky0l2JGNE4vVutFil2uQiu2T4VE8oM/v
         AhmLSZR09FoqjvbjjUuJsvgdzUC2zrPsO9IC/Zqfsb21huqA0K9F/0Q1AfqFUyrjOomz
         GxLOIe+DCrndHZ0jpJMbh+nDRKso3r8zlNfL3jCqZpjQOZBUndkoBeDu/Jt8d7A/zBbf
         g2BQ==
X-Gm-Message-State: AB4q+uHRDvXIZalNtB33z9Y1FL30DJEClilTF+zXIZQlXnVFjAZkIMNY
	EGWV0K+H7jAuuevuCU80Ynac3yBq9mnSQcnKP/8/Wyw47l+pQA/QP81GxLg1U4UQpzxBRg==
X-Gm-Gg: AZFdTZcfhLe40q8qkIU6AeHilBCpVK2JiazQp0bna8LbbAdIfrDecX4P0LwjpO5cmLS
	/2K0+Kgscu7Rt1qh2xeb94MM/GMSVh2jE53Khc9T48u5kTQ6bYbuoI7cCqwLWje5T2TCvPlJ/aQ
	dBffx5FVQieFBC1mK142U8rVre+0bM+2KtnPxWRNzHkiQhAMq0WHzItq06trmRTEExWrCBcgi75
	WuK55NSOlTOfj1PxlrHqHIE2HnAjjyw6KxvCXAZyeJRszvZWKu+hcX6OuIfZ8F5MXEKZhDkj2V/
	0ZoF/00ef3ZZQywIhSxcULkIzcNbKcqemr6VSkkPxtLkwXF3ZYbYb8ciRpKNKG21IXl/qBYoj/a
	b8lX+R3zq1cXAn5KzUcgusr0HbWv7ImQnvOMSOoTlu6JoK8dU1GSxARtp9ld1MWfqzorHlh2+2V
	tJKIOokSzW6ryBj2f5pkEQV3/0TgxY+SAmm9AH2kusYi2qCvVNgz31dYCr7bBnntJYhy3SLVOn9
	q8Jt/eQF9hh5GscTX9YEEb+XkU6gq1VATf4yNdizPd0xhjF1DpgkV5JAoKSb8NL7JLNyphSWvk6
	Jz7TN93AfJ/WtseRQkNGTgfU8g2sZAK3Ltfl3e3+HewksXFXVJov0VytMyQ8mNO/1on6hcQ7DjC
	fhh6r
X-Received: by 2002:a17:902:cec8:b0:2f5:9a67:c166 with SMTP id d9443c01a7336-2f7723811camr280933235ad.56.1798791810139;
        Fri, 01 Jan 2027 00:23:30 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f78464155bsm199365105ad.0.2027.01.01.00.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:23:28 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: io-uring@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	bpf@vger.kernel.org
Subject: [PATCH] io_uring/bpf-ops: return -ECANCELED when loop_step is cancelled
Date: Fri,  1 Jan 2027 16:23:20 +0800
Message-ID: <20270101082321.3733495-1-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: JT Wang <skyman-wftw@hotmail.com>

When the kernel cancels a loop_step program, for example because the time
of its may_goto is up, the program returns 0. For loop_step that is
IOU_LOOP_CONTINUE, so __io_run_loop() calls it again. If every call is
cancelled, this goes on until a signal interrupts io_uring_enter().

Commit 8a8910aa6ccf ("bpf: Let a struct_ops say what a cancelled program
returns") lets a struct_ops choose the value and kept 0 for io_uring, as
it has no member that returns an errno.

Return -ECANCELED for loop_step and pass it on to user space. With
IOU_LOOP_STOP io_uring_enter() would return 0, as if the loop had
completed. Other unexpected values still give -EINVAL. A program that
returns -ECANCELED itself now gets -ECANCELED instead of -EINVAL.

I tested a loop_step program that never leaves its can_loop loop. Without
the patch it is called 8 times in 2 seconds, until SIGALRM. With it
io_uring_enter() fails with ECANCELED after the first call, and the ring
can be entered again and the struct_ops unregistered.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 io_uring/bpf-ops.c | 9 +++++++++
 io_uring/loop.c    | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 419a515a3..3699f8519 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -274,6 +274,14 @@ void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 		io_eject_bpf(ctx);
 }
 
+static int bpf_io_cancelled_retval(const struct bpf_prog *prog)
+{
+	if (prog->aux->attach_st_ops_member_off ==
+	    offsetof(struct io_uring_bpf_ops, loop_step))
+		return -ECANCELED;
+	return 0;
+}
+
 static struct bpf_struct_ops bpf_ring_ops = {
 	.verifier_ops = &bpf_io_verifier_ops,
 	.reg = bpf_io_reg,
@@ -282,6 +290,7 @@ static struct bpf_struct_ops bpf_ring_ops = {
 	.init_member = bpf_io_init_member,
 	.init = bpf_io_init,
 	.validate = bpf_io_validate,
+	.cancelled_retval = bpf_io_cancelled_retval,
 	.cfi_stubs = &io_bpf_ops_stubs,
 	.name = "io_uring_bpf_ops",
 	.owner = THIS_MODULE,
diff --git a/io_uring/loop.c b/io_uring/loop.c
index 234045916..edaee56d0 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -47,6 +47,8 @@ static int __io_run_loop(struct io_ring_ctx *ctx)
 		step_res = ctx->loop_step(io_loop_mangle_ctx(ctx), &lp);
 		if (step_res == IOU_LOOP_STOP)
 			break;
+		if (step_res == -ECANCELED)
+			return -ECANCELED;
 		if (step_res != IOU_LOOP_CONTINUE)
 			return -EINVAL;
 
-- 
2.53.0

