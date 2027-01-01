Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833837;
	b=Purnt9BWMP63TJMAr7MVeBFxrHnEXgvhwxv0jUWqDuowg2rpnlhWsMZQ400epXOYzGfh
	 uQrQZhhhb4bMc7ciAw1BJFVyyfEPqY29Z8q8iYkweN+ol1cme1IynIKRJ47o1LLmpEqi/
	 BXEpAn6tXLEp96kLn5u0WEeUfDqz4Z0jOgaZO58v9BJXIkAUwo02t+/g5ZqFxDlGxngxz
	 mP4/dBI+J30gz4J9lLIVU1ME6UUUq+sOHYUs+iIEgOaNxplRFEuV+SSr5mynmxQVKz93y
	 9ZxTvRA0Cq4dAhpLcf1VSiVk6pZRyI4zqkv/tbit/Zrr5wBxz0ytpF+jKzU3V64W5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DGD9GoWBunOUss3LROvJPrIE9R3EXFr8pXkZxco+ClE=;
	b=FeNJf5/03RDgi+h6xLyN8kCqhY0zS1mwakFyxE1L4MiJSz41Njjx0y7y7/cPRYegc5qd
	 5JKysLLwxT5iLtWiDQpniAMLzjK5DYVyP2W6Y2aWyZXYFN8FQI7mHaKLQf55C3h8WHmU2
	 zevF4aNq3dt/n5or81u58e5doGrQp/T3lNdvQ4TnuIuhJU+u4Ow8AFiYovh7K4aDaMh9C
	 Bee2pVMMzXjGhitot9SywpnNGIqma9ylQIb9WwHlCBmF3PF6QwK35WINcWTINivPzQlig
	 JR6EVpDF9hhrpEohZiGbclq6mulQIgUizaOyQlsrjob/qBSfsyndIZVuqimAsKSMGnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ghRaqkhb;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1DC606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ghRaqkhb
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-5135e1fcd25so6601300fac.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833836; x=1799438636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGD9GoWBunOUss3LROvJPrIE9R3EXFr8pXkZxco+ClE=;
        b=ghRaqkhbNyN+FhrQzWLvV6YAOflfCGrttrWRgCKph3NP/BivoX7zTKi659vyktGM8B
         47nyY8/GGO/1/MxgmaH2xJYFg/mqwGxfpU/JEInh1PLqL0TARWGD27svzB9drdnDrTB+
         FXISe/2qzqDK/hMuFK/GzRfkct0I00GjjbK6q1Wee3V92iThvDTksi5FY885KSOnDDAs
         ojQnekROmh2SnfI3to+yh/aJqOhHGjnH4HpmzwSUrOhQ1szJz4j3/M+bqNPKj/E8q+70
         mx7z1hG5B3NUIuhcL0k0QzOTz3Cpi9xTPjjvcHJcCHULj6Tt8/kVMx4/FX2R544rHxYF
         t8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833836; x=1799438636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGD9GoWBunOUss3LROvJPrIE9R3EXFr8pXkZxco+ClE=;
        b=0uPG19C4yxqEIWb39TsJyXlCuawn+epTuMsedFGvak+AYiNkn+C8zPJt6vWLPhpem9
         hcea0PAJ2iAxk22+Ie8ZLomR1pGACBE8qcYlmwHypoIbsRgPzKK6422oMXLVsGBqpZiB
         JZeXB9dwvvx5ztY19eRPlHpiDIc3KiIaNYy4bzXE6yb4LQGcgYBU/C41Ycg/q2ItHLFk
         ixdQjd+mikb3V1x8z7XSajX+A8gTL/eT4ONgDWRMcuyWBJ13W4ytwBuNFWF1v2/AJKfm
         +s6Gm5voIFl4Gki8n5skK0vexi49ZQDtKaMVvILnvNWmnVKRraQzio9ZE4/ZXXVfxOrb
         NmhA==
