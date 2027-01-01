Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833899;
	b=eCtPbQNbXHP6IhzBeEV7iNGTYZN6/AO46MWf6iuRgCJ3zIZ6wKOOCd/PMKEylgcySAWX
	 Rk14RFcBcyrgALyhsEUUs8jTvadfYKls5VUxT3RBHaT3Gg4d06SLAnNFf/0YA1sHc4xgK
	 cv2Zscr0h4ZYMhN/5WSqkSHc8OgJ9eIV3pe8u1srYHntTxVUv2KUZIcQsyXcZ3LAMWgtz
	 F/nqXSE9sLE5qiFp1qRDonvtaTp02Alsy2pA4LmpIjUlHfEGXC21I0uWtwBviyGc7j6Uy
	 ApQakHJJJB4mdVXeNmllls2YjPLpQNtGb86vRswPMv77orEwZZ5s5oAvgWG2U7BASPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z0eqMmznauNuKSJVxlMG3pb2V5opZT7z0qvc/R1fu34=;
	b=k1QsSMBq0J1ZehbKTIbiv7MuZrC+YMZrKLQyj/JzDaf/GS3y45NJZXWvyIxelz/RnrZ6
	 Rwo/4gkwCUIax+VBT4wGFm5Ftc+Sh0itK0GvroWrYEFZ0HtC98xXn/M7ZcKjxqmd5Fdq5
	 E7UDi7vNbS5jOteGip0FUC3c0OBPoKBbw3qRnpsqKX8sX+BtX6H3OYpJ5mGtSkwje+pCM
	 o4CrupDie+sr5IOz5gm8LuBDMNlYY/uoO0hBsFm2P6DGgJmw+mF0Pjd85ZoymQ3ayil2D
	 Mr/HuU99qXdZ90BDnju9L9WgDMbiZ/pa9K8whs97+Tary5D1oGPLKI86YkLgfkLYEiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k+uq5DPt;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04FF606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k+uq5DPt
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-586dfbe4e2fso5767685b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833898; x=1799438698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0eqMmznauNuKSJVxlMG3pb2V5opZT7z0qvc/R1fu34=;
        b=k+uq5DPtANrr0mLmCSEgTJueRl8LzWc7RAiDplXANkKjS3FKnX8deeWmKHX/o8dxxA
         Qc+IRwEHwo9+PUiH1sT+G3QKgW6mtC4NCNva9Ifi0KT8wKt5Qt1J+aknjtTq+i73UrQg
         EBjfW2JqbvMpovSoWls68vpHQAC4yqnakF7zGsOHH6zsoiiIZ6JfufY9bg3UF1uAYQms
         ZArX+tBedwtPb7hSW8UFns8aMqRIIsovJisKoTDtxy6ZZazpKSyHbnp3X+iDUTHhorb2
         YyJTp3wkudeqUNFG6be+Rg9+LEkyNGOyJflxohByF9IDC2zD+qVjBPhWuoY7bVV2G3YY
         puXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833898; x=1799438698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0eqMmznauNuKSJVxlMG3pb2V5opZT7z0qvc/R1fu34=;
        b=A29h80+/WSOZm19FJBqRwQpDpk2OExHazsg7P+8XJbhtXChmVVhdood+6zMpBFyFPX
         rREL5h62OLMkZal3f6JPNBL/XYLzNQOlsRaDI/G3bSbQiUlh6ffUJDy4zTrZD0GoohSP
         zh5TiZJMFNx/S9cPacqeUwLhPT53twF50fn6BO9Y9PmZdErSlEzBzJFeSWbJp/8NlWQq
         eQkC/lscdxJU/3hHqa5Fy4lwRysAJkn7T4VLIKREXsZWrIIUWcSktj92uROd/YIYHSNY
         1Z3KOInszX7zThy0hnthkqzttK+ARvDmbD/RZtN8soJ/soU0cPfZkoA3Ja0taPYxmRqj
         uv6g==
X-Gm-Message-State: AB4q+uF/Os0c15QHj0+Hi2Dcqhf7/2YLIkTU7dewr1mOi9IvQpXdTa3g
	iMwRPkE3JETSgb4qoecdHx8D2ixQSAAp0l44hBb3xtvgP0GVXRhUSCj0H2APZCzhT8wi0EGRu1a
	E7zgKs+k=
