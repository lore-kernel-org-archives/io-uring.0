Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833840;
	b=ePfz0OUs3lixb9ppZj7SNLIn6dBdAPviZuryjYPCXLO6j1qaBikiU4yQWvtit+KwtD7x
	 7ftO7NGjtjAbrBjLb6ThaCuEJYsPVy9jFbmwfOPhHZwcUeCu3NkUQ6xCQtEscOUALj2/f
	 55S9xZoSgtw3febaeMUe/pIu2zyRNxJQK/RazRbGtRltx5OO+nuzffCbZ/3pmDNOOcsPD
	 +A8uKheLWTWjdlPgUTFJN2LfMYQC+CA+ajcB757nYyYCW3VNXWSI0ZDhxPbl7FYdIOv6S
	 Xl+76tNXAIdZ0qRINV5nlW9ROkkpH31odYegfUOLBsJpoa1IZBd50imVHOKyf2EVqpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dG5iWcdpcKFuL/mRT+I45OZSw+0cb3IgzIegN8bkMRo=;
	b=dTZ4hTMtFURE6JN/gahSmilMh2muRjn8JQ3ji6LiVl8kiYUCvVB+UURabn2N1wjuUpmL
	 PeCfLuWDlHB7j1ymmuFAbHD8RmBDVK/yI1FwDnqFArq77snwmtNnCsRhrVUR8/XvHM/Kj
	 QAS6/ViQzH4vZcW/q62iQCRp98eZrb+PADa/t/4JAv3QoekT/vVXUm/m08y53tgmwb3V+
	 F92xE/5cKyuKDzmGJRe2/ny+jSWCr/tkDunHJp/m/yK2KAAsEWQ0gEn5P0IiLCihUXpc+
	 MR3nxc8JzC8W+vYH6sM3SUnxTTm7oiwSiccicNqSDG2qNA8zSCMjDWBAWvkEHkNlYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vb1AoCnz;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B0E606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B0E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vb1AoCnz
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-73d0b393271so5136493eaf.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833839; x=1799438639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dG5iWcdpcKFuL/mRT+I45OZSw+0cb3IgzIegN8bkMRo=;
        b=vb1AoCnz9m4ohWB8Ajafyft6WlPwArKNj+JrlBWiYNkCqD/GLw0XzI0WtyW+h2NkXp
         qxK45J4wY+rnQDgqFeCqIxwNyrHFU0JZKJT/RiqYiX91P+AoBVdZipHedjEFFIo0JHZk
         MOHE19LdA91cRTO1Vx3RWgk5Mowtc/l7fepmYONwNLqNKJFE8Iw6xYQ4sw5/n3DeV92/
         REbH92X595610zQf3NVAXURWquXCdp594zxYxwpLheHJupNMaluIYsmw310PDYb9sBOV
         qxhKKt+T3NUJXiMuUdCGnoPf5w42zzdtMp+ibbWrlM++uSkDmaH0M4fHvVUe7mfnDxQa
         3Nnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833839; x=1799438639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dG5iWcdpcKFuL/mRT+I45OZSw+0cb3IgzIegN8bkMRo=;
        b=R8pYHWpKSjz+tvz8I+CaYyA4Beda194nfrG4WGOpS9k+vb/osfJx/Bb5BNIn/qbpfn
         O8sVKMBR0iCp5UJryC7HM6GOqZzdjWDl6KNxes0XxGDCbngkK71IlgbC2pG/MgERJJ0D
         TeuOeGq75P2NfJ8x+Xcl2r/KdW2aP29+X6/3UVlOwCYsnvI9YmY9D2hanHNSYnj4CTTt
         Io8pETxRH3bMQHDGsXzvs3zxdtlj2mn8+bjf/Hg0TffUepV9Lo9ptnT7AERorkFS57SG
         YpFrCYoS3NVX6YzXyGw/VZugljyldKugB30uRK6OB9sPNrCMLG4Kw/rrKzLAvI4GtpI9
         2aIA==
X-Gm-Message-State: AB4q+uHoykEh8VNGTNZyfWBJWlngcZ9hpE2Y64CD05wwpxTwhds3n6nl
	OZJ9UFDKP47gvZ3bT0yjHEIPJnsabEUbGzIC5UeWQs+RpoJs1SHCTDXqpEpcYcfxPe51Uik93lt
	0r4RFQVU=
X-Gm-Gg: AZFdTZcLBa2nuA7KtJ+o2uYYvZZVE5ln5jqNbr1ThkBZUutXDv6UJGfgBlBORPUqJ+w
	HjOjW7NPpPn9t4ODpN+r7iq651kN+9/rKdOpXQLytCgs0dRXlnTMzoi1zvXTsUVarRQUosyViDo
	WRkURdwW2eQ+iurUTbgtXcW3SAkqRPQMhj3J2hUPdvKJdZWd3DtI6DrzbmFy19lnjQsYtfa+jp5
	opjjAVGdXXIWmJcbOBenUv5eEhAyW90WCuQvGHV4zBANq3vfChjtbeq9TXK0k76eSVQ3gWOIl6y
	GoTcz8Sk4otD/XzOA9y0c2ISgrmwYNfvON3aYHBJQOuv32sABIZg9BF3GrsdzXWI3hea3eFQlcj
	lOJt6xtEGNyCYJ4WWfqR1rJ2lU22GJKhxlipz3/i+vVk16tal6MoY+niHCw49QDnxv052aGyID9
	1kpvbrOTzbYdigO1NfImwmdV1+IYMC/vapURBAe9ehznYZiLgZ6ODS9L+jP5g6owUNQlT5eNZDP
	aKkpo9z7pD+VuyQhnaPkGARbLdIIJerfIciVGzJPeriI5UJxwhSjRv54K5goXn/98prFP+WDY1m
	PhUgn9cqv0fI21SyLcnHMvaTH5usmXLSrT0NldDV5de2hqa8lWS/6MvtEQmX/XQhoazKpLT3WVS
	ta2mAqX4oWq5iLlJLcn6MbuR5Bqu/ranISf5mZZw99eT019j7EOHmeymj1zo=
X-Received: by 2002:a05:6820:a78b:10b0:724:24b9:ed72 with SMTP id 006d021491bc7-73ac561ffe5mr16812332eaf.41.1798833839009;
        Fri, 01 Jan 2027 12:03:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 08/13] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:03:35 +0000
Message-ID: <20270101200340.2877106-9-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 68f18778b9b3..7ad866e037b7 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -223,6 +223,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -283,8 +296,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(req->apoll_events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(req->apoll_events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

