Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551497;
	b=nnrWY/dd2vOnpJl77Qgv0GVDa5C4sdCsKFbZ/AzfRaVafuFMigNYtktcMUryi4gzMNU/
	 HJVI4SeVeQ94YwRv3nVJKWXKhT/2Rrq575XvA/V47PMMKqzDVWd+zIByB+1tirWxLgG39
	 cQ+lmwQdSMuALte0oy8Gq8b61P3QieSi/+LoXgFMMA3yRTSSBV+DGbFNrosJyhlQE2edT
	 DQqMpwK/8zKvX5zdlcaxUu2mb86CssSnWbU8aWJPc0gaZEiFotwhgG0t89bhdRTxKE5co
	 YsXibjKeTgWD/S9pxfxkk8Dj/kTSRWiJImr6wJ7JZdVZ3JbMsseyxe2DWH/C1WKp1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WN3AcsHou+sTL+PfM8qLzmwGwpFDK/iXWzXydDVibIU=;
	b=pmLwSCvMIjY7g68g30vOZJStGiOMVtd+QWHx4YFXjV72WA4uF+USiRckViYdpan1Oxdg
	 Ch6bu+stE/XvwTvTDFEpIxau1BjXXQ+jFR2mHcYNl8QUnEPP52TQzNA4TDUX3DkJBjnn8
	 F04J5qmtN+3aTUuIDsH8J4VRYk2y1CztDeZzPE7G4csD2UnWwT55gETGy7tnBOf4JUuoK
	 hU55U3NCZ8B38O5OVYpMUXvNhxoR5x1MteKI+8kxpPlGS4H4kg+LKjP2rfhZdmZcQraU2
	 4I5lc5AGp0NGWD5xAS46IDzP92PNgUBYGl4YAsyB2XpkPwztyOhZf5Q+94fGTIQD3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZpxKvfS;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC0F606A338
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 10:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC0F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZpxKvfS
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso5523435c88.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 02:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551496; x=1797156296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WN3AcsHou+sTL+PfM8qLzmwGwpFDK/iXWzXydDVibIU=;
        b=nZpxKvfSY/+uAbaPTWU3hMhSqgeB9pF7QWJ3pwLKnVN1YfclukY6rpJMLuDpmY5i5r
         7Fkd47EummiUPzqdbZ0j97xL9f4o++zlLCMu3zlJ1gQ7MHeMeiaC4kZRS7l4aO7HoLOP
         Mft2P7vF2Fv+UaXxUUmkXFFG63Ta5qcMqbrafs1HUq1ZrubHdrrqYHVFVcS5JUaS+Zp6
         ue/kHgDwyeGQHU4Bbgh5fKVRj9hjmEmulYSBLRRTMeesojO/Q66j1obznhxLnot/E2Pz
         RL45PQOSWqyjq6LziFkt4krwiDOkt0fsMSXu4OgRL28LsxCEp9shZ07OoYBvga+lD+nI
         1CYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551496; x=1797156296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WN3AcsHou+sTL+PfM8qLzmwGwpFDK/iXWzXydDVibIU=;
        b=BLZmKxVKVKXvB3T+EGshXISnbrdve5lu3L6ElmZ5ngIgUeKQJi6iP7A7+tu6kK91oL
         oD6GivvUaTv/+uX/wd7V3Gykv0Zhjkn75L5PV8rC0RhLSHmdXb65od//julriGmv0atu
         l0Pvmf2MoQII8YCDNXZq4oD4U/3ExZh1GPu4HCg5Nufc9GJ9j+9+bamiHx5j5X+KQk52
         74B7Etv+B3UOF0i1YFEb20xrfTHw3x0FQZW1yQaiQMN4bqLbRQSXBgNIJ9BxcUL36v/0
         fzSLEiswnreJbF3jAv5e3UqvTc3A2PMERLKLok1fJ2Y+B43vFfLoP6addHDZnnLCBq/9
         3iOQ==
X-Forwarded-Encrypted: i=1; AL+hErGpNISayavjmldZ7/ux4pBrPVU+v4yFuSqO4suZFyR8aUHy6XWWgcGkfg9owLWMgBw4fs+s8119/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+izVH7GrB3ZyT1f9pd2fJzQ34OcOJ4lhRq1p9C3Qfw6oKZPjA+
	SXV0zU7hfJ46GdzjzchNbXwBT2bacCpmzy9I0krUxpZ99u3Ey9Grfjlg