X-Gm-Gg: AZFdTZdZDeqW72pItBqRV1b6gncVpwvKsTIkyiETyNJlvETMH8Xiatqo9CkuBCTRYFZ
	lDWlWLz2YSnYVIKwZ5mwzfk/p3dKEmbMcY0dDpTv/82wvpZmsFwZdX+kjT3r0ekgERXWY0eDvBa
	dcIyaUHJJZD/szdAr4hdB+e/SLFQV4kh3s6UV1kAyLiSNavajihgqFITO3oDppSvZJyoJzwM2pN
	eHiuuID70Z0F8AVN8tZ4dr5pE9jzwbdOP7C/4K0u6miqU34BGdjSnVje/n9uBS0WhV81B7dMkO/
	JkWfNwsNia7tNtCQrbp8BxOGjzdP8xTdGfIhd+WGeH8Go+xMa68Pt4QE1lvaWXMTmmZoni7tyji
	2VKlpiMRrTG59ALHryevwMRw5HIfD4/8JaG5PvrEsmNFyPlYAlMzPJAWCuwaX1IwsK/i5Qjdeno
	9IZkVaTwdXDTc6SZryJWJuTK+Di9anV4QjVS0NDoXKxq4h0mLdzEYOtd7GTBuVYXYE7RG8oCmfb
	XRn0+tpS26e2TDtMKd7d+us2W22DjUMMvxFuI2R3BFO1VXpcFGq3nsVa5Dr+gEmxS0ZO/N4VqsI
	zz6HiHEKI0HSpxq4OhJM43S9kEJeGbqfa1jP2muYqNeJhFSz1xvK4EQA0SirferueO5SEPEqIay
	28hukSmj6GFu8Wt+Lb17ZZOnXZC5jorJXN4Lpcj2kmoluh0lzTgtMVG9iaQ==
X-Received: by 2002:a05:6808:1910:b0:580:313b:1e24 with SMTP id 5614622812f47-5899dccd1abmr24294747b6e.28.1798833898050;
        Fri, 01 Jan 2027 12:04:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 05/21] io_uring: announce the local task_work that a run leaves behind
Date: Fri,  1 Jan 2027 20:04:30 +0000
Message-ID: <20270101200446.2885154-6-axboe@kernel.dk>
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

From: Matyas Hurtik <matyas.hurtik@cdn77.com>

Commit f7abcf846258e6e7e49de456fc0e4ca3834b8edc upstream.

On a DEFER_TASKRUN ring, io_uring_enter() with min_complete == 0
runs at most 20 local task_work entries per run. They may post no
CQE or even complete nothing. Producers signal the eventfd and wake
ring pollers only on an empty queue, so a task waiting for either
can sleep with work queued.

For example, 21 nops complete through task_work, the first 20 with
IOSQE_CQE_SKIP_SUCCESS. The task reads the one eventfd signal and enters
the kernel without waiting: 20 entries run, no CQE is posted, and the
eventfd stays silent with one request queued.

The limit is from commit f46b9cdb22f7 ("io_uring: limit local tw done").
Since commit d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
what a run leaves stays on the list producers add to, so the next add is
silent too.

When a run stops short of the end of the list, signal the eventfd and
wake the ring's pollers, as a producer does for a first entry. Such a
run makes up to two more calls.

Fixes: f46b9cdb22f7 ("io_uring: limit local tw done")
Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org # 7.2+
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Link: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
Link: https://patch.msgid.link/95665138e3a5246b81b7cca6362c5ffb51367296.1797991871.git.matyas.hurtik@cdn77.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/tw.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index a0a8eeca0220..c9fe8c4850f0 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -368,6 +368,13 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	io_submit_flush_completions(ctx);
 	if (io_run_local_work_continue(ctx, ret, min_events))
 		goto again;
+	/* Producers only notify on an empty queue. Reannounce pending work. */
+	if (!mpscq_pop_emptied(&ctx->work_list, ctx->work_head)) {
+		if (ctx->int_flags & IO_RING_F_HAS_EVFD)
+			io_eventfd_signal(ctx, false, false);
+		if (ctx->int_flags & IO_RING_F_POLL_ACTIVATED)
+			io_poll_wq_wake(ctx);
+	}
 
 	trace_io_uring_local_work_run(ctx, ret, loops);
 	return ret;
-- 
2.55.0

