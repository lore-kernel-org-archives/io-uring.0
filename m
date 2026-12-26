Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254956;
	b=1kHXmXl5CC7Vba4ibmCz+T0i5DdvnBDdlP0Ct/4mqpDVepkoljFpnQuOq3rBjlfLJ6zZ
	 QLcvRPei8DFemT9jLu2dcoLzsuIzP/TBtEqA3BIXFSlvdyTkpT+r1fsV7MG7eAuSr4zNt
	 cMDMERGvlhAGJdWobWt9QhOoQlHuYBuRonNgYNGWdI6JfMj9geZblBh/PI1dgmF9AXfO+
	 rnK6xRsVRkw5WQAJBQynNvWLal7qWelZJ7YlYd8g+zhWEYTrRClEhAvcNV9IEJuKp7mXc
	 zoLooTp03tl09BGn57eEXwZ9eu3ITum5ABqUrxFRDm11olV+iYmbpFBI5m3X7N3Rq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u0jsoR2av6RhmGKwXzBH2yc7qKKdTdILPhcvGC0BNiI=;
	b=rZLjB+a/nWfrUutRUAUt04UpsMDcG3iEPIgNxsb/gjJbce+9f4OMuGF4544AFV39vM16
	 daZAlZQoYzZLJ4M62egsTxqfDiazNhYXHOElDwlV2n/VGget1UGWwglLZ4VwMon1YAgQm
	 92B0P2J6fsZ2RZACg3Gm76t/ETIsM3oPgZT6A2HcN2cyPXZSAXDwWBQuTJNJ/o2mjBRsN
	 qq4NIQMTgCGYK2bQk/2k4n7ed6rvO+iL8wQGYCxw/9exPHuqlvmYQvx5sieeWoLQC3M5d
	 +FKukEvugU5MHgnMCj0YARoII7alIiOLxbtW9VLG861mJO3RR5uv6AJfdfLxuie8emA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tljy3RR4;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37DF606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Tljy3RR4
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-716b58a4365so2084524eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254955; x=1798859755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u0jsoR2av6RhmGKwXzBH2yc7qKKdTdILPhcvGC0BNiI=;
        b=Tljy3RR4h/wxwl4+bkIvTlKcBlxcpwss+gpQg4NRIvSw0rU1/3gRd9KSMgP5fwGo3/
         Z7L6qUBqnQl4BVwCP3uS1QvDTcB33xY5ZK+9+sTL4viWOZVFX+zTbICvo1t3LJeQAWEY
         O/GKS8SHorp+Kqcaz4e5CIDyCTvJNAJRViGBvugZmRy0dK0YayZjFlwwvZvBi+F+oFYx
         53/QOXX0B+FVJV3J7idISVoitKw/F+v0+5pTWoG13oZ+h93WFZScupkG2tbHtBt+bPpZ
         g3qlO1ebNd+HJ8qk9ga3a1sHCpvBRRF7zh8tBtQ7IAfwjX2TynrCU5dMadn9ke27UlqT
         WvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254955; x=1798859755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u0jsoR2av6RhmGKwXzBH2yc7qKKdTdILPhcvGC0BNiI=;
        b=gOvHf776L79ctitxggi2su7KJwBACqdnYe50pOat9ntgWKC93Pk9+jbYCxZUPW0tj4
         +DyoxKaXRrAte/nyIEcV8Yse2AU3zdo4VrW/j/JRa/pumoSuhXcsJEuzU9KLqImt0E8f
         u1/qmI3hu+9bIl1VzHSgzMTS0jnVE8p9ds/8Hqsyz7VpNTiCEBlluTaHihXsuaLt147m
         0W5N23j8Psizegy35OOf3DOM2jJ68n6c2uR3gQDDllE70wxLrDCHpWGmgPmU+CHP9R01
         EHigdSsNRMNpGcTR0FMQ5aUaxNU735bj54yRTFxn4SN18aOGl0AezoN8LXJDZUoC2qVE
         Zb7A==
X-Gm-Message-State: AB4q+uG3+EX7FQIDfQ7uKLChN2vSf3A6LPNx2Wq9ZWSl6McL5uTaps10
	9phJzDbozqreD3i6d0ZS/LVPVH5+yVvWMKyNvC7dEa7Nqe1LBRaMwPE2Chy3NuWB8M4XhXjeuyU
	y2R6MEIM=
X-Gm-Gg: AZFdTZfdBzJVnU7MxGmXRM+98ItFZBXGxSoGEms521RVk+EV28FbMk04HWXz7iqS95Z
	hhjSCBwnZJwU8yLp89lUzrAkUew4qNpgYgPdHl38P/Jcf7VbpwVIFWDXuoegiz4pVy63nM1Iz4A
	SzdCaWkvM2Gpyf1bjEapega6azuNWJ4Lj0JW9eTWT+KdcGCUHj0QPoFwdb75gmT76OngkJpFXdH
	YOJK52s69RYO3HLDQ4OeXhd/9TkzZYUEQMg4fTiMLaHwGp2+fGoLGtkhVvGnyMeQfMkg5m61Yur
	0K2qyTDKYPFHgzliTPgZx3040Orq14g/tCb69ZHJmve1GHS+qwMM/1z4CY3Eu+31vmek/Arc51X
	BwmPhiqeqRuDD1Q7EXvSOgwp+aDAL2gd6u0LtKnCmO8/50Z/FeY6BMGGMUzFHTF7eA73g5+oXRC
	w9+/amDACQC5E1rxFb+zILkbhjxmIsaD31ka4ZPXOZsQkiD+/cKFWi6X24WPm8CudrrE//G3M/o
	GUQs3mbeygu11v//jKV9DmKEZsmlCoKxOKP/tQ2nKt/E5LJkMMIAUNpEVVoxorv/wBNkxvKDzkJ
	oWqtt/Cl5tELU5VR5IpFcLHJq3nddjUpreSuJq2A7DRtY8E03NkwCJo+nHpuPaSVGqhTskcIjgR
	OPC1zg1yJu7e53yfPJJr+FHTZc4z3gEMuIi6hXEznG+f+TONdBzlrXuZFUg==
X-Received: by 2002:a05:6820:c3d7:b0:729:8591:fc77 with SMTP id 006d021491bc7-73ac76d88d6mr6922845eaf.61.1798254954776;
        Fri, 25 Dec 2026 19:15:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 13/17] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Date: Sat, 26 Dec 2026 03:15:15 +0000
Message-ID: <20261226031519.3145372-14-axboe@kernel.dk>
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
[axboe: 6.18 has no io_free_batch_req() or io_req_clear_flags(), clear
the flag where io_free_batch_list() clears REQ_F_REISSUE]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 679b244f50c2..7dbda11e61f3 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1639,7 +1639,7 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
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

