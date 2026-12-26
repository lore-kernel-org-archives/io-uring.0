Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256597;
	b=RL5rSPi70kzlGaiYCspk+eZu6XsyNbOq/Wv65VUp1vgJcQsiH1xlZj7e+a2dHEOrX8+9
	 JhGlhur2oTFze8DuviJyzrHDddOvV+RcgCbwRTJV9EFua4swvb2yLOG00kombS2qcvtFG
	 7ekXpX3jZYgPYvpxmipxi9q2II8pMUXutsfiF759VegbDgX73rdPB28ModMugG1SWngN6
	 1rDmK8080X5ZOoLkIVR6GOiXLZznsWMlLnxHIfngYUg9T6AhzWndA2np3gNExzePknX79
	 8ozyAz0SjqJ97pUPN4CN7H5sAbyaNHyPQgvbdD47OGcL7ZQRXJJlfVNjotqYb9tEd+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uq1MXK4EDYgpHelWsMo+zd5r005Ww5eG5HAvx3ocZxQ=;
	b=LGpcgGQEgCQb2tPvgUmyHbGYGNGmp0hvb/yQzUlct/JkyIGb5Jn/6iW4xACiYmassQI0
	 FE/HneTx2MoymNRyxKjc8qtjS0/W3DVFGAg1CgPanHnvKZihUjaRKDt5d1xFUwYhN4hso
	 rItBEtWZiBGrhOrbIGSABdIfVvc0cFsZAcfNXMApAxhvmLLjRRHWOmdupB4w7n8Wb1juH
	 ragu7bZtKafdi7e1m7qzSTMoTZQmtNr84/nGSzE1ypvKSEKIxmbPzF/EaI+6JdgxxNMOv
	 9emjI8P27vGXwoPwXi6Uohgsy2e/7yI4jfoopaEK7Rt/PvYTA/JR4uJWsyleh5g/Ghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=X5dW0i8f;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0649606A322
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0649606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=X5dW0i8f
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-865799869e1so2676134a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256596; x=1798861396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uq1MXK4EDYgpHelWsMo+zd5r005Ww5eG5HAvx3ocZxQ=;
        b=X5dW0i8fb2AoTCaRWIiIK+IgKwd9OVhf4N+PYA6gQswixai4p+FLRGbxSuPN7R3Boi
         f3dE+6lWKR1vVc/gZqhrtbz9tHUV/uNc3o2zL9xYh7+ijFahdJURoCWdl616ZkzL0AYS
         MdRkWQCQD37jgozuvHy675i8w3ZxpoeMKMyi7qL3BCDLp3ZB/riZMKQpcrtu3tx+GDSn
         RaW6zUbIrVCusWg44wWcZykvPbMfrTsZQlM1ixRtqRQarnXMFwNM9DLOR5qAX55n6r9E
         qG0kmBCJQyGYIB/h1NK+3MCZKI7HeN4DgnCdjWd50fJxlZ35nyDfgz1SlvwzEULdr10Z
         FmNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256596; x=1798861396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uq1MXK4EDYgpHelWsMo+zd5r005Ww5eG5HAvx3ocZxQ=;
        b=vVh0C3mFw/N/fmRLXKyTgYElsM2MO0jI6KwL0c346w+caIVXDx3mSuUUIPr/8HT9Rh
         8Xqd+tfRf9lQvbRkBBggqL//WuhgCpqFH8s+JByjB4nxao9csG4Gyf43UdW8bSPRVptV
         Non0GPs+An8u70WUbimvqt8yuIYxjR70P5TMgjILBCL+huLqqzM7hR0nu1ZUbGrXApyq
         8eo7O7QrHDGhHI/MU0MzlGoWXVWz0Yp6DWKCpSFigU4xQ26uJ2opehE/+34PTi3eAy23
         uT4stx7jbW55sMQQZqOpLtKf+waygHoJZzdNJvTgDY6mu7wn5+zKWYpprDL6Gh888gcg
         3ucA==
