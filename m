Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256563;
	b=hrX6kQBG7/VPhy3LcH0ISgsrh8fjiz6It0LJ8fwx4ZCiQAVgPH4gBItjdswZOo/jsrNP
	 9YG6t8srU2JPk6ZdopFSgv1Zw4udP0vfIf4o9HjgAjfDM8tKogATH7M/0wEjrGn851YKU
	 Av5q5em3lRTLMroSxTdV9cF0WOiLyzFi2GeH16H5MPFnjZrVp6dR/kLXfX2iwYMXa8NOe
	 4rlFv+BGm45PPyevCAoelcXuVFmE3ISSPVnrq8NhsGgGi63mcq/hsPaK27TaUad+PgmC3
	 tfRCZrkA3XVsXmWuREnEivxbxTCkNO3nRayA8moqyHxvwj9011WaxAKwQAhkQg/MlZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
	b=pFQSf38WseBWAsswbwo5irvdJyFstzicx+cRBNqUp+yK4a3NjkyBxvNZUj5iJaqSsBOW
	 q5NUje3773kmw3FhsD20Ij7wf7ZIGTSE2IZ2K4NGfF5c0JDtX/m7eY9q0lrcVY4S5HgQ1
	 1nylNXJDh+9sqYpbLKMoo77EJqUsfz4uajzP+VjRSMLH+w7brAXt10MajaaDMu0JHJn2R
	 fSvsKKJBuLuWk+6PgD++lJz/B7PLlF5RbYipJj3/E05JuiG5PzIqOdsBTFrECU3U+eFYb
	 a9aKm02xrgo1E6htKn++DCyhVBYuaRuQwg9GKELpqRXhVD/hn6SjFQv99tsKHK05MtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GMVZqO5i;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B82606A323
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B82606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GMVZqO5i
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-7255d0d41ccso2012149eaf.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256562; x=1798861362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=GMVZqO5ipDu1OB0V4/JQenbJAFmCTRoklckV5AWF84t4RV6o8hPEqcL3XaUxDrEQXF
         gPU3I7BTzSlnLbDFyxmVz/3cnybk6qBo9Jv7s09p52Y15fm4Maq9TV25oR6KSFt8XS9Y
         M+X83x+y0u5T3YqaEx4ZFfCoXMP8q6BPH1fp/rmozfuEqnb2xBlXt3DgwVAmYX991XzW
         B++26rs/WiRZSuYZy0GU7pxx5U+9YllqKh0op4SLRtP8cZyyxvEC0qR6ZDJNHW5IPTz1
         JTSbOLslVMpO17LtfDgqWUz4hHAK71n/DWNj3NxodsuGUmCp+0A7oULCrdfi5YDYGLtm
         1+OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256562; x=1798861362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=eZmYUKHqSUpTmsYPzcSvYyM2FPzF3B+3bAlZW0yC3g6phBnNJaPTry/8vmnO2O/IS0
         dW+0wu+kGBjTFR8/Uh+tOyT/QrbWsIDQ6msznReVDbW3/YtACP6lFTeprXvVOnI8giXk
         33WEdrFBooebVjaVzO/3UU9XLKBNwc1h7dPOiM6ng7eYrd++dJlO7a82sCuH0GU9aCZ4
         geGnekSBc27MwcgrOIHtw8S0ILBOFDASPPeUIcS8GJ+g8IuT0S+Ic5W9S1Fy+uVgQ5/A
         aUZy7+jzGGP6CxqIvNa1RNwu7Q5TDbNEPnkyuxyH3JuQm3cAZ+4eYYRMQNPGFPrz+VYP
         HjVQ==
X-Gm-Message-State: AB4q+uFRm4NRqvgy3qTjMhA/g0RjRsC/v10xs5PsFK5OXndHOBZiMxLP
	CfLrQSfwmM/2THsW1X1t4//VmHMVOIWyaweXD5LeuWPihgZuaOZCEH9RX+iREn02dovxOmT9ZYk
	VLZcBW0w=
X-Gm-Gg: AZFdTZdOAq65e99yT8aLnfYTO1Qwtahcyfi2wiD1U3QiSiTwbCCo+PzcMhVWJq2svrR
	Z4OA6QRnwlp+veGPqH1/lPrwybHKo6StAEudl0sAgw7KoJkmg5Dy3M4ps0HvzQ4Rn0TcZDmqoc9
	xTxOwy/jCjGpFFHz5L0kdLnnE24tanr8M1On71qpUkVT4si1hoQ/ZXRa662MQe7PyS59iCVwGcM
	K2TAcRqOJH7QdQWQUWAKlwzyqBv+4635zAdbWk2C+B53Yl7ePuws/RQ6iOgcwgyUerRyE/qHH+A
	AYVDxjdAJ7c0OXsrJ9IQrqz1Pto+ebESTPlfvMVcdiBWJE3JnBzUknX1K7l5N2JJlMef7GVsXUz
	YQHUac+GjsZTdYEwdKE5wWaNUKnDDDw6FHsePbmssRpnXclFwSNFpQzepXeiQxK6yBzKDe7BZkz
	KtWOlD+8hnDprVRKR+AivBNm9NFA2AfOLcD94ftfoeTf2BpkUfL8xz7snoQ6TSgXLYZpwIvzG9V
	IBf/6r6YrqreYu1qiUdFr2cZJzBefM/q526hHphHUCsw6XPZg5ZejeqA1it3PEz3OzgXrzCOQhL
	JifjlDQupsQvwrwac1OkbeJw5hVUGm40QzXHBPkLJjHMkr3kl4MwUOsc5bJjSN438AZKm+HN6HT
	34ZY/BHGZ+aPeh3sN6GJLjA1l4Nav0XOvc5swIehNzEm77NL4IdSPBRtS5A==
X-Received: by 2002:a05:6820:2014:b0:71c:5a3c:7d35 with SMTP id 006d021491bc7-73ac76d80bbmr10491835eaf.71.1798256562548;
        Fri, 25 Dec 2026 19:42:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 04/24] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:42:11 +0000
Message-ID: <20261226034232.3326424-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 0ec58253028f932b478a218298e02808f5aac8db upstream.

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261206042101.2023015-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..10cd09712b5e 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -47,7 +47,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -107,7 +112,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