X-Gm-Gg: AZFdTZc6iFd/wWeS9vL8Z2JH2aepUiOny0XYU8yPzS7LAmJygOFv19CvAZr7drYGzJM
	JGiDOMbDgk9AiX6wlN5EajhXBOrQi6onUbaJoRqmy/GMTDCkmipvOtyARWjCkEM5to+bK8Fjf0H
	SC2m2jBUdfoWTInTGJFzBr5RkNPvzuBrBXqWJpzN5NZBkiJTsBRJvGBaHyY3TXdfiZWIo31ssCO
	0mmv+gB0MG5OTRCXZfI6ymOsSkpa5qGSmwmwC0fiNTFEAfWU4U+UhEL8bcrsl13Zacjm19gJZOu
	sHUSEjBjVGTsaLTcO5tXWOhuHOLGjNSJRET8RrYY9GS0gSjtbTfl8/vY5xuBDmksA6IeTRoIlgf
	Iyj7WdsoKc7T76grLuo81WWQY7nipwBjP7q2QFGgTBa/wUcswmdQ2dHJJhhmCbxmL2gHtg1aSul
	zyc0Z+GPPdLFaZ25qC3qXatfsApQuv5PEJZIdLUmbvOcpR08cEKHIop93rgVfYMSMPSWsHaKLLQ
	pxZO1mUntIs9pgrK1ZNGk8Bo6EF8ttnJ/5IuQF7soGSTr9LdZSx6a0SvGGS6vUUZ2dRcfFz4r2u
	/EFuFkYCaDY1bZu54Y68jgtVQBJ2OE0gh+MbYQJmGJqQVj/WpLbOqkXNwK7iLVFRkA==
X-Received: by 2002:a05:7023:e4d:10b0:1b5:87bb:e4c3 with SMTP id a92af1059eb24-1b5d70c08efmr6896743c88.9.1796551495707;
        Sun, 06 Dec 2026 02:04:55 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm24295789c88.13.2026.12.06.02.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:04:55 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Tao Cui <cui.tao@linux.dev>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] io_uring: charge request async data to memcg
Date: Sun,  6 Dec 2026 10:04:48 +0000
Message-ID: <20261206100449.2060856-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
References: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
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

The io_kiocb of a request is charged to memcg, but its async data is
usually allocated with plain GFP_KERNEL. A request that waits, such as a
read on an empty pipe, holds its async data until it completes. 50000
such reads took 29MiB of unreclaimable slab, of which 13MiB was charged.

Use GFP_KERNEL_ACCOUNT, as commit 6e0d71c288fd ("io_uring/futex: use
GFP_KERNEL_ACCOUNT for futex data allocation") did for futexv. Both
async data allocations could already sleep, so at memory.max the charge
reclaims like any other.

Found, fixed and tested by Claude Code, I handled the review process.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 io_uring/io_uring.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index ef30ddf4cbf7..d5a9534a4bb0 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -343,7 +343,7 @@ static inline bool
 io_uring_alloc_cached_async_data(struct io_alloc_cache *cache,
 				 struct io_kiocb *req)
 {
-	if (!io_cache_alloc(cache, GFP_KERNEL, &req->async_data))
+	if (!io_cache_alloc(cache, GFP_KERNEL_ACCOUNT, &req->async_data))
 		return false;
 
 	io_req_set_flags(req, REQ_F_ASYNC_DATA);
@@ -355,7 +355,7 @@ static inline void *io_uring_alloc_async_data(struct io_kiocb *req)
 	const struct io_issue_def *def = &io_issue_defs[req->opcode];
 
 	WARN_ON_ONCE(!def->async_size);
-	req->async_data = kmalloc(def->async_size, GFP_KERNEL);
+	req->async_data = kmalloc(def->async_size, GFP_KERNEL_ACCOUNT);
 	if (req->async_data)
 		io_req_set_flags(req, REQ_F_ASYNC_DATA);
 	return req->async_data;
-- 
2.53.0

