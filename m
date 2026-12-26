Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254994;
	b=js79S8zzbQZIKiExVmdlNbHKabnoBWSweOgBXHGiH7UP8iwNF60i9fKhwj7NStEOZTQ4
	 rKPpwyYT9uYc+AGTsCJU3T2zKmNtZIavdMhDK7nGL+fh8elt5hkTQVh29DeWgzXS1i/BU
	 HMBOmUBDBjKOJjcJZOAb7KXWH5AcXv4ijvcKqdyUtt9pWan7cvK8y1zfn9qi7rNFpRYYU
	 pb+KYF4gtkzFtpYLU/00frnFkOQeSsuoNV/xYgPkayR8w6X+5UQf+xheaFj9ANgvg3rv8
	 b9d+MkcoppQTxrHufSDB/ir5NVkQniXRmyNfTrpLPEH3RxVJqXoSatYnTHnyTuSkpAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b79dRdeec5SPmLfBFpqT0qVz5bhZBWCbW3CCVtBIVrU=;
	b=kniCGRRBqcjHsz8tHqIb5PEXoAcvSnNKWcail2qqVKaNkCBtBBpvTX/znNawR+83a/I1
	 WArRbGkOpfbUQMFid7QEB3WkTdtnUVpTszi5eoJ/Cb2FVoLBpa6ux9gvxQhSMi7IXI3YH
	 ebMvp5j9RPiApH+jCWBPej29ms/4bp829UWQ81huKlXoB0mrS+N8SRhjKBuA5I4bdXHUj
	 0krWeRQ5/15FxT9CF5jC62Fcbl0Lpy+eC8pNuXrICL/iIKjIhk0ZRaaj1+ct2zvyMdd4x
	 exg3aXNLW2B2WYIZMKMXHpVfgPwgusyZZOIAbYzrsEyk3+wiYM66q2DU5KOy9h+yUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zhfUgEsn;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3064C606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3064C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zhfUgEsn
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866a9a463b2so1357249a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254993; x=1798859793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b79dRdeec5SPmLfBFpqT0qVz5bhZBWCbW3CCVtBIVrU=;
        b=zhfUgEsnysYBNnCplE6Y3aM75OZyw6iDjOdbrDdFKo2MLcjPzIVUQVbvuA1WgHBScX
         xFKc+Ml0EfHUwlwc7GKu0v4mg4E7ThlGsvAnMRAwS+i1Ck6iNafr0oNZfETGk2SQMe3H
         H/ixAza7s4ZadljwZs1sKgAlYfKvde+yJVbQy0OqT8fXPmvzds0eN54qpQP24KAje1hm
         Gxdl5qlmwG/qPaLRX5SPkguD1snTs57IWD6gEuQd1QcTwvlouHG5ErzDZ6iS97bTLX3w
         HnkkOouL5sPb5X6OUZJIOnFf/oIqBLVu1jyhEwAkem86KLkNcB9ya8EWtonbgenwePE/
         921w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254993; x=1798859793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b79dRdeec5SPmLfBFpqT0qVz5bhZBWCbW3CCVtBIVrU=;
        b=JxgjfoDfRBhHiW9Ezt/o4Rbt6Pl/RyZ7W6APUeawi4JAzqTNmZf6pASBZnG4y3fZn4
         +0XgEO58c6RLEPl6fvkQBQlLLf9uRH6EXzAFAY0hmosa6J5/voYKx9XogkuXiDoPbWuD
         U5CSKxRlNPW6oACmrKB+OzYuonu+PPz+T4/hmmnssj2YnwPFooxuny2HJJKptJgPbEkh
         ZcU8ENLFPyve54WwZvj7HDY0jtcHxDSDey91CmM7SCSbUl03D94qZ25BTqNKEA8nrLkJ
         f4KIaO+Wb60C1V5HxTTHPiC5IhF0U/KVV8IBgEgSSfT3s9f6wLvX8ZYl6yg1DAwXKusm
         YVFA==
X-Gm-Message-State: AB4q+uEKP6VGL5JZnW+iGsOX4ynrXnaARqxjGNpBef/iF8TCdkHp0AHc
	nD1AQs7/AY1Rwr5J596OPPWt7CuAk6gcpIuoaBX3T7sylpfuJ4f62LNTKSLow4cE+tE=
X-Gm-Gg: AZFdTZe67Kw74jEh1+fYJwHWnq2Dufum/rKgBBP7L3dLiGz9AFcErb8j8ENsPzG4/H8
	jNkdm4XHtkLZwHDscZB1/5/FiHS4s9P7aThYHysnsTExwmNjyTNiPxSlEcBIegfFOShbs8yXcfo
	/jFfQ5RSo/SxgdA7AZkkDs0+I1WqUVg7FaF7A7Vy+VGuE3l/4+haHWiox4x7kHAaQVibFE8z9J7
	oofvtLAyaZVGgEpoDuxLEUtFWaZd/LvClTRsOOcJkUwGkh7tWpOJ3yhXwDgS+un7FRnlA1JnRiV
	05Hd2dQlckq3wouthc+wz2mOakbQd+SmD6Kj6FXD7SR5YdKmWqBBIw9NpyQDA8+LxLWWNJ5KLhx
	wF6CgQAEHIhpW6PQ0X19KW7JnIj8it35jdZMRsu2XUah595w41z0xWiS1JPGTwaSucx33Q3pTsy
	mI6PZ4tGw9x72eFPrD3BoX6iC5XMSmyMP9Xh9m2HjUMbHGRPPUrHZJoYI0L8fbsxVCY6IKO+XJx
	x6BIGYsE3a8cZeqFtUzJ2pn7Ge6uAfhg9s+XZ8Pl98O6k8oSUSZw+yWtwkwtSyF+951IMz9uqks
	Y4aktHPXkOBEfjNEo1roFw3dYRYHgyrg5XOavfGG7GnEWB1qmFk6aj3B1Mnu7/ZCKjCeUWcLdHS
	Tv7y+tPGFOI9TjP4rGUg5dBPU+uzC41ylkH8B77nwYg12lHYuFfcNiHk1uQ==
X-Received: by 2002:a05:6830:2302:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86684008460mr11904375a34.13.1798254993210;
        Fri, 25 Dec 2026 19:16:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 12/13] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:16:08 +0000
Message-ID: <20261226031609.3146085-13-axboe@kernel.dk>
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
index b14dda95aa9b..66dcc0aa4c14 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -544,7 +544,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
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

