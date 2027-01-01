Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833863;
	b=FYLVWv3LcelysPZrq3UqpDbmwlxds6+8wec8oXInUNgAxwyCFVTSRu0YDzinM9ieQ8m5
	 W8do3zJylVGNTVOYeGMi5yRVHNhrcGNhTYOEnnjweRJKg4rLxQl+Wef55Tcjq9vuvzyyn
	 BEs3a1YDRbeuCH9aJO8LMqNhgY1OYRULPs/+ybE3BTf6u6GmPbUNv8VHIHziglsVwGcAu
	 5KduUQnvrpCK6SCy1RXIW7zDO1TVEATBF3B+XX1VkUM3XSbif//opr589ztsIr0nntmbU
	 n8Dhe+Y6f14SPLi/bNqVHQL+2hRmFvH9YECvEcX5GfuNiem1FTHxGwqL29xIhpacMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
	b=XPyijE3Rdc4XVOMCEM8egTWx5Hz/Z1ST2pYfYgAERMXpQZUt+ZfswBYBGgiCBgqlmBb5
	 wBZr9FmR9RHebkmzfMSf+oZPexs5/qvKbRlFPQef3AKNMmfJNb2gu68l6uLwdBmQj9S0Y
	 1AEOh3lkRja2/pcJ1lAo5VBviAcEgXWLAgOwHjX+KPseOY3FWgftpDH39bmqCnvHncoBd
	 5vfCP3dz/w1M2DWYMqDeJ5n7zRK9t2UbLblhMwumsfHX/gdhUIjaZ6uQ5rKiBMFdy6IGy
	 upK/amxemlcCh02MR28KbGY9A0/Jl2vxVSJAFKZbp89tpN+mH5m3NERXBCLIWbBH9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="bpi2/brT";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83635606A68A
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83635606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bpi2/brT
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-864d8135184so5190900a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833862; x=1799438662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=bpi2/brTILlht8C/1GhvHZc7YnaMiovscV11ZMcSaLUD74yARuIuS36r+woFDmop+y
         w1UwlC7hHP/O5Ep7RWc4ZfwjoiHhANI32/g+NK0AnupiHWYVjWhUWUwLsKEzcRZlSELv
         bU4xiAxN7eM2hN65yj5gbtJy2YVpVsnb4f9ldQ+krsJpVk1lU5LqcBg/Yy33BWX9pxS0
         7cMfsPkWYWJspKVfRk4fP7036BzTtzxayuh6jsG7mCD3Ny4gKNOCPorYAKj3+HfeKyh5
         /4swuINrXFJmGYmBG43LGfSYCiC2LRrsfyD1nc/gfXaujxKTG+YsCBfiThvapsUM7uuF
         /NNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833862; x=1799438662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKdmP/idiAJZE3Vf9FAr1YphJZ8YqBSWNhFfF8Iy9+M=;
        b=I2apeC9k3aNcF2uzzT9NYgsRHPPICGeF13KcCPLso1oEqhu/h9LvuGZcgoWIbNSC+m
         6nvydPtIYoALg9xoN2wVrnpd5aet0PH58PXPQP7v/J8w14cW9oivZBIMVzgWWcBeleAg
         HcSwuF1QymfUBEW4Hb7pET9qZJ7pcYpQQv4bm+K34m2/Q91icxihiCEamih/skRR6xyo
         MzZzAo1W8RvzeGkimMHB/usHyO1k7dTt77GKoZP30hG5AEr9e2l59O6y8PycO9IXkxAc
         4nooYiwZ41vcm6cFnr1faE0+2FFArfici0/iIA2iVm9UGsEqjw8EK51EmR7xawWna6uq
         euZw==
X-Gm-Message-State: AB4q+uF2oJtMqafRilUT2OHX+XMIbn9x7nsh/uYjpcIs17UNYuvuQ9QF
	tOLALivVXM8eRwTPpVTDvVOsqxu6D+IqWkU4VLcF6GYc9TdumaWZAfSe193w4tstzKg=
