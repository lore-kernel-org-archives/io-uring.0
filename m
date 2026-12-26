Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254980;
	b=gU4xmMS5aLD4e9n1nKsPYA1d4fUaa8jO53AEml9rejqJ9DUYqEwXL0SiWl3Vnu52d2SX
	 h4iqhmWqa9XH37lC0evclQLKNfEZUiraTjfgL6Z63AdYon31207aEi6QmsBOqguaATddJ
	 VDjRmrT1Loz3T68brqUlGDSSSOYMGOW2vYB9ryITkIOLB7teVygwiZVXx6+30eFYdN8DD
	 jhlA0P7SZ1Xl08MB1omam0SLbbzB5sMhynw7DJwBBNnbuF9ZkUqRCD8Nw0GWfWS/F3sZy
	 HxQGF63SAxNUbd4BBjdI+JzCqAOFOMx3JQD2DqmbHOWKZmFg6lJjNgyj//9zi3BS9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JG4wqYjLffyPdhGU+78g+4vEBfja7R2owhuc/n43/wI=;
	b=mXmNrZG0NoiNCudUKoUzI/4yjIfcMRbecKbmSpoibVRelfFmwepRX9JnAjc1pUYfU7Iv
	 8Jm9hkqCOMdArxosgNdLnpJTUHd1GN5mYPcsJ8O0he6hZla2S9MR0GrBnMmi7cYkqMMyj
	 q6sikHZe7f6AtCW1+PBAgr7L6Wm11e1HPrqPHOy6UhDP0ueWHytneJHcudzIk6eC4EvEV
	 S1+At8aXz/t81V/hECd2ugcfleWarrgnOfiFIV/5ef1pvlXJYVNe8Hp4h8h8CUOnw0Oe/
	 MMqLn7DGlW3qbS0ZmDZdD+XEZIR9crgATBWZ5gSgBO4b8gx+6ScjT6tmOyU0voyIh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CCBEYv8K;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0A0606A324
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A0A0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CCBEYv8K
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865799869e1so2668750a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254979; x=1798859779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JG4wqYjLffyPdhGU+78g+4vEBfja7R2owhuc/n43/wI=;
        b=CCBEYv8KdTAnJEXtPsIaBRxEApuEKXti6iyIX5qlkQhIPdY43WChxEdbQMbwoxS16q
         JGNiGuKDEs0RB2hAnjLA+s33i6GsVBkveI43ZyZmwgOCK+449Frfiy0IYcgTbWm2M7OQ
         VUJ96Are3uvFsbT8MxX1g8Uhw3CKpMxCYXLWAn5ypjXq2GY8fiO3UTT0nWJb0LFWJiYP
         17QBWI6GqkanMdQO4RMW+Hzzea3C3AkaKKDF6dLrwsq2LzolUEWNXsWTIfH8mD1KlK/c
         0dFc90B4UBLvr76fsAKoYp0SO2WImYTcxfehjmTJkjrUYNt+mK+CrevaCf/F65zDBJlG
         2VLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254979; x=1798859779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JG4wqYjLffyPdhGU+78g+4vEBfja7R2owhuc/n43/wI=;
        b=J/sWl+/8pyZsZxqGA04fj24+R2WX3nN4rZY5SpectyaLBXiG51WW2fbshiJqgWECJ0
         ojG+4Q9c8IzmpP3hbRM5iWcXeHqIYoOUCGxiLBkYnGv81L/8hHjttCFHEXf0nltV3Kb2
         BdGiDdbVV7fvYV00f472GS4fFr9M7sv4WbzP/qglaZ8zWyrU2KX7wvqnfOY4Eh21vRX9
         ysAZSjReliys308o31/I2IruRf8a7h5PR7l3+QNqcFAwmWohoCAEnC8dKU3wn04EgYy6
         KuNXwApYTVwqTqD9im8EOrfMHtl/rqogL3exz+Gi4K0p5fanO9OYTXwwX0lgLwGMKx1A
         LG4g==
X-Gm-Message-State: AB4q+uFqRqzYUcFdcUqw9zp0ObjuYo/Oqqk8UTUBP32yr+SOb/XaXcjF
	UuTjjwoaEePAZai0bUon+bpSf/C+ctgZLbYZ7XhhslDgBHRg+jH/MLTLS1eSXuFqiWM=
X-Gm-Gg: AZFdTZf7IysxtUM/BGi1L2VpfgF+01xHgMN4JKmviVwdXL3x2/rS7KxWilwS8h3QYbo
	38AiAPeIWsajvZemWKsH50UK9QiZc3ZRN4iGG5hPylSL79S/N65BDRmgSOHt/wkLpemlgKxcPIg
	Ee72NnmkoEonV8BjgY6bWYCenkQQUZBmUao9plbIcP/7CwtCCHyauPumPoL4+usFmaPN1IkoHlO
	AkjyZHNsEZd03BrO2rMSSaniRqZ9MoEMIlNivAzzVfm8nl6d74HcYp+a/6qq8kuelkdwmpaxMh0
	o70XeKFntnggkxK1tUF8FyRvhva6Y8mUEMkZShkjAHWG7g60arckt0UZ5QO33ACpXj06H8t0VJi
	IaaI9RvKaRDacQcAKwdMFz5OX25BsQU4/+gHx/CCKjNxSKnlkN/i3O2apyB2Em1oWhwPeyV6DFO
	X7OTvV0umhwdcnQwrV2nfN0w7dKvVlcUvzfR83BCsj6RzVao0vPdsLC+Al1Tlu7AP7Eqk/It1Zk
	69wxcW5WPM+ZQMzSx4BueqKclwuxjGwSouKQq+mByDeY0fhTd4MQB5Wj2ql5EVDoKbcqi3u0zKs
	seBgJH0X7o0DDLsgEZak48OFizYPpWwhSS3fToN2rqSwtcssHlvdfbXxGGia/W/GEVikZeEnt3o
	Tt8+d96EUO6AHRaMaPAznaSr5pu4k1bMrxR20X3Zk3s1x3pnhvFwJBd/pew==
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id 006d021491bc7-7403e633cd6mr6685625eaf.54.1798254979574;
        Fri, 25 Dec 2026 19:16:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 05/13] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:16:01 +0000
Message-ID: <20261226031609.3146085-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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
[axboe: 6.12 task_work callbacks take the io_kiocb directly, so there
is no tw_req to unwrap; context differs]
---
 io_uring/futex.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 59b679e1e26f..5efd33c3911a 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -46,6 +46,9 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_kiocb *req, struct io_tw_state *ts)
 {
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
 	req->async_data = NULL;
 	hlist_del_init(&req->hash_node);
 	io_req_task_complete(req, ts);
@@ -108,7 +111,6 @@ static bool __io_futex_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

