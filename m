Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254963;
	b=xnGaS0WGyreTTy+SR73A9fZEJhmezZw1NfO/o6xFPrVqhNdOkDxQvLR4W3bbG426H5c8
	 Ode6mglaQ4F3ndO87NaGTNnTYdV/IXKTMafxl6P5d+x6woX3dNaSuWNPPfvOAsdv30lso
	 FjXt+jnqIvKQ+krtclW7y/7tormI6OWUXqlmbeAKAJPkedXMLbX9wSFd+nkdpDGBbSQOh
	 E/FDaEQnnoIc/tBPryVRc5f179WTH66rVmn20EBXcjnBmzipdzL7yw3D2tC5EYtFiJQIN
	 0CUY67P4qnq7aNSFtc5LityET+K1PqP5OjrVCiNcEgSzr+cfEXWQN4+/Y2UTqg50MDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QcShl4vo2zFBURMldip0Q4Bom2gS6bvE2rs1SD0goHQ=;
	b=ITS+RSOa3Rqvut+R1Mvbi8jS8ByifPXieLgXKEF/YnS6y59xvCBk9ToCE1hsZhNfiqhE
	 J1upXUBmn5mrGOGTY5Ei/VwpZMiV9blQ/6uWPddEbQhZHCHOXKEVV4JyXwU5JAsFANeZD
	 pW4inzAtBdCpd0nFAjvRbfFGREm8qLEu0AFS81ykOuoqyiCmwRqcqwwncMEYnl3JirEuS
	 HVMfH7y22Vxz7otIEBcWNsbLuO96ExeMTx/Po5A8gzdUUfX/2UxWYD5BDVN7Lw6mxT/Zq
	 u4uqk2nl9eRYPTs0AXpJjrW4QOkKxavlhldd1/76JMgEPj21x/j9g1GPGB+DYEFOaNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OGqaiFuT;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23248606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23248606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OGqaiFuT
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-721abbc688fso1194891eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254962; x=1798859762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QcShl4vo2zFBURMldip0Q4Bom2gS6bvE2rs1SD0goHQ=;
        b=OGqaiFuTi242ToWma5rhP0cXG7o2Nzgu2uJLRn/1zvaq7RJw+ncTvhA/b9gxoGqJBN
         omtS6S8k0YPBTMebbwbXpJa8MugekPUHeZsexIOpOEYyWqUnyYg1CSkTOMRWjw6wph5+
         +mxiAxozr4Be5kBhFyueDTuKplEgiI2exkYdu1Ka08xMgv/IWtHDHdIo5NHwW8Hjdv6c
         heoQuUvIUv7Y2KMtQLTIrdaxgwRCG3uV9pPcEndpsxXKm5sNO7i2P0YkD8V22kAZpRAG
         EogEHcLPCjNGOCIPPPDw4Uhje6VRhrk5qhCC1MtDmOsPqCggtqaGtTk+G3t8opy5laR5
         O/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254962; x=1798859762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QcShl4vo2zFBURMldip0Q4Bom2gS6bvE2rs1SD0goHQ=;
        b=BoYqSZ/dlsiwSnD6KZUD893vU6KYN20nZEEDfcozP7h30ilh7r436PYLvHXb2wyGUI
         jLuan6UtwNkpQKdHZzzqy35+dTxVwbmBOrhLk2KXxnv0G309rTflogpw3grgp7rzzcv6
         uLqO3RmriakHWBxIJcdN0aUYFPdMM89IME5tfyw50SQHGN0RYN8LTKJWVF13BXvkIiOD
         XkPixxhLF4Rg7CMZF09DL+Bg3FOLQxb+mxou0edE5nIFfm3auBQXq+U8YJ/LEBmldeRi
         O+XhfGXnJBgEDuANRVWriUGa7eS6+zW04HSPNBKI+w2aBSf8Fcxw40gmU0kHA39U67TG
         arqg==
X-Gm-Message-State: AB4q+uFNHdas+My45PpL0dafvNw9LnNql3DULvK+YmntPB07GXPmgRhF
	iRrFVQur3hnpnAkAdWviS9i7eov1+VsyHpek/9ZVDwNOMaMbNh+eWQUxxRBhMJpgbgA=
X-Gm-Gg: AZFdTZdE1rVgBHQjLpiO6K9keWDB62OHkil45aHmrRJfBa+fvbZoUzvpGbLgaWGDdM+
	3ogx+8a/7IKBH0bwmC5uqzWSt/E/ioiLgUAYB5mI7V/Ymt0gY4eIIcIOxvThSMboPSmDKJOPXjS
	IpNdeAVl0xkh5GRJg3gWUm86tANJdtbt9mmydFh1AuRDUYYCTv/rKkgpgvEtbwAs/ipoYt56l/E
	EOCGDsglvZbvG/L9B8EnfnC6hyN8Kbonu1a5nhH5s4tk9rrd37djYFN3/1ZIMs1HXBk9xDWvaP7
	oR58kuu9ab4Zf12FXGtTkyqySauJ9vGGX2ep0teVzqEYxt/woIKqO+gktpOiMv/sOkdVr0pU9Vq
	nR4JsaL5SkkntoaXrm8Ow0lsunc0ug7xuBNZbHqygsoN8WCfDFtH8yR2VPU5nMamCK4dgxZaDbt
	Wk6Dp6pScb6JyOaxsyATb3Ry2nOnDipaLDIrpve3PTtWKZ4MgLAyy9uT/DNQuGyBqCWEWrMJBQm
	sb0DL7hF/wYXSv6TWgbV0SM6jDo2Pg9AsOwUy3RTyAn/uFvtsPu6lZaStkYC/Nlvv5DuKvFbsDq
	Mn6uYK8D9OMuYDStODEU3QBd9SjBJwXmNZR+3kYgKglnBj/FYevQHH0cBV+btaidCIquwsJIUzS
	vn2TYVkeGwSWoaP0KgvG2bwHL+/xtSVSUya3xrn5i3LoUUkmBu+5eFpyIvw==
X-Received: by 2002:a05:6820:6ae4:b0:727:4770:d327 with SMTP id 006d021491bc7-73ac6e2f0dfmr10302148eaf.49.1798254962169;
        Fri, 25 Dec 2026 19:16:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 16/17] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:15:18 +0000
Message-ID: <20261226031519.3145372-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 0dfb17f2a8da..8dd38bdf331b 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -542,7 +542,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

