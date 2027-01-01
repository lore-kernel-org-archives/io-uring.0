Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833862;
	b=clHeA+eZQVFGHD+2ksamrKECxShX31I94N9yivZGDhDXIyRh92evUiKyqw+nJ1Br9qbw
	 sTnpqKmq3I2asYW78ut6yC4HpQ1XHw4Rb2R8xQDpBucU3NZgx33mpRhjCI9Njy/ReD1kL
	 xuz6tD/zgR61mBlHy0ta2+OGSRqdA4lQ8wHE/F09+7NVaOUv5UeT+hsjEve6ECpnjdC8X
	 89hhcrYk/M5dRMLOYUPgTTLcTAprnEtlXfl/hmv/FOSeEwqSXChFkthCrrkeuU4h+UdMs
	 GSmq/lT2wWdDOYDwhhvplLw6uOiivndR2gC/adFq7cFv9lmLzrBVqL+teiTWFKu+9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hq2c9IXJglvs4wHj9ulaS+ozvdUdkGHYs/dirv54ATg=;
	b=ZCcoVp7QVKUjcM+dgwuPRkRcZylYn4TM5TyMgP94QIkK2sJ5RHohQAjVAtCRxITP1+Qj
	 SDgHVe4mN6/kjrbPq9+F+OYXoo6lycYQQ8EViw7LM2EzCtSrL7+0I5T0vsrVYZy/BCEc3
	 jvFyeGa0C5uzzPhBwgUcdFtAzrF+qJ8cGuxgzNYosfD79vY/IAMQeTl0svElM/fkRoTAN
	 UR+KGD5iwb2Z1L2d3HUUOHOD2MxUcXQ6r9Hihb2etUgLfxAk56TkahB/PSxFxwK0k/gHC
	 MP5joogIys49nRuHF0krRhgYnDKTZYPIbKo0wg76n8TyykUZjBpOUMGuyrh9BNF9XvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vj87mLVr;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F01606A685
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F01606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vj87mLVr
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-865be8e64d5so5803068a34.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833861; x=1799438661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hq2c9IXJglvs4wHj9ulaS+ozvdUdkGHYs/dirv54ATg=;
        b=vj87mLVr/CxqoINdBMGe5G1GxaAoIAMPCNJ3Qhha9HwdxkeU2lht2cqXmyuFNfDQhj
         SOjLHfmrkUruPbI9VakCn9huxKykhr8WAI2Sgm0s1oUT8DtV8hOprGQJmGdgAxly0swB
         tpzA4hpgh0NwCuzR1FOb+s11mXg5B2gTCrTM7AM91uEGWiXbj91yJikVRWLshbjZesiX
         n+5Y6Y2ykI5nRhOxaWct6/CuM7akv/CpwInup1QUoiNtJ1IbeWbdmnD4JN5ECn9Rzgwb
         vDeEIf6jarZPePOg5jMTLAuFjLd061/PY+LA3sZ3skuCFfhvQHYQ5YjYzJxDGM3LMPkI
         ctSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833861; x=1799438661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hq2c9IXJglvs4wHj9ulaS+ozvdUdkGHYs/dirv54ATg=;
        b=swSk/KvYHLPiD7zCadbDnNQagL65kCACT7P6zldWkkh1sC+WFvIzldqlRG3aRCOecN
         iW+cqf5zSeOH5OGLa8vMyygE5iBwHLLjhPrUWRJA0LEaxQkkvbIkYv8IDBQNtU4WT+RQ
         V7vIJUSmJoUHnwZ9kMjjWrqeCuNskktk5hPYuc9u5bOaY8V6e4CxJwZF+K+kmTi4MEmE
         IskS8VT+a5bIo7lePa9BqOlYk+ffZy5dxyAp6q3JtLCyWa6fJhQAIQUL5ffxei4MsXME
         9pLZe8lmVXDtNvO1d0sIjQc2lnXr9DF0zo/chNrxSBVUNoO5p8pgzfvvofhgD8m9Pkaj
         9emg==
X-Gm-Message-State: AB4q+uF493syC5Q0P78x13PlTbfdeCPd0yMTtCNnxA0iPe4o1EuozyH3
	fKHYdvwYwC/kWjgVkKLedxgN0hNQamD5dH+WolwZp4ysP72NJQrWFfXXWM8oIAHu9/Q=
X-Gm-Gg: AZFdTZcsKDHynLgTIsI/j6GpZP8jzCHUGujEdspM60y/172zn5ONt+pWBnPP3BrtyKB
	MiJ1Ku1o/Aix+QiwDJ91TwtcaWrKSLbPDN/Ar8MIxu9+g/YzRfDtZXVAOHAYftrYXq4dFWGwKLE
	J6PN54LbHqbBD5/dDm55fMZ0Z8pKfmvj2HrqbfWuSLtI15mrp03R7yktqOKnWO1Sl12ADIQW8HX
	yAUhI0WrJWKNUgLQG+RFvvNl9PSc+QZ/cjyRkaUty0L6z/mVD5luI9R2MpC9B1NJcUwjKHrV8Ob
	Uae8PMgn7qTbmGOFeK47mCmMqyXTmSA0I7LDMEsK3GfVKC22C+iAnvmOTNLmxUrOHn31NbPvZNM
	HsmHUKm02DCH1Ig/heONV7PfuSnTGws0YhhqQAphJvcjmz9SgaaDwM1bTD3b09wEaNKAu3fdBVW
	4cG4zznp4Mwbplel6QOpygCvheLBhdHN20cp45/4+FVIvnTywsECCXuhdc9MdbJ/0+plKal6F/q
	WPNnugiJvgZHPXZMA9/O7MD9RYDZr9NZCwWbDz6UNh2oylxF7SoDNyAtuCcOul0oGUbCMrUq0No
	kFsBqkGo1eCcWPs/HkW8Y2J4DBZbZBGsU9Hs88JKLNulxyzRS1V0v8O0LLDq7gbgREjOVmzAP7i
	ZW8C+pjMyVOiMt1VIxc26WRj4V5Oy4yEoQi4c0Qmpxylx9XSqb0wkQpKv8g==
X-Received: by 2002:a05:6830:2e01:b0:868:6f50:9bef with SMTP id 46e09a7af769-8686f509e06mr12744026a34.27.1798833860945;
        Fri, 01 Jan 2027 12:04:20 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 05/18] io_uring: announce the local task_work that a run leaves behind
Date: Fri,  1 Jan 2027 20:03:57 +0000
Message-ID: <20270101200410.2880912-6-axboe@kernel.dk>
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
index b92ff6141a2a..51afc0924dc1 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -367,6 +367,13 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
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

