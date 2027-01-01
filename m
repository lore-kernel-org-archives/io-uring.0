Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833908;
	b=LUiEU2g8mcxjXvPZ3nOPGv1FiiHJh2WhNpwdfpieALycIJh1Shx8qv6UXLSyQbUQ/ws8
	 cLytNE6a4JLYeYpfsAGGFlBy35cWSL09znBFKEUCUmRxQVPZ5vW7mtHiNuEj/9owzLjm9
	 mhFpauNLc7bHTmCxXiT4SkUxmy5tvE867Wbdx+bWUjOpvkTrC1pjui/GZiR4aI60KjP9J
	 URg84EFeCDk2b9MxWlZHUUnLVmNqiXULZE63S003VIG+owE01Y54jq++o9HQXOngxc8gQ
	 eH1Lm0UjEi311d9BBhwYigRqoRS/J/PvBPQwRfV6hxTOCCOxtvAOLnFoQTmMqE3ViLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QxYVhkSGVNiTWgY6W+EZq4ihsQj5FtbQlSTsD6aSioc=;
	b=c5SwAb/UQGPFF0acQVZV+gKPvuPqZ7aRMioPWowN3uEs2BD2cnpH6PWePwJbGf1eAUy5
	 CGHC1TcYrLMsTrBo9sRCCOUn3TAx8xAxqlCDgjvRi8T8jPbH4S2G4izA0oCL0RIj5/3qx
	 EVg48SHPhNg3GiNT3VMXTof6UKbExgn4RG9qMJL1NhyK4W7nWMAV2jJm5/Przb5M/lKZu
	 clR4RCbhcZz6t4YEWY20WG6e8AWR5taYsCEJErTbd9XQV6ILyaAqjd3qJyfaEZiFEybvy
	 8mvJ7gNlaLIajZHBMIL9LTAZLpvUUjck2pWC6htSQF7oVS7M00Wsi4aqOrG/6msO8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZHHYrOcu;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C03A606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C03A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZHHYrOcu
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4d7034a99a9so5727948b6e.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833906; x=1799438706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxYVhkSGVNiTWgY6W+EZq4ihsQj5FtbQlSTsD6aSioc=;
        b=ZHHYrOcui/QqXaUmiwk37DdHOeNR0GTU2QpSPoGTnbPndQzVM+qGJxp9SFEESO/W3B
         /khrOJ9HpPrdnZeP4tq37x8PLiIQSCuwcFzM4vSSluZ22w5dIDvZMGKADCT07hXTklHy
         ghAmnXcnMU7Q9kLk+T/i5Dwnf3WQN7gHZyd1twWoREruWG9g9LuLdeTfRztXQ9a1Tcw5
         VR2Xi0hqLJ8Ont0SYAjvitXAeogoaT0Hz7MRDDvwXGmwjancyw0cA7IGBZYrJgY3q7cR
         wNbvaZDkAo5LfGprutN8tq1QMWKP2Ve9yh+TvfhSLIoeSKlvIE68inqJ5h7e2k+FTQqC
         QyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833906; x=1799438706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QxYVhkSGVNiTWgY6W+EZq4ihsQj5FtbQlSTsD6aSioc=;
        b=NWKDn9SXO1Ze5R2LW8ZajdBvFSGaGXB90OBGqojuxCWXZJoAqBuq8Y81naXDD/OjOt
         ku9dhuWlSy0IRvNBK1GxoFI9klM3M7Q5WWBqTqK+IntECsfdtEXgQ4iucgqKpiHhvTWy
         sxzRZMDptrVnsbrLDGewsV9rNZkDYbwmZ4g5nCp2N75oS9DcRpYjT5+q00pb/q0OP4ts
         UMiYEgZA+oZGebt3ffyGSbM+RWyJg7IkOKuGkx/QOLuePOj2kqDVfdujJhJqC9sxe6Cz
         v6Jl88BG2vEsnDWZyeKCl/F23Kg3+KmvAH+OSexX9F18SaWyzozEtZEvJtnL+GTBZOTf
         NEQw==
X-Gm-Message-State: AB4q+uF4a5cg7nTCv2d9LSJjhzyMLH6Yn4zgDtiVNq9Y8xYv8D9uO0Xh
	uL+YIgHONpc3Dy6ofhexxQ5f49TEMZxdEWqRboRokQPUHabG5p5NXWjNe/fU85hz3r0=
X-Gm-Gg: AZFdTZfGcyjXV8NQ7kixTseoh54UsQIozR296ZAh7Gg2bb6io4Id4iIYN7loaaesBye
	MY0wqQ39VY0Fck1KemWAm2ligsMnYODSefVKld6pS658qnU78LTPARGiPX3uvyMZF+LsYt2TncY
	BLpTAiT42JoloMxyRKxL2esX+noB+hZsyfzoTnSOgPbUvmOsk8iafjGYYm5Yje8qm0ZgTnLt/SS
	YX8quiPEVHnRl6iP0UH6hsfd0xlLxtkLJR8Hk6aZGsCbXrX9YPph0Zoto0aziImB9VrnZra44HC
	uh0tcsUwTpcLJ1xDp9d86at7SxP7pNkCUk0Bq4JC7UqpmpMBtK5SeKftk0nVrYqVdYkqiumBloc
	ZAE7Qjmlx7qG0KGNp2N1tC9Cj27qMGGpJuQV31j28mrniuRsbmsjqZqY7Hsmbl9ZV6YZz23J62U
	PdcZ5OVynhMSDrYBtei+hkpCnezxEbx+zEuzsAlbtPPbsQtodTGsTaWUfYan1kKgAV30CO2OOaY
	6lbsuJkVzwFISc/Q4DXC+W4MmbO8yQ3+xAKRm1CJOmuw5sXcRZda2uligVC9Ic+Dr5+a8sxISl3
	rc70R+ig6ekTl7pzgy66sFuPchlZFvxLalWBAcMgahnAw8i1Lw4Q1gLUoMhkPNRcrrqHmNcQ2+N
	rM/25IYBgRM9xTrr7bC0XVrR9gdTqEe1gIGEy/E5Fl+dAGU8qDhhiMPYNWA+6wfKQVAsGut5EMR
	yxC2w=
X-Received: by 2002:a05:6808:1902:b0:4d6:90d3:e189 with SMTP id 5614622812f47-5899d3b462fmr27944568b6e.50.1798833906510;
        Fri, 01 Jan 2027 12:05:06 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 10/21] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri,  1 Jan 2027 20:04:35 +0000
Message-ID: <20270101200446.2885154-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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
index 9122e4d1c82d..4d343a207b67 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -805,8 +805,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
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