X-Gm-Message-State: AB4q+uEHBjSH64XJ5uj69XycWKgBRqO5rVifb7rzDpv9NDsfHJEMCuXR
	5gDceQ5iD61IOBOt+ZG6hA+phxkoULDtOSPz4MuA3zwX278anuyWrt0muT6u+xCszbA=
X-Gm-Gg: AZFdTZckEpbwEBEf2qzqzZjRRHfCUyHAMp2YhLlmMuSjJjVU2FSaQvnrXZXp8Ky4zEJ
	16KYRAxrfjONbcEPtby0PisJ43XwYotGsipjB2AgEe9BIF3HL6LTqzpdwocgTFp0xsJdgIiviOx
	jOc5h/vBzO075qbV050CsMfMT2NzqnCB9yZWlg7XILBqyAP2n6PvAPF1tURBQQuhrm1JMr6cP5L
	oZKbCSFEsRYh1qd0wAJO12VGbwOpCJpCxNJi2b97nUFagNe+wa6AVIhNnwETTZEkbtmh21cBA8I
	uzCS9UHjOoJg8DikYs/weleQE0w7pQfKWacAeNZHbkV8ODKxkXPUtjA4p9BCNK6ORUZ3iRjfF+w
	gk192oIve0zzBu3NSH+NmjWz1y+La6ahyYoYV6SA/RKzhVAac8wOurQ+naVmt3YJLxOB1cMdJkP
	FkKlupwsoeT4e0ALtE18GFjmhoBOQNe6kcEjob9+Bzg404BW20GE2iVOC8mRJuRuFUvzxkdX/Tj
	qxjkhHjCsp7dw5t7AirF/cgwWgYosX+1O6kMGNFVDWY2hWZTrt5i5+qCaU1mMnSauaVp8mLf/mS
	sMXDMsbIi3VAVbT6ZWhWgyhENkzfnc77Gu9kgnu6ba+yiZjaqDiGs/ttzWQtzJe830+vSdosf3M
	LCzEcFc1kRYH3OdAx4AaIzkpg4WsoLXVj6y9/fefTtJV60ap0RLpRkKP5Cx6rWyNy8Nlsa1NR/T
	cTq8o=
X-Received: by 2002:a05:6870:e88:b0:4a8:bbb0:bcaf with SMTP id 586e51a60fabf-51a77027af6mr28345689fac.27.1798833835752;
        Fri, 01 Jan 2027 12:03:55 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 06/13] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri,  1 Jan 2027 20:03:33 +0000
Message-ID: <20270101200340.2877106-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244 upstream.

A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
is posted there first. Since commit 4f3c75125533 ("io_uring: check for
room before posting the dummy skip CQE") that is only done if 3 entries
are free, one for the dummy CQE and two for the 32b CQE.

A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
at the second entry, the check fails no matter how much the application
reaps. The CQE goes to the overflow list and is never flushed. As pending
overflows force later CQEs to overflow too, no completion is ever posted
to that ring again.

Cap the number of entries needed at the size of the ring. With 2 entries,
the dummy CQE is posted once the ring is empty, and the 32b CQE follows
from the overflow list after the application has reaped that. Larger rings
are not affected.

Fixes: 4f3c75125533 ("io_uring: check for room before posting the dummy skip CQE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
Link: https://patch.msgid.link/20261225032131.1539912-1-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 96c50b52f7e5..885452c9c695 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -873,8 +873,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
-		/* one for the dummy CQE, two for the 32b CQE itself */
-		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+		/*
+		 * One for the dummy CQE, two for the 32b CQE itself. A ring
+		 * with only two entries never has that many, it has to post
+		 * the dummy CQE first and get to the 32b CQE later.
+		 */
+		if (ctx->cq_entries - io_cqring_queued(ctx) <
+		    min(3U, ctx->cq_entries))
 			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
-- 
2.55.0