X-Gm-Message-State: AB4q+uEFBTF5tDa3a5rDocSt+xhkUTn2WTn3LzXje3RKlb5ofFzhFyo8
	YxnXOo5kRnUXxJ7fPEZSNZIGPKRBNDBmNtpSW91OcGytg2Ln7ZBmEPvwErfxIbokpdE=
X-Gm-Gg: AZFdTZcMxOxhznPoQwJLWz3/H+Bj4msjZRf9rDz2P8+5viYu5Ci0I1ScNk/gpP7vtqE
	IxMDqQ8LdW87aSIGyJOEGJm4LU7zMvw9Hwty4Ht4THyLuABXFcAojsS6JDE/D7n8Mmo1OGLpTHY
	dVLOBwcRZpLdKvTy8LBc44u5FMXW+OuKilHnxBdogScwRn7pQWN0pGZH0dBk5quFgP757q4pM8G
	9sRZA9MYI/zGsbrJPtqIi5mVgAclhwVeZtU7h8LqBm1z/3JbeBxbOosxX5ArCne5G2IBmVwtMqs
	Fn+qMqgUiPV1O4QJcmzFqwdbNvzU6YAToujMZ/8kcGVWFpIfTVKrPPMovMWHySCyEtlkVZJwq85
	qAwn6Cs7pbQvlmggj8l8oMj3zCvkz8Yiy9DCw4ZzggFchR5gMrYTYtxzmrRelwPgZ1pW6AvafHu
	sujdFARe5EtlzNwaOhS6FXoxHC/Ce836jwShabrI3McsChfVcCq0Y8iz4Wocl2qp5Idhj+PlmBt
	WpGYRUbmn0jRDbO6PINk4JWfzYcsJhFH2cJp6iJ3zAu8mVx5bDSDqhU5rEhXg+yYbV9sj2vXtRH
	ZlZ1vHWjUxl/+UCXgcNAkV2TFgfo3zAj9DbI1WbAswBwFUZkbyQBYwxkMg/ykMETt2gZ8bQkzOJ
	Lo6uR5cl+DUHo+rxbcxILSJVK/S86iVkdotG58fVeO22xI/6CoSljaJHLqmL+Ts3nBvjayuy5Os
	SIsf0=
X-Received: by 2002:a05:6820:a289:10b0:731:aea7:5901 with SMTP id 006d021491bc7-73ac667b9c1mr7518072eaf.61.1798256595788;
        Fri, 25 Dec 2026 19:43:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 22/24] io_uring/cancel: don't miss the last completion
Date: Sat, 26 Dec 2026 03:42:29 +0000
Message-ID: <20261226034232.3326424-23-axboe@kernel.dk>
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

From: Josef Bacik <josef@bacik.io>

Commit 07b2d8a0ea75b0a99c0d27d978af25d0a18190a7 upstream.

If threads that share an IOPOLL ring exit with I/O running, one of them can
hang forever.

An exiting thread checks if it has any requests left, reads how many are in
flight, and then sleeps until that number changes.  With IOPOLL another
thread can complete its requests.  If that completes the last one right
between the check and the read, the number is already the final one.  It
never changes again, so nobody wakes the thread up.

Fix by reading the number before the check.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Josef Bacik <josef@bacik.io>
Link: https://patch.msgid.link/20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e96facaae369..3fa60e3be3e4 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -683,12 +683,11 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 		unsigned int state;
 
 		io_uring_drop_tctx_refs(current);
+		/* read completions before checking for them, and cancelations */
+		inflight = tctx_inflight(tctx, false);
 		if (io_tctx_cancel_done(tctx, cancel_all, group_exit))
 			break;
 
-		/* read completions before cancelations */
-		inflight = tctx_inflight(tctx, false);
-
 		if (!sqd) {
 			xa_for_each(&tctx->xa, index, node) {
 				/* sqpoll task will cancel all its requests */
-- 
2.55.0

