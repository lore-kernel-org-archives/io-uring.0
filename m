Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613113;
	b=Is7keoBRBGHYfRV7gKb+zNI4lberwGxRqinqIpAOwtVQswbbf5jPj4Kog3cWzYrH0HPO
	 b5mcEJnHijhmICdcY3PgmHp5kotYoUG1YgPSdgR5fwHqqHhjINvJb6XMp6y2BE9Fy0I71
	 NbMl+6qIv9WIJGlhXQRwvQ+WCrV066QPLlawnvrcA8ganhG2iAzivbziy3ll/6aaB+d9u
	 y7fa3mow8DhdKJHHZMvl8C3/+Eaeiod2iUbyL/arhjPrxSWkdBfzDG0vdR53c4sVZ1zYb
	 dFnOmZdQxgRHImMEe5ywHQdnA5IE1NBKpTvYJgXeK9+NWN41JiuYBYv+2itgy3RIGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jJuQXa3OqdsqCQhf7HZrWNj6GEljxzfclyXVSqBXsPE=;
	b=eSTmo3pfEZWyYUhwV9F4Kq60BuuG7S6/A4PUCjdQVFwN1SOz7S3Uc0F+/GysPhnLnFo/
	 uUI7+3/ZKbGQxKtBQVeryS7Kmt4U5KRCCrooFq4p0wd8WmE+QAg1yClcOAUnuoL8RCAHr
	 +Qp1wjhpGvkut9s+PkUiaOWRb7VBDVx60JqedLMdsLZ0R6HE0opjeFqWuSYph0o7G4ihV
	 UY6Q9IY3Fvj8IcLaKjt0xVuUMQ07SVYG0YXMmOpiyI+OXapR4rkB1x/VTNfk5x1FK8/lk
	 +sAafuU66cZBO1D2/C/Nw43j7Sty64np7MIlWQGo6cgUbMtZX4GiuLRPJFQ7xa2wl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bC+VwrBJ;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B9C606A680
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B9C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bC+VwrBJ
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8633b750a12so1273053a34.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613112; x=1798217912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJuQXa3OqdsqCQhf7HZrWNj6GEljxzfclyXVSqBXsPE=;
        b=bC+VwrBJWbZj4LB6AV1SG20xU6IIzEg5uJcD1j/gL6q7LqTV8RGketBSXxh+exjt49
         psbmw0NVFKdc+0oShFseLie6MSWGVQHBbKVy4l/tpIfPujppy43x0rjTRFqDDl0RC1aV
         V5wD6SQw6kQDSf4rV0o7MS8oBy36O3FxGkT+h6Ou88dJxvBDTBJx+nsYS4B/s1HrS/xi
         UyXvcn7vUlFeFdY/xGQA8n1XWr3li84JA+U9vLK5gwR49ZZ2VekZm/dQTUrA109keCq5
         t4+LSUW/+SpA2/sS+okk6FN7QmuBdZooxbZ/ewECCeCLLDGN1fhWjVvPT9z0jaig8O1v
         p7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613112; x=1798217912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJuQXa3OqdsqCQhf7HZrWNj6GEljxzfclyXVSqBXsPE=;
        b=R+KQJ0zT7FkB/5BrXAs309OiFD/JtO5YmsijGZDqP0nFaTC+UIJaFKyL+bfvOzv7tA
         aHH9XbbmLqirwyErvhAYd9RDhwTSCIiAjHCVhtSxoXgTRrIu/qMRF3AMYCtaXWw29TU0
         nIwcBf64JlW4oNLvXhDSebP72g4J09aLGgAY9DAksiiWhmtOC94JEByDB64lmjWGAgNf
         ZwBUquu9AlX7b2ZAzx5k9OnlG+G+HQ04/yyvfilHSV9vFg5nmcoMjfvLskPsJzbNfi02
         UAVmWBMJS1Y6ZAarNSrOmUSB4E1O8NZ8xaSr/gTxC5090R1BIBSIHRuagqo8NrcqtWLv
         1hoQ==
X-Gm-Message-State: AB4q+uFDlwo6HsXjGFTFh0+ns/beyt7rS8OCIfiHtdLeww/DMmwvAwb8
	3K+zQym+mT558+Do2QdE0OSlPoaQtgAregjRCKIkOTI6P+6kGWYXJmIfbELgPbHuOgJWFcwv0iu
	uwGnFoMM=
X-Gm-Gg: AZFdTZdzb6NzM9iB4bu8qHvjd9//Mj2vETGiJhmhgT8yCaD6cXfCnKACz9Z1fYuqaRK
	h+8MUrSZT+AhOZDttS5elB3cT3Bu/9gNIIirqClqe4L6ViGFj5mhCznpy3q0SvumTJX9NbZ6lxG
	SJdQTiriFy5zL7CoZUatx+iPh5I2EwSS0jNhLQjjGEsIfgoNbmZ3t1aHDx0mywaAoyOPoscFgPA
	o+DpxCz0amRME9w6Ss+AouvZdnKyeHwPKhBfpPnrq5QfwlfayMS4wNoTSLsRCX7ZMtKPSASKRO4
	OLywI0eu7KnX/qXxUE7s8CjSsUu/ldTZiwipbRyg+3K7cC2sZOe1jx0eUKOq2YJmw92sUvYe/WL
	byThr+2ycUHcBDLS5fdHlbSYdMGvWs+6sLl2C+dzMrjFNzvOHQMvV5QL+1AyGS+iJZMRNrFxbMM
	ei48yuCMUDaa5j6aYhecll6eHXVoqCGWHSBPBhgEb01g6gKvPMoQogd/wNhnTfT2CcGGjZWV3oG
	N+6iTU5Q4dR3CG9zfe20NfYOXYDA2DwZDKDDZUhzuO+0J+aQ+b8T0E86ds+mQ6dt/JOkG33vKp/
	YIZW/FIGR+w71tkTI/Sp5csjYjzTIezmsriCpDzzqoF+s+uQceHBPmRXLgD6ueLFC/Hq4F3NoCt
	XTXGGTgG1RbU3gIYlfNq+fROXxqQhbKT3GkMPoS5T81qQ0oYboXQkxUK3wQ==
X-Received: by 2002:a05:6808:c2bd:b0:57f:d85:2393 with SMTP id 5614622812f47-583bcc42f5cmr2229435b6e.8.1797613112636;
        Fri, 18 Dec 2026 08:58:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 5/7] io_uring: check for room before posting the dummy skip CQE
Date: Fri, 18 Dec 2026 16:58:19 +0000
Message-ID: <20261218165821.1683067-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit 4f3c7512553344c8bc35f9e4f4d307c28ab82645 upstream.

Posting the dummy skip CQE at the end of a CQE_MIXED ring needs 3 free
slots, one for the dummy and two for the 32b CQE it makes room for. With
fewer than that, the dummy gets posted and the 32b allocation then fails
right after and goes to overflow, having wasted a slot for nothing.

Check up front that there's room for both.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 56b376cf75d5..b7877d43d027 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -873,6 +873,9 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
+		/* one for the dummy CQE, two for the 32b CQE itself */
+		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
-- 
2.55.0

