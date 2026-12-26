Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256590;
	b=Ky4PppF3HY6PrVsRd8ksK532dds5hbzGdAEoMa+TihbpSJ2K0KPIFH6Fu+N5BhFvoljD
	 RQ7iM0EZ+Y3LRQJed2WvVMP0ggoTnJOAU/QE/rHUZUGhTpMs+aJQrxdqH9z0BdsXVjGke
	 teNVpI5z538Vt4wzci5Q0fsJRiidTYkCfPmfGH5Vn6BylFDwKqcADFn3lu0S7nu0vpT7P
	 qtiaN2K1hJPLogW/fhoh9v1DlztQaM1ZvMqQdrTem5TYcmzrGZ7nB5dFcvYlUY6EWdwPR
	 MvpRSOyfH3nAWuarvEbYjc8SrKJ960x+VlkoAkI0bz1ZNS0NYong/xqbBl+W/tN0bTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vyAnwvg7lh0c6P9d4YWvCRmPSzpmlzjtQSxr8CP4cSY=;
	b=mUaAOJi3x1UfKvViUncz8DJuLQVBig65hA0ExenP/+oJcwRVDe4ofR2GvW6N0o0scSJ9
	 /tOG+iXs+MhHNR2zj/LhpP1cDrDbX35qg3BaTxEvjcl4RKYpEuCxlj/ovfzC8mLuZB/AJ
	 YjX22te1cOvy9H2nAHfg6Zi9/usQGOumokYcKO6pJj2pKhCJBlghOxa0hTzwRlOryfFCE
	 hRT3iUWVaoiJaFB8UZC5P2rq04UQvn5MFv3L9MrxNR+e2eCEj1fJ5fWGEtZaw27puPTt+
	 b3HXvIBv2o4rIffLNWztJBCqf6HBqO4b0FgR5T//SO85ZJApZP+EAWTzXTK6cbpSdbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hZgliKTC;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE870606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE870606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hZgliKTC
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86652a70a63so2621549a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256589; x=1798861389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyAnwvg7lh0c6P9d4YWvCRmPSzpmlzjtQSxr8CP4cSY=;
        b=hZgliKTCVsRcGNeCalzDhwToVo5IxkOJA2U6Inxu6uygINSqrZ+PCEpJgGLFRB9djg
         0rWzt4/Ht/nqYOJASvPYgBvCTgu1iCbgTzqoRMMZqSD7MbRcjVGTL1NbFCGG/0XW9IE9
         3omO6io4V90LfOotqw4XpAGAjFMLb1jj0JeMKoxgTsr9Hfzf+TUk28RKLFEXDy852BHp
         EN80wnuF6kQbMIJsDqDz5gDcH1ikLLgpwwA4Rkdy777IANKgW7oX0YmUCbDJqx7McSG5
         9VwSOclP/woO1Kf2fTaDbYFdVV0dOhnkoEHIHHH0ikekhEtzzj+34RvBHjMvd9/BWLvI
         Xcdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256589; x=1798861389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vyAnwvg7lh0c6P9d4YWvCRmPSzpmlzjtQSxr8CP4cSY=;
        b=dz3jngqa2oziHWcd/P7ECCG2QHzzZcitKNXk6iK+03odtCaFHk+KbvNv6XxWlGUHQX
         IGrnQBx/u3e4VziMPeNd9TtpTr1/VIVkU+z1aQyT9W7yIRkmcHENgdnoQ12uiZ/3bHAN
         hrp000tR7hzm4l0rz9v4h3pNdXib68VmVutUHRa8IZdnCu614xNkZ4N5Vzki9aOvBzmh
         43vWBVrSr8bbmylgG9xFlkuXdz5Z0QES+8CHe0x0uxfHNlVpMTwDvkJF2dYsgG1DCXw7
         IS1TyHp6iNmRmAGqFo179RmSzoQL5tVoBD7W50APy6hLxLiEyiVfZoMuCVORO8XIewUh
         8hVA==
X-Gm-Message-State: AB4q+uHzA0KHOK2u33uehjg+pVN8gInBLpov4utmloDCLaREKrYnvRj2
	NKEWXqFpEhfI/iiHoHXJYLJtbjIVwW7ny9xYRU2WbroLIEX+1O7Q4ARiJCAGgvvy2d5yk4Fk7uO
	I+sHiZlg=