X-Gm-Gg: AZFdTZeI8Qq+dWDgZ5TwY7Oc36B3LmsNKVa+Hwr5VeSra8fDNYknX1LdXOfv7kUVrSr
	xEOMvs8z2ul6BeZHtHPIjneB35XU9L2q0l7NIHxprRLPANWMw4jE19hzI7V9XVNXBlEX8rZ1Bm7
	uyjqocfrPW1Hg6KuIVYpHF3G3uFyPXX1RXh59MQ/281YDvPBLWUsqrtdoERCqdozEKdIl9d5XLJ
	v1VYUvj7yVldQJ4r3Md74JwOcTje31nvFpkvm9q7fZQJ5u51LeH2aglB4Bfl118OZfo7BptQcHe
	xPUR+xd0/UgCHVJx8XuBqA9UxkgoUcDxTrCcQgkix9YirMEz3ss6HokOpXNSwkeRbsUJIK96etJ
	I1tNU5Cw6ZXKGKFNmovbbGDy+o08/EvoPqAklvKCoAc0E64VmWnu/Twhn4LdHph1rf70dQx2wdg
	JI94ySkxuBE5Ax6ydr1nslRj5yXRGth0/sP76pR8gIfmXdF9CFMOoZJhhiWgCTlw7bHc9qUCHGw
	K8Zztj3pJUrOa0oLR/G7STc89+EJQMbOaPirhGxExVqKo1oNCvHzBGOG0r0z5lZnYcMmXvTKIv5
	UbBQVzc9VLxaAeNxGTVp680x6KNtEwaxeuY0wyILR6kMVtY8WjtQt4qgXn+SDOkMQml8aoSkXZu
	L9ep3YpA7r5m9PX4GG86HLcUnQ2bVwRHUdGKe4/VPKbMtyMjz6ZYeVMgViw==
X-Received: by 2002:a05:6830:4104:b0:868:8373:1572 with SMTP id 46e09a7af769-8688373172cmr8072905a34.16.1798833862606;
        Fri, 01 Jan 2027 12:04:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 06/18] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
Date: Fri,  1 Jan 2027 20:03:58 +0000
Message-ID: <20270101200410.2880912-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ef3a640da41c54572874f94a7a69a41d8df9cb51 upstream.

Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
even though __io_run_loop() only runs pending task_work after
io_loop_wait() returns.

Requests submitted by loop_step() can queue TWA_RESUME task_work on
current (for example, ____fput from IORING_OP_CLOSE, fixed-file
teardown, or deferred fput() on io_uring files). Because TWA_RESUME
only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
pending. If the awaited completion depends on that deferred work (such
as a pipe write-end close delivering EOF to a reader), io_loop_wait()
sleeps until a signal or an unrelated wakeup arrives.

This was pointed out by an LLM while testing a change that defers the
release of bpf_link files to task_work.

Return early from io_loop_wait() when task_work_pending(current) is set
so __io_run_loop() runs the pending task_work before sleeping. While at
it, move the misplaced closing parenthesis of unlikely() to cover the
full condition (non-functional branch-hint cleanup).

Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/20261219034738.2729132-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/loop.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/loop.c b/io_uring/loop.c
index 2340459164a1..c1a4cebda7cf 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -22,8 +22,9 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 	io_cq_wait_arm(ctx, nr_wait);
 
 	if (unlikely(io_local_work_pending(ctx) ||
-		     io_loop_nr_cqes(ctx, lp) <= 0) ||
-		     READ_ONCE(ctx->check_cq)) {
+		     io_loop_nr_cqes(ctx, lp) <= 0 ||
+		     READ_ONCE(ctx->check_cq) ||
+		     task_work_pending(current))) {
 		io_loop_wait_finish(ctx);
 		return;
 	}
-- 
2.55.0