X-Gm-Gg: AZFdTZdquNO1dYEh3GB4PWJpd44EnEzulUu89J/NPbZeS+ldx3yDON1D3MvROk8UkFU
	lAwazv0UP5+8COpLYUfhcF7Ay+caEkcYg0XnowuImHQooUTnqOHNFU3hGx6BWmMLmhiK1TS5zf8
	rFgZdM4N4TukXRYBwh7so3dL+7tPWTWfhMJIcYzEDB5phTK6AXRn7FKav8jSQ77y6aqNsZ7otIm
	w9SjGvPOCQKn9xeDL0LBdDk58fPoauDcHs47DnUiY7NAsmH1GxB+JVQQ9WoXAK5dCjgjg6GwW6R
	DvQnYFXDa9vey9a6INWAZB4rc9u3ZgWfsRt7RbgGEsymSHU0VHaoyoA3PTqi4GoBhthcXIOAtXd
	MKvKuInOW/wfclucFCDQqYuqNMlHE7aZxE1ASOzQaENuSYiiN63Ds2gPVdcreNvaZQIpAC+aW1C
	ZEHkVAyDkRQc2YBdgFStVXhir3pX5ZhFYJX8Nyc3UVUNHsKhHRx8415aDWzcaOfhj0eMppuJH1c
	NFTpSyZVk1W07Gt/cwr/zKfnm39j97/PZMCQ6/C72FsYGv8pBYkdLqifeF1KiZz9wVgvGAbLhMI
	N4Oja7JQjvlVhYVG7UZDNuNMNa8/Qrpq7jSRzi+aFPcyYnd/7UqJGR/zwNUSYiesKY0c9JQuDui
	KIr2sdcVzvyKaJUaa/yUStMR/tjOoVJeyp82/L9rXZNHj3cQRCpfkPKURuw==
X-Received: by 2002:a05:6830:2684:b0:866:5bcf:257b with SMTP id 46e09a7af769-8668403a294mr11102042a34.21.1798256588813;
        Fri, 25 Dec 2026 19:43:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 18/24] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Date: Sat, 26 Dec 2026 03:42:25 +0000
Message-ID: <20261226034232.3326424-19-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ebb178754d2d0c7dedf06571fd9c1d54f7b43c4d upstream.

When a read or write is reissued, io_free_batch_req() clears
REQ_F_REISSUE and queues the request to io-wq, but leaves
REQ_F_FORCE_ASYNC set. For a request submitted with IOSQE_ASYNC on a
file that implements ->poll(), io_wq_submit_work() then issues it with
IO_URING_F_NONBLOCK again, so the retry that should be blocking is
another nonblocking attempt with IOCB_NOWAIT set. io_rw_should_reissue()
allows a reissue after a nonblocking attempt, so such a request is
still reissued forever when its completion keeps returning -EAGAIN or
-EOPNOTSUPP.

REQ_F_REISSUE means the nonblocking attempt has been made and the
request should now be issued from blocking context. Clear
REQ_F_FORCE_ASYNC together with it, so that io-wq issues the retry
blocking. The request is already being queued to io-wq at this point;
the only other effect is that the retry no longer sets
IO_WQ_WORK_CONCURRENT.

FUSE regular files implement ->poll(). With a FUSE server that has
FUSE_ASYNC_DIO and FOPEN_DIRECT_IO and answers every READ with
-EOPNOTSUPP or -EAGAIN, an IORING_OP_READ with IOSQE_ASYNC is still
reissued until the server stops failing with the previous patch alone.
With both patches it fails after two attempts.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-3-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.4 has no io_free_batch_req() or io_req_clear_flags(), clear
the flag in io_free_batch_list() with a plain mask instead]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e5e870e513ba..e14b69e09d65 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1191,7 +1191,7 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 			if (req->flags & REQ_F_REISSUE) {
 				node = req->comp_list.next;
-				req->flags &= ~REQ_F_REISSUE;
+				req->flags &= ~(REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 				io_queue_iowq(req);
 				continue;
 			}
-- 
2.55.0

